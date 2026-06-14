FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

# =========================
# Core system dependencies
# =========================
RUN apt-get update && apt-get install -y \
    latexmk \
    texlive-xetex \
    texlive-latex-recommended \
    texlive-latex-extra \
    texlive-fonts-recommended \
    texlive-fonts-extra \
    texlive-bibtex-extra \
    texlive-pictures \
    texlive-luatex \
    texlive-plain-generic \
    fontconfig \
    && rm -rf /var/lib/apt/lists/*

# =========================
# Fonts
# =========================
RUN apt-get update && apt-get install -y \
    fonts-lato \
    fonts-raleway \
    fonts-dejavu \
    fonts-font-awesome \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

# sanity check
RUN latexmk -v