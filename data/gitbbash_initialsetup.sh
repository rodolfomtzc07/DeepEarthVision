# run from the repo root
mkdir -p docs/proposal/tex/figures docs/proposal/pdf \
         docs/slides/beamer/figures \
         presentation/one-pagers presentation/flyers \
         src notebooks data scripts \
         .github/workflows .github/ISSUE_TEMPLATE

# keep files
touch docs/proposal/tex/figures/.gitkeep \
      docs/proposal/pdf/.gitkeep \
      docs/slides/beamer/figures/.gitkeep \
      presentation/one-pagers/.gitkeep \
      presentation/flyers/.gitkeep \
      src/.gitkeep notebooks/.gitkeep data/.gitkeep scripts/.gitkeep \
      .github/workflows/.gitkeep .github/ISSUE_TEMPLATE/.gitkeep

# starter files
cat > README.md << 'EOF'
# DeepEarthVision

This repository contains the doctoral research materials and code for Physics-Informed Generative Architecture for Seismic Inversion.

See docs/setup.md for environment and workflow.
EOF

cat > .github/workflows/build-pdf.yml << 'EOF'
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
EOF

cat > .gitignore << 'EOF'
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
EOF

mkdir -p docs
cat > docs/README.md << 'EOF'
# Setup Guide placeholder
See docs/setup.md (to be added).
EOF

echo "Done. Next:
  git add .
  git commit -m 'add base structure and workflows'
  git push"
