# Master's thesis
This is the **README** for Florian's master thesis

## Acronym package
The acronym package can be used to define [acronyms](https://www.namsu.de/Extra/pakete/Acro.html) in the `acro.tex` file
- `\ac{Kuerzel}` wird der Befehl `\ac{Kuerzel}` das erste Mal verwendet, erhält man die Langform des Ausdrucks und zusätzlich die geklammerte Kurzform. Wird der Befehl danach wieder mit dem gleichen Kürzel, erhält man die Kurzform dann aber ohne Klammern.
- `\acl{Kuerzel}` schreibt die Langform des Ausdrucks.
- `\acs{Kuerzel}` schreibt die Kurzform.
- `\aclp{Kuerzel}` schreibt die Langform des Plurals des Ausdrucks.
- `\acsp{Kuerzel}` schreibt die Kurzform des Plurals.
- `\acf{Kuerzel}` verhält sich wie `\ac{Kuerzel}` Befehl, wenn er das erste Mal aufgerufen wurde. Unabhängig davon, wie oft das Kürzel bereits aufgerufen wurde, wird bei der Verwendung von `\acf{Kuerzel}` die ausgeschriebene Langform des Ausdrucks und die geklammerte Abkürzung gesetzt.