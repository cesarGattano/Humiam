% humiam.cls - shared LaTeX class for Humiam certification deliverables
% Engine: LuaLaTeX (via latexmk, see .latexmkrc)
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{humiam}[2026/12/03 v0.1 Humiam deliverables class]

% ---------------------------------------------------------------------------
% Base class: KOMA-Script report, A4, single-sided (screen reading)
% ---------------------------------------------------------------------------
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrreprt}}
\ProcessOptions\relax
\LoadClass[
  a4paper,
  fontsize=11pt,
  oneside,
  parskip=half,
  headsepline,
  numbers=noenddot,
]{scrreprt}

% Margins: about half of the KOMA defaults; header and footer inside them
\RequirePackage[
  hmargin     = 16mm,
  top         = 14mm,
  bottom      = 14mm,
  includehead,
  includefoot,
  headheight  = 22pt,
]{geometry}

% ---------------------------------------------------------------------------
% Language and fonts (Fira ships with TeX Live: portable build)
% ---------------------------------------------------------------------------
\RequirePackage[french]{babel}
% Keep list labels and caption names under the class's control
\frenchsetup{
  StandardLists            = true,
  SmallCapsFigTabCaptions  = false,
}
\RequirePackage{csquotes}
\RequirePackage{fontspec}
\setmainfont{FiraSans}[
  Extension      = .otf,
  UprightFont    = *-Regular,
  ItalicFont     = *-Italic,
  BoldFont       = *-SemiBold,
  BoldItalicFont = *-SemiBoldItalic,
]
\setsansfont{FiraSans}[
  Extension      = .otf,
  UprightFont    = *-Regular,
  ItalicFont     = *-Italic,
  BoldFont       = *-SemiBold,
  BoldItalicFont = *-SemiBoldItalic,
]
\setmonofont{FiraMono}[
  Extension   = .otf,
  UprightFont = *-Regular,
  BoldFont    = *-Bold,
  Scale       = MatchLowercase,
]
\RequirePackage{microtype}

% ---------------------------------------------------------------------------
% Palette: electric blue + golden ochre
% Readability rule (layout recommendations of Valentin Hauy / Atalan - AcceDe,
% contrast on white). PDF tagging is NOT used (decision of 2026-12-03), but
% these free layout rules are kept:
%   - HumiamInk  : body text (~14.6:1)
%   - HumiamBlue : headings, numbers, links, any text (~6.1:1, passes 4.5:1)
%   - HumiamOchre: graphics only - rules, bullets, bands, logo (~2.2:1, never
%                  text on white); dark text on an ochre background is fine
%                  (HumiamInk on HumiamOchre ~6.7:1)
%   - HumiamMuted: header, footer, secondary mentions (~6.4:1)
%   - HumiamIce  : backgrounds only
%   - HumiamOchreDark: strings in code blocks (~5.3:1 on HumiamIce)
% ---------------------------------------------------------------------------
\RequirePackage[table]{xcolor}
\definecolor{HumiamBlue}{HTML}{2357D9}
\definecolor{HumiamOchre}{HTML}{E0A458}
\definecolor{HumiamInk}{HTML}{24292F}
\definecolor{HumiamIce}{HTML}{EEF3FF}
\definecolor{HumiamMuted}{HTML}{57606A}
\definecolor{HumiamOchreDark}{HTML}{8C5A16}
\AtBeginDocument{\color{HumiamInk}}

% ---------------------------------------------------------------------------
% Document metadata macros (title page, header)
% ---------------------------------------------------------------------------
\newcommand*{\@evaluation}{}
\newcommand*{\evaluation}[1]{\renewcommand*{\@evaluation}{#1}}
\newcommand*{\@competences}{}
\newcommand*{\competences}[1]{\renewcommand*{\@competences}{#1}}
\newcommand*{\@docversion}{}
\newcommand*{\docversion}[1]{\renewcommand*{\@docversion}{#1}}
\newcommand*{\@shorttitle}{\@title}
\newcommand*{\shorttitle}[1]{\renewcommand*{\@shorttitle}{#1}}
% Logos: PDF versions of logo/*.svg, found through TEXINPUTS (see .latexmkrc)
\newcommand*{\@logo}{humiam_logo_stacked.pdf}
\newcommand*{\logo}[1]{\renewcommand*{\@logo}{#1}}
\newcommand*{\@headerlogo}{humiam_logo_horizontal.pdf}
\newcommand*{\headerlogo}[1]{\renewcommand*{\@headerlogo}{#1}}
\newcommand*{\@certification}{%
  Certification RNCP37638 \enquote{Expert en infrastructures de données massives}\\
  Simplon}
\newcommand*{\certification}[1]{\renewcommand*{\@certification}{#1}}

% ---------------------------------------------------------------------------
% Headings: chapter / section / subsection (3 numbered levels)
% ---------------------------------------------------------------------------
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

\setkomafont{disposition}{\normalfont\bfseries}
\setkomafont{chapter}{\Huge\color{HumiamBlue}}
\setkomafont{section}{\Large\color{HumiamBlue}}
\setkomafont{subsection}{\large\color{HumiamInk}}

\RedeclareSectionCommand[
  beforeskip = 3\baselineskip, % white space above the chapter number
  afterskip  = 2\baselineskip,
]{chapter}
\RedeclareSectionCommand[
  beforeskip = -1.6\baselineskip,
  afterskip  = .6\baselineskip,
]{section}
\RedeclareSectionCommand[
  beforeskip = -1.2\baselineskip,
  afterskip  = .4\baselineskip,
]{subsection}

% Chapter: large blue number, blue title, ochre rule (no "Chapitre" word)
\renewcommand*{\chapterformat}{%
  {\fontsize{48}{48}\selectfont\thechapter}}
\renewcommand*{\chapterlinesformat}[3]{%
  \IfArgIsEmpty{#2}{}{#2\par\nobreak\vspace{.4\baselineskip}}%
  #3\par\nobreak
  \vspace{.3\baselineskip}%
  {\color{HumiamOchre}\hrule height 2pt}}

% Section number: same blue as the title (ochre is too light for text)

% ---------------------------------------------------------------------------
% Table of contents and appendices
% ---------------------------------------------------------------------------
\setkomafont{chapterentry}{\bfseries\color{HumiamBlue}}
% TOC entries are clickable through hyperref (linktoc=all, see the end)

% Appendices: "Annexes" heading in the TOC, page counter restarted in roman
% numerals (i, ii...). The footer total of the main part stops before them.
\newif\ifhumiam@inappendix
\newcommand*{\humiam@appendixtocheading}{%
  \addtocontents{toc}{%
    \protect\addvspace{1.2em}%
    {\protect\usekomafont{disposition}\protect\large
      \protect\color{HumiamBlue}Annexes\protect\par}%
    \protect\addvspace{.4em}}}
\let\humiam@koma@appendix\appendix
\renewcommand*{\appendix}{%
  \label{humiam@mainlast}% last page of the main part
  \clearpage
  \global\humiam@inappendixtrue
  \setcounter{page}{1}%
  \renewcommand*{\thepage}{\roman{page}}%
  \humiam@koma@appendix
  \humiam@appendixtocheading}

% ---------------------------------------------------------------------------
% Header and footer: logo and short title on top, "page / total" at the bottom
% on every page except the title page (chapter pages included)
% ---------------------------------------------------------------------------
\RequirePackage[automark, headsepline]{scrlayer-scrpage}
\clearpairofpagestyles
\newcommand*{\humiam@headerlogo}{%
  \IfFileExists{\@headerlogo}{%
    \includegraphics[height=14pt]{\@headerlogo}%
  }{}}
\ihead{\humiam@headerlogo}
\ohead{%
  \@shorttitle
  \ifx\@evaluation\@empty\else\enskip·\enskip\@evaluation\fi}
\renewcommand*{\chapterpagestyle}{scrheadings}
% Total pages: main part only before the appendices, appendices only after
\newcommand*{\humiam@pagetotal}{%
  \ifhumiam@inappendix
    \pageref*{LastPage}%
  \else
    \@ifundefined{r@humiam@mainlast}%
      {\pageref*{LastPage}}{\pageref*{humiam@mainlast}}%
  \fi}
\cfoot*{\thepage\,/\,\humiam@pagetotal}
\setkomafont{pagehead}{\normalfont\small\color{HumiamMuted}}
\setkomafont{pagefoot}{\normalfont\small\color{HumiamMuted}}
\setkomafont{headsepline}{\color{HumiamBlue}}
\pagestyle{scrheadings}

% ---------------------------------------------------------------------------
% Common elements: lists, tables, figures, captions
% ---------------------------------------------------------------------------
% Lists: enumitem, ochre bullets and blue numbers
\RequirePackage{enumitem}
\setlist[itemize,1]{label={\color{HumiamOchre}\textbullet}}
\setlist[itemize,2]{label={\color{HumiamOchre}\normalfont\textendash}}
\setlist[enumerate,1]{label={\color{HumiamBlue}\bfseries\arabic*.}}

% Tables always span the full text width:
%   - tabularx{\linewidth}: table on one page
%   - xltabular{\linewidth}: table that may break across pages (grids...)
% X columns share the remaining width; Y is a left-aligned (ragged) X column.
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{xltabular}
\newcolumntype{Y}{>{\raggedright\arraybackslash}X}
% Header row of a table: \tableheader before the first row
\newcommand*{\tableheader}{\rowcolor{HumiamIce}}

% Code blocks: listings (no external tool). Ice background, ochre left rule,
% Fira Mono; keywords blue, comments grey, strings dark ochre.
\RequirePackage{listings}
\lstset{
  basicstyle       = \ttfamily\small\color{HumiamInk},
  keywordstyle     = \color{HumiamBlue}\bfseries,
  commentstyle     = \color{HumiamMuted},
  stringstyle      = \color{HumiamOchreDark},
  numberstyle      = \scriptsize\color{HumiamMuted},
  backgroundcolor  = \color{HumiamIce},
  frame            = leftline,
  framerule        = 3pt,
  rulecolor        = \color{HumiamOchre},
  framesep         = 6pt,
  xleftmargin      = 9pt,
  aboveskip        = .8\baselineskip,
  belowskip        = .8\baselineskip,
  breaklines       = true,
  columns          = fullflexible,
  keepspaces       = true,
  showstringspaces = false,
  upquote          = true,
  tabsize          = 4,
  captionpos       = t,
}
% Inline code: \code{...} in Fira Mono. Works anywhere (tables, captions,
% titles), unlike \lstinline. Special characters such as _ & $ ^ ~ { } are
% printed as is; only % and # must be escaped (\% and \#).
\newcommand*{\code}[1]{\texttt{\detokenize{#1}}}
\renewcommand*{\lstlistingname}{Code}
\renewcommand*{\lstlistlistingname}{Liste des codes}

\RequirePackage{graphicx}

% Captions (figures, tables, code): blue bold label, small text. The separator
% is babel-french's " : ".
\setkomafont{captionlabel}{\bfseries\color{HumiamBlue}}
\setkomafont{caption}{\small}

% ---------------------------------------------------------------------------
% Title page
% ---------------------------------------------------------------------------
\newcommand*{\humiam@logo}{%
  \IfFileExists{\@logo}{%
    \includegraphics[height=4cm, alt={Logo Humiam}]{\@logo}%
  }{%
    \fcolorbox{HumiamBlue}{HumiamIce}{%
      \parbox[c][2.2cm][c]{2.2cm}{\centering\small\color{HumiamBlue}Logo\\Humiam}}%
  }}

% The title page keeps the wider KOMA default margins (DIV=10 on A4:
% 31.5 mm on the sides, 29.7 mm at the top, 59.4 mm at the bottom); the
% reduced margins of the document are restored right after it.
\renewcommand*{\maketitle}{%
  \newgeometry{hmargin=31.5mm, top=29.7mm, bottom=59.4mm}%
  \begin{titlepage}
    \raggedright
    \humiam@logo\par
    \vspace*{\stretch{1}}%
    \ifx\@evaluation\@empty\else
      {\Large\bfseries\color{HumiamBlue}\@evaluation\par}%
      \vspace{.6\baselineskip}%
    \fi
    {\fontsize{32}{38}\selectfont\bfseries\color{HumiamInk}\@title\par}%
    \vspace{.8\baselineskip}%
    {\color{HumiamOchre}\rule{.35\linewidth}{3pt}\par}%
    \vspace{.8\baselineskip}%
    \ifx\@competences\@empty\else
      {\large\color{HumiamInk}\@competences\par}%
    \fi
    \vspace*{\stretch{2}}%
    {\large\bfseries\color{HumiamInk}\@author\par}%
    \vspace{.3\baselineskip}%
    {\color{HumiamMuted}%
      \ifx\@docversion\@empty\else Version~\@docversion\enskip·\enskip\fi
      \@date\par}%
    \vspace{1.5\baselineskip}%
    {\small\color{HumiamMuted}\@certification\par}%
  \end{titlepage}%
  \restoregeometry}

% ---------------------------------------------------------------------------
% Links and PDF metadata (last packages)
% ---------------------------------------------------------------------------
\RequirePackage{hyperref}
\hypersetup{
  colorlinks        = true,
  linkcolor         = HumiamInk,
  urlcolor          = HumiamBlue,
  citecolor         = HumiamBlue,
  linktoc           = all,
  pdflang           = fr-FR,
  pdfdisplaydoctitle = true,
}
\AtBeginDocument{%
  \hypersetup{
    pdftitle  = {\@title},
    pdfauthor = {\@author},
  }}
\RequirePackage{lastpage}

\endinput
