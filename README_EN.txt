BOARD GAME CARDS 2.1.4 — Quick start (English)

VERSION 2.1.4 — Recommended collection import
1. Sign in to BGG in your usual browser. In the app, open “How to export XML and CSV from BGG?” and enter your BGG username.
2. Open the XML link; when the collection is ready, save it with Ctrl+S as collection.xml. If BGG is preparing the export, refresh later. Open your collection and export CSV for complexity and player recommendations.
3. Drop both files on the import panel or select them together. Either format works alone. Files are merged by BGG ID, retaining existing edits and print status. XML image URLs are kept for future downloads.
4. Click Download data and covers. XML collection images take priority over other remote cover sources. Existing automatically sourced covers below 500 px may be replaced by a higher-width image. Manually supplied covers are not replaced. Unknown-source existing images are preserved conservatively. Polish edition art is used when the Polish cover setting is selected and explicit edition URLs exist.
5. BGG ranking categories fill missing game types. If unavailable, supported mechanics/category rules provide editable suggestions, marked as such in the source information. Other databases still fill missing metadata. XML does not include full game descriptions or mechanics.
6. Download the data report in Advanced sources and data recovery. The latest 100 completed job stages are saved to download_history.json in the app data folder. Reports include that history; URL query strings are removed from logged requests. Keep your project JSON backup.
Live image/API downloads and the Windows executable must be tested on your own computer.


1. For the source package, run Build_EXE.bat on Windows or install the
   dependencies with python -m pip install -r requirements.txt and run python app.py.
   For the packaged Windows EXE, double-click BoardGameCards.exe; no Python is required.
   Keep the console open.
2. Import your BGG collection XML and optionally CSV, following the instructions above.
3. No token is required by default. To use the official API, check Use BGG API
   token just below the main button and paste an approved token. Hover over
   the option or ? (or click ?) for registration instructions. Click Download
   data and covers once. Token mode gets game details and missing covers from BGG.
   Without a token: XML cover URLs are used first, then game information and
   remaining cover images are retrieved from supplementary sources.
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

VERSION 1.8 — Cover recovery and local project storage
Temporary HTTP failures are retried, with 30/60-second backoff for HTTP 429
and temporary HTTP 5xx errors, honoring Retry-After. If the requested wait
is over 120 seconds, the host is deferred until a later run. A second pass
tries remaining temporary failures. HTTP 401/403 are not retried.
Use the Low-resolution cover filter or cover report to identify covers
narrower than 500 px. Find cover opens BGG (or image search for manual cards).
Paste an image with Ctrl+V in Edit card, or drag an image file onto a card.
Under Advanced sources and data recovery, Import cover folder matches by
BGG ID or normalized exact title. Ambiguous matches and existing covers
are skipped.
Local project JSON now references separate images in cache/images. The first
save of an old embedded-image project keeps projekt_before_1.8.json. Export
JSON remains self-contained: use this for backups and transfer to other PCs.
Keep cache/images together with projekt.json. Do not copy just the compact
project file or delete the cache. For rollback, use an exported JSON or
the pre-1.8 backup; older versions cannot resolve the new local references.

VERSION 1.9 — QR codes
In Print settings, Include QR code on cards is enabled by default. Choose YouTube - How to play (default), BGG - Game videos or BGG - Game page. YouTube searches use the card language; BGG choices fall back to YouTube if a game has no BGG ID. A valid Custom QR URL in Edit card overrides the global setting. Leave it empty to restore the automatic destination. QR codes appear on card backs and in sheet preview and PDF. No API or Internet is needed to generate them; Internet is needed to open the destination. Print at actual size and test scanning before printing the full deck. Long descriptions may be shortened to fit.


VERSION 2.0 — Extended discovery
Click Download data and covers once. The program first reads available datasets, then checks TableArchive and Wikidata, downloads trusted cover candidates and searches Commons for missing images (up to 20 unsearched games per run; successful searches, including no matches, are cached for seven days). Repeating the operation advances the search. Existing project covers and manual data are retained.
Resolve missing data: review incomplete cards one at a time; use the candidates, paste or drop an image, enter its direct public HTTPS image URL, or open official publisher/press-kit search links. The program does not assume Commons photographs or generic search results are box covers. Confirm the game, edition, license and permission before use. Export image credits from Advanced sources and data recovery and include the relevant credits with any output using licensed images.
Optional: TableArchive key enables available signed photo URLs; see https://tablearchive.dev/docs/authentication. A Brave Search API key enables manual image and publisher web search in the review dialog; charges may apply. Neither key is stored. No key is required for basic Wikidata/Commons access. No automatic scraping of publisher pages or undocumented BGG endpoints.
Additional CSV/JSON datasets: use bgg_id for a BGG ID, or title + year for unambiguous records with no ID. If an ID field exists, it must be a BGG ID, not a publisher's internal numeric ID. JSON supports arrays or an object containing games/items/records. Useful fields: bgg_id,title,year,description,theme,kind,mechanics,description_pl,image_url,cover_urls,publisher,publisher_url,license,attribution. Non-BGG image URLs are review candidates, not automatically accepted.
External data is incomplete and subject to availability, permissions and terms. Wikidata identification summaries are not treated as full game descriptions. Wikimedia Commons often has photographs rather than box art. Network integrations were tested against mocked responses, not live API calls. See CHANGELOG_2.0.txt and test_v20.py.


2.1.2 — Automatic English description quality (no AI):
The regular Download data and covers action now rejects corrupted or lemmatized descriptions, uses readable short descriptions and checks existing alternative sources when the prose is missing. Valid source sentences are shortened to at most 340 characters and 50 words. When no reliable text is available, a deterministic description is assembled from known theme/type/mechanics tags, or left blank when no usable facts exist. The data report distinguishes source text, metadata fallback, manual text and missing. Manually entered descriptions are preserved. No new controls or dependencies; optional existing Polish Ollama workflow is unchanged. The fallback is not a full rules summary.

2.1.3 — Description fix: retains available rejected source text for reference. The short description editor displays the actual card text, including metadata fallback. No AI or new buttons. To recover text discarded by 2.1.2, run Download data and covers again.

2.1.4 — Removed the redundant “Themes and categories:” prefix from automatic fallback descriptions.
