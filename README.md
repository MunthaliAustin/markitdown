# MarkItDown Workspace

A self-contained local workspace for converting documents to Markdown using [MarkItDown](https://github.com/microsoft/markitdown) by Microsoft.

## Supported formats

| Format | Extension(s) |
|--------|-------------|
| Word | `.docx` |
| Excel | `.xlsx`, `.xls` |
| PowerPoint | `.pptx` |
| PDF | `.pdf` |
| Outlook email | `.msg` |
| HTML | `.html` |
| Plain text / CSV | `.txt`, `.csv` |
| Audio (transcription) | `.mp3`, `.wav` (requires ffmpeg) |

## Folder structure

```
MarkItDown\
├── input\              ← drop files here before converting
├── output\             ← converted .md files appear here
├── markitdown-env\     ← Python virtual environment (set up once, see below)
├── convert.bat         ← converts everything in input\ to output\
└── convert-dropped.bat ← drag-and-drop one or more files onto this
```

> `input\` and `output\` contents are not tracked by git. Add your own files locally.

## Setup

> **Requires Python 3.10 – 3.14** — install from [python.org](https://www.python.org/downloads/) if you don't have it.

```bat
:: 1. Clone the repo
git clone https://github.com/MunthaliAustin/markitdown.git
cd markitdown

:: 2. Create the virtual environment
python -m venv markitdown-env

:: 3. Install MarkItDown 0.1.6 with document extras
markitdown-env\Scripts\python.exe -m pip install --upgrade pip
markitdown-env\Scripts\python.exe -m pip install "markitdown[pptx,docx,xlsx,xls,pdf,outlook,audio-transcription]==0.1.6"
```

> **Note:** Do **not** use `markitdown[all]` — the `youtube-transcription` sub-extra has an unsatisfiable dependency on PyPI and will cause pip to backtrack to the broken 0.0.2 release.

## Usage

### Batch convert everything in `input\`

1. Copy your files into `input\`.
2. Double-click **`convert.bat`**.
3. Find the converted `.md` files in `output\`.

### Drag-and-drop conversion

Drag one or more files directly onto **`convert-dropped.bat`** (or a shortcut to it on your desktop). The converted `.md` files appear in `output\`.

### Command line

```bat
markitdown-env\Scripts\markitdown.exe input\myfile.pdf -o output\myfile.md
```

## Optional: desktop shortcut for drag-and-drop

1. Right-click `convert-dropped.bat` → **Send to** → **Desktop (create shortcut)**.
2. Drag any supported file onto the shortcut to convert it instantly.

## Known limitations

- **Audio transcription** requires [ffmpeg](https://ffmpeg.org/) to be installed and on your `PATH`.
- **YouTube transcription** is not available in this setup (dependency conflict on PyPI as of June 2026).
- The `markitdown-env\` folder is not committed — each user runs the setup steps once after cloning.

## License

This workspace scripts are MIT licensed. MarkItDown itself is © Microsoft Corporation, also MIT licensed.
