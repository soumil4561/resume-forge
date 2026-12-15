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

Set `FIRST_NAME`, `LAST_NAME`, and `PRIMARY_FORMAT` once at the top of [scripts/build-all.sh](scripts/build-all.sh). Local builds and GitHub Actions use the same settings.

The primary PDF uses the base name. Other PDFs include the format directory name.

- `formats/single-col/output/FIRST_NAME_LAST_NAME_Resume.pdf`
- `formats/deedy/output/FIRST_NAME_LAST_NAME_Resume-deedy.pdf`

Set `PRIMARY_FORMAT=""` to use the first format alphabetically. If a configured primary directory or its `resume.tex` is missing, the build fails.

In VS Code, the LaTeX Workshop extension builds the file on save.

## Release

Choose a new version such as `v1.0.1` or `v1.0.1-alpha`.

- Locally, run `./scripts/new-release.sh` and enter the version. The script tags the current commit and pushes that tag to `origin`.
- On GitHub, open **Actions > builder > Run workflow**, select the branch, enter the version, and click **Run workflow**.

Both methods build the PDFs and attach them to a GitHub prerelease. Pushing a `v*` tag directly also starts the build.
