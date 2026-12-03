// EvoLink: the macOS Bluetooth link for the laptop bridge.
//
// macOS has no RFCOMM sockets, and only an app bundle that declares
// NSBluetoothAlwaysUsageDescription may use Bluetooth. So this small
// background app (run by launchd, see install-launchd.sh) holds the link, and
// evo-bridge.js talks to it over a Unix socket:
//
//   client -> "open <MAC|auto> <channel>\n", then raw bytes for the Evo
//   EvoLink -> "connected <MAC>\n" once the RFCOMM channel is open
//   EvoLink closes the client when the link drops; closing the client closes
//   the channel. Replies from the Evo are read and dropped.
//
//   EvoLink <socket path>
import Foundation
import IOBluetooth

setvbuf(stdout, nil, _IOLBF, 0)
signal(SIGPIPE, SIG_IGN) // a client that hangs up must not kill us
func log(_ msg: String) { print("[evolink] \(msg)") }

guard CommandLine.arguments.count > 1 else {
    log("usage: EvoLink <socket path>")
    exit(64)
}
let sockPath = CommandLine.arguments[1]

final class Link: NSObject, IOBluetoothRFCOMMChannelDelegate {
    var client: Int32 = -1
    var clientSource: DispatchSourceRead?
    var header = Data()
    var channel: IOBluetoothRFCOMMChannel?

    func accept(_ fd: Int32) {
        drop() // one client at a time: the newest wins
        client = fd
        header = Data()
        let src = DispatchSource.makeReadSource(fileDescriptor: fd, queue: .main)
        src.setEventHandler { [weak self] in self?.readClient() }
        src.setCancelHandler { close(fd) }
        clientSource = src
        src.resume()
    }

    func readClient() {
        var buf = [UInt8](repeating: 0, count: 4096)
        let n = Darwin.read(client, &buf, buf.count)
        if n <= 0 { drop(); return }
        let data = Data(buf[0..<n])
        if channel == nil {
            header.append(data)
            guard let nl = header.firstIndex(of: 0x0a) else { return }
            let line = String(decoding: header[..<nl], as: UTF8.self)
            let rest = header[header.index(after: nl)...]
            header = Data()
            open(line)
            if channel != nil && !rest.isEmpty { send(rest) }
        } else {
            send(data)
        }
    }

    func open(_ line: String) {
        let parts = line.split(separator: " ").map(String.init)
        guard parts.count >= 2, parts[0] == "open" else { reply("error bad request\n"); drop(); return }
        let id = BluetoothRFCOMMChannelID(parts.count > 2 ? UInt8(parts[2]) ?? 1 : 1)
        let device: IOBluetoothDevice?
        if parts[1] == "auto" {
            let paired = (IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice]) ?? []
            device = paired.first { ($0.name ?? "").lowercased().hasPrefix("timebox") }
        } else {
            device = IOBluetoothDevice(addressString: parts[1])
        }
        guard let dev = device else {
            log("no paired TimeBox")
            reply("error no paired TimeBox\n"); drop(); return
        }
        var ch: IOBluetoothRFCOMMChannel?
        let rc = dev.openRFCOMMChannelSync(&ch, withChannelID: id, delegate: self)
        guard rc == kIOReturnSuccess, let opened = ch else {
            log("open \(dev.addressString ?? "?") channel \(id) failed: \(String(format: "0x%08x", rc))")
            reply("error open failed\n"); drop(); return
        }
        channel = opened
        let mac = (dev.addressString ?? "").uppercased().replacingOccurrences(of: "-", with: ":")
        log("connected to \(mac) channel \(id)")
        reply("connected \(mac)\n")
    }

    func send(_ data: Data) {
        guard let ch = channel else { return }
        let mtu = max(Int(ch.getMTU()), 1)
        var bytes = [UInt8](data)
        var off = 0
        while off < bytes.count {
            let len = min(mtu, bytes.count - off)
            let rc = bytes.withUnsafeMutableBytes { raw in
                ch.writeSync(raw.baseAddress! + off, length: UInt16(len))
            }
            if rc != kIOReturnSuccess {
                log("write failed: \(String(format: "0x%08x", rc))")
                drop(); return
            }
            off += len
        }
    }

    func reply(_ s: String) {
        guard client >= 0 else { return }
        _ = s.utf8CString.withUnsafeBufferPointer { Darwin.write(client, $0.baseAddress, $0.count - 1) }
    }

    func drop() {
        if let ch = channel {
            channel = nil
            ch.setDelegate(nil)
            ch.close()
            log("channel closed")
        }
        clientSource?.cancel() // closes the client fd
        clientSource = nil
        client = -1
    }

    func rfcommChannelClosed(_ rfcommChannel: IOBluetoothRFCOMMChannel!) {
        guard rfcommChannel === channel else { return }
        log("link closed by the Evo")
        channel = nil
        drop()
    }

    func rfcommChannelData(_ rfcommChannel: IOBluetoothRFCOMMChannel!, data dataPointer: UnsafeMutableRawPointer!, length dataLength: Int) {}
}

// Listening socket, private to this user.
unlink(sockPath)
let listener = socket(AF_UNIX, SOCK_STREAM, 0)
var addr = sockaddr_un()
addr.sun_family = sa_family_t(AF_UNIX)
let pathBytes = Array(sockPath.utf8)
guard pathBytes.count < MemoryLayout.size(ofValue: addr.sun_path) else { log("socket path too long"); exit(1) }
withUnsafeMutableBytes(of: &addr.sun_path) { dst in
    dst.copyBytes(from: pathBytes)
    dst[pathBytes.count] = 0
}
let old = umask(0o077)
let bound = withUnsafePointer(to: &addr) {
    $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { bind(listener, $0, socklen_t(MemoryLayout<sockaddr_un>.size)) }
}
umask(old)
guard bound == 0, listen(listener, 4) == 0 else { log("cannot listen on \(sockPath): \(String(cString: strerror(errno)))"); exit(1) }
log("listening on \(sockPath)")

let link = Link()
let acceptSource = DispatchSource.makeReadSource(fileDescriptor: listener, queue: .main)
acceptSource.setEventHandler {
    let fd = accept(listener, nil, nil)
    if fd >= 0 { link.accept(fd) }
}
acceptSource.resume()

let signalSources: [DispatchSourceSignal] = [SIGTERM, SIGINT].map { sig in
    signal(sig, SIG_IGN)
    let s = DispatchSource.makeSignalSource(signal: sig, queue: .main)
    s.setEventHandler { link.drop(); unlink(sockPath); exit(0) }
    s.resume()
    return s
}

RunLoop.main.run() // IOBluetooth delivers its callbacks on the main run loop
