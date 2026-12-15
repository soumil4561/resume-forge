# Resume Forge

Resume Forge builds PDF resumes from the given resume templates in the formats folder.

## Requirements

Install a TeX distribution with `latexmk` and XeLaTeX.

- Debian or Ubuntu: `sudo apt install texlive-full`
- macOS: `brew install --cask mactex`

Check that both commands are available:

```bash
latexmk -v
xelatex --version
```

If macOS cannot find the commands after installing MacTeX, add `/Library/TeX/texbin` to your `PATH`.

## Build

Edit `resume.tex` in the format you want to update. From the repository root, run:

```bash
./scripts/build-all.sh
```

The script builds both PDFs:

- `formats/single-col/output/single-col-resume.pdf`
- `formats/deedy/output/deedy-resume.pdf`

In VS Code, the LaTeX Workshop extension builds the file on save.
