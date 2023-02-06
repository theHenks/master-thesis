%% Vorschlag für eine LaTeX2e-Dokumentenklasse für Abschlussarbeiten am Physik-Department der TU München
%% Stand 24.04.2018 (PHvL)
%%
%% customisation by @Flo
% \usepackage{pgfplots}
% \pgfplotsset{compat=1.17}

%% main shit
\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{tumphthesis}[2018/08/24 LaTeX2e TUM PH Thesis layout]
% Basisklasse: KOMA-Buch (scrbook)
% \PassOptionsToPackage{headinclude=true,footinclude=false}{typearea}
\LoadClass[version=last,%
	headinclude=true%
	,footinclude=false%
	% ,footinclude=true%
	,fontsize=12pt%
	,twocolumn=false%
	,twoside=false%
	,open=any%
	,footnotes=multiple%
	,chapterprefix=true%
	,appendixprefix=true%
	,numbers=noenddot%
	,bibliography=totocnumbered%
	,listof=totoc%
	]{scrbook}%[2010/06/17]
\DefineFamily{TUMPH}
\DefineFamilyMember{TUMPH}
\def\tumph@font{9}
\FamilyNumericalKey{TUMPH}{font}{tumph@font}{%
	{cm}{9},{latex}{9},%
	{palatino}{0},{mathpazo}{0},%
	{cmsuper}{1},%
	{minionpro}{2},%
	{helvetica}{3},{helvet}{3},%
	{palatino-tum}{4},{mathpazo-tum}{4},%
	{tum}{5},%
	{lmodern}{6},%
	{bwl}{7}%
	}
\FamilyBoolKey{TUMPH}{draft}{@draftmode}
\FamilyBoolKey{TUMPH}{dissertation}{@dissertation}
\FamilyBoolKey{TUMPH}{bwl}{@bwl}
\FamilyBoolKey{TUMPH}{physics}{@physics}
\FamilyBoolKey{TUMPH}{bibunits}{@loadbibunits}
\FamilyBoolKey{TUMPH}{siunitx}{@loadsiunitx}
\FamilyBoolKey{TUMPH}{nohyperref}{@noloadhyperref}
\FamilyBoolKey{TUMPH}{nocsquotes}{@noloadcsquotes}
\FamilyBoolKey{TUMPH}{addfonts}{@loadadditionalfonts}
\FamilyBoolKey{TUMPH}{theorem}{@loadtheorem}
\newcommand{\file@encoding}{utf8x}
\DefineFamilyKey{TUMPH}{encoding}{\renewcommand{\file@encoding}{#1}}
\FamilyProcessOptions{TUMPH}\relax
\if@draftmode
	\relax
\else
	\KOMAoptions{BCOR=1cm%
		,DIV=10%
		,open=right%
		,fontsize=12pt%
		,twoside=true%
		}
\fi
\if@noloadhyperref
	\FamilySetBool{TUMPH}{nopdfcomment}{@noloadpdfcomment}{true}
\else
% \PassOptionsToPackage{\file@encoding}{inputenc}
% \RequirePackage{inputenc}
\PassOptionsToPackage{T1}{fontenc}
\RequirePackage{fontenc}
\PassOptionsToPackage{british, ngerman}{babel}
\RequirePackage{babel}
% \selectlanguage{ngerman}
\if@noloadcsquotes
	\relax
\else
	\PassOptionsToPackage{german=guillemets}{csquotes}
	\RequirePackage{csquotes} 
	\defineshorthand{"`}{\openautoquote}
	\defineshorthand{"'}{\closeautoquote}
\fi

% xcolor dient zur vereinfachten Definition von Farben.
\RequirePackage{xcolor}
% tabularx for nice tables 
\RequirePackage{tabularx}
% pgfplots 
\RequirePackage{pgfplots}
\pgfplotsset{compat=newest,compat/show suggested version=false}
\usepgfplotslibrary{fillbetween}                                     
\pgfplotsset{width=12cm}

% feynman package
\usepackage{feynman}
% circuitikz
\usepackage{circuitikz}

% color definitions
\usepackage{color}                          
\definecolor{lightblue}{rgb}{0.8,0.85,1}    
\definecolor{lightgreen}{rgb}{0.85,1,0.85}  
\definecolor{lightred}{rgb}{1,0.7,0.7}      
\definecolor{lightgray}{gray}{0.85}

% eps to PDF converter
\usepackage{epstopdf}
% tikz for figure settings
\RequirePackage{tikz}
\usetikzlibrary{calc,positioning,shadows.blur,decorations.pathreplacing}
\RequirePackage{etoolbox}
\tikzset{%
        brace/.style = { decorate, decoration={brace, amplitude=5pt} },
       mbrace/.style = { decorate, decoration={brace, amplitude=5pt, mirror} },
        label/.style = { black, midway, scale=0.5, align=center },
     toplabel/.style = { label, above=.5em, anchor=south },
    leftlabel/.style = { label,rotate=-90,left=.5em,anchor=north },   
  bottomlabel/.style = { label, below=.5em, anchor=north },
        force/.style = { rotate=-90,scale=0.4 },
        round/.style = { rounded corners=2mm },
       legend/.style = { right,scale=0.4 },
        nosep/.style = { inner sep=0pt },
   generation/.style = { anchor=base }
}
\newcommand\particle[7][white]{%
  \begin{tikzpicture}[x=1.5cm, y=1.5cm]
    \path[fill=#1,blur shadow={shadow blur steps=5}] (0.1,0) -- (0.9,0)
        arc (90:0:1mm) -- (1.0,-0.9) arc (0:-90:1mm) -- (0.1,-1.0)
        arc (-90:-180:1mm) -- (0,-0.1) arc(180:90:1mm) -- cycle;
    \ifstrempty{#7}{}{\path[fill=purple!50!white]
        (0.6,0) --(0.7,0) -- (1.0,-0.3) -- (1.0,-0.4);}
    \ifstrempty{#6}{}{\path[fill=green!50!black!50] (0.7,0) -- (0.9,0)
        arc (90:0:1mm) -- (1.0,-0.3);}
    \ifstrempty{#5}{}{\path[fill=orange!50!white] (1.0,-0.7) -- (1.0,-0.9)
        arc (0:-90:1mm) -- (0.7,-1.0);}
    \draw[\ifstrempty{#2}{dashed}{black}] (0.1,0) -- (0.9,0)
        arc (90:0:1mm) -- (1.0,-0.9) arc (0:-90:1mm) -- (0.1,-1.0)
        arc (-90:-180:1mm) -- (0,-0.1) arc(180:90:1mm) -- cycle;
    \ifstrempty{#7}{}{\node at(0.825,-0.175) [rotate=-45,scale=0.2] {#7};}
    \ifstrempty{#6}{}{\node at(0.9,-0.1)  [nosep,scale=0.37] {#6};}
    \ifstrempty{#5}{}{\node at(0.9,-0.9)  [nosep,scale=0.4] {#5};}
    \ifstrempty{#4}{}{\node at(0.1,-0.1)  [nosep,anchor=west,scale=0.45]{#4};}
    \ifstrempty{#3}{}{\node at(0.1,-0.85) [nosep,anchor=west,scale=0.5] {#3};}
    \ifstrempty{#2}{}{\node at(0.1,-0.5)  [nosep,anchor=west,scale=1.8] {#2};}
  \end{tikzpicture}
}

% biblatex wird zum Setzen des Literaturverzeichnisses verwendet
\PassOptionsToPackage{sorting=none,autolang=other,backend=biber,
	%bibstyle=numeric-comp,citestyle=numeric-comp%
	bibstyle=numeric,citestyle=numeric-comp
	}{biblatex}
\RequirePackage{biblatex}
% \renewbibmacro*{doi+eprint+url}{%
%   \iftoggle{bbx:doi}
%     {\iffieldundef{url}{\printfield{doi}}{}}
%     {}%
%   \newunit\newblock
%   \iftoggle{bbx:eprint}
%     {\usebibmacro{eprint}}
%     {}%
%   \newunit\newblock
%   \iftoggle{bbx:url}
%     {\usebibmacro{url+urldate}}
%     {}}
\renewbibmacro*{doi+eprint+url}{%   
	\iftoggle{bbx:url}     
		{\iffieldundef{doi}{\usebibmacro{url+urldate}}{}}     
		{}%   
	\newunit\newblock   
	\iftoggle{bbx:eprint}     
		{\usebibmacro{eprint}}     
		{}%   
	\newunit\newblock   
	\iftoggle{bbx:doi}     
		{\printfield{doi}}     
		{}
} 
% \RequirePackage{bibtex}

\IfFileExists{\jobname.bib}{\addbibresource{\jobname.bib}}{\relax}%
\defbibheading{bibliography}[\bibname]{\chapter{#1}}
% \renewcommand*{\labelnamepunct}{\addcolon\addspace}
\renewcommand*{\newunitpunct}{\addcomma\space} 

% appendix package
\RequirePackage[toc, page, title]{appendix}

% additional packages
\RequirePackage{float}
\usepackage{afterpage}

% ragged2e for justification
\RequirePackage{ragged2e}

% Die AMS-Pakete dienen zum modernen Satz von Gleichungen. Die Integralgrenzen
% werden grundsätzlich unter/über das Integralzeichen gesetzt.
\PassOptionsToPackage{intlimits}{amsmath}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amstext}
\RequirePackage{nicefrac}
\PassOptionsToPackage{showonlyrefs}{mathtools}
\RequirePackage{mathtools}

% Sätze, Definitionen und Beweise können mit amsthm und shadethm einfach und 
% sauber gesetzt werden.
\if@loadtheorem
	\RequirePackage{amsthm}
	\RequirePackage{shadethm}
	\newshadetheorem{hauptsatz}{Hauptsatz}
	\newshadetheorem{satz}{Satz}
	\newshadetheorem{hilfssatz}{Hilfssatz}
	\newshadetheorem{theorem}{Theorem}
	\newshadetheorem{lemma}{Lemma}
	\newshadetheorem{folgerung}{Folgerung}
	\newshadetheorem{proposition}{Proposition}
	\theoremstyle{definition}
	\newshadetheorem{definition}{Definition}
	\newshadetheorem{beispiel}{Beispiel}
	\newshadetheorem{bemerkung}{Bemerkung}
	\newshadetheorem{axiom}{Axiom}
	\AtBeginDocument{\setlength{\shadedtextwidth}{\linewidth}}
\fi

\RequirePackage{booktabs}
\RequirePackage{caption}
\RequirePackage[list=true, font=small, labelfont=bf, 
labelformat=brace, position=bottom]{subcaption}
\RequirePackage{multirow}
\RequirePackage{xspace}

% Mit dem Paket siunitx lassen sich einheitenbehaftete Größen auf einfache Weise 
% korrekt setzen.
\if@loadsiunitx
	\PassOptionsToPackage{locale=US,per-mode=symbol-or-fraction,load-configurations={binary,abbreviations}}{siunitx}
	\RequirePackage{siunitx}[2010/07/09]
	% \RequirePackage{siunitx}
	% \sisetup{math-micro=\text{µ},text-micro=µ}
	\DeclareSIPrefix\micro{\text{\textmu}}{-3}
	\DeclareSIUnit\eVperc{\eV\per\square\c}
	\DeclareSIUnit\c{\text{\ensuremath{c}}}
	\DeclareSIUnit\kev{\kilo\eV}
	\DeclareSIUnit\mev{\mega\eV}
	\DeclareSIUnit\gev{\giga\eV}
	\DeclareSIUnit\year{yr}
	\DeclareSIUnit\atoms{atoms}
	\DeclareSIUnit\muons{muons}
	\DeclareSIUnit\cts{cts}
	\DeclareSIUnit\fwhm{FWHM}
	\DeclareSIUnit\adc{ADC}
	\DeclareSIUnit\ppm{ppm}
	\DeclareSIUnit\samples{S}
	\DeclareSIUnit\eminus{\text{\ensuremath{e^-}}}
\fi

% Ein paar Schriften für Sonderzeichen.
\if@loadadditionalfonts
	\RequirePackage{amsfonts}
	\RequirePackage{mathrsfs}
	\RequirePackage{textcomp}
	\RequirePackage{dsfont}
	\newcommand{\IC}{\ensuremath{\mathds{C}}}
	\newcommand{\IK}{\ensuremath{\mathds{K}}}
	\newcommand{\IN}{\ensuremath{\mathds{N}}}
	\newcommand{\IQ}{\ensuremath{\mathds{Q}}}
	\newcommand{\IR}{\ensuremath{\mathds{R}}}
	\newcommand{\IZ}{\ensuremath{\mathds{Z}}}
	\newcommand{\1}{\ensuremath{\mathds{1}}}
\else
	\newcommand{\IC}{\ensuremath{\mathbb{C}}}
	\newcommand{\IK}{\ensuremath{\mathbb{K}}}
	\newcommand{\IN}{\ensuremath{\mathbb{N}}}
	\newcommand{\IQ}{\ensuremath{\mathbb{Q}}}
	\newcommand{\IR}{\ensuremath{\mathbb{R}}}
	\newcommand{\IZ}{\ensuremath{\mathbb{Z}}}
	\newcommand{\1}{\ensuremath{\mathbb{I}}}
\fi

% Einstellung der Brotschrift
\def\Enable@MicroType{%
	\if@draftmode
		\relax
	\else
		\PassOptionsToPackage{babel}{microtype}
		\RequirePackage{microtype}
		\PassOptionsToPackage{microtype}{final}
		\DisableLigatures{encoding=T1,family=tt*}
	\fi
}
\ifcase\tumph@font % Palatino, Pazo (Mathe), Helvetica (Sans Serif), Courier (TT) mit Mikrotypographie
	\RequirePackage{mathpazo}
	\RequirePackage{courier}
	\RequirePackage[scaled=.95]{helvet}
	\Enable@MicroType
\or % LaTeX-Standardschriften mit Mikrotypographie
	\Enable@MicroType
\or % MinionPro, MnSymbol (Mathe) mit Mikrotypographie
	\RequirePackage{MinionPro}
	\RequirePackage{MnSymbol}
	\Enable@MicroType
\or % Helvetica, Euler-VM (Mathe), Courier (TT) mit Mikrotypographie
	\RequirePackage{eulervm}
	\RequirePackage{courier}
	\RequirePackage[scaled=.95]{helvet}
	\renewcommand{\familydefault}{\sfdefault}
	\Enable@MicroType
\or % Palatino, Pazo (Mathe), TUM-Neue-Helvetica (Sans Serif), Courier (TT) mit Mikrotypographie
	\RequirePackage{mathpazo}
	\RequirePackage{courier}
	\renewcommand{\sfdefault}{lhv}
	\Enable@MicroType
\or % TUM-Neue-Helvetica, Euler-VM (Mathe), Courier (TT) mit Mikrotypographie
	\RequirePackage{eulervm}
	\RequirePackage{courier}
	\renewcommand{\sfdefault}{lhv}
	\renewcommand{\familydefault}{\sfdefault}
	%\Enable@MicroType
\or % Latin-Modern mit Mikrotypographie
	\RequirePackage{lmodern}
	\Enable@MicroType
\or % Times-New-Roman with one-half spacing
	\RequirePackage{fontspec}
	\setmainfont{Times New Roman}
	\RequirePackage[onehalfspacing]{setspace}
\else % LaTeX-Standardschriften
	\relax
\fi
\if@draftmode
	\relax
\else
	\RequirePackage{tocbasic}%[2010/06/09]
	\RequirePackage{scrhack}
	%\AtEndOfClass{\RequirePackage{tocstyle}%
		%\usetocstyle{allwithdot}}
\fi

% Hyperref zum setzen von Links. URLs können bei jedem Zeichen umbrochen werden.
\PassOptionsToPackage{hyphens}{url}
\PassOptionsToPackage{hyperref}{breaklinks}
\if@noloadhyperref
	\RequirePackage{url}
\else
	\usepackage{fnpct}
	\PassOptionsToPackage{hyperfootnotes=false}{hyperref}
	\RequirePackage{hyperref}
\fi
\g@addto@macro\UrlBreaks{
  \do\a\do\b\do\c\do\d\do\e\do\f\do\g\do\h\do\i\do\j 
  \do\k\do\l\do\m\do\n\do\o\do\p\do\q\do\r\do\s\do\t 
  \do\u\do\v\do\w\do\x\do\y\do\z\do\&\do\1\do\2\do\3 
  \do\4\do\5\do\6\do\7\do\8\do\9\do\0}
\g@addto@macro\UrlSpecials{\do\/{\mbox{\UrlFont/}\hskip 0pt plus 1pt}}

% Abkürzungen
\newcommand{\zB}{z.\,B.\xspace}
\newcommand{\eg}{e.\,g.\xspace}

% Einige Sonderzeichen
\renewcommand{\d}{\mathrm{d}}											% d für Differentiale
\newcommand{\e}{\mathrm{e}}												% die Eulersche Zahl e
\newcommand{\iu}{\mathrm{i}}											% die imaginäre Einheit
\newcommand{\laplace}{\ensuremath{\Delta}}								% der Laplace-Operator
\newcommand{\dalembert}{\ensuremath{\Box}} 						 		% der D'Alembert-Operator
\newcommand{\speedoflight}{\ensuremath{c}}								% Symbol für die Lichtgeschwindigkeit
\newcommand{\GNewton}{G_{\text{N}}}										% Symbol für Newtons Gravitationskonstante
\newcommand{\kb}{k_{\text{B}}}											% Symbol für die Boltzmannkonstante
\newcommand{\lagrangian}{\mathcal{L}}                                   % Symbol für Lagrangian
\newcommand{\adjunct}{\mathcal{y}}                                      % Symbol für adjungierte Matrix
\newcommand{\angstrom}{\text{\normalfont\AA}}							% Symbol für die SI-Einheit Angstrom

% on my own
\newcommand{\doublebeta}{\ensuremath{2 \nu \beta \beta}}				% Symbol für den zwei Neutrino Doppelbetazerfall
\newcommand{\neutrinolessdoublebeta}{\ensuremath{0 \nu \beta \beta}}	% Symbol für den neutrinolosen Doppelbetazerfall
\newcommand{\nue}{\ensuremath{\nu_e}}									% electron neutrino
\newcommand{\antinue}{\ensuremath{\antipart{\nu}_e}}					% electron anti-neutrino
\newcommand{\numu}{\ensuremath{\nu_\mu}}								% muon neutrino
\newcommand{\antinumu}{\ensuremath{\antipart{\nu}_\mu}}					% muon anti-neutrino
\newcommand{\nutau}{\ensuremath{\nu_\tau}}								% tau neutrino
\newcommand{\antinutau}{\ensuremath{\antipart{\nu}_\tau}}				% tau anti-neutrino
\newcommand{\geisotop}{\ensuremath{^{76}\mathrm{Ge}}}					% 76-Ge
\newcommand{\thisotop}{\ensuremath{^{228}\mathrm{Th}}}					% Th-228
\newcommand{\qbb}{\ensuremath{Q_{\beta \beta}}}							% Q beta beta
\newcommand{\effmbb}{\ensuremath{\left< m_{\beta \beta} \right>}}		% effective majorana mass
\newcommand{\order}[1]{\ensuremath{{\mathcal{O}({#1})}}}				% landau symbol
\newcommand{\chem}[2]{\ensuremath{{^{#1}\mathrm{#2}}}}					% chemical symbols
\newcommand{\enc}{\ensuremath{{\mathrm{ENC}}}}					  		% ENC noise
\newcommand{\fwhm}{\ensuremath{{\mathrm{FWHM}}}}					  		% FWHM 




% Ein paar Operatoren
\DeclareMathOperator{\diag}{diag}										% Diagonalmatrix
\renewcommand{\Re}{\operatorname{Re}}                           		% Realteil
\renewcommand{\Im}{\operatorname{Im}}                    				% Imaginärteil
\newcommand{\pri}[1]{{{#1}^{\prime}}}
\newcommand{\ppri}[1]{{{#1}^{\prime\prime}}}
\newcommand{\pdot}[1]{{\dot{#1}^{\prime}}}

% Totale und partielle Ableitungen
\newcommand{\tdiff}[3][\empty]{\ifx\empty#1
		\frac{\d\,#2}{\d #3}
	\else
		\frac{\d^{#1}\,#2}{\d #3^{#1}}
	\fi}		% (#1-te) totale Ableitung von #2 nach #3
\newcommand{\pdiff}[3][\empty]{\ifx\empty#1
		\frac{\partial\,#2}{\partial #3}
	\else
		\frac{\partial^{#1}\,#2}{\partial #3^{#1}}
	\fi}		% (#1-te) partielle Ableitung von #2 nach #3
\newcommand{\vdiff}[3][\empty]{\ifx\empty#1
		\frac{\delta\,#2}{\delta #3}
	\else
		\frac{\delta^{#1}\,#2}{\delta #3^{#1}}
	\fi}		% (#1-te) Variationsableitung von #2 nach #3

% Weitere Mathe-Makros
\DeclarePairedDelimiter{\abs}{\lvert}{\rvert}								% Betrag von #1
\DeclarePairedDelimiter{\norm}{\lVert}{\rVert}								% Norm von #1
\DeclarePairedDelimiter{\gaussbracket}{\lfloor}{\rfloor}					% Gaussklammer von #1
\DeclarePairedDelimiter{\normalorder}{\mathbf{:}}{\mathbf{:}}				% Normalordnung von #1
\newcommand{\evalat}[2]{\ensuremath{\left. {#1} \right|_{#2}}}				% #1 ausgewertet an der Stelle #2
\newcommand{\cc}[1]{\ensuremath{\overline{#1}}}								% das komplex Konjugierte von #1
\newcommand{\antipart}[1]{\ensuremath{\overline{#1}}}								% das komplex Konjugierte von #1
\newcommand{\melement}[3]{\left<#1\left|\vphantom{#1}#2\vphantom{#3}\right|#3\right>}	% das Matrixelement <#1|#2|#3>
\newcommand{\braket}[2]{\left<\left.#1\vphantom{#2}\right|#2\right>}		% das Skalarprodukt <#1|#2>
\newcommand{\bra}[1]{\left<#1\right|}										% der Bra-Vektor <#1|1
\newcommand{\ket}[1]{\left|#1\right>}										% der Ket-Vektor |#1>
\newcommand{\vev}[1]{\ensuremath{\melement{0}{#1}{0}}}						% der Vakuumerwartungswert <0|#1|0>
\newcommand{\expvalue}[2]{\ensuremath{\melement{#2}{#1}{#2}}}				% der Erwartungswert <#2|#1|#2>
\newcommand{\poissonbracket}[2]{\ensuremath{\left\{#1;#2\right\}_{\text{P.B.}}}}	% die Poissonklammer {#1;#2}
\newcommand{\antipoissonbracket}[2]{\ensuremath{\left\{#1;#2\right\}_{\text{P.B.},+}}}	% die Anti-Poissonklammer {#1;#2}_+
\newcommand{\commutator}[2]{\ensuremath{\left[#1;#2\right]}}				% der Kommutator von #1 und #2
\newcommand{\anticommutator}[2]{\ensuremath{\left\{#1;#2\right\}}}			% der Anti-Kommutator von #1 und #2
\newcommand{\susycommutator}[2]{\ensuremath{\left[#1;#2\right\}}}			% der SuSy-Kommutator von #1 und #2
\newcommand\varvec{} \let\varvec=\vec										% das Vektorsymbol mit Pfeil ist über \varvec weiter verfügbar
\renewcommand{\vec}[1]{\ensuremath{\boldsymbol{#1}}}						% Vektoren werden durch Fettdruck gekennzeichnet
\newcommand{\oplusint}{\oplus\mkern-19mu\int}								% ein Integral mit überlagertem \oplus
\newcommand{\fmslash}[2][0mu]{%
	\mathchoice
		{\fmsl@sh\displaystyle{#1}{#2}}%
		{\fmsl@sh\textstyle{#1}{#2}}%
		{\fmsl@sh\scriptstyle{#1}{#2}}%
		{\fmsl@sh\scriptscriptstyle{#1}{#2}}}
\newcommand{\fmsl@sh}[3]{%
	\m@th\ooalign{$\hfil#1\mkern#2/\hfil$\crcr$#1#3$}}						% der Feynman-Slash

% on my own

\RequirePackage{extarrows}

\if@noloadhyperref
	\relax
\else
	\AtBeginDocument{\hypersetup{urlcolor=blue,pdfauthor={\@author},%
		pdftitle={\@title},%
		pdfsubject={\@subject},%
		pdfkeywords={Technische Universit\"at M\"unchen;\@subject}}}
\fi
\renewcaptionname{ngerman}{\proofname}{Beweis}

% Kolumnentitel im Kopf mit Linie werden mit scrpage2 eingerichtet.
\if@draftmode
	\relax
\else
	\RequirePackage[ilines,headsepline]{scrlayer-scrpage}
	\pagestyle{scrheadings}
	\newcommand\OrigBackmatter{} \let\OrigBackmatter=\backmatter
	\renewcommand{\backmatter}{\OrigBackmatter \pagestyle{scrplain}}
\fi
\if@dissertation
	\RequirePackage[absolute]{textpos}
	\RequirePackage{xparse}
	\NewDocumentCommand \DepartmentOrIRC {m}{\def\@departmentorirc{#1}}
	\DepartmentOrIRC{Department of Physics}
	\NewDocumentCommand \DrDegree {m}{\def\@drdegree{#1}}
	\DrDegree{der Naturwissenschaften}
	\def\@dissertationfinal{\BooleanFalse}
	\def\@erstprueferinset{\BooleanFalse}
	\def\@erweitertekommission{\BooleanFalse}
	\def\@erstprueferin{noch nicht festgelegt}
	\NewDocumentCommand \ErstPrueferin {m}{\def\@erstprueferin{#1}
		\def\@erstprueferinset{\BooleanTrue}}
	\def\@vorsitz{noch nicht festgelegt}
	\NewDocumentCommand \Vorsitz {m}{\def\@vorsitz{#1}
		\def\@dissertationfinal{\BooleanTrue}}
	\NewDocumentCommand \ZweitPrueferin {m}{\def\@zweitprueferin{#1}}
	\ZweitPrueferin{noch nicht festgelegt}
	\NewDocumentCommand \DrittPrueferin {m}{\def\@drittprueferin{#1}
		\def\@erweitertekommission{\BooleanTrue}}
\fi
\renewcommand*{\subject@font}{\usekomafont{subtitle}}%
\newcommand*{\othertitle@font}{\usekomafont{subtitle}\mdseries}%
\newcommand{\cooperators}{} \let\cooperators=\publishers%
\renewcommand*{\maketitle}{%
	\if@dissertation
	\begin{titlepage}
		\begin{textblock*}{2.87cm}(\dimexpr(\paperwidth-3.87cm),1cm)%
			\raggedleft\Ifpdfoutput{\includegraphics[width=1.87cm]{tumlogo}}{}
		\end{textblock*}%
		{\usekomafont{subtitle}\noindent\@departmentorirc\par}%
		\vfill%
		{\titlefont\huge\noindent\@title\par}%
		\vskip 1em
		{\ifx\@subtitle\@empty\else\usekomafont{subtitle}\noindent\@subtitle\par\fi}%
		\vskip 2em
		{\othertitle@font% \lineskip 0.75em
			\noindent%\begin{tabular}[t]{c}
				\@author
			%\end{tabular}\par
		}%
		\vfill%
		{\IfBooleanTF{\@dissertationfinal}{%
			\noindent Vollständiger Abdruck der von der promotionsführenden Einrichtung 
			\@departmentorirc\ der Technischen Universität München zur Erlangung 
			des akademischen Grades eines Doktors \@drdegree\ genehmigten 
			Dissertation.\par
			\vskip 4em
			\noindent Vorsitzende(r): \@vorsitz\par
			\vskip 1em
			\noindent Prüfende der Dissertation
			\begin{enumerate}
				\item \@erstprueferin
				\item \@zweitprueferin
				{\IfBooleanT{\@erweitertekommission}{\item \@drittprueferin}}%
			\end{enumerate}
			\vskip 2em
			Die Dissertation wurde am \@date\ bei der Technischen Universität 
			München eingereicht und durch die promotionsführenden Einrichtung 
			\@departmentorirc\ angenommen.}{%
			\noindent Dissertation zur Erlangung des akademischen Grades eines Doktors 
			\@drdegree\ zur Vorlage bei der promotionsführenden Einrichtung 
			\@departmentorirc\ der Technischen Universität München.%
			{\IfBooleanT{\@erstprueferinset}{\par\vskip 1em
			\noindent Die Dissertation wurde von \@erstprueferin\ 
			angeregt und in wesentlichen Teilen betreut.}}}}%
	\end{titlepage}
	\else
	\if@bwl
	\begin{titlepage}
		\noindent\begin{minipage}[b]{.5\linewidth}%
			\normalfont\sffamily Technische Universit\"{a}t M\"{u}nchen \\
			TUM School of Management
		\end{minipage}
		\hfill
		\begin{minipage}[b]{.4\linewidth}
			\raggedleft\includegraphics[width=1.0cm]{figures/logo_wirtschaft.jpg}\hspace{.5cm}\includegraphics[width=1.87cm]{tumlogo}
		\end{minipage}%
		\null\vfill%
		\begin{center}
			\ifx\@subject\@empty \else
				{\subject@font \@subject \par}%
				\vskip 3em
			\fi
			{\titlefont\huge \@title\par}%
			\vskip 1em
			{\ifx\@subtitle\@empty\else\usekomafont{subtitle}\@subtitle\par\fi}%
			\vskip 2em
			{\othertitle@font \lineskip 0.75em
				\begin{tabular}[t]{c}
					\@author
				\end{tabular}\par
			}%
			\vskip 1.5em
			{\othertitle@font \@date \par}%
			\vskip \z@ \@plus3fill
			{\othertitle@font \@publishers \par}%
			\vskip 3em
		\end{center}\par
		\@thanks
		\vfill\null
		\if@twoside\next@tpage
		\begin{minipage}[t]{\textwidth}
			\@uppertitleback
		\end{minipage}\par
		\vfill
		\begin{minipage}[b]{\textwidth}
			\@lowertitleback
		\end{minipage}
		\fi
		\ifx\@dedication\@empty \else
			\next@tpage\null\vfill
			{\centering \Large \textbf{Acknowledgements} \par}%
			\vskip 3em
			{\justifying \small \noindent \@dedication \par}%
			\vskip \z@ \@plus3fill
			\if@twoside \next@tpage\cleardoubleemptypage \fi
		\fi
	\end{titlepage}
	\else
	\if@physics
	\begin{titlepage}
		\noindent\begin{minipage}[b]{.5\linewidth}%
			% \normalfont\sffamily Technische Universit\"{a}t M\"{u}nchen\\
			\normalfont\sffamily Technical University of Munich\\
			% Fakult\"{a}t f\"{u}r Physik
			Department of Physics
		\end{minipage}
		\hfill
		\begin{minipage}[b]{.4\linewidth}
			\raggedleft\Ifpdfoutput{\includegraphics[width=1cm]{PH}\hspace{.5cm}\includegraphics[width=1.87cm]{tumlogo}}{}
		\end{minipage}%
		\null\vfill%
		\begin{center}
			\ifx\@subject\@empty \else
				{\subject@font \@subject \par}%
				\vskip 3em
			\fi
			{\titlefont\huge \@title\par}%
			\vskip 1em
			{\ifx\@subtitle\@empty\else\usekomafont{subtitle}\@subtitle\par\fi}%
			\vskip 2em
			{\othertitle@font \lineskip 0.75em
				\begin{tabular}[t]{c}
					\@author
				\end{tabular}\par
			}%
			\vskip 1.5em
			{\othertitle@font \@date \par}%
			\vskip \z@ \@plus3fill
			{\othertitle@font \@publishers \par}%
			\vskip 3em
		\end{center}\par
		\@thanks
		\vfill\null
		\if@twoside\next@tpage
		\begin{minipage}[t]{\textwidth}
			\@uppertitleback
		\end{minipage}\par
		\vfill
		\begin{minipage}[b]{\textwidth}
			\@lowertitleback
		\end{minipage}
		\fi
		% \makestatement
		\if@twoside\next@tpage
		\next@tpage\null\vfill
		\ifx\@dedication\@empty \else
			\next@tpage\null\vfill
			{\centering \Large \textbf{Acknowledgements} \par}%
			\vskip 3em
			{\justifying \small \noindent \@dedication \par}%
			\vskip \z@ \@plus3fill
			\if@twoside \next@tpage\cleardoubleemptypage \fi
		\fi
	\end{titlepage}
	\fi
	\fi
	\fi
}
\setcounter{tocdepth}{2}
\setcounter{secnumdepth}{4}
\setcapindent{0pt}

\renewcommand{\bottomfraction}{0.5}
\renewcommand{\floatpagefraction}{0.7}
\renewcommand{\dblfloatpagefraction}{0.7}

\newcommand{\makestatement}{\next@tpage\null\vfill
	\begin{minipage}[c]{\textwidth}
	    \textbf{Declaration of Authorship} \\
		\begin{flushleft}
		\justifying
		I hereby declare that the thesis submitted is my own unaided work. All direct or indirect sources used are acknowledged as references. I am aware that the thesis in digital form can be examined for the use of unauthorized aid and in order to determine whether the thesis as a whole or parts incorporated in it may be deemed as plagiarism. For the comparison of my work with existing sources I agree that it shall be entered in a database where it shall also remain after examination, to enable comparison with future theses submitted. Further rights of reproduction and usage, however, are not granted here.  \\
		This paper was not previously presented to another examination board and has not been published. 
		\end{flushleft}
	\end{minipage}
        \vskip 3em
        Munich, \@date 
        \begin{minipage}[t]{8cm}
            \centering \dotfill \\
            Signature
		\end{minipage}}
% für abkürzungen
% \RequirePackage[nohyperlinks, printonlyused, withpage, smaller]{acronym}
\RequirePackage[nohyperlinks, printonlyused, withpage, smaller]{acronym}
\newcommand{\listacroname}{List of Abbreviations}
\newcommand{\listofabbreviations}{
	% \clearpage
	\chapter*{\listacroname}
	\addcontentsline{toc}{chapter}{\listacroname}
	\begin{acronym}[bash]
		% \thispagestyle{plain}
		\input{acro}
	\end{acronym}

}

\tolerance 1414
\hbadness 1414
\emergencystretch 1.5em
\hfuzz 0.3pt
\widowpenalty=10000
\vfuzz \hfuzz
\raggedbottom