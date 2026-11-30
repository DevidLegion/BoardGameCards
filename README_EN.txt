BOARD GAME CARDS 1.7 — Quick start (English)

1. Extract the entire ZIP into a new folder. On Windows double-click Start.bat.
   Python 3 is still required; install it from https://www.python.org/downloads/
   if needed. The first run installs Pillow and ReportLab. Keep the console open.
2. Import BGG CSV (export your owned collection from BoardGameGeek first).
3. No token is required by default. To use the official API, check Use BGG API
   token just below the main button and paste an approved token. Hover over
   the option or ? (or click ?) for registration instructions. Click Download
   data and covers once. Token mode gets game details and missing covers from BGG.
   Without a token: Game information is fetched first,
   then missing cover images, using the newly discovered image URLs where available.
   The project saves results after each stage. Previously filled fields and images
   are preserved. Click again to retry missing data. Availability varies by source.
4. Choose the cards to print and click Download print PDF. Print settings below
   allow editing card fields, paper size, and alignment. English interface: A4
   or US Letter. Polish interface: A4. Both fit nine 63 x 88 mm cards per sheet,
   actual size (100%), duplex long edge by default. Letter has narrow vertical
   margins (5.7 mm). Check your printer margins and test on plain paper.

LANGUAGE
English is the default. Select Polski in the header to change the interface.
English UI always prints English cards, original titles and primary covers.
Polish UI allows choosing card language, title and cover edition. Switching
languages preserves those choices and the English paper size setting.
English cards use shortened source descriptions without Ollama. The Ollama panel
is visible only when the effective card language is Polish. To generate Polish
summaries, install https://ollama.com/ and run: ollama pull qwen2.5:3b
Start Ollama, then click Generate Polish descriptions. Review output. Source
 descriptions are required; Ollama does not fetch game facts. Existing English
and Polish descriptions are retained separately. Mechanics are always English.

ADVANCED
Expand Advanced sources and data recovery for old cover recovery, BGG collection
XML, importing extra CSV datasets, source/error reports and demo cards.
The optional BGG API is now in the main panel. Kaggle is enabled by default and may download larger files. It can be
turned off. The approved BGG application token is optional and not saved.
Dataset and image source availability is not guaranteed. Use data/artwork only
with permission; check dataset licenses before redistribution.

UPDATING / BACKUP
Export JSON in your old version, close it, extract this ZIP to a separate folder,
start and import the old JSON. Do not reimport CSV instead of your existing project
if you want to preserve downloaded artwork, edits and print status. If necessary,
use Recover covers from an older version in Advanced sources and data recovery.
Select an old project JSON or JSON files from its cache folder. The app matches
BGG IDs and only fills missing covers. You can also copy the old cache directory
and projekt.json before starting the new version (do not overwrite a newer project).
The package contains no personal collection.

Sources: BoardGameGeek, TableArchive, Hugging Face (reapxdev), Kaggle (threnjen),
public bgg-images repository (availability may change). Original card template:
Brian / strikerbrian. See the advanced panel for source links and reports.

SUPPORT
The Support the project panel shows Ko-fi in the English interface or Suppi in
the Polish interface. Donations are optional. If a widget is blocked or fails to
load, use the direct link below it. Third-party widgets require internet access.
