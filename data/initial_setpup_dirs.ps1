# 2) Crear la estructura de carpetas del repositorio

## Opción A — Windows PowerShell (cópialo y ejecútalo dentro de la carpeta del repo)

# run from the repo root, e.g.:
# cd "C:\Users\<USER>\OneDrive - SEIENER\03_Doctorado\projects\DeepEarthVision"

# Create directories
$folders = @(
  "docs/proposal/tex/figures",
  "docs/proposal/pdf",
  "docs/slides/beamer/figures",
  "presentation/one-pagers",
  "presentation/flyers",
  "src",
  "notebooks",
  "data",
  "scripts",
  ".github/workflows",
  ".github/ISSUE_TEMPLATE"
)
$folders | ForEach-Object { New-Item -ItemType Directory -Force -Path $_ | Out-Null }

# Place .gitkeep so empty dirs are tracked
$keepFiles = @(
  "docs/proposal/tex/figures/.gitkeep",
  "docs/proposal/pdf/.gitkeep",
  "docs/slides/beamer/figures/.gitkeep",
  "presentation/one-pagers/.gitkeep",
  "presentation/flyers/.gitkeep",
  "src/.gitkeep",
  "notebooks/.gitkeep",
  "data/.gitkeep",
  "scripts/.gitkeep",
  ".github/workflows/.gitkeep",
  ".github/ISSUE_TEMPLATE/.gitkeep"
)
$keepFiles | ForEach-Object { New-Item -ItemType File -Force -Path $_ | Out-Null }

# Create starter files (optional)
@"
# DeepEarthVision

This repository contains the doctoral research materials and code for Physics-Informed Generative Architecture for Seismic Inversion.

See docs/setup.md for environment and workflow.
"@ | Out-File -Encoding UTF8 README.md

@"
name: Build PDFs
on:
  push:
    branches: [ main ]
  pull_request:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          lfs: true
      - name: Install TeX Live
        run: sudo apt-get update && sudo apt-get install -y texlive-full latexmk
      - name: Build proposal
        run: |
          cd docs/proposal/tex
          latexmk -pdf -interaction=nonstopmode -halt-on-error proposal.tex || true
      - name: Upload artifacts
        uses: actions/upload-artifact@v4
        with:
          name: PDFs
          path: docs/proposal/pdf/**/*.pdf
"@ | Out-File -Encoding UTF8 ".github/workflows/build-pdf.yml"

# .gitignore baseline
@"
# LaTeX
*.aux
*.bbl
*.blg
*.log
*.out
*.synctex.gz
*.toc
*.lof
*.lot
*.fls
*.fdb_latexmk
docs/**/pdf/*
# OS / IDE
.DS_Store
Thumbs.db
.vscode/
.idea/
"@ | Out-File -Encoding UTF8 ".gitignore"

# Minimal setup file
New-Item -ItemType Directory -Force -Path "docs" | Out-Null
@"
# Setup Guide placeholder
See docs/setup.md (to be added).
"@ | Out-File -Encoding UTF8 "docs/README.md"

Write-Host "Structure created. Next:"
Write-Host "  git add ."
Write-Host "  git commit -m 'add base structure and workflows'"
Write-Host "  git push"
````

## Opción B — Bash (Git Bash en Windows, macOS o Linux)

