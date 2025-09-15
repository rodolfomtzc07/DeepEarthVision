
# 1) `docs/setup.md` (copiar/pegar en tu repo)

```markdown
# Setup Guide — DeepEarthVision

This document explains the recommended workflow using **OneDrive (sync across PCs)** + **GitHub (version control)** + **VS Code**.

---

## 0) Prerequisites
- **Git** installed (`git --version`)
- **VS Code** installed
- **GitHub** account and repository: `DeepEarthVision`
- **OneDrive** signed-in and syncing

---

## 1) Where to keep the repository
**Recommended:** keep the repo *inside OneDrive* so it syncs across your PCs.

Example path (Windows):
```

C:\Users\<USER>\OneDrive - SEIENER\03\_Doctorado\projects\DeepEarthVision

````

> GitHub = source of truth (history, branches, CI/CD).  
> OneDrive = device-to-device file sync (extra backup).

---

## 2) First-time setup (machine #1)

### A) If the GitHub repo is already created (recommended)
```bash
# in Windows PowerShell or Git Bash
cd "C:\Users\<USER>\OneDrive - SEIENER\03_Doctorado\projects"
git clone https://github.com/<YOUR_GH_USER>/DeepEarthVision.git
cd DeepEarthVision
code .
````

### B) If starting locally, then pushing to GitHub

```bash
cd "C:\Users\<USER>\OneDrive - SEIENER\03_Doctorado\projects"
mkdir DeepEarthVision && cd DeepEarthVision
git init
git remote add origin https://github.com/<YOUR_GH_USER>/DeepEarthVision.git
# add files...
git add .
git commit -m "initial commit"
git branch -M main
git push -u origin main
code .
```

---

## 3) Daily workflow (any machine)

**Before working**

```bash
git pull
```

**After changes**

```bash
git add .
git commit -m "clear, concise message"
git push
```

**When switching machines**

1. On PC A: `git push` (close editors)
2. Wait OneDrive to finish syncing
3. On PC B: open repo folder, `git pull`

> Avoid having the repo open **simultaneously** on two machines while OneDrive is syncing to prevent conflicts.

---

## 4) VS Code basics

* Open the repo folder → `File > Open Folder…`
* Use **Source Control** panel for staging/commits
* Install “**GitHub Pull Requests and Issues**” extension

---

## 5) Large files (datasets, PDFs, images) with Git LFS

```bash
git lfs install
git lfs track "*.pdf" "*.png" "*.jpg" "data/**"
git add .gitattributes
git commit -m "enable LFS"
git push
```

---

## 6) Useful checks

```bash
git status          # working tree state
git branch          # current branch (should be main)
git remote -v       # origin URL
git log --oneline   # history (short)
```

---

## 7) Troubleshooting

* **README seen on GitHub but not local**: run `git fetch`, then
  `git switch -c main --track origin/main` or `git checkout -b main --track origin/main`, then `git pull`.
* **Remote already exists**: `git remote set-url origin <URL>`
* **Merge conflicts**: commit or stash your local changes, then `git pull --rebase`.
* **OneDrive conflicts**: ensure you pushed/pulled before switching machine; avoid simultaneous edits.

---

````


