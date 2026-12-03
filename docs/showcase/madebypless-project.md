# Evo Bridge on madebypless.dk

Two Projects in wp.madebypless.dk (English, then the Danish translation linked to it in Polylang). The slugs matter: the site draws the LED-pet card art for `evo-bridge` and `evo-bridge-statuslys`. Leave the featured image empty, or the image replaces that art.

Paste each body into the editor's **Code editor** view (⋮ → Code editor), then switch back and drop the images into the Screenshots gallery.

The two bodies below are the live posts (projects 311 and 312) as of 3 December 2026, including the image blocks; the image table is from the first upload.

Images to upload (all in this folder):

| File | Use | Alt text (EN) | Alt text (DA) |
|---|---|---|---|
| `evo-blip-states.gif` | first image, under "The idea" | Blip, the pet, going through idle, thinking, working, editing, needs you, done and error on a 16×16 LED display | Blip, kæledyret, går gennem hvile, tænker, arbejder, redigerer, venter på dig, færdig og fejl på et 16×16 LED-display |
| `evo-themes-grid.png` | gallery | All seven themes (rows: Blip, Robot, Status ring, Critter, Sprout, Weather, Terminal) in six states (idle, thinking, working, needs you, done, error) | Alle syv temaer (rækker: Blip, Robot, Statusring, Critter, Spire, Vejr, Terminal) i seks tilstande (hvile, tænker, arbejder, venter på dig, færdig, fejl) |
| `companion-display.png` | gallery | The companion app's Display tab: brightness, scrolling text, the theme picker and animation previews | Companion-appens Display-fane: lysstyrke, rulletekst, temavælgeren og forhåndsvisning af animationerne |
| `companion-art-editor.png` | gallery | The art editor: a 16×16 canvas with the Critter's "done" frame, the frame list and a live preview | Pixel-editoren: et 16×16-lærred med Critters "færdig"-billede, billedlisten og en levende forhåndsvisning |

Optional: the per-theme GIFs (`evo-theme-<theme>.gif`) if you'd rather show each theme animated.

---

## English

- **Title:** Evo Bridge
- **Slug:** `evo-bridge`
- **Excerpt:** A tiny pixel pet on a Divoom Timebox Evo that shows what Claude Code is up to: thinking, working, waiting for you, done or stuck.
- **Project details:** Client `Own product` · Year `2026` · Role `Design & development` · URL `https://github.com/pless84/evo-bridge`
- **Project tags:** Claude Code, Node.js, Python, Qt, Bluetooth
- **Order:** 12 (after the games; change to taste)

```html
<!-- wp:heading -->
<h2 class="wp-block-heading">The idea</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>When Claude Code works on something for a few minutes, I switch to another window and forget to check back. Evo Bridge puts a small pet on the 16×16 LED display of a Divoom Timebox Evo next to the screen. It changes colour and animation with what Claude is doing, so a glance across the desk tells me whether it's still working, done, or waiting for an answer.</p>
<!-- /wp:paragraph -->

<!-- wp:image {"id":307,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/evo-blip-states.gif" alt="Blip, the pet, going through idle, thinking, working, editing, needs you, done and error on a 16×16 LED display" class="wp-image-307"/></figure>
<!-- /wp:image -->

<!-- wp:heading -->
<h2 class="wp-block-heading">What it does</h2>
<!-- /wp:heading -->

<!-- wp:list -->
<ul class="wp-block-list"><!-- wp:list-item -->
<li>Claude Code hooks report each session's state: idle, thinking, working (with its own animation for running a command, editing and reading files), needs you, done and error</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Several sessions at once: the display shows the one that needs you most, and falls back to the Evo's own clock, kept set from the computer, after a while with nothing going on</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Fourteen characters: Blip (the original pet), Robot, Status ring, Critter, Sprout, Weather, Terminal, Owl and Fox, plus five for Christmas: Santa, Snowman, Reindeer, Christmas tree and Christmas ball</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Unread markers: a pixel along the top for each session that waits for you (orange for a question, red for an error, green for done), so you can see how many finished while you were away</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>A built-in pixel-art editor with onion skin, a live preview and "Try on Evo", so you can redraw any animation and see it on the display right away</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>A tray app for Linux desktops and the macOS menu bar: what the Evo shows, brightness, scrolling text, a grid of characters to pick from, which sessions wait for you (by project), device and timing settings, and the bridge service</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Talks to the Evo over the computer's own Bluetooth on Linux or macOS, or through an ESP32 on Wi-Fi so any computer on the network can drive it</li>
<!-- /wp:list-item --></ul>
<!-- /wp:list -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Screenshots</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Every character in six of its states, the companion app, and the art editor.</p>
<!-- /wp:paragraph -->

<!-- wp:image {"id":321,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/evo-characters.webp" alt="Every character (columns: Blip, Robot, Status ring, Critter, Sprout, Weather, Terminal, Owl, Fox, Santa, Snowman, Reindeer, Christmas tree, Christmas ball) in six states (rows: idle, thinking, working, needs you, done, error)" class="wp-image-321"/></figure>
<!-- /wp:image -->

<!-- wp:gallery {"columns":2,"imageCrop":false,"linkTo":"none","sizeSlug":"full"} -->
<figure class="wp-block-gallery has-nested-images columns-2"><!-- wp:image {"id":318,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/companion-display-characters.webp" alt="The companion app's Display tab: brightness, scrolling text, the character grid and animation previews" class="wp-image-318"/></figure>
<!-- /wp:image -->

<!-- wp:image {"id":310,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/companion-art-editor.png" alt="The art editor: a 16×16 canvas with the Critter's “done” frame, the frame list and a live preview" class="wp-image-310"/></figure>
<!-- /wp:image --></figure>
<!-- /wp:gallery -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Built with</h2>
<!-- /wp:heading -->

<!-- wp:list -->
<ul class="wp-block-list"><!-- wp:list-item -->
<li>Node.js for the bridge, which speaks the Evo's Bluetooth protocol, and for the art pipeline</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Swift for a small macOS helper app that holds the Bluetooth link</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Python and Qt (PySide6) for the tray app and the art editor</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>C++ on an ESP32 for the Wi-Fi version</li>
<!-- /wp:list-item --></ul>
<!-- /wp:list -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Status</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Working on my desk every day, and open source. It needs a classic Timebox Evo (the one with a Bluetooth serial port). The source code and setup guide are <a href="https://github.com/pless84/evo-bridge">on GitHub</a>.</p>
<!-- /wp:paragraph -->
```

---

## Dansk

- **Titel:** Evo Bridge
- **Slug:** `evo-bridge-statuslys`
- **Uddrag:** Et lille pixelkæledyr på en Divoom Timebox Evo, der viser, hvad Claude Code laver: tænker, arbejder, venter på dig, er færdig eller sidder fast.
- **Projektdetaljer:** Kunde `Eget produkt` · År `2026` · Rolle `Design og udvikling` · URL `https://github.com/pless84/evo-bridge`
- **Projekttags:** som den engelske (de danske projekter har ingen i dag, så det er valgfrit)
- **Rækkefølge:** 12

```html
<!-- wp:heading -->
<h2 class="wp-block-heading">Idéen</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Når Claude Code arbejder på noget i et par minutter, skifter jeg vindue og glemmer at kigge tilbage. Evo Bridge sætter et lille kæledyr på 16×16 LED-displayet på en Divoom Timebox Evo ved siden af skærmen. Det skifter farve og animation efter, hvad Claude laver, så et blik hen over skrivebordet fortæller, om den stadig arbejder, er færdig eller venter på et svar.</p>
<!-- /wp:paragraph -->

<!-- wp:image {"id":307,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/evo-blip-states.gif" alt="Blip, kæledyret, går gennem hvile, tænker, arbejder, redigerer, venter på dig, færdig og fejl på et 16×16 LED-display" class="wp-image-307"/></figure>
<!-- /wp:image -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Det kan den</h2>
<!-- /wp:heading -->

<!-- wp:list -->
<ul class="wp-block-list"><!-- wp:list-item -->
<li>Claude Code-hooks melder hver sessions tilstand: hvile, tænker, arbejder (med sin egen animation for kommandoer, redigering og læsning af filer), venter på dig, færdig og fejl</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Flere sessioner på én gang: displayet viser den, der mest har brug for dig, og skifter til Evo'ens eget ur, som bridgen holder stillet efter computeren, når der ikke sker noget</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Fjorten figurer: Blip (det oprindelige kæledyr), Robot, Statusring, Critter, Spire, Vejr, Terminal, Ugle og Ræv, plus fem til jul: Julemand, Snemand, Rensdyr, Juletræ og Julekugle</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Ulæste markører: en pixel langs toppen for hver session, der venter på dig (orange for et spørgsmål, rød for en fejl, grøn for færdig), så du kan se, hvor mange der blev færdige, mens du var væk</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>En indbygget pixel-editor med løgskind, levende forhåndsvisning og "Prøv på Evo", så du kan tegne enhver animation om og se den på displayet med det samme</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>En bakke-app til Linux-skriveborde og menulinjen på macOS: hvad Evo'en viser, lysstyrke, rulletekst, et gitter af figurer at vælge imellem, hvilke sessioner der venter på dig (efter projekt), enheds- og tidsindstillinger og bridge-tjenesten</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Taler med Evo'en over computerens egen Bluetooth på Linux eller macOS eller gennem en ESP32 på Wi-Fi, så enhver computer på netværket kan styre den</li>
<!-- /wp:list-item --></ul>
<!-- /wp:list -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Skærmbilleder</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Alle figurer i seks af deres tilstande, companion-appen og pixel-editoren.</p>
<!-- /wp:paragraph -->

<!-- wp:image {"id":321,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/evo-characters.webp" alt="Alle figurer (kolonner: Blip, Robot, Statusring, Critter, Spire, Vejr, Terminal, Ugle, Ræv, Julemand, Snemand, Rensdyr, Juletræ, Julekugle) i seks tilstande (rækker: hvile, tænker, arbejder, venter på dig, færdig, fejl)" class="wp-image-321"/></figure>
<!-- /wp:image -->

<!-- wp:gallery {"columns":2,"imageCrop":false,"linkTo":"none","sizeSlug":"full"} -->
<figure class="wp-block-gallery has-nested-images columns-2"><!-- wp:image {"id":318,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/companion-display-characters.webp" alt="Companion-appens Display-fane: lysstyrke, rulletekst, gitteret af figurer og forhåndsvisning af animationerne" class="wp-image-318"/></figure>
<!-- /wp:image -->

<!-- wp:image {"id":310,"sizeSlug":"full","linkDestination":"none"} -->
<figure class="wp-block-image size-full"><img src="https://wp.madebypless.dk/wp-content/uploads/2026/11/companion-art-editor.png" alt="Pixel-editoren: et 16×16-lærred med Critters “færdig”-billede, billedlisten og en levende forhåndsvisning" class="wp-image-310"/></figure>
<!-- /wp:image --></figure>
<!-- /wp:gallery -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Bygget med</h2>
<!-- /wp:heading -->

<!-- wp:list -->
<ul class="wp-block-list"><!-- wp:list-item -->
<li>Node.js til bridgen, der taler Evo'ens Bluetooth-protokol, og til pixelgrafikken</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Swift til en lille macOS-hjælpeapp, der holder Bluetooth-forbindelsen</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>Python og Qt (PySide6) til bakke-appen og pixel-editoren</li>
<!-- /wp:list-item -->

<!-- wp:list-item -->
<li>C++ på en ESP32 til Wi-Fi-udgaven</li>
<!-- /wp:list-item --></ul>
<!-- /wp:list -->

<!-- wp:heading -->
<h2 class="wp-block-heading">Status</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Kører på mit skrivebord hver dag og er open source. Den kræver en klassisk Timebox Evo (den med en Bluetooth-serielport). Kildekoden og opsætningsguiden ligger <a href="https://github.com/pless84/evo-bridge">på GitHub</a>.</p>
<!-- /wp:paragraph -->
```
