# SDM Documentation Generator

Generates all PlantUML diagrams + Markdown chapter files for the Software Development Methods homework.

## Prerequisites

| Tool | Why |
|---|---|
| **Python 3** | To encode and download diagrams (built-in on macOS/Linux; on Windows use Git Bash or WSL) |
| **Internet access** | Diagrams are rendered by the free PlantUML public server — no local install needed |

No Java. No PlantUML jar. No extra installs.

## Quick Start

```bash
# 1. Unzip and open a terminal in the sdm-docs/ folder
# 2. Run:
bash generate_all.sh
```

The script will:
1. Write all 12 `.puml` diagram sources into `chapterX/diagrams/`
2. Download rendered `.png` images from `plantuml.com` into `chapterX/images/`
3. Write three complete `.md` files with full content + embedded images

## Output Structure

```
sdm-docs/
├── generate_all.sh          <- run this
├── write_puml.sh
├── write_markdown.sh
├── render_diagrams.py       <- fetches PNGs from plantuml.com (no Java)
│
├── chapter1/
│   ├── chapter1.md          <- Business Modelling
│   ├── diagrams/*.puml
│   └── images/*.png
│
├── chapter2/
│   ├── chapter2.md          <- User Requirements
│   ├── diagrams/*.puml
│   └── images/*.png
│
└── chapter3/
    ├── chapter3.md          <- Design
    ├── diagrams/*.puml
    └── images/*.png
```

## VS Code Tips

- Install **Markdown Preview Enhanced** extension → `Ctrl+Shift+V` to preview `.md` with images
- Install **PlantUML** extension (`jebbs.plantuml`) → `Alt+D` to preview any `.puml` live

## Troubleshooting

| Problem | Fix |
|---|---|
| `python3: command not found` | Install Python 3 from python.org |
| Images not downloading | Check internet connection; plantuml.com must be reachable |
| Blank/broken images | Open the `.puml` file in VS Code with the PlantUML extension and export manually |
| Running on Windows | Use Git Bash, WSL, or run `python render_diagrams.py` directly in CMD |
