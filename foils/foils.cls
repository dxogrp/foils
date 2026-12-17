\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{foils}[2026/11/20 Minimal slide class]

\newif\iffoils@lecture
\newif\iffoils@appendix
\newif\iffoils@widescreen
\newif\iffoils@lefttitles
\newif\iffoils@libertinus
\DeclareOption{lecture}{\foils@lecturetrue}
\DeclareOption{169}{\foils@widescreentrue}
\DeclareOption{lefttitles}{\foils@lefttitlestrue}
\DeclareOption{libertinus}{\foils@libertinustrue}
\ProcessOptions\relax

\RequirePackage{fix-cm}
\LoadClass{article}
\RequirePackage[T1]{fontenc}

\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{enumitem}
\RequirePackage{graphicx}
\RequirePackage{xcolor}

% Page layout: landscape letter by default, or 16:9 with the 169 option.
\iffoils@widescreen
  \setlength{\paperwidth}{16in}
  \setlength{\paperheight}{9in}
\else
  \setlength{\paperwidth}{11in}
  \setlength{\paperheight}{8.5in}
\fi
\setlength{\oddsidemargin}{0pt}
\setlength{\evensidemargin}{0pt}
\setlength{\topmargin}{-1.5cm}
\setlength{\headheight}{15pt}
\setlength{\headsep}{14pt}
\setlength{\footskip}{1in}
\addtolength{\footskip}{-\headsep}
\addtolength{\footskip}{-\headheight}
\setlength{\textwidth}{\paperwidth}
\addtolength{\textwidth}{-2in}
\setlength{\textheight}{\paperheight}
\addtolength{\textheight}{-3in}
\addtolength{\textheight}{3cm}
\setlength{\pdfpagewidth}{\paperwidth}
\setlength{\pdfpageheight}{\paperheight}
\AtBeginDocument{%
  \vsize\textheight
  \hsize\textwidth
  \linewidth\textwidth
  \columnwidth\textwidth
  \@colroom\textheight
  \@colht\textheight}

% FoilTeX font sizes and text/math font selection.
\newcommand{\foils@xxxpt}{29.86}
\newcommand{\foils@xxxvipt}{35.83}
\newcommand{\foils@xliiipt}{43}
\newcommand{\foils@lipt}{51.60}
\newcommand{\foils@xii@ipt}{12.1}
\newcommand{\foils@xiv@vpt}{14.5}
\newcommand{\foils@xvii@iiipt}{17.38}
\iffoils@libertinus
  \RequirePackage{libertinus-type1}
  \RequirePackage{libertinust1math}
  % The legacy math sterling slot contains a different Libertinus glyph.
  \renewcommand{\mathsterling}{\text{\textsterling}}
  % Match monospace text in both normal and bold math.
  \DeclareMathAlphabet{\mathtt}{\encodingdefault}{\ttdefault}{m}{n}
  \SetMathAlphabet{\mathtt}{bold}{\encodingdefault}{\ttdefault}{b}{n}
\else
  \RequirePackage{lmodern}
  % Use 7 pt designs for small math, except upright bold (10 pt).
  \newcommand{\foils@smallmathrange}{%
    <\foils@xii@ipt><\foils@xiv@vpt><\foils@xvii@iiipt>}
  \input{ot1lmr.fd}
  \DeclareFontShape{OT1}{lmr}{m}{n}{\foils@smallmathrange rm-lmr7 <->rm-lmr10}{}
  \DeclareFontShape{OT1}{lmr}{bx}{n}{<->rm-lmbx10}{}
  \input{omllmm.fd}
  \DeclareFontShape{OML}{lmm}{m}{it}{\foils@smallmathrange lmmi7 <->lmmi10}{}
  \DeclareFontShape{OML}{lmm}{b}{it}{\foils@smallmathrange lmmib7 <->lmmib10}{}
  \input{omslmsy.fd}
  \DeclareFontShape{OMS}{lmsy}{m}{n}{\foils@smallmathrange lmsy7 <->lmsy10}{}
  \DeclareFontShape{OMS}{lmsy}{b}{n}{\foils@smallmathrange lmbsy7 <->lmbsy10}{}
  % Scale large math symbols with slide text; lmodern fixes them at 10pt.
  \input{omxlmex.fd}
  \DeclareFontShape{OMX}{lmex}{m}{n}{<->lmex10}{}
\fi

\DeclareRobustCommand\em{\@nomath\em
  \ifdim\fontdimen\@ne\font>\z@\upshape\else\slshape\fi}

% FoilTeX 20pt text sizes, display skips, and list defaults.
\DeclareMathSizes{\@xiipt}{\foils@xii@ipt}{\foils@xii@ipt}{\foils@xii@ipt}
\DeclareMathSizes{\@xivpt}{\foils@xiv@vpt}{\foils@xii@ipt}{\foils@xii@ipt}
\DeclareMathSizes{\@xviipt}{\foils@xvii@iiipt}{\foils@xii@ipt}{\foils@xii@ipt}
\DeclareMathSizes{\@xxpt}{\@xxpt}{\foils@xiv@vpt}{\foils@xii@ipt}
\DeclareMathSizes{\@xxvpt}{\@xxvpt}{\foils@xvii@iiipt}{\foils@xiv@vpt}
\DeclareMathSizes{\foils@xxxpt}{\foils@xxxpt}{\@xxpt}{\foils@xvii@iiipt}
\DeclareMathSizes{\foils@xxxvipt}{\foils@xxxvipt}{\@xxvpt}{\@xxpt}
\DeclareMathSizes{\foils@xliiipt}{\foils@xliiipt}{\foils@xxxpt}{\@xxvpt}
\DeclareMathSizes{\foils@lipt}{\foils@lipt}{\foils@xxxvipt}{\foils@xxxpt}

\newcommand\@listIa{\leftmargin\leftmargini
  \topsep 14pt plus 2pt minus 4pt
  \parsep 14pt plus 4pt minus 4pt
  \itemsep 14pt plus 4pt minus 2pt}
\newcommand\@listIb{\leftmargin\leftmargini
  \topsep 8pt plus 2pt minus 2pt
  \parsep 2pt plus 1pt minus 1pt
  \itemsep \parsep}
\newcommand\@listIc{\leftmargin\leftmargini
  \topsep 6pt plus 1pt minus 1pt
  \parsep 2pt plus 1pt minus 1pt
  \itemsep \parsep}
\newcommand\@listId{\leftmargin\leftmargini
  \topsep 4pt plus 1pt minus 1pt
  \parsep 2pt plus 1pt minus 1pt
  \itemsep \parsep}
\renewcommand\@listii{\leftmargin\leftmarginii
  \labelwidth\leftmarginii\advance\labelwidth-\labelsep
  \topsep\z@
  \parsep\z@
  \itemsep\parsep}
\renewcommand\@listiii{\leftmargin\leftmarginiii
  \labelwidth\leftmarginiii\advance\labelwidth-\labelsep
  \partopsep 1pt plus 0pt minus 1pt
  \topsep\z@
  \parsep\z@
  \itemsep\topsep}
\renewcommand{\familydefault}{\sfdefault}
\renewcommand{\normalsize}{%
  \@setfontsize\normalsize\@xxpt\@xxvpt
  \abovedisplayskip 30pt plus 3pt minus 9pt%
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip 0pt plus 3pt%
  \belowdisplayshortskip 7pt plus 3pt minus 4pt%
  \let\@listi\@listIa}
\renewcommand{\small}{%
  \@setfontsize\small\@xviipt{22}%
  \abovedisplayskip 20pt plus 3pt minus 4pt%
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip 0pt plus 2pt%
  \belowdisplayshortskip 4pt plus 2pt minus 2pt%
  \let\@listi\@listIb}
\renewcommand{\footnotesize}{%
  \@setfontsize\footnotesize\@xivpt{18}%
  \abovedisplayskip 16pt plus 2pt minus 4pt%
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip 0pt plus 1pt%
  \belowdisplayshortskip 3pt plus 1pt minus 2pt%
  \let\@listi\@listIc}
\renewcommand{\scriptsize}{%
  \@setfontsize\scriptsize\@xiipt{15}%
  \let\@listi\@listId}
\let\tiny\scriptsize
\renewcommand{\large}{\@setfontsize\large\@xxvpt{32}}
\renewcommand{\Large}{\@setfontsize\Large\foils@xxxpt{38}}
\renewcommand{\LARGE}{\@setfontsize\LARGE\foils@xxxvipt{45}}
\renewcommand{\huge}{\@setfontsize\huge\foils@xliiipt{54}}
\renewcommand{\Huge}{\@setfontsize\Huge\foils@lipt{62}}
\normalsize
\raggedright
\sloppy
\setlength{\parindent}{0pt}
\setlength{\parskip}{18pt plus 4pt minus 4pt}
\setlength{\jot}{10pt}
\setlength{\parsep}{0pt}
\setlength{\itemsep}{0pt}
\setlength{\labelsep}{10pt}
\setlength{\arraycolsep}{10pt}
\setlength{\tabcolsep}{12pt}
\setlength{\arrayrulewidth}{1pt}
\setlength{\doublerulesep}{3pt}
\setlength{\tabbingsep}{\labelsep}
\setlength{\fboxsep}{10pt}
\setlength{\fboxrule}{1pt}
\setlist{labelsep=10pt, topsep=0pt, partopsep=0pt, itemsep=0pt}
\setlist[1]{labelwidth=15pt, parsep=14pt plus 4pt minus 4pt}
\setlist[2,3]{parsep=6pt plus 2pt minus 2pt}
\setlength{\topsep}{0pt}
% Libertinus-specific: use a filled triangle because its bullet is small.
\renewcommand{\labelitemi}{%
  $\m@th\iffoils@libertinus\blacktriangleright\else\bullet\fi$}
\renewcommand{\labelitemii}{{\normalfont\bfseries --}}
\renewcommand{\labelitemiii}{$\m@th\ast$}
\renewcommand{\labelitemiv}{$\m@th\cdot$}
\renewcommand{\descriptionlabel}[1]{\hspace\labelsep\normalfont\bfseries #1}
\renewenvironment{description}{%
  \list{}{\labelwidth\z@\itemindent-\leftmargin
  \let\makelabel\descriptionlabel}}{\endlist}
\renewenvironment{verse}{%
  \let\\=\@centercr
  \list{}{\itemsep\z@\itemindent -1.5em\listparindent\itemindent
  \rightmargin\leftmargin\advance\leftmargin 1.5em}\item[]}{\endlist}
\renewenvironment{quotation}{%
  \list{}{\listparindent 1.5em\itemindent\listparindent
  \rightmargin\leftmargin\parsep 0pt plus 1pt}\item[]}{\endlist}
\renewenvironment{quote}{%
  \list{}{\rightmargin\leftmargin}\item[]}{\endlist}
\renewcommand{\arraystretch}{1.2}

% Template commands.
\newcommand{\vf}{\vspace*{\fill}}
\newlength{\foilheadskip}
\setlength{\foilheadskip}{-\baselineskip}

\newcommand{\insertinfo}{}
\newcommand{\info}[1]{\renewcommand{\insertinfo}{#1}}

\colorlet{foils@color}{black}
\newcommand{\setfoilcolor}[1]{\colorlet{foils@color}{#1}}

\newcommand{\insertsection}{}
\newcommand{\foilssectiontitle}{}
\newcounter{foilsappendixpage}
\renewcommand{\thepage}{%
  \iffoils@appendix
    A\arabic{foilsappendixpage}%
  \else\iffoils@lecture
    \arabic{section}--\arabic{page}%
  \else
    \arabic{page}%
  \fi\fi}
\newcommand{\foilsfooterlabel}{%
  \iffoils@appendix\else
    \insertsection
  \fi}
\newcommand{\foilspagenumber}{\thepage}
\newcommand{\foils@stepappendixpage}{%
  \iffoils@appendix\stepcounter{foilsappendixpage}\fi}
\newcommand{\foils@unsupportedsectioning}[1]{%
  \ClassError{foils}
    {\string#1 is not supported}
    {Foils supports \string\makesection\space for deck sections and \string\makefoil\space for foils. Format deeper in-foil headings manually.}%
}
\RenewDocumentCommand{\section}{s o m}{%
  \foils@unsupportedsectioning\section}
\RenewDocumentCommand{\subsection}{s o m}{%
  \foils@unsupportedsectioning\subsection}
\RenewDocumentCommand{\subsubsection}{s o m}{%
  \foils@unsupportedsectioning\subsubsection}
\RenewDocumentCommand{\paragraph}{s o m}{%
  \foils@unsupportedsectioning\paragraph}
\RenewDocumentCommand{\subparagraph}{s o m}{%
  \foils@unsupportedsectioning\subparagraph}
\newcommand{\foils@unsupportedarticlecommand}[2]{%
  \ClassError{foils}
    {\string#1 is not supported}
    {#2}%
}
\newcommand{\foils@unsupportedarticleenvironment}[2]{%
  \ClassError{foils}
    {#1 environment is not supported}
    {#2}%
}
\RenewDocumentCommand{\part}{s o m}{%
  \foils@unsupportedarticlecommand\part
    {Foils does not support \string\part. Use \string\makesection\space for deck sections.}%
}
\RenewDocumentCommand{\tableofcontents}{}{%
  \foils@unsupportedarticlecommand\tableofcontents
    {Foils does not provide an article-style table of contents. Use explicit \string\makesection\space and \string\makefoil\space pages instead.}%
}
\RenewDocumentCommand{\listoffigures}{}{%
  \foils@unsupportedarticlecommand\listoffigures
    {Foils does not provide an article-style list of figures. Keep figure lists as ordinary foils if needed.}%
}
\RenewDocumentCommand{\listoftables}{}{%
  \foils@unsupportedarticlecommand\listoftables
    {Foils does not provide an article-style list of tables. Keep table lists as ordinary foils if needed.}%
}
\RenewDocumentCommand{\thanks}{m}{%
  \foils@unsupportedarticlecommand\thanks
    {Foils title pages do not print \string\thanks\space footnotes. Put acknowledgments directly in \string\author\space or on a foil.}%
}
\RenewDocumentEnvironment{abstract}{+b}{%
  \foils@unsupportedarticleenvironment{abstract}
    {Foils does not provide an article-style abstract. Use an ordinary foil instead.}%
}{}
\RenewDocumentEnvironment{titlepage}{+b}{%
  \foils@unsupportedarticleenvironment{titlepage}
    {Foils uses \string\maketitle\space for title pages. Use ordinary foils for custom title material.}%
}{}
\RenewDocumentEnvironment{theindex}{+b}{%
  \foils@unsupportedarticleenvironment{theindex}
    {Foils does not provide an article-style index. Use ordinary foils if an index-like page is needed.}%
}{}

\newcommand{\ps@foils}{%
  \renewcommand{\@oddhead}{\hfil}%
  \renewcommand{\@evenhead}{\@oddhead}%
  \renewcommand{\@oddfoot}{%
    \ifnum\value{page}>0
      {\color{foils@color}\tiny\foilsfooterlabel\hfil\foilspagenumber}%
    \else
      \hfil
    \fi}%
  \renewcommand{\@evenfoot}{\@oddfoot}%
}
\pagestyle{foils}
\AtBeginDocument{%
  \@ifpackageloaded{hyperref}{%
    \hypersetup{hypertexnames=false}%
  }{}}

\renewcommand{\today}{%
  \ifcase\month\or
  January\or February\or March\or April\or May\or June\or
  July\or August\or September\or October\or November\or December\fi
  \space\number\day, \number\year}

\newlength{\abovetitleskip}
\newlength{\titleauthorskip}
\newlength{\authorauthorskip}
\newlength{\authordateskip}
\setlength{\abovetitleskip}{41.48pt}
\addtolength{\abovetitleskip}{1.5cm}
\setlength{\titleauthorskip}{31.11pt}
\setlength{\authorauthorskip}{1cm}
\setlength{\authordateskip}{2cm}

\newcommand{\foils@zerolistvertdimens}{%
  \parskip0pt\topsep0pt\partopsep0pt\parsep0pt\itemsep0pt}

\renewcommand{\maketitle}{%
  \begingroup
    \setcounter{page}{0}%
    \renewcommand{\insertsection}{}%
    \thispagestyle{foils}%
    \foils@zerolistvertdimens
    \advance\abovetitleskip-\baselineskip
    \null\vskip\abovetitleskip
    \begin{center}
      {\Large\bfseries\@title\par}%
      \vskip\titleauthorskip
      {\lineskip\authorauthorskip
        \begin{tabular}[t]{c}\@author\end{tabular}\par}%
      \vskip\authordateskip
      {\@date}%
    \end{center}
    \par\vfil\newpage
  \endgroup
  \setcounter{footnote}{0}%
}

\newcommand{\makesection}[1]{%
  \clearpage
  \refstepcounter{section}%
  \iffoils@lecture\setcounter{page}{1}\fi
  \foils@stepappendixpage
  \renewcommand{\insertsection}{}%
  \renewcommand{\foilssectiontitle}{#1}%
  \thispagestyle{foils}%
  \begin{flushright}\tiny\insertinfo\end{flushright}%
  \begin{center}\color{foils@color}\Large\bfseries\arabic{section}.\ #1\end{center}%
}

\newcommand{\makefoil}[1]{%
  \clearpage
  \foils@stepappendixpage
  \renewcommand{\insertsection}{\foilssectiontitle}%
  \thispagestyle{foils}%
  {\large\bfseries
    \iffoils@lefttitles\raggedright\else\centering\fi
    \color{foils@color}#1\par\null}%
  \vspace{\foilheadskip}%
}

\newcommand{\makeappendix}{%
  \clearpage
  \foils@appendixtrue
  \setcounter{foilsappendixpage}{0}%
  \setcounter{page}{1}%
  \renewcommand{\insertsection}{Appendix}%
  \renewcommand{\foilssectiontitle}{Appendix}%
  \thispagestyle{empty}%
  \null\vfil
  \begin{center}\color{foils@color}\Large\bfseries Appendix\end{center}%
  \vfil\newpage}
\RenewDocumentCommand{\appendix}{}{%
  \foils@unsupportedarticlecommand\appendix
    {Foils does not support article-style \string\appendix. Use \string\makeappendix\space instead.}%
}

\let\foils@bibliography\bibliography
\RenewDocumentCommand{\bibliography}{m}{%
  \foils@unsupportedarticlecommand\bibliography
    {Foils controls bibliography output. Use \string\makereference\space instead.}%
}
\bibliographystyle{alpha}
\newcommand{\makereference}[2][\small]{%
  \clearpage
  \pagestyle{empty}%
  \thispagestyle{empty}%
  \begingroup
    #1%
    \foils@bibliography{#2}%
  \endgroup
}
\renewenvironment{thebibliography}[1]{%
  \vskip 3.5ex plus -1ex minus -.2ex
  \noindent{\large\bfseries\refname}%
  \vskip 2.3ex plus .2ex
  \list{\@biblabel{\arabic{enumiv}}}%
    {\settowidth\labelwidth{\@biblabel{#1}}%
     \leftmargin\labelwidth
     \advance\leftmargin\labelsep
     \usecounter{enumiv}%
     \let\p@enumiv\@empty
     \renewcommand\theenumiv{\arabic{enumiv}}}%
  \renewcommand\newblock{\hskip .11em plus .33em minus .07em}%
  \sloppy\clubpenalty4000\widowpenalty4000%
  \sfcode`\.=\@m\relax
}{%
  \def\@noitemerr{\@latex@warning{Empty `thebibliography' environment}}%
  \endlist
}
