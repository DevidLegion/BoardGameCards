# BoardGameCards
Turn your BoardGameGeek collection into a printable deck of double-sided board game cards.
# 🎲 Board Game Cards

### Your collection. Your cards. Your next game night.

**Turn your BoardGameGeek collection into a printable deck of double-sided board game cards.**

Free to use | Windows | English & Polish | A4 & US Letter | v1.7

## 📖 About the Project

Have you ever stood in front of your board game collection, struggling to decide what to play?

Or invited friends over, only to find them overwhelmed by shelves full of board games?

Board Game Cards offers a simple solution: turn your entire board game collection into a physical deck of cards that your friends and family can easily browse.

Instead of looking through dozens or even hundreds of game boxes, simply hand someone your deck and let them discover the games in your collection.

The application automates the process of retrieving game information, downloading cover art, designing cards and preparing print-ready PDF files.

## 📥 Download

**[Download Board Game Cards for Windows](../../releases)**

The portable Windows edition is designed to require:

- No Python installation
- No additional software for basic functionality
- No installation wizard
- No subscription
- No mandatory BGG API token
- No AI for English cards

Download `BoardGameCards.exe` from the Releases section when available and double-click it to launch the application.

The application opens automatically in your web browser. Keep the console window open while using it.

## ✨ Features

### Collection Management

- Import your BoardGameGeek collection from a CSV file.
- Automatically retrieve available game information and cover images.
- Optional official BoardGameGeek API integration.
- Support for alternative game databases.
- Import additional CSV and BGG collection XML files.
- Search and filter your collection.
- Automatically identify expansions.
- Select individual games for printing.
- Track which cards have already been printed.
- Add new games without recreating your entire deck.
- Save, export and restore your collection.

### Card Customization

- Automatic card colors based on cover art.
- Individual card editing.
- Custom cover images.
- Custom game descriptions.
- Select which information appears on your cards.
- English and Polish language support.
- Original or Polish game titles and covers where available.
- Optional ink-saving printing mode.

### Printing

- Print-ready PDF export.
- A4 and US Letter paper formats.
- Standard card size: 63 × 88 mm.
- Nine cards per sheet.
- Automatic front and back alignment.
- Mirrored back layout for double-sided printing.
- Cutting guides.
- Adjustable horizontal and vertical back alignment.

## 🃏 What's on Each Card?

### Front

- Board game cover art
- Game title
- Player count
- Playing time
- Best player count according to the BGG community, when available

### Back

- Game title
- Theme
- Game type
- Game mechanics
- Short game description
- BGG community rating
- Complexity rating
- Recommended age
- Recommended player count

You can customize the information displayed on your cards using the print settings.

## 🚀 Quick Start

### Step 1 – Export Your Collection

1. Log in to [BoardGameGeek](https://boardgamegeek.com/).
2. Open your board game collection.
3. Export your collection as a CSV file.
4. Save the file to your computer.

### Step 2 – Import Your Collection

Launch Board Game Cards and click:

**1. Import BGG CSV**

Select the CSV file downloaded from BoardGameGeek.

### Step 3 – Download Game Information and Covers

Click:

**2. Download data and covers**

The application will attempt to retrieve missing information and cover images from available sources.

A BGG API token is optional. However, using the official API may provide more complete and reliable game information.

You can retry the download process without losing previously downloaded information or manually edited cards.

### Step 4 – Generate Your Cards

Select the games you want to print, customize your print settings and click:

**Download print PDF**

Your collection is now ready to become a physical deck of cards!

## 🖨️ Printing Instructions

For the best results:

- Print at actual size (100% scale).
- Disable automatic scaling or fit-to-page options.
- Enable double-sided printing.
- Select flip on long edge.
- Use the correct paper format: A4 or US Letter.
- Test alignment on regular paper before printing on cardstock.
- Use the alignment settings if your printer produces slightly misaligned card backs.
- Cut the cards along the cutting guides.
- Optionally use a corner punch for rounded corners.

Standard 63 × 88 mm card sleeves can also be used to protect your cards.

## 🌍 Language Support

The application is available in two languages.

| Feature | English | Polish |
|---|---|---|
| User interface | English | Polish |
| Game descriptions | English | Polish or English |
| Game mechanics | English | English |
| Theme | English | Polish or English |
| Game type | English | Polish or English |
| Game titles | Original | Original or Polish |
| Cover art | Primary cover | Primary or Polish edition |
| Paper format | A4 / US Letter | A4 |

English is the default language.

### Optional AI Integration

English cards do not require artificial intelligence.

The application automatically shortens available English source descriptions.

Polish users can optionally install [Ollama](https://ollama.com/) to generate short Polish descriptions from existing source descriptions.

The recommended model is:

`ollama pull qwen2.5:3b`

Ollama is entirely optional and is not included in the Windows executable.

## 🔑 Optional BoardGameGeek API Token

The application can retrieve information from alternative data sources without a BGG API token.

However, for more reliable access to BoardGameGeek information, you may choose to use the official API.

To obtain a token:

1. Log in to your BoardGameGeek account.
2. Visit [BGG Applications](https://boardgamegeek.com/applications).
3. Register an application under the appropriate license.
4. Wait for approval.
5. Generate an API token.
6. Enable **Use BGG API token** in Board Game Cards.
7. Paste your token into the application.

Your API token is not saved by the application.

Never share your personal API token publicly.

## 💾 Privacy and Local Storage

Board Game Cards runs locally on your computer.

- Your collection is stored locally.
- No separate Board Game Cards account is required.
- Downloaded cover images are cached locally.
- Your project can be exported as a JSON file.
- Previously downloaded information can be reused.
- The application does not require your BoardGameGeek password.

The application connects to external data sources when downloading game information and artwork. Support widgets also require internet access.

The portable Windows edition stores project data in:

`%LOCALAPPDATA%\BoardGameCards`

## 🔄 Updating the Application

Before updating to a newer version:

1. Export your existing project as a JSON file.
2. Download and launch the new version.
3. Import your saved JSON project if necessary.
4. Verify that your collection, descriptions, cover images and printed card status have been preserved.

Always keep a backup of your collection.

## 🛠️ Build from Source

For users who prefer to build the Windows executable themselves, the repository includes an automated build script.

Requirements:

- Windows
- 64-bit Python 3.10–3.14
- Internet connection during the build process

Download or clone the repository and run:

`Build_EXE.bat`

The script installs the required dependencies, builds the standalone executable and performs a self-test.

After a successful build, the executable can be found at:

`dist/BoardGameCards.exe`

Python is required for building the executable, but not for running the resulting standalone application.

## ⚠️ Development Status and Known Limitations

Board Game Cards is currently under active development.

Please keep the following in mind:

- Alternative databases may not contain every board game.
- Some cover images, descriptions, themes or mechanics may be unavailable.
- External data sources may change or become unavailable.
- The official BGG API requires an approved application token.
- AI-generated Polish descriptions should be reviewed before printing.
- Printer alignment may require individual adjustments.
- The Windows executable is unsigned and may trigger a Windows SmartScreen warning.

Incomplete cards can be edited manually, and missing information can be downloaded again when available.

## 🐛 Feedback and Bug Reports

Feedback, suggestions and feature requests are welcome!

If you encounter a problem, please report it in the [Issues section](../../issues).

When reporting a bug, please include:

- Application version
- Operating system
- A short description of the problem
- Steps to reproduce the issue
- Screenshots, if possible
- Relevant error messages

Please do not include your private collection data or API token in public bug reports.

## 🗺️ Roadmap

Possible future improvements include:

- Improved game information and cover retrieval
- Additional card design templates
- More customization options
- Support for additional languages
- QR codes linking to BoardGameGeek
- Game night selection tools
- Automatic application updates
- macOS and Linux support
- A fully browser-based online edition

Suggestions from the board gaming community will help shape future development.

## ❤️ Support the Project

Board Game Cards is free to use.

If you enjoy the application and would like to support its development, you can optionally buy me a coffee.

**International support:**

[☕ Buy me a coffee on Ko-fi](https://ko-fi.com/C8I22BIEF9)

**Support from Poland:**

[❤️ Wesprzyj projekt przez Suppi](https://suppi.pl/guitarpath)

Donations are entirely optional. All application features remain available without making a donation.

## 🙏 Credits and Inspiration

**Special thanks to Brian Turner (strikerbrian) for the original idea behind this project.**

Brian shared his excellent concept of creating physical reference cards for his board game collection, featuring cover art, player counts, playing times, themes, mechanics and game descriptions.

His idea was to make choosing a board game easier, especially for people who might feel overwhelmed by a large collection.

He also generously shared his original Microsoft Word card template with the board gaming community.

I really enjoyed his idea and decided to develop an application that would automate the time-consuming process of creating hundreds of these cards manually.

Board Game Cards would not exist without his inspiration.

Full credit for the original concept goes to Brian Turner.

[Brian's BoardGameGeek profile](https://boardgamegeek.com/user/strikerbrian)

## 📚 Data Sources and Technologies

The application supports game information and artwork from various sources, including:

- [BoardGameGeek](https://boardgamegeek.com/)
- TableArchive
- Publicly available datasets hosted on Kaggle and Hugging Face
- User-provided collection data and artwork

Technologies used:

- Python
- HTML
- CSS
- JavaScript
- ReportLab
- Pillow
- PyInstaller
- Ollama (optional)

## ⚖️ Disclaimer

Board Game Cards is an independent, community-oriented project. It is not affiliated with, endorsed by, or officially associated with BoardGameGeek.

Board game titles, logos, cover artwork, descriptions and other copyrighted materials belong to their respective owners.

Use of external data and artwork is subject to the applicable terms, licenses and permissions of their respective providers. BoardGameGeek API access is subject to the BoardGameGeek API terms and applicable licensing requirements.

The availability of this application does not grant permission to redistribute third-party artwork or data.

## 🎲 Happy Gaming!

Spend less time deciding what to play and more time playing.

If you find this project useful, consider giving the repository a ⭐ on GitHub.

Thank you for your interest, feedback and support!
