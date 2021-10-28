# Latex Template

Latex Template powered by @theHenkes for physics and management papers, thesis, essays and more.

## How to Use

User Document Class **tumphthesis** wiht the following options provided:

1. **physics/bwl/dissertation**: Different layouts for Management, physics or dissertation work.
2. **british/german**: language layout
3. **font**: The Management layout provides *Times New Roman* as font wiht double spaced layout
4. [**siunitx**](https://www.namsu.de/Extra/pakete/Siunitx.html): converts units to SI-units

## Writing
After the `\begin{document}` statement, there are several options:
1. **\maketitle** Generates the title pages with the fields given above (e.g. author, date etc.)
2. **\makestatement** Includes the *Declaration of Authorship* statement with date and location München.
2. **\tableofcontents**, **\listoffigure**, **\listoftables**, **\listofabbreviations** generates automatically the lists of the conents, tables, figures and abbreviatioans. All abbreviations has to be stated in the *acro.tex* file according to the [acro](https://www.namsu.de/Extra/pakete/Acronym.html) package. 
3. **\mainmatter** starts the main chapter with arabic iteration.
4. **\chapter** generates a new chapter.
5. **\section**, **\subsection** etc. generates new section, subsection etc.
6. `\begin{appendices}` starts the appendix with the bibliography and other stuff you want to put in (see example for additional figures)
4. **\backmatter** generates the backmatter before ending document.
5. **\printbibliography** generates the bibliography automatically according to the cited references given in the *main.bib* file for the *Biber-backend*