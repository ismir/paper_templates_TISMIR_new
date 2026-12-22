# TISMIR Paper Template (New Version)

[![LaTeX](https://img.shields.io/badge/LaTeX-Available-blue)](https://www.latex-project.org/)

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-138a07?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https://github.com/ismir/paper_templates_TISMIR_new/archive/refs/tags/v1.1.0.zip)

This repository contains the most recent template for the Transactions of the International Society for Music Information Retrieval (https://transactions.ismir.net/). The goal was to have a template which is closer to the published format.

## Template Overview

<div align="center">

![Template Screenshot](assets/screenshot_template.png)

</div>

## Files

```
main.tex          your paper (start here)
references.bib    your bibliography
figures/          your figures
tismir.cls        the document class
tismir/           support files: fonts, logos, bibliography style (do not edit)
```

## Compiling

Use **pdfLaTeX**:

```sh
latexmk -pdf main
# or: pdflatex main && bibtex main && pdflatex main && pdflatex main
```

On Overleaf, upload the whole folder (keep the `tismir/` folder next to
`main.tex`) and select the pdfLaTeX compiler.

No fonts need to be installed. The class loads them directly from `tismir/fonts/`.

## Usage

```latex
\documentclass[linenumbers]{tismir}  % omit for camera-ready;
                                     % add anonymous for double-blind review

\title{Paper Title}
\articletype{Research Article}   % e.g. Dataset Article, Overview Article

\author[1]{Frédéric Chopin}      % one \author per author, [affiliation ids]
\orcid{0000-0002-1825-0097}       % optional, for the author just given
\author[1,2]{Johann Sebastian Bach}
\affiliation[1]{Institute, City, Country, \email{name@example.org}}
\affiliation[2]{Other Institute, City, Country}
\correspondingauthor{Frédéric Chopin}{Postal address}{name@example.org}

\shortauthors{Chopin \& Bach}                % optional: running head
\citationauthors{Chopin, F. \& Bach, J.S.}  % optional: "To cite this article"
\keywords{keyword one, keyword two}

\begin{document}
\begin{abstract}
  ...
\end{abstract}
\maketitle

\section{Introduction}
... \cite{key} ... \citep{key} ... \endnote{An endnote.}

\theendnotes                      % "Notes"
\section*{Acknowledgements}
\section*{Funding information}
\section*{Competing interests}
\section*{Authors' contributions}
\printaffiliations                % "Author affiliations", generated from \author/\affiliation
\bibliography{references}
\end{document}
```

The "To cite this article" box, the publication history, the copyright notice
and the logos are added automatically at the bottom of the last page.

## Known Limitations

- **pdfLaTeX only.** FSMe is only available as Type 1 fonts.
- **Some microtype features are unavailable.** Font *expansion* is switched off,
  and letterspacing (`\textls`) does not work. Both require the font metrics to
  be on TeX's search path. Character protrusion works. If you need these
  features, add a `latexmkrc` file next to `main.tex` that puts the fonts on the
  search path, e.g.
  `$ENV{'TFMFONTS'} = './tismir/fonts//:' . ($ENV{'TFMFONTS'} // '');`,
  and load `\usepackage[expansion=true]{microtype}`.

### Class options

Both options are off by default, which gives the camera-ready version. They
can be combined, e.g. `\documentclass[linenumbers,anonymous]{tismir}`.

- `linenumbers`: line numbers in the margin of the main text, for submission.
- `anonymous`: for double-blind review. The author names are replaced by
  "Anonymous Author(s)" on the title page, in the running head, in the
  "To cite this article" text and in the PDF metadata. The ORCID iDs,
  corresponding author and author affiliations are left out.

  Text you write yourself is not anonymized automatically. Wrap identifying
  passages in `\anonymize{…}`. This applies to acknowledgements, funding, author
  contributions, links to your own repositories, and so on. With `anonymous` such
  a passage prints "[Anonymized for review]", and `\anonymize[<replacement>]{…}`
  prints a replacement of your own (`[]` prints nothing). Self-citations still
  need to be handled by hand.

### Conventions

- Citations use natbib in author-year style (`\cite`, `\citep`, `\citet`, …).
  The style `tismir/tismir.bst` (APA with DOIs, in the journal's layout) is
  selected automatically: author names in bold, "In A. Editor (Ed.), *Book*
  (pp. 1–10)", and more than 20 authors shortened as in APA.
  DOIs are printed bare (`10.1111/jpms.12065`) and link to `https://doi.org/…`. The `doi` field may
  be a bare DOI (`10.1111/jpms.12065`) or include a `https://doi.org/` or `doi:` prefix.
  The `url` field is printed when there is no DOI.
- Links (citations, references, URLs, notes) are blue.
  Do not call `\bibliographystyle` unless you want a different style.
- Use endnotes (`\endnote{}`) rather than footnotes. `\theendnotes` prints
  them under "Notes". If the paper has no endnotes, it prints nothing, so
  you can leave it in.
- Use `table`/`table*` and `figure`/`figure*`. Tables get the journal style
  automatically: small font, blue rules, blue `\colhead{}`. booktabs rules work too.
- `table*`/`figure*` may be placed with `[t]` or `[b]` (via `stfloats`).

## How to Contribute

We welcome contributions! Please feel free to:
- Open an issue to report bugs or suggest improvements
- Submit a pull request with your changes

## License

This template is licensed under the [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) license.
