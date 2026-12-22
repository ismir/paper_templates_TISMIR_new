%% tismir.cls -- LaTeX class for the Transactions of the International
%% Society for Music Information Retrieval (TISMIR).
%%
%% A from-scratch re-implementation of the visual design of the official
%% TISMIR template, written to be small, readable and compatible with
%% common LaTeX packages. Compile with pdfLaTeX.
%%
%% Support files (fonts, logos, bibliography style) live in ./tismir/.
%%
%% License: CC BY 4.0 (same as the original template).
\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{tismir}[2026/11/04 v1.0 TISMIR article class]

%% ---------------------------------------------------------------------------
%% Options
%% ---------------------------------------------------------------------------
%%   linenumbers -> line numbers in the main text (for submission / review);
%%                  without it: no line numbers (camera-ready)
%%   anonymous   -> author names, ORCID iDs, corresponding author and
%%                  affiliations hidden (double-blind review)
\newif\iftismir@linenumbers
\newif\iftismir@anonymous
\DeclareOption{linenumbers}{\tismir@linenumberstrue}
\DeclareOption{anonymous}{\tismir@anonymoustrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[a4paper,twocolumn,10pt]{article}

%% pdfTeX's font expansion looks up TFM files by name only, which does not
%% work for fonts stored in a sub-folder; microtype's protrusion is fine.
\PassOptionsToPackage{expansion=false}{microtype}

%% Folder holding the support files (relative to the main .tex file).
\def\tismir@dir{tismir/}

%% ---------------------------------------------------------------------------
%% Page geometry
%% ---------------------------------------------------------------------------
\RequirePackage[a4paper,
  textwidth=476.5bp, textheight=732.52pt, hcentering,
  top=72pt, headheight=7pt, headsep=24pt, footskip=19.5pt,
  columnsep=23.5bp, marginparsep=5bp, marginparwidth=52bp]{geometry}
\setlength\topskip{9.5pt}
\setlength\maxdepth{2.5pt}
\setlength\parindent{11pt}
\setlength\parskip{0pt}
\raggedbottom

\hyphenation{Figure Figures Table Tables Equation Equations Section Sections
  Appendix Theorem Lemma}
%% French spacing with the space factors used by the original template
\frenchspacing
\sfcode`\.=1006 \sfcode`\?=1005 \sfcode`\!=1004
\sfcode`\:=1003 \sfcode`\;=1002 \sfcode`\,=1001
\linepenalty=100
\adjdemerits=100
\emergencystretch=27.75pt
\lefthyphenmin=3
\righthyphenmin=3
\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
%% A column or page may end with a hyphenated line: with \raggedbottom any
%% positive \brokenpenalty makes TeX break at the last unhyphenated line
%% instead, which leaves columns several lines short.
\brokenpenalty=0

%% Floats
\setcounter{totalnumber}{10}
\setcounter{topnumber}{5}
\renewcommand\topfraction{.921}
\renewcommand\bottomfraction{.921}
\renewcommand\textfraction{.079}
\renewcommand\floatpagefraction{.887}
\renewcommand\dbltopfraction{.88}
\renewcommand\dblfloatpagefraction{.88}
\setlength\floatsep{12pt plus 2pt minus 2pt}
\setlength\textfloatsep{20pt plus 2pt minus 4pt}
\setlength\intextsep{18pt plus 2pt minus 2pt}
\setlength\dblfloatsep{12pt plus 2pt minus 2pt}
\setlength\dbltextfloatsep{20pt plus 2pt minus 4pt}

%% ---------------------------------------------------------------------------
%% Colours
%% ---------------------------------------------------------------------------
\RequirePackage[table]{xcolor}
\definecolor{tismirblue}{RGB}{62,87,142}
\definecolor{tismirlightgray}{RGB}{244,244,244}
\definecolor{tismirdarkgray}{cmyk}{0,0,0,0.75}

%% ---------------------------------------------------------------------------
%% Text fonts: FSMe (Light / Light Italic / Regular / Italic / Bold), LY1
%% ---------------------------------------------------------------------------
%% The fonts are plain TFM + Type 1 files stored in tismir/fonts, so they
%% work from a sub-folder without any TEXINPUTS / latexmkrc setup.
\renewcommand\rmdefault{lmr}% avoids a spurious LY1/cmr warning; set below
\RequirePackage[LY1]{fontenc}
\def\tismir@mapfont#1#2#3{%
  \pdfmapline{+tismir-fsme-#1 #2 "TISMIRFSMe#3Enc ReEncodeFont"
    <[./\tismir@dir fonts/tismir-fsme-#1.enc <./\tismir@dir fonts/#2.pfb}}
\tismir@mapfont{light}{FSMe-Light}{Light}
\tismir@mapfont{lightitalic}{FSMe-LightItalic}{Lightitalic}
\tismir@mapfont{regular}{FSMe}{Regular}
\tismir@mapfont{italic}{FSMe-Italic}{Italic}
\tismir@mapfont{bold}{FSMe-Bold}{Bold}

\DeclareFontFamily{LY1}{fsme}{}
\DeclareFontShape{LY1}{fsme}{l}{n} {<-> ./\tismir@dir fonts/tismir-fsme-light}{}
\DeclareFontShape{LY1}{fsme}{l}{it}{<-> ./\tismir@dir fonts/tismir-fsme-lightitalic}{}
\DeclareFontShape{LY1}{fsme}{m}{n} {<-> ./\tismir@dir fonts/tismir-fsme-regular}{}
\DeclareFontShape{LY1}{fsme}{m}{it}{<-> ./\tismir@dir fonts/tismir-fsme-italic}{}
\DeclareFontShape{LY1}{fsme}{b}{n} {<-> ./\tismir@dir fonts/tismir-fsme-bold}{}
%% Shapes FSMe does not have are mapped directly onto existing font files
%% (not via `ssub', which loses the folder path under microtype).
\def\tismir@shape#1#2#3{%
  \DeclareFontShape{LY1}{fsme}{#1}{#2}{<-> ./\tismir@dir fonts/tismir-fsme-#3}{}}
\tismir@shape{b}{it}{bold}
\tismir@shape{l}{sl}{lightitalic}
\tismir@shape{m}{sl}{italic}
\tismir@shape{b}{sl}{bold}
\tismir@shape{l}{sc}{light}
\tismir@shape{m}{sc}{regular}
\tismir@shape{b}{sc}{bold}
\tismir@shape{l}{scit}{lightitalic}
\tismir@shape{m}{scit}{italic}
\tismir@shape{b}{scit}{bold}
\tismir@shape{l}{ui}{lightitalic}
\tismir@shape{m}{ui}{italic}
\tismir@shape{b}{ui}{bold}
\tismir@shape{bx}{n}{bold}
\tismir@shape{bx}{it}{bold}
\tismir@shape{sb}{n}{bold}
\tismir@shape{sb}{it}{bold}
\tismir@shape{el}{n}{light}
\tismir@shape{el}{it}{lightitalic}

%% Body text is FSMe Light; \mdseries/\textmd keep Light, bold is FSMe Bold.
%% The template's headings use the Regular weight via \fontseries{m}.
\DeclareFontSeriesDefault[rm]{md}{l}
\DeclareFontSeriesDefault[rm]{bf}{b}
\DeclareFontSeriesDefault[sf]{md}{l}
\DeclareFontSeriesDefault[sf]{bf}{b}
\renewcommand\rmdefault{fsme}
\renewcommand\sfdefault{fsme}
\renewcommand\ttdefault{lmtt}
\renewcommand\familydefault{\rmdefault}

%% ---------------------------------------------------------------------------
%% Font sizes (9bp body text on a 13bp grid)
%% ---------------------------------------------------------------------------
\renewcommand\normalsize{%
  \@setfontsize\normalsize{9bp}{13bp}%
  \abovedisplayskip 9pt plus 5pt minus 2.5pt
  \belowdisplayskip \abovedisplayskip
  \abovedisplayshortskip 6pt plus 3pt minus 2pt
  \belowdisplayshortskip \abovedisplayshortskip
  \let\@listi\@listI}
\renewcommand\small{\@setfontsize\small{8bp}{10bp}}
\renewcommand\footnotesize{\@setfontsize\footnotesize{7bp}{9bp}}
\renewcommand\scriptsize{\@setfontsize\scriptsize{6bp}{7bp}}
\normalsize

%% Convenience size switch used throughout this file
\def\tismir@size#1#2{\fontsize{#1}{#2}\selectfont}

%% ---------------------------------------------------------------------------
%% Mathematics: STIX symbols, FSMe letters and digits
%% ---------------------------------------------------------------------------
\RequirePackage{amsmath}
\RequirePackage[notext,not1,notextcomp]{stix}
\DeclareSymbolFont{alphabets}{LY1}{fsme}{l}{it}
\DeclareSymbolFont{numbers}{LY1}{fsme}{l}{n}
\DeclareSymbolFont{bold-operators}{LY1}{fsme}{b}{n}
\SetSymbolFont{alphabets}{bold}{LY1}{fsme}{b}{it}
\SetSymbolFont{numbers}{bold}{LY1}{fsme}{b}{n}
\DeclareSymbolFontAlphabet{\mathit}{alphabets}
\DeclareSymbolFontAlphabet{\mathrm}{numbers}
\DeclareSymbolFontAlphabet{\mathbf}{bold-operators}
\DeclareMathAlphabet{\mathbfit}{LY1}{fsme}{b}{it}
\@for\tismir@tmp:=0,1,2,3,4,5,6,7,8,9\do{%
  \expandafter\DeclareMathSymbol\expandafter{\tismir@tmp}{\mathalpha}{numbers}%
    {\expandafter`\tismir@tmp}}
\@for\tismir@tmp:=A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z,%
    a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z\do{%
  \expandafter\DeclareMathSymbol\expandafter{\tismir@tmp}{\mathalpha}{alphabets}%
    {\expandafter`\tismir@tmp}}
\renewcommand\operator@font{\mathgroup\symnumbers}
\DeclareMathSizes{9bp}{9bp}{5.25bp}{5.25bp}
\DeclareMathSizes{8bp}{8bp}{6bp}{6bp}
\DeclareMathSizes{7.5bp}{7.5bp}{4.37bp}{4.37bp}

%% ---------------------------------------------------------------------------
%% Graphics and support packages
%% ---------------------------------------------------------------------------
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{stfloats}
\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{endnotes}
\RequirePackage[round,sort&compress]{natbib}
\RequirePackage[left]{lineno}

%% ---------------------------------------------------------------------------
%% Article metadata (user interface)
%% ---------------------------------------------------------------------------
\def\tismir@journal{Transactions of the International Society for Music Information Retrieval}
\def\tismir@articletype{Research Article}
\def\tismir@keywords{}
\def\tismir@doi{xx.xxxx/xxxx.xx}
\def\tismir@volume{00}
\def\tismir@issue{00}
\edef\tismir@year{\the\year}
\def\tismir@submitted{xxx}
\def\tismir@accepted{xxx}
\def\tismir@published{xxx}
\def\tismir@abstract{}
\def\tismir@firstpage{1}
\let\tismir@shortauthors\relax
\let\tismir@citationauthors\relax
\let\tismir@corrname\relax

\newcommand\articletype[1]{\def\tismir@articletype{#1}}
\newcommand\firstpage[1]{\def\tismir@firstpage{#1}}
\AtBeginDocument{\setcounter{page}{\tismir@firstpage}}
%% \correspondingauthor{<name>}{<postal address>}{<e-mail>}
\newcommand\correspondingauthor[3]{%
  \def\tismir@corrname{#1}\def\tismir@corraddress{#2}\def\tismir@corremail{#3}}
\newcommand\keywords[1]{\def\tismir@keywords{#1}}
\newcommand\articledoi[1]{\def\tismir@doi{#1}}
\newcommand\volume[1]{\def\tismir@volume{#1}}
\newcommand\issue[1]{\def\tismir@issue{#1}}
\newcommand\pubyear[1]{\def\tismir@year{#1}}
\newcommand\submitted[1]{\def\tismir@submitted{#1}}
\newcommand\accepted[1]{\def\tismir@accepted{#1}}
\newcommand\published[1]{\def\tismir@published{#1}}
\newcommand\shortauthors[1]{\def\tismir@shortauthors{#1}}
\newcommand\citationauthors[1]{\def\tismir@citationauthors{#1}}
\providecommand\email[1]{\href{mailto:#1}{#1}}

%% Anonymous version: the author names are replaced by \tismir@anonname.
%% \anonymize[<replacement>]{<text>}: <text>, or <replacement> with the
%% anonymous option (default "[Anonymized for review]").
\def\tismir@anonname{Anonymous Author(s)}
\def\tismir@anonymized{[Anonymized for review]}
\NewDocumentCommand\anonymize{O{\tismir@anonymized} +m}{%
  \iftismir@anonymous
    \expandafter\@firstoftwo
  \else
    \expandafter\@secondoftwo
  \fi{#1}{#2}}

%% \author[<affiliation ids>]{<full name>}   (one call per author)
%% \affiliation[<id>]{<text>}
\newcount\tismir@nauthors
\newcount\tismir@naffils
\newcount\tismir@cnt
\RenewDocumentCommand\author{o m}{%
  \global\advance\tismir@nauthors\@ne
  \expandafter\gdef\csname tismir@author@\the\tismir@nauthors\endcsname{#2}%
  \IfNoValueTF{#1}%
    {\expandafter\gdef\csname tismir@authaff@\the\tismir@nauthors\endcsname{}}%
    {\expandafter\gdef\csname tismir@authaff@\the\tismir@nauthors\endcsname{#1}}}
\NewDocumentCommand\affiliation{o m}{%
  \global\advance\tismir@naffils\@ne
  \IfNoValueTF{#1}%
    {\expandafter\gdef\csname tismir@affil@\the\tismir@naffils\endcsname{#2}}%
    {\expandafter\gdef\csname tismir@affil@#1\endcsname{#2}}}

\def\tismir@authorname#1{\csname tismir@author@#1\endcsname}

%% \orcid{<id>}: ORCID iD of the author given last, e.g. 0000-0002-1825-0097
\newcommand\orcid[1]{%
  \expandafter\gdef\csname tismir@orcid@\the\tismir@nauthors\endcsname{#1}}
\def\tismir@orcidicon{\raisebox{0.4bp}[0pt][0pt]{%
  \includegraphics[width=8.3bp]{\tismir@dir logos/orcid}}}
%% \tismir@orcidlink{<author number>}{<extra text>}: linked icon (if any)
\def\tismir@orcidlink#1#2{%
  \@ifundefined{tismir@orcid@#1}{}{%
    \edef\tismir@tmp{https://orcid.org/\csname tismir@orcid@#1\endcsname}%
    \hskip2.4bp\href{\tismir@tmp}{\tismir@orcidicon}#2}}

%% \tismir@authorlist{<separator>}{<last separator>}{<separator if only two>}
%% stores the joined author names in \tismir@list
\def\tismir@authorlist#1#2#3{%
  \begingroup
  \def\tismir@list{}%
  \tismir@cnt\z@
  \loop\ifnum\tismir@cnt<\tismir@nauthors
    \advance\tismir@cnt\@ne
    \protected@edef\tismir@list{\tismir@list
      \ifnum\tismir@cnt>\@ne
        \ifnum\tismir@cnt=\tismir@nauthors
          \ifnum\tismir@nauthors=\tw@ #3\else #2\fi
        \else #1\fi
      \fi
      \csname tismir@author@\the\tismir@cnt\endcsname}%
  \repeat
  \expandafter\endgroup
  \expandafter\def\expandafter\tismir@list\expandafter{\tismir@list}}

%% Running-head authors (\tismir@rhtext): "A", "A and B", "A, B and C",
%% "A et al."; set by \maketitle
\def\tismir@rhtext{}
\def\tismir@setrhtext{%
  \iftismir@anonymous
    \global\let\tismir@rhtext\tismir@anonname
  \else\ifx\tismir@shortauthors\relax
    \ifnum\tismir@nauthors>3
      \protected@xdef\tismir@rhtext{\tismir@authorname{1} et al.}%
    \else
      \tismir@authorlist{, }{ and }{ and }%
      \global\let\tismir@rhtext\tismir@list
    \fi
  \else
    \global\let\tismir@rhtext\tismir@shortauthors
  \fi\fi}

%% Authors in the "To cite this article" text
\def\tismir@citeauthors{%
  \iftismir@anonymous
    \tismir@anonname
  \else\ifx\tismir@citationauthors\relax
    \tismir@authorlist{, }{, \& }{ \& }\tismir@list
  \else
    \tismir@citationauthors
  \fi\fi}

\RenewDocumentEnvironment{abstract}{+b}{\gdef\tismir@abstract{#1}}{}

%% Page range (\firstpage; last page from the previous LaTeX run)
\def\tismir@lastpage{%
  \ifnum\PreviousTotalPages>\z@
    \the\numexpr\tismir@firstpage+\PreviousTotalPages-\@ne\relax
  \else ??\fi}
\def\tismir@doiurl{https://doi.org/\tismir@doi}

%% DOI as a (breakable) blue link
\def\tismir@doilink{%
  \begingroup
  \edef\tismir@tmp{\noexpand\href{\tismir@doiurl}%
    {\noexpand\color{tismirblue}\mbox{https://doi.org/}\noexpand\allowbreak
     \noexpand\nolinkurl{\tismir@doi}}}%
  \tismir@tmp
  \endgroup}

%% \tismir@period{<text>}: <text> followed by a period, unless it already
%% ends with . ? or !
\ExplSyntaxOn
\cs_new_protected:Npn \tismir@period #1
  {
    \tl_set:Nn \l_tmpa_tl {#1}
    \tl_set:Ne \l_tmpb_tl { \tl_item:Nn \l_tmpa_tl { -1 } }
    #1
    \str_case:VnF \l_tmpb_tl { {.}{} {?}{} {!}{} } { . }
  }

%% \tismir@track{<text>}: letterspaced text (\tismir@trackamount, 0.05em,
%% after every character),
%% as in the journal's running head and article type. pdfTeX's
%% \letterspacefont (microtype's \textls) cannot be used: it needs the font
%% metrics on TeX's search path. A command followed by an argument (e.g. an
%% accent \"{u}) is kept together with that argument. The text is split into
%% graphemes (\text_map_inline:nn), not tokens, so raw UTF-8 input such as
%% "ü" stays intact under pdfTeX, where it is several bytes.
%% expandable upper-casing, and keywords with "; " as separator (PDF info)
\cs_new:Npn \tismir@uppercase #1 { \text_uppercase:n {#1} }
\cs_new:Npn \tismir@pdfkeywords #1
  { \exp_args:Ne \__tismir_semicolons:n {#1} }
\cs_new:Npn \__tismir_semicolons:n #1
  { \__tismir_semicolons:w #1 , \q_recursion_tail , \q_recursion_stop }
\cs_new:Npn \__tismir_semicolons:w #1 ,
  {
    \quark_if_recursion_tail_stop:n {#1}
    \tl_trim_spaces:n {#1}
    \__tismir_semicolons_next:w
  }
\cs_new:Npn \__tismir_semicolons_next:w #1 ,
  {
    \quark_if_recursion_tail_stop:n {#1}
    ; ~ \tl_trim_spaces:n {#1}
    \__tismir_semicolons_next:w
  }

\def\tismir@trackamount{.05em}
\tl_new:N \l__tismir_track_tl
\tl_new:N \l__tismir_track_out_tl
\seq_new:N \l__tismir_track_seq
\bool_new:N \l__tismir_track_cs_bool
\bool_new:N \l__tismir_track_sp_bool
\cs_new_protected:Npn \tismir@track #1
  {
    \tl_set:Ne \l__tismir_track_tl { \text_expand:n {#1} }
    \tl_clear:N \l__tismir_track_out_tl
    \seq_set_split:NnV \l__tismir_track_seq { ~ } \l__tismir_track_tl
    \bool_set_false:N \l__tismir_track_sp_bool
    \seq_map_inline:Nn \l__tismir_track_seq
      {
        \bool_if:NT \l__tismir_track_sp_bool
          { \tl_put_right:Nn \l__tismir_track_out_tl { \c_space_tl } }
        \bool_set_true:N \l__tismir_track_sp_bool
        \bool_set_false:N \l__tismir_track_cs_bool
        \text_map_inline:nn {##1}
          {
            \bool_if:NTF \l__tismir_track_cs_bool
              {
                \tl_put_right:Nn \l__tismir_track_out_tl { {####1} \kern\tismir@trackamount \scan_stop: }
                \bool_set_false:N \l__tismir_track_cs_bool
              }
              {
                \bool_lazy_and:nnTF
                  { \tl_if_single_token_p:n {####1} }
                  { \token_if_cs_p:N ####1 }
                  {
                    \tl_put_right:Nn \l__tismir_track_out_tl {####1}
                    \bool_set_true:N \l__tismir_track_cs_bool
                  }
                  { \tl_put_right:Nn \l__tismir_track_out_tl { {####1} \kern\tismir@trackamount \scan_stop: } }
              }
          }
      }
    \tl_use:N \l__tismir_track_out_tl
  }
\ExplSyntaxOff

%% Break before "DOI:" (a new line in the title-page sidebar)
\def\tismir@doibreak{\ }
%% "To cite this article" text:
%% Authors (Year). Title. Journal, Vol(Issue), first–last. DOI: https://...
\def\tismir@citetext{%
  \begingroup
  \def\\{\unskip\space\ignorespaces}% manual breaks in the title
  \tismir@citeauthors\ (\tismir@year).
  \expandafter\tismir@period\expandafter{\@title}
  \textit{\tismir@journal, \tismir@volume}(\tismir@issue),
  \href{\tismir@doiurl}{\color{tismirblue}%
    \tismir@firstpage\textendash\tismir@lastpage}.\tismir@doibreak
  DOI: \tismir@doilink
  \endgroup}

%% Small blue bold label (KEYWORDS:, TO CITE THIS ARTICLE:, ...)
\def\tismir@label#1{{\bfseries\color{tismirblue}#1}}

%% ---------------------------------------------------------------------------
%% Running head
%% ---------------------------------------------------------------------------
\def\ps@tismir{%
  \let\@mkboth\@gobbletwo
  \def\@oddhead{%
    \normalfont\fontseries{m}\tismir@size{7bp}{7bp}%
    \def\tismir@trackamount{.055em}%
    \tismir@track{\tismir@rhtext}\ \hspace{.8bp}%
    {\color{tismirdarkgray}\textit{\tismir@track{\tismir@journal}}\ \hspace{.5bp}%
     \tismir@track{DOI: \tismir@doiurl}}%
    \hfill{\bfseries\thepage}}%
  \let\@evenhead\@oddhead
  \def\@oddfoot{}%
  \let\@evenfoot\@oddfoot}
\pagestyle{tismir}

%% ---------------------------------------------------------------------------
%% Title page
%% ---------------------------------------------------------------------------
%% Page 1 is drawn at absolute positions (in bp from the top-left corner of
%% the page) via the kernel's shipout/background hook; the article body
%% starts on page 2.
\newbox\tismir@authbox
\newbox\tismir@absbox
\newdimen\tismir@abstop

%% \tismir@at{<x>}{<y>}{<material>}: material with its baseline at y
\def\tismir@at#1#2#3{\put(0,0){\hskip#1\raisebox{-#2}[0pt][0pt]{#3}}}

\def\tismir@authorsfont{%
  \normalfont\bfseries\color{tismirblue}\tismir@size{10bp}{12bp}}

\def\tismir@buildauthors{%
  %% a box whose top is at its baseline; first baseline 12bp below the top
  \setbox\tismir@authbox\vtop{\hrule\@height\z@\@width\z@ \prevdepth\z@
    \begingroup
    \hsize=345bp \raggedright \parindent\z@ \parskip\z@
    \iftismir@anonymous
      \tismir@authorsfont\MakeUppercase{\tismir@anonname}\par
    \else
    \ifnum\tismir@nauthors>5
      %% many authors: two columns, filled top to bottom
      \count@=\tismir@nauthors \advance\count@\@ne \divide\count@\tw@
      \hbox{%
        \vtop{\hsize=170bp \raggedright \tismir@authorsfont
          \tismir@cnt\z@
          \loop\ifnum\tismir@cnt<\count@
            \advance\tismir@cnt\@ne
            \MakeUppercase{\tismir@authorname{\the\tismir@cnt}}%
            \tismir@orcidlink{\the\tismir@cnt}{}\par\vskip6bp
          \repeat}%
        \hskip5bp
        \vtop{\hsize=170bp \raggedright \tismir@authorsfont
          \tismir@cnt\count@
          \loop\ifnum\tismir@cnt<\tismir@nauthors
            \advance\tismir@cnt\@ne
            \MakeUppercase{\tismir@authorname{\the\tismir@cnt}}%
            \tismir@orcidlink{\the\tismir@cnt}{}\par\vskip6bp
          \repeat}}%
    \else
      \tismir@authorsfont
      \tismir@cnt\z@
      \loop\ifnum\tismir@cnt<\tismir@nauthors
        \advance\tismir@cnt\@ne
        \MakeUppercase{\tismir@authorname{\the\tismir@cnt}}%
        \tismir@orcidlink{\the\tismir@cnt}{}\par
        \ifnum\tismir@cnt<\tismir@nauthors \vskip6bp\fi
      \repeat
    \fi
    \vskip 7bp
    \normalfont\color{tismirblue}\tismir@size{8bp}{10bp}%
    \tismir@affilslink{*Author affiliations can be found in the back matter
      of this article}\par
    \fi
    \endgroup}}

\def\tismir@buildabstract{%
  \setbox\tismir@absbox\vtop{\begingroup
    \hsize=341.2bp \parindent\z@ \parskip 6pt
    \normalfont\normalsize
    \tismir@abstract\par
    \endgroup}}

%% Sidebar, as a box whose top is at its baseline; its first baseline is
%% 11bp below the top. Corresponding author, blue rule, keywords, citation.
\def\tismir@sidebar{%
  \vtop{\hrule\@height\z@\@width\z@ \prevdepth\z@
    \begingroup
    \hsize=116bp \raggedright \parindent\z@ \parskip\z@
    \normalfont\tismir@size{8bp}{11bp}%
    \ifx\tismir@corrname\relax
      \nointerlineskip
    \else
      \tismir@label{CORRESPONDING AUTHOR:}\par\vskip1bp
      {\bfseries\tismir@corrname}\par
      \ifx\tismir@corraddress\@empty\else\tismir@corraddress\par\fi
      \ifx\tismir@corremail\@empty\else\email{\tismir@corremail}\par\fi
      %% rule top 18bp below the last baseline
      \vskip\dimexpr18bp-\prevdepth\relax
      \nointerlineskip
    \fi
    \hbox{\color{tismirblue}\vrule\@width110bp\@height2bp\@depth\z@}%
    %% next baseline 21.7bp below the rule top
    \prevdepth\z@ \vskip8.7bp
    \ifx\tismir@keywords\@empty\else
      \tismir@label{KEYWORDS:}\par\vskip1bp
      \tismir@keywords\par\vskip9.7bp
    \fi
    \tismir@label{TO CITE THIS ARTICLE:}\par\vskip1bp
    \let\tismir@doibreak\newline
    \tismir@citetext\par
    \endgroup}}

%% Link from the title page to the author affiliations in the back matter
\def\tismir@affilslink#1{%
  \@ifundefined{r@tismir@affiliations}{#1}{\hyperref[tismir@affiliations]{#1}}}

\newbox\tismir@titlebox
\def\tismir@drawtitlepage{%
  \color{black}%
  \normalfont
  %% blue title box with open-access logo and title; the bottom of the
  %% title (including descenders) is at 232.6bp
  \tismir@at{43.5bp}{250.2bp}{\textcolor{tismirblue}{\rule{376bp}{250.2bp}}}%
  \tismir@at{377.9bp}{66.4bp}{\includegraphics[height=38.5bp]{\tismir@dir logos/oa-white}}%
  \tismir@at{53.5bp}{\dimexpr232.6bp-\dp\tismir@titlebox\relax}%
    {\color{white}\copy\tismir@titlebox}%
  %% authors and affiliation note
  \tismir@at{59.4bp}{286.5bp}{\copy\tismir@authbox}%
  %% abstract box
  \tismir@at{43.5bp}{\paperheight}{\textcolor{tismirlightgray}%
    {\rule{376bp}{\dimexpr\paperheight-\tismir@abstop\relax}}}%
  \tismir@at{60.8bp}{\dimexpr\tismir@abstop+26.7bp\relax}{%
    \normalfont\bfseries\color{tismirblue}\tismir@size{12bp}{15bp}%
    \MakeUppercase{\abstractname}}%
  \tismir@at{60.8bp}{\dimexpr\tismir@abstop+44.7bp\relax}{\copy\tismir@absbox}%
  %% right column: logos, article type, sidebar
  \tismir@at{441.1bp}{67.1bp}{\includegraphics[width=112.7bp]{\tismir@dir logos/tismir}}%
  \tismir@at{442.2bp}{233bp}{\normalfont\bfseries\color{tismirblue}%
    \tismir@size{10bp}{16bp}\tismir@track{\tismir@uppercase{\tismir@articletype}}}%
  \tismir@at{440.2bp}{307.3bp}{\includegraphics[width=116.6bp]{\tismir@dir logos/ubiquity}}%
  \tismir@at{442.2bp}{\dimexpr\tismir@abstop+12.5bp\relax}{\tismir@sidebar}}

\renewcommand\maketitle{%
  \tismir@buildauthors
  \tismir@buildabstract
  \setbox\tismir@titlebox\vbox{\hsize=300pt \raggedright \parindent\z@
    \normalfont\fontseries{m}\selectfont\tismir@size{23bp}{28bp}%
    \@title\par}%
  %% the abstract box starts at 404.6bp, or lower if the author list is long
  \tismir@abstop=\dimexpr 286.5bp+\dp\tismir@authbox+40bp\relax
  \ifdim\tismir@abstop<404.6bp \tismir@abstop=404.6bp \fi
  \ifdim\dimexpr\tismir@abstop+44.7bp+\dp\tismir@absbox\relax>\dimexpr\paperheight-20bp\relax
    \ClassWarningNoLine{tismir}{The abstract is too long for the title page}%
  \fi
  \iftismir@anonymous \let\tismir@corrname\relax \fi
  \tismir@setrhtext
  \hypersetup{pdftitle={\@title},pdfauthor={\tismir@rhtext},
    pdfsubject={\tismir@articletype},
    pdfkeywords={\tismir@pdfkeywords{\tismir@keywords}}}%
  \AddToHookNext{shipout/background}{\tismir@drawtitlepage}%
  \thispagestyle{empty}%
  \null\clearpage
  \iftismir@linenumbers\linenumbers\fi
  \global\let\maketitle\relax}

%% ---------------------------------------------------------------------------
%% Section headings
%% ---------------------------------------------------------------------------
\setcounter{secnumdepth}{3}
\renewcommand\@seccntformat[1]{\csname the#1\endcsname\space}
\renewcommand\section{\@startsection{section}{1}{\z@}%
  {-3.5ex plus -1ex minus -.2ex}{13pt}%
  {\normalfont\bfseries\color{tismirblue}\tismir@size{12bp}{15bp}\raggedright
   \MakeUppercase}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
  {-3.25ex plus -1ex minus -.2ex}{.1pt}%
  {\normalfont\bfseries\tismir@size{10bp}{13bp}\raggedright\MakeUppercase}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
  {-3.25ex plus -1ex minus -.2ex}{.1pt}%
  {\normalfont\fontseries{m}\selectfont\tismir@size{10bp}{13bp}\raggedright}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}%
  {3.25ex plus 1ex minus .2ex}{-1em}%
  {\normalfont\fontseries{m}\itshape\tismir@size{9bp}{13bp}}}

%% ---------------------------------------------------------------------------
%% Captions, tables, lists
%% ---------------------------------------------------------------------------
\DeclareCaptionFont{tismirfig}{\tismir@size{8bp}{11bp}}
\DeclareCaptionFont{tismirtab}{\tismir@size{8bp}{10bp}}
\DeclareCaptionFont{tismirblue}{\color{tismirblue}}
\captionsetup{font=tismirfig, labelfont={tismirblue,bf}, labelsep=space,
  justification=raggedright, singlelinecheck=false, skip=6.9bp}
\captionsetup[table]{font=tismirtab, justification=justified, skip=5.1bp}

\def\tismir@tablesetup{%
  \tismir@size{7.5bp}{10bp}%
  \renewcommand\arraystretch{1.85}}
%% Applied inside table and table* floats (after LaTeX's float font reset)
\def\tismir@tablecaptype{table}
\g@addto@macro\@floatboxreset{%
  \ifx\@captype\tismir@tablecaptype\tismir@tablesetup\fi}
\arrayrulecolor{tismirblue}
\newcommand\colhead[1]{{\bfseries\color{tismirblue}#1}}

\setlist{itemsep=0pt, parsep=0pt, partopsep=0pt}
\setlist[itemize,1]{label=\textbullet, font=\color{tismirblue}\bfseries,
  labelsep=8bp, leftmargin=*, align=left, labelindent=0pt, itemindent=0pt,
  topsep=13bp, listparindent=15pt, before=\raggedright}
\setlist[itemize,2]{label=\textendash, font=\color{tismirblue}\bfseries,
  labelsep=8bp, leftmargin=*, topsep=0pt}
\setlist[enumerate,1]{label=\arabic*, font=\color{tismirblue}\bfseries,
  labelsep=5bp, leftmargin=*, align=right, widest=9, labelindent=0pt,
  topsep=13bp, listparindent=0pt, before=\raggedright}
\setlist[enumerate,2]{label=\alph*, font=\color{tismirblue}\bfseries,
  labelsep=5bp, leftmargin=*, topsep=0pt}

%% ---------------------------------------------------------------------------
%% Endnotes
%% ---------------------------------------------------------------------------
\def\notesname{Notes}
\def\enoteheading{\section*{\notesname}\mbox{}\par\vskip\dimexpr-\baselineskip-3bp\relax}
%% Notes: 7/9bp, number flush with the column edge, hanging indent, 3bp
%% between notes; the markers in the text link to the notes.
\def\enotesize{\tismir@size{7bp}{9bp}\parskip3bp\relax}
\def\enoteformat{\rightskip\z@ \leftskip12bp \parindent\z@
  \leavevmode\llap{\hypertarget{tismir@enote.\@theenmark}{}%
    \hb@xt@12bp{\@theenmark.\hss}}}
\def\@makeenmark{\hyperlink{tismir@enote.\@theenmark}%
  {\hbox{\@textsuperscript{\tismir@size{5.25bp}{5.25bp}\@theenmark}}}}
%% \theendnotes ends the line numbering, then prints the notes, or nothing at
%% all (no heading, no warning) when no note has been written since the last
%% \theendnotes, e.g. in a paper without \endnote. The test uses the package's
%% own flag, set when a note is written to the .ent file, so a stale .ent file
%% from an earlier run is not printed either.
\let\tismir@theendnotes\theendnotes
\renewcommand\theendnotes{%
  \par\nolinenumbers
  \if@enotesopen
    \expandafter\tismir@theendnotes
  \fi}

%% ---------------------------------------------------------------------------
%% Bibliography (natbib, author-year, APA-like style)
%% ---------------------------------------------------------------------------
\setlength\bibhang{16pt}
\setlength\bibsep{0pt}
\def\bibfont{\tismir@size{8bp}{13bp}\raggedright}
\def\bibsection{\nolinenumbers\section*{\refname}\vskip1pt}

%% Use tismir/tismir.bst unless the author chose another style.
\newif\iftismir@bst
\AddToHook{cmd/bibliographystyle/before}{\global\tismir@bsttrue}
\AddToHook{enddocument}{%
  \iftismir@bst\else
    \if@filesw\immediate\write\@auxout{\string\bibstyle{\tismir@dir tismir}}\fi
  \fi}

%% ---------------------------------------------------------------------------
%% Back matter
%% ---------------------------------------------------------------------------
%% \printaffiliations: author names with their affiliations (nothing in the
%% anonymous version)
\newcommand\printaffiliations{%
  \iftismir@anonymous\else\tismir@printaffiliations\fi}
\def\tismir@printaffiliations{%
  \par\nolinenumbers
  \phantomsection\label{tismir@affiliations}%
  \section*{Author affiliations}%
  \vskip-9pt
  \begingroup
  \raggedright\parindent\z@\normalfont\tismir@size{8bp}{11bp}%
  \tismir@cnt\z@
  \loop\ifnum\tismir@cnt<\tismir@nauthors
    \advance\tismir@cnt\@ne
    {\bfseries\tismir@authorname{\the\tismir@cnt}}%
    \tismir@orcidlink{\the\tismir@cnt}{\ \href{\tismir@tmp}{\tismir@tmp}}\par
    \edef\tismir@ids{\csname tismir@authaff@\the\tismir@cnt\endcsname}%
    \@for\tismir@id:=\tismir@ids\do{%
      \@ifundefined{tismir@affil@\tismir@id}{}%
        {\csname tismir@affil@\tismir@id\endcsname\par}}%
    \ifnum\tismir@cnt<\tismir@nauthors \vskip5.9bp\fi
  \repeat
  \par
  \endgroup}

%% Full-width block at the bottom of the last page: citation, history,
%% copyright and logos.
\newbox\tismir@backbox
\def\tismir@buildback{%
  \setbox\tismir@backbox\vbox{\begingroup
    \hsize\textwidth \linewidth\textwidth
    \raggedright \parindent\z@ \parskip\z@
    \normalfont\tismir@size{8bp}{11bp}%
    {\color{tismirblue}\rule{\textwidth}{2pt}}\par
    \vskip 10.8bp
    \tismir@label{TO CITE THIS ARTICLE:}\par
    \tismir@citetext\par
    \vskip 16.8bp
    \tismir@label{Submitted:} \tismir@submitted\quad
    \tismir@label{Accepted:} \tismir@accepted\quad
    \tismir@label{Published:} \tismir@published\par
    \vskip 17.3bp
    \tismir@label{COPYRIGHT:}\par
    \textcopyright\ \tismir@year\ The Author(s). This is an open-access article
    distributed under the terms of the Creative Commons Attribution 4.0\newline
    International License (CC-BY 4.0), which permits unrestricted use,
    distribution, and reproduction in any medium, provided the original\newline
    author and source are credited. See
    \href{https://creativecommons.org/licenses/by/4.0/}%
      {\color{tismirblue}https://creativecommons.org/licenses/by/4.0/}.\par
    \vskip 2.4bp
    \textit{\tismir@journal} is a peer-reviewed open access journal published
    by Ubiquity Press.\par
    \vskip 24bp
    \includegraphics{\tismir@dir logos/up}\hspace{9pt}%
    \includegraphics{\tismir@dir logos/oa-rgb}\par
    \vskip 2.7bp
    \endgroup}}

%% Placement: at the bottom of the current page, spanning both columns, if
%% there is enough free space below the text of both columns; otherwise at
%% the bottom of a new page.
%%
%% The block must come after all floats and must not share the page bottom
%% with a float: floats still waiting to be placed (deferred) would otherwise
%% end up in the right column or on a later page, and bottom floats of the
%% current column would sit below / beside the block. So these are output
%% first: single-column floats by moving on to the next column (where LaTeX
%% places them), double-column floats (or anything that does not settle
%% after a few columns) by \clearpage.
\newdimen\tismir@backht
\newcount\tismir@backtries
\def\tismir@backmatter{%
  \par\nolinenumbers
  \tismir@buildback
  \tismir@backht=\dimexpr\ht\tismir@backbox+\dp\tismir@backbox+26bp\relax
  \tismir@backtries\z@
  \tismir@placeback}
\def\tismir@placeback{%
  \advance\tismir@backtries\@ne
  \ifnum\tismir@backtries>5
    \tismir@backnewpage
  \else\ifx\@dbldeferlist\@empty
    \ifx\@deferlist\@empty
      \ifx\@botlist\@empty
        \tismir@placeback@nofloats
      \else
        \tismir@nextcolumn
      \fi
    \else
      \tismir@nextcolumn
    \fi
  \else
    \tismir@backnewpage
  \fi\fi}
%% End the current column (also when it holds nothing but bottom floats)
\def\tismir@nextcolumn{%
  \ifdim\pagegoal=\maxdimen \ifx\@botlist\@empty\else\null\fi\fi
  \newpage
  \tismir@placeback}
\def\tismir@placeback@nofloats{%
  \ifdim\pagegoal=\maxdimen
    \dimen@=\dimexpr\@colroom-\tismir@backht\relax
  \else
    \dimen@=\dimexpr\pagegoal-\pagetotal-\tismir@backht\relax
  \fi
  \if@firstcolumn
    %% the right column stays empty: only the left column needs room
    \ifdim\dimen@<\z@ \tismir@balance\else\tismir@backleft\fi
  \else
    %% natural height of the (already finished) left column
    \setbox\@tempboxa\vbox{\unvcopy\@leftcolumn\tismir@strip}%
    \ifnum\tismir@leftbotpage=\c@page
      %% a bottom float in the left column sits where the block would go
      \tismir@backnewpage
    \else\ifdim\dimen@<\z@
      \tismir@balance
    \else\ifdim\dimexpr\ht\@tempboxa+\dp\@tempboxa+\tismir@backht\relax>\@colht
      \tismir@balance
    \else
      \vspace*{\fill}%
      \noindent\hb@xt@\columnwidth{\hss\box\tismir@backbox}\par
    \fi\fi\fi
  \fi}
\def\tismir@backleft{%
  \vspace*{\fill}%
  \noindent\rlap{\box\tismir@backbox}\par}
\def\tismir@backnewpage{\clearpage\tismir@backleft}
\def\tismir@strip{\unskip\unpenalty\unkern\unskip\unpenalty\unkern\unskip}
\AddToHook{enddocument}{\tismir@backmatter}

%% Balancing: if the block does not fit below the text of the current page,
%% that text (the current column so far, and in the right column also the
%% finished left column) is split into two columns of equal height, provided
%% the block then fits below both. Otherwise, or if the page holds floats or
%% footnotes, the block goes to a new page.
\newbox\tismir@balG % current column, taken off the page
\newbox\tismir@balT % all text of the page
\newbox\tismir@balL
\newbox\tismir@balR
\newdimen\tismir@balht
\newif\iftismir@balok
\def\tismir@balance{%
  \global\setbox\tismir@balG\box\voidb@x
  \global\tismir@balokfalse
  \ifx\@toplist\@empty
    \if@firstcolumn \global\tismir@baloktrue
    \else\ifnum\tismir@leftplainpage=\c@page \global\tismir@baloktrue\fi\fi
  \fi
  \iftismir@balok \ifdim\pagegoal<\maxdimen \tismir@grab \fi\fi
  \iftismir@balok \tismir@balsplit \fi
  \iftismir@balok
    \if@firstcolumn\else
      \global\setbox\@leftcolumn\box\voidb@x
      \global\@firstcolumntrue
    \fi
    \unvbox\tismir@balL
    \tismir@backleft
    \newpage
    \unvbox\tismir@balR
  \else
    \unvbox\tismir@balG
    \tismir@backnewpage
  \fi}
%% Take the current column off the page (into \tismir@balG); with footnotes,
%% put it back and give up.
\def\tismir@grab{%
  \begingroup
    \output{%
      \ifvoid\footins
        \global\setbox\tismir@balG\box\@cclv
      \else
        \unvbox\@cclv \@reinserts
        \global\tismir@balokfalse
      \fi}%
    \penalty-\@M
  \endgroup}
%% Find the smallest column height that takes all the text, in steps of 1pt.
\def\tismir@balsplit{%
  \begingroup
  \if@firstcolumn
    \setbox\tismir@balT\vbox{\unvcopy\tismir@balG}%
  \else
    %% left column text, then the current column: the glue between them
    %% (dropped at the column break) is restored as \splittopskip
    \setbox\tismir@balT\vbox{\unvcopy\@leftcolumn\tismir@strip}%
    \splittopskip\dimexpr\tismir@leftbskip-\dp\tismir@balT\relax
    \setbox\tismir@balR\vbox{\penalty\z@\unvcopy\tismir@balG}%
    \setbox\tismir@balL\vsplit\tismir@balR to\z@
    \setbox\tismir@balT\vbox{%
      \unvbox\tismir@balT\unvbox\tismir@balL\unvbox\tismir@balR}%
  \fi
  \splittopskip\topskip \splitmaxdepth\maxdepth
  \vbadness\@M \vfuzz\maxdimen
  \tismir@balht\dimexpr(\ht\tismir@balT+\dp\tismir@balT)/2\relax
  \@tempswatrue
  \loop
    \setbox\tismir@balR\copy\tismir@balT
    \setbox\tismir@balL\vsplit\tismir@balR to\tismir@balht
    \ifdim\dimexpr\ht\tismir@balR+\dp\tismir@balR\relax>\tismir@balht
      \advance\tismir@balht\p@
    \else
      \@tempswafalse
    \fi
    \ifdim\dimexpr\tismir@balht+\tismir@backht\relax>\@colht
      \@tempswafalse
    \fi
  \if@tempswa\repeat
  \setbox\@tempboxa\vbox{\unvcopy\tismir@balL}%
  \ifdim\dimexpr\ht\@tempboxa+\dp\@tempboxa+\tismir@backht\relax>\@colht
    \global\tismir@balokfalse
  \fi
  \ifdim\dimexpr\ht\tismir@balR+\dp\tismir@balR+\tismir@backht\relax>\@colht
    \global\tismir@balokfalse
  \fi
  \global\setbox\tismir@balL\box\tismir@balL
  \global\setbox\tismir@balR\box\tismir@balR
  \endgroup}

%% Remember the last page whose left column got bottom floats, and the last
%% page whose left column holds nothing but text (and the line spacing at its
%% end).
\def\tismir@leftbotpage{0}
\let\tismir@orig@cflb\@cflb
\def\@cflb{%
  \if@firstcolumn\xdef\tismir@leftbotpage{\the\c@page}\fi
  \tismir@orig@cflb}
\def\tismir@leftplainpage{0}
\def\tismir@leftbskip{0pt}
\let\tismir@orig@makecol\@makecol
\def\@makecol{%
  \if@firstcolumn
    \xdef\tismir@leftplainpage{%
      \ifvoid\footins\ifx\@toplist\@empty\ifx\@botlist\@empty
        \the\c@page\else0\fi\else0\fi\else0\fi}%
    \xdef\tismir@leftbskip{\the\dimexpr\baselineskip\relax}%
  \fi
  \tismir@orig@makecol}

%% ---------------------------------------------------------------------------
%% Hyperlinks (loaded last)
%% ---------------------------------------------------------------------------
\RequirePackage[colorlinks,allcolors=tismirblue,bookmarksnumbered]{hyperref}
\urlstyle{same}

\endinput
