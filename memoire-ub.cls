%% memoire-ub.cls — Mise en forme des mémoires de l'Université de Béjaïa
%%
%% Ce fichier contient TOUTE la mise en forme. Pour rédiger un mémoire,
%% il n'est pas nécessaire de l'ouvrir : voir memoire.tex et informations.tex.
%%
%% Options (à placer dans \documentclass[...]{memoire-ub}) :
%%   rectoverso    impression recto verso, chapitres sur les pages de droite
%%   ecran         marges symétriques, pour une lecture à l'écran (sans reliure)
%%   compact       le texte suit le titre du chapitre (pas de page d'ouverture)
%%   index         active l'index (\index{mot} dans le texte)
%%   sansconseils  masque tous les encadrés « Conseil » du modèle

\NeedsTeXFormat{LaTeX2e}[2020-10-01]
\ProvidesClass{memoire-ub}[2026/12/28 v2.0 Memoire de fin d'etudes, Universite de Bejaia]

%% ------------------------------------------------------------------ Options
\newif\ifUB@rectoverso
\newif\ifUB@ecran
\newif\ifUB@compact
\newif\ifUB@index
\newif\ifUB@conseils \UB@conseilstrue

\DeclareOption{rectoverso}{\UB@rectoversotrue}
\DeclareOption{ecran}{\UB@ecrantrue}
\DeclareOption{compact}{\UB@compacttrue}
\DeclareOption{index}{\UB@indextrue}
\DeclareOption{sansconseils}{\UB@conseilsfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax

\ifUB@rectoverso
  \PassOptionsToClass{twoside,openright}{book}
\else
  \PassOptionsToClass{oneside,openany}{book}
\fi
\LoadClass[a4paper]{book}

%% ---------------------------------------------------------- Langue et polices
\RequirePackage{iftex}
\ifpdftex\else
  \ClassWarningNoLine{memoire-ub}{Modele prevu pour pdfLaTeX : avec un autre moteur,
    les polices seront remplacees}
\fi
\RequirePackage[T1]{fontenc}
\RequirePackage[english,main=french]{babel}
\frenchsetup{og=«,fg=»,SmallCapsFigTabCaptions=false}
\addto\captionsfrench{\renewcommand\tablename{Tableau}}
\RequirePackage[autostyle]{csquotes}
\RequirePackage{amsmath,amsthm}
\RequirePackage[proportional]{erewhon}        % texte
\RequirePackage[utopia,vvarbb]{newtxmath}     % mathématiques assorties
\RequirePackage[scaled=.96]{sourcesanspro}    % en-têtes, légendes, tableaux
\RequirePackage[scaled=.88]{sourcecodepro}    % code source
\RequirePackage{microtype}
\RequirePackage{setspace}
\setstretch{1.2}

%% ------------------------------------------------------------ Mise en page
\RequirePackage{geometry}
\geometry{vmargin=2.7cm,headheight=18pt,headsep=.8cm,footskip=1.1cm}
\ifUB@ecran
  \geometry{hmargin=2.5cm}
\else
  \geometry{inner=3cm,outer=2cm}              % 3 cm côté reliure
\fi

\RequirePackage[table]{xcolor}
\definecolor{UBbleu}{RGB}{22,57,104}          % bleu du logo de l'université
\colorlet{UBgris}{UBbleu!55!black!60}
\colorlet{UBfond}{UBbleu!6}

%% ----------------------------------------------- Figures, tableaux, encadrés
\RequirePackage{graphicx}
\graphicspath{{Images/}}
\RequirePackage{float,rotating}
\RequirePackage{booktabs,tabularx,multirow}
\RequirePackage{enumitem}
\RequirePackage{caption,subcaption}
\captionsetup{font={small,sf},labelfont={bf,color=UBbleu},labelsep=quad,
              justification=centering}
\captionsetup[table]{position=top,skip=6pt}
\captionsetup[lstlisting]{skip=9pt}
\renewcommand\arraystretch{1.2}

\RequirePackage{tikz}
\usetikzlibrary{arrows.meta,positioning,calc}
\tikzset{
  UB/bloc/.style={draw=UBbleu,fill=UBfond,rounded corners=2pt,font=\sffamily\small,
                  align=center,minimum height=1cm,inner xsep=9pt},
  UB/fort/.style={UB/bloc,fill=UBbleu,text=white},
  UB/lien/.style={draw=UBbleu,semithick,-{Stealth[length=2.4mm]}},
  UB/note/.style={font=\sffamily\footnotesize,text=UBgris,align=center},
}

\RequirePackage{tcolorbox}
\tcbuselibrary{skins,breakable}

% Encadré « Conseil » : aide à la rédaction, masqué par l'option sansconseils.
\ifUB@conseils
  \newtcolorbox{conseil}{enhanced,breakable,sharp corners,boxrule=0pt,frame hidden,
    colback=UBfond,borderline west={2.5pt}{0pt}{UBbleu},
    left=10pt,right=10pt,top=6pt,bottom=6pt,before skip=10pt,after skip=12pt,
    fontupper=\small\sffamily,before upper={\textbf{\color{UBbleu}Conseil.}\enspace}}
\else
  \NewDocumentEnvironment{conseil}{+b}{}{}
\fi

%% -------------------------------------------------------------- Code source
\RequirePackage{listings}
\lstset{
  basicstyle=\ttfamily\footnotesize,
  keywordstyle=\bfseries\color{UBbleu},
  commentstyle=\color{UBgris}\itshape,
  stringstyle=\color{green!35!black},
  numbers=left,numberstyle=\scriptsize\sffamily\color{UBgris},numbersep=9pt,
  frame=single,framerule=0pt,backgroundcolor=\color{UBfond},
  framesep=6pt,xleftmargin=22pt,framexleftmargin=16pt,xrightmargin=6pt,
  aboveskip=1.2em,belowskip=1em,abovecaptionskip=.6em,
  showstringspaces=false,breaklines=true,columns=fullflexible,keepspaces=true,
  tabsize=4,upquote=true,captionpos=t,
  % Lettres accentuées dans le code (le paquet listings ne gère pas l'UTF-8)
  literate=
    {à}{{\`a}}1 {â}{{\^a}}1 {ä}{{\"a}}1 {ç}{{\c c}}1 {é}{{\'e}}1 {è}{{\`e}}1
    {ê}{{\^e}}1 {ë}{{\"e}}1 {î}{{\^i}}1 {ï}{{\"i}}1 {ô}{{\^o}}1 {ö}{{\"o}}1
    {ù}{{\`u}}1 {û}{{\^u}}1 {ü}{{\"u}}1 {œ}{{\oe}}1 {À}{{\`A}}1 {Â}{{\^A}}1
    {Ç}{{\c C}}1 {É}{{\'E}}1 {È}{{\`E}}1 {Ê}{{\^E}}1 {Î}{{\^I}}1 {Ô}{{\^O}}1
    {’}{{'}}1 {–}{{--}}1 {«}{{\guillemotleft}}1 {»}{{\guillemotright}}1 {€}{{\texteuro}}1
}
\AtBeginDocument{%
  \renewcommand\lstlistingname{Code}%
  \providecommand\lstlistingautorefname{code}%
}

%% ------------------------------------------------- Informations du mémoire
% Chaque champ crée une commande de saisie (\titre{...}) ; \info{titre} la relit.
\newcommand\UB@champ[1]{%
  \expandafter\newcommand\csname #1\endcsname[1]{%
    \expandafter\gdef\csname UB@info@#1\endcsname{##1}}}
\@for\UB@nom:=titre,universite,faculte,departement,diplome,specialite,logo,%
  promotion,motscles,keywords\do{\expandafter\UB@champ\expandafter{\UB@nom}}

\newcommand\info[1]{%
  \ifcsname UB@info@#1\endcsname
    \csname UB@info@#1\endcsname
  \else
    \ClassError{memoire-ub}{Il manque \@backslashchar#1{...} dans informations.tex}%
      {Ajoutez cette ligne dans informations.tex, puis recompilez.}%
  \fi}

\let\UB@auteurs\@empty
\let\UB@auteurspdf\@empty
\newcommand\auteur[2]{% prénom, nom
  \ifx\UB@auteurs\@empty\else
    \g@addto@macro\UB@auteurs{\hspace{2.2em plus 1em}}%
    \g@addto@macro\UB@auteurspdf{, }%
  \fi
  \g@addto@macro\UB@auteurs{\mbox{#1 \textsc{#2}}\allowbreak}%
  \g@addto@macro\UB@auteurspdf{#1 #2}}
\newcommand\listeauteurs{\UB@auteurs}

\newcommand\UB@jury{}
\newcommand\membrejury[4]{% rôle, nom, grade, établissement
  \g@addto@macro\UB@jury{\textit{#1} & #2 & #3 & #4 \\}}
\newcommand\listejury{%
  \begin{tabular*}{\linewidth}{@{}l@{\extracolsep{\fill}}lll@{}}\UB@jury\end{tabular*}}

%% -------------------------------------------------------- Titres de chapitre
\RequirePackage{titlesec}
\titleformat{\section}{\Large\bfseries\color{UBbleu}}{\thesection}{.7em}{}
\titleformat{\subsection}{\large\bfseries}{\thesubsection}{.7em}{}
\titleformat{\subsubsection}{\normalsize\bfseries\itshape}{\thesubsubsection}{.7em}{}
\titlespacing*{\section}{0pt}{1.8em plus .4em minus .2em}{.7em}
\titlespacing*{\subsection}{0pt}{1.3em plus .3em minus .2em}{.5em}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

\RequirePackage{etoc}
\newcommand\UB@titrechapitre{\fontsize{25}{31}\selectfont\raggedleft\color{UBbleu}}
\newcommand\UB@filet{\textcolor{UBbleu}{\rule{\linewidth}{.6pt}}}

% Sommaire propre au chapitre, affiché sur la page d'ouverture.
% L'ancre du chapitre est restaurée ensuite, sinon un \label placé après
% \chapter désignerait ce sommaire et \autoref n'afficherait plus « chapitre ».
\newcommand\UB@sommaire{%
  \global\let\UB@ancre\@currentHref
  \begingroup
    \hypersetup{linkcolor=.}%
    \etocsettocstyle{}{}%
    \etocsetnexttocdepth{section}%
    \etocsetstyle{section}{}{}{%
      \noindent\makebox[2.8em][l]{\color{UBbleu}\bfseries\etocnumber}%
      \etocname\nobreak\hfill\etocpage\par\vspace{.55em}}{}%
    \sffamily\localtableofcontents
  \endgroup
  \global\let\@currentHref\UB@ancre}

\renewcommand\@makechapterhead[1]{%
  \begingroup
    \parindent\z@
    \ifUB@compact\vspace*{10\p@}\else\vspace*{80\p@}\fi
    \raggedleft
    \if@mainmatter
      {\fontsize{105}{105}\selectfont\bfseries\color{UBbleu!38}\thechapter\par}%
      \nobreak\vskip 14\p@
    \fi
    {\UB@titrechapitre\interlinepenalty\@M #1\par}%
    \nobreak\vskip 12\p@
    \UB@filet\par
  \endgroup
  \ifUB@compact
    \nobreak\vskip 26\p@
  \else
    \vskip 30\p@
    \UB@sommaire
    \thispagestyle{empty}\clearpage
  \fi}

\renewcommand\@makeschapterhead[1]{%
  \begingroup
    \parindent\z@
    \vspace*{10\p@}%
    {\UB@titrechapitre\interlinepenalty\@M #1\par}%
    \nobreak\vskip 8\p@
    \UB@filet\par
  \endgroup
  \nobreak\vskip 26\p@}

% Les annexes, souvent courtes, n'ont pas de page d'ouverture
\g@addto@macro\appendix{\UB@compacttrue}

% Chapitre sans numéro, présent dans la table des matières et l'en-tête
\newcommand\chapitrelibre[1]{%
  \chapter*{#1}\addcontentsline{toc}{chapter}{#1}\markboth{#1}{#1}}

%% ------------------------------------------------------ En-têtes et pieds
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\newcommand\UB@entete{\sffamily\footnotesize\color{UBgris}}
\ifUB@rectoverso
  \fancyhead[LE]{\UB@entete\leftmark}
  \fancyhead[RO]{\UB@entete\rightmark}
  \fancyfoot[LE,RO]{\sffamily\small\thepage}
\else
  \fancyhead[R]{\UB@entete\leftmark}
  \fancyfoot[C]{\sffamily\small\thepage}
\fi
\renewcommand\headrule{{\color{UBbleu!35}\hrule\@height.4pt\@width\headwidth}}
\fancypagestyle{plain}{\fancyhead{}\renewcommand\headrule{}}
\renewcommand\chaptermark[1]{%
  \markboth{\if@mainmatter\@chapapp~\thechapter\enspace\textbullet\enspace\fi #1}%
           {\if@mainmatter\@chapapp~\thechapter\enspace\textbullet\enspace\fi #1}}
\renewcommand\sectionmark[1]{\markright{\thesection\enspace #1}}

% Pas d'en-tête sur les pages blanches du recto verso
\renewcommand\cleardoublepage{%
  \clearpage
  \if@twoside\ifodd\c@page\else\hbox{}\thispagestyle{empty}\newpage\fi\fi}

%% ------------------------------------------- Tables, abréviations, index
% linkcolor=. : les liens gardent la couleur du texte dans les tables
\newcommand\UB@debuttable{\begingroup\hypersetup{linkcolor=.}\setstretch{1.1}}
\etocsettocstyle{\chapter*{\contentsname}\markboth{\contentsname}{\contentsname}%
                 \UB@debuttable}{\endgroup}
\renewcommand*\l@chapter[2]{%
  \ifnum\c@tocdepth>\m@ne
    \addpenalty{-\@highpenalty}\vskip .7em \@plus\p@
    \setlength\@tempdima{1.6em}%
    \begingroup
      \parindent\z@\rightskip\@pnumwidth\parfillskip-\@pnumwidth
      \leavevmode\bfseries\color{UBbleu}%
      \advance\leftskip\@tempdima\hskip-\leftskip
      #1\nobreak\hfil\nobreak\hb@xt@\@pnumwidth{\hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi}
\renewcommand*\l@section{\@dottedtocline{1}{1.6em}{2.6em}}
\renewcommand*\l@subsection{\@dottedtocline{2}{4.2em}{3.4em}}
\renewcommand*\l@figure{\@dottedtocline{1}{0em}{2.6em}}
\let\l@table\l@figure
\renewcommand\listoffigures{\chapitrelibre{\listfigurename}\UB@debuttable\@starttoc{lof}\endgroup}
\renewcommand\listoftables{\chapitrelibre{\listtablename}\UB@debuttable\@starttoc{lot}\endgroup}

\RequirePackage{longtable,acro}
\acsetup{list/display=used,list/template=longtable,make-links=true}
\newcommand\listeabreviations{%
  \chapitrelibre{Liste des abréviations}%
  {\setlength\LTleft\z@\setlength\LTpre\z@\printacronyms[heading=none]}}

\ifUB@index
  \RequirePackage{imakeidx}
  \makeindex[intoc]
  \indexsetup{othercode=\small,firstpagestyle=plain}
\else
  \providecommand\printindex{}
  \renewcommand\index[1]{\@bsphack\@esphack}
\fi

%% ----------------------------------------------------------- Bibliographie
\RequirePackage[backend=biber,style=numeric-comp,sorting=none,
                maxbibnames=99,urldate=long]{biblatex}
\defbibheading{bibintoc}[\bibname]{\chapitrelibre{#1}}
\setlength\bibitemsep{.7\baselineskip}

%% ------------------------------------------------------- Résumé et abstract
\newcommand\UB@titreresume[1]{%
  {\noindent\Large\bfseries\color{UBbleu}#1\par}\nobreak\vskip 4\p@
  \noindent\UB@filet\par\nobreak\vskip 8\p@\noindent\ignorespaces}

% Le résumé ouvre la dernière page (4e de couverture : au verso en recto verso)
\newenvironment{resume}{%
  \clearpage
  \if@twoside\ifodd\c@page\hbox{}\thispagestyle{empty}\newpage\fi\fi
  \thispagestyle{empty}%
  \UB@titreresume{Résumé}%
}{\par\medskip\noindent\textbf{Mots-clés :} \info{motscles}\par}

\newenvironment{resumeanglais}{%
  \par\vskip 3em
  \begin{otherlanguage}{english}%
  \UB@titreresume{Abstract}%
}{\par\medskip\noindent\textbf{Keywords:} \info{keywords}\par\end{otherlanguage}}

%% ------------------------------------------------------- Liens et PDF
\RequirePackage[unicode,linktoc=all,bookmarksnumbered,hypertexnames=true]{hyperref}
\urlstyle{same}
\hypersetup{colorlinks=true,allcolors=UBbleu,pdflang=fr,pdfdisplaydoctitle=true}
\AtBeginDocument{\hypersetup{
  pdftitle={\info{titre}},pdfauthor={\UB@auteurspdf},
  pdfsubject={\info{diplome}},pdfkeywords={\info{motscles}}}}

\endinput
