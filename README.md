# Board Game Cards

**Version 2.1.4** · English / Polski

Create printable, double-sided cards for your board game collection. Each card is 63 × 88 mm; nine cards fit on an A4 or US Letter sheet. The application runs locally on your computer and opens in your browser.

## Download for Windows

Open the **Releases** section of this repository, select the latest release and download `BoardGameCards.exe` from Assets. No Python installation is needed for the executable. Windows may show a SmartScreen warning because the executable is unsigned. Keep the console window open while using the app.

## Getting started

1. Sign in to BoardGameGeek in your browser.
2. In the app, expand **How to export XML and CSV from BGG?** and enter your BGG username.
3. Open the XML link. When your collection appears, press **Ctrl+S** and save it as `collection.xml`. If BGG is preparing your collection, refresh the page after a short interval.
4. Open your BGG collection and export CSV for additional statistics.
5. Import both files together (or drag them onto the import panel). XML alone also works. The app merges the files by BGG ID.
6. Click **Download data and covers**. XML cover URLs are prioritized; other sources fill missing metadata. The BGG API token is optional.
7. Select cards, adjust print settings and download the PDF. Print at actual size (100%) and test duplex alignment before printing a full deck.

## Features

- XML and CSV collection import with automatic merging.
- Cover images from your XML export, including available owned-edition images.
- Multiple supplementary data sources, low-resolution image recovery and missing-data review.
- Short English descriptions with automatic quality checks, sentence-based shortening and metadata fallback, without AI.
- English and Polish UI; optional local Ollama workflow for Polish descriptions.
- QR codes linking to YouTube how-to-play searches, BGG game videos, BGG game pages or a custom URL.
- A4 / US Letter PDF layouts, card editing, print tracking, JSON project backup and recovery.

## Build from source

On 64-bit Windows, install Python 3.10–3.14, then run `Build_EXE.bat` from the extracted source directory. The script creates an isolated environment, installs dependencies, builds the single-file executable and runs its self-test. The result is `dist/BoardGameCards.exe`.

To run the Python source directly, install dependencies with `python -m pip install -r requirements.txt` and run `python app.py`. To run the bundled offline self-test, use `python app.py --self-test`.

## Data and privacy

The packaged Windows executable stores project data in `%LOCALAPPDATA%\BoardGameCards`. Export project JSON for backups. Never commit your own collection, saved project, cache, reports or API tokens. Network sources may be incomplete or unavailable. The app does not require an API token for importing a saved XML file.

## Credits and third-party content

Original card concept/template: Brian Turner (strikerbrian). Game data and artwork may be subject to third-party terms and rights. BoardGameGeek, TableArchive and other data providers are independent services. The demo in this source package uses original abstract placeholder artwork instead of commercial box art. This does not grant rights to downloaded data, covers, third-party game content or the original template; verify applicable permissions and terms before redistribution.

## Documentation

- [English guide](README_EN.txt)
- [Polish guide](INSTRUKCJA.txt)
- [Windows build instructions](START_HERE.txt)
- [Latest changelog](CHANGELOG_2.1.4.txt)

## Support

Optional support links are available in the app.
