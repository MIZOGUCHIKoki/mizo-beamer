% ==============================================================================
% mybeamer.cls -- personal Beamer class (Metropolis-based)
%
% Usage:
%   \documentclass[ja,handout]{mybeamer}     % LuaLaTeX + Japanese
%   \documentclass[handout]{mybeamer}        % LuaLaTeX, no Japanese setup
%   \documentclass[uplatex,ja]{mybeamer}     % upLaTeX (dvipdfmx) + Japanese
%
% Class options:
%   ja        Enable the Japanese setup.
%               LuaLaTeX: luatexja-preset (hiragino-pron, deluxe)
%               upLaTeX : otf (deluxe) + pxchfon (hiragino-pron) + pxjahyper
%   uplatex   Use upLaTeX + dvipdfmx instead of LuaLaTeX.
%   (others)  Passed through to beamer unchanged (handout, 169, c,
%             aspectratio=169, ...).
%
% Default beamer options: aspectratio=43, t
%   (options given by the user are passed later, so they take precedence)
%
% Title-page metadata (each item is shown only when it is non-empty):
%   \title, \subtitle, \author, \date,
%   \conf[short]{long}, \location[short]{long}, \link{URL}{text}
%
% Layout of this file:
%   0. Options
%   1. Engine / Japanese setup
%   2. Theme and base layout
%   3. Colors and fonts
%   4. Handout mode and title-page metadata
%   5. Slide templates (title page, footline, frame title)
%   6. Package configuration (tabularx, siunitx, highlight, icons)
%   7. Bibliography (biblatex)
%   8. TikZ
%   9. Text macros and icons
% ==============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mybeamer}[2026/11/12 Custom beamer class]

\RequirePackage{etoolbox}

% ==============================================================================
% 0. OPTIONS
% ==============================================================================
\newtoggle{mybeamer@ja}
\newtoggle{mybeamer@uplatex}
\togglefalse{mybeamer@ja}
\togglefalse{mybeamer@uplatex}

\DeclareOption{ja}{\toggletrue{mybeamer@ja}}
\DeclareOption{uplatex}{\toggletrue{mybeamer@uplatex}}
% Unknown options are forwarded to beamer (handout, aspectratio=169, t, c, ...)
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}

% Defaults. They are passed before the user's options, so the user wins.
\PassOptionsToClass{aspectratio=43,t}{beamer}

\ProcessOptions\relax

% upLaTeX: tell beamer and the packages that need a driver to use dvipdfmx.
\iftoggle{mybeamer@uplatex}{%
	\PassOptionsToClass{dvipdfmx}{beamer}%
	\PassOptionsToPackage{dvipdfmx}{graphicx}%
	\PassOptionsToPackage{dvipdfmx}{xcolor}%
	\PassOptionsToPackage{dvipdfmx}{hyperref}%
}{%
	% LuaLaTeX: avoid an option clash if luatexja-preset is loaded earlier
	% by another package.
	\iftoggle{mybeamer@ja}{%
		\PassOptionsToPackage{hiragino-pron,deluxe}{luatexja-preset}%
	}{}%
}

\LoadClass{beamer}

% ==============================================================================
% 1. ENGINE / JAPANESE SETUP
% ==============================================================================
\iftoggle{mybeamer@ja}{%
	\iftoggle{mybeamer@uplatex}{%
		% upLaTeX
		\RequirePackage[deluxe]{otf}
		\RequirePackage[hiragino-pron]{pxchfon}
	}{%
		% LuaLaTeX
		\RequirePackage{luatexja-preset}
	}%
	% Use Gothic instead of Mincho as the default Japanese font.
	\renewcommand{\kanjifamilydefault}{\gtdefault}
}{}

% ==============================================================================
% 2. THEME AND BASE LAYOUT
% ==============================================================================
\usetheme[
	block=fill,
	progressbar=frametitle,
	sectionpage=none,
	background=light,
]{metropolis}

\RequirePackage{hyperref}
\hypersetup{colorlinks=false}
% upLaTeX: load pxjahyper after hyperref (Japanese bookmarks).
\iftoggle{mybeamer@uplatex}{%
	\iftoggle{mybeamer@ja}{\RequirePackage{pxjahyper}}{}%
}{}

\graphicspath{{./img/}}
\setbeamertemplate{navigation symbols}{}
\setbeamertemplate{headline}{}
\setbeamersize{text margin left=10pt, text margin right=10pt}
\setlength{\intextsep}{5pt}          % space above/below in-text floats
\setlength{\textfloatsep}{5pt}       % space between page-top/bottom floats and text
\setlength{\abovecaptionskip}{3pt}   % space between a figure and its caption
\setlength{\belowcaptionskip}{0pt}   % space below a caption
\setlength{\parskip}{5pt}

% Metropolis progress-bar line widths
\setlength{\metropolis@progressonsectionpage@linewidth}{2pt}
\setlength{\metropolis@progressinheadfoot@linewidth}{2pt}
\setlength{\metropolis@titleseparator@linewidth}{2pt}

\RequirePackage{mathtools,multicol,amsmath,amssymb,amsthm,bm,wrapfig,cancel}

\usefonttheme{professionalfonts}
\setbeamercovered{transparent=40}

\renewcommand{\thefootnote}{\fnsymbol{footnote}}

% ==============================================================================
% 3. COLORS AND FONTS
% ==============================================================================
% --- Base colors ---
\setbeamercolor{palette primary}{use=structure, bg=structure.fg!100!black, fg=white}
\setbeamercolor{palette secondary}{use=structure, bg=structure.fg!10!white, fg=normal text.fg}
\setbeamercolor{palette tertiary}{}
\setbeamercolor{palette quaternary}{}

\setbeamercolor{frametitle}{bg=background canvas.bg, fg=normal text.fg}
\setbeamercolor{section title}{bg=background canvas.bg, fg=structure.fg}
\setbeamercolor{title}{bg=background canvas.bg, fg=structure.fg}
\setbeamercolor{conf}{bg=background canvas.bg, fg=normal text.fg}

% --- Blocks (Metropolis style customization) ---
\setbeamercolor{block title}{use=structure, fg=white, bg=structure.fg}
\setbeamercolor{block body}{use=structure, fg=normal text.fg, bg=structure.fg!10!white}

\setbeamercolor{alerted text}{fg=orange!80!black, bg=orange!15!white}
\setbeamercolor{block title alerted}{fg=white, bg=alerted text.fg}
\setbeamercolor{block body alerted}{fg=normal text.fg, bg=alerted text.bg}

\setbeamercolor{example text}{fg=green!50!black, bg=green!50!black!15!white}
\setbeamercolor{block title example}{fg=white, bg=example text.fg}
\setbeamercolor{block body example}{fg=normal text.fg, bg=example text.bg}

\setbeamercolor{blue text}{fg=blue!80!black, bg=blue!80!black!10!white}
\setbeamercolor{red text}{fg=red!60!black, bg=red!60!black!10!white}

% --- Font styles and sizes ---
\setbeamerfont{title}{series=\bfseries, size=\Large}
\setbeamerfont{frametitle}{size=\small, series=\bfseries}
\setbeamerfont{section title}{size=\Huge, series=\bfseries}
\setbeamerfont{conf}{size=\small, series=\normalfont}
\setbeamerfont{date}{size=\small, series=\normalfont}
\setbeamerfont{location}{size=\small, series=\normalfont}
\setbeamerfont{link}{size=\small, series=\normalfont}
\setbeamerfont{tnote}{size=\small, series=\normalfont}

\setbeamerfont{alerted text}{series=\bfseries}
\setbeamerfont{example text}{series=\bfseries}

% --- Lists (itemize / enumerate / description) ---
\setbeamertemplate{section in toc}[sections numbered]
\setbeamertemplate{itemize item}[triangle]
\setbeamertemplate{itemize subitem}[circle]
\setbeamertemplate{itemize subsubitem}{--}
\setbeamertemplate{blocks}[rounded][shadow=false]

\setbeamertemplate{enumerate item}[default]
\setbeamertemplate{enumerate subitem}{\insertsubenumlabel.}
\setbeamerfont{itemize/enumerate subbody}{size=\normalsize}
\setbeamerfont{itemize/enumerate subsubbody}{size=\normalsize}
\setbeamerfont{enumerate item}{series=\bfseries}
\setbeamerfont{enumerate subitem}{series=\bfseries}
\setbeamerfont{enumerate subsubitem}{series=\bfseries}
\setbeamertemplate{description item}{\textbf{\insertdescriptionitem}}

% ==============================================================================
% 4. HANDOUT MODE AND TITLE-PAGE METADATA
% ==============================================================================
% --- Handout mode: \ifhandout{<handout>}{<otherwise>} ---
\newif\ifhandoutmode
\handoutmodefalse
\mode<handout>{\handoutmodetrue}

\newcommand{\ifhandout}[2]{%
	\ifhandoutmode
		#1%
	\else
		#2%
	\fi
}

% --- Metadata: \conf[short]{long}, \location[short]{long}, \link{URL}{text} ---
\newcommand{\conf}[2][]{%
	\ifstrempty{#1}{\def\insertshortconf{#2}}{\def\insertshortconf{#1}}%
	\def\insertconf{#2}%
}
\newcommand{\location}[2][]{%
	\ifstrempty{#1}{\def\insertshortlocation{#2}}{\def\insertshortlocation{#1}}%
	\def\insertlocation{#2}%
}
% If the text is empty, the URL itself is displayed.
\newcommand{\link}[2]{%
	\def\insertlinkurl{#1}%
	\def\insertlinktext{#2}%
}
\newcommand{\tnote}[2][]{%
	\def\inserttnote{#2}%
	\def\insertshorttnote{#1}%
}

% Defaults: everything empty, so the corresponding title-page items are hidden
% unless the document sets them. (An unset \date therefore shows no date.)
\conf{}\location{}\link{}{}\date{}\subtitle{}\tnote{}

% Execute <code> only if <content> is non-empty after expansion.
% \mybeamer@ifnonempty{<content>}{<code>}
\newcommand{\mybeamer@ifnonempty}[2]{%
	\protected@edef\mybeamer@tmp{#1}%
	\ifdefempty{\mybeamer@tmp}{}{#2}%
}

% Title-page line with an icon, shown only if the content is non-empty.
% \mybeamer@titleitem{<font name>}{<icon>}{<content>}
\newcommand{\mybeamer@titleitem}[3]{%
	\mybeamer@ifnonempty{#3}{%
		\vspace{0.1cm}%
		{\usebeamerfont{#1}#2~#3\par}%
	}%
}

% ==============================================================================
% 5. SLIDE TEMPLATES (title page, footline, frame title)
% ==============================================================================
% --- Title page ---
\RequirePackage[absolute,overlay]{textpos}
\setbeamertemplate{title page}{
	\vspace{1cm}
	{\usebeamerfont{title}\inserttitle\par}
	\mybeamer@ifnonempty{\insertsubtitle}{{\usebeamerfont{subtitle}\insertsubtitle\par}}
	\vspace{0.1cm}
	\usebeamertemplate*{title separator}
	\vspace{0.1cm}
	{\usebeamerfont{author}\insertauthor\par}
	\mybeamer@titleitem{conf}{\faThList}{\insertconf}
	\mybeamer@titleitem{date}{\faCalendar*[regular]}{\insertdate}
	\mybeamer@titleitem{location}{\faMapMarker*}{\insertlocation}
	\mybeamer@ifnonempty{\insertlinkurl}{%
		\vspace{0.1cm}%
		{\usebeamerfont{link}\faLink~%
			\href{\insertlinkurl}{%
				\usebeamercolor[fg]{structure}%
				\ifdefempty{\insertlinktext}%
				{\nolinkurl{\insertlinkurl}}%
				{\underline{\insertlinktext}}%
			}\par}%
	}
	\mybeamer@ifnonempty{\inserttnote}{%
		\vspace{0.1cm}%
		{\usebeamerfont{tnote}\faStickyNote~\inserttnote\par}%
	}
	% Logo (bottom right)
	\tikz[remember picture,overlay]{%
		\node(sokendai)[anchor=south east, xshift=-0.2cm, yshift=0.2cm] at (current page.south east) {%
			\includegraphics[keepaspectratio, width=6cm]{logo_sokendai.png}};%
	}
	% Handout indicator (bottom left)
	\tikz[remember picture,overlay]{%
		\node[anchor=south west] at (current page.south west) {
			\usebeamerfont{date}\ifhandout{\texttt{COMPILE MODE: Handout}}{}};%
	}
}

% --- Footline ---
\setbeamertemplate{footline}{
	\leavevmode%
	\hbox{%
		\begin{beamercolorbox}[wd=.2\paperwidth, ht=2.25ex, dp=1ex, center]{palette primary}%
			\usebeamerfont{date in head/foot}\insertshortauthor
		\end{beamercolorbox}%
		\begin{beamercolorbox}[wd=.6\paperwidth, ht=2.25ex, dp=1ex, center]{palette secondary}%
			\usebeamerfont{date in head/foot}\insertshortconf%
		\end{beamercolorbox}%
		\begin{beamercolorbox}[wd=.2\paperwidth, ht=2.25ex, dp=1ex, center]{palette primary}%
			\usebeamerfont{date in head/foot}\insertframenumber{} / \inserttotalframenumber
		\end{beamercolorbox}%
	}%
}

% --- Frame title ---
\setbeamertemplate{frametitle}{
	\nointerlineskip%
	\begin{beamercolorbox}[wd=\paperwidth, ht=15pt, dp=5pt, sep=0pt, leftskip=0cm, left]{background canvas}%
		\makebox[.3\paperwidth][l]{\hspace{.1cm}\usebeamerfont{section in head/foot}\insertsection}%
		\begin{beamercolorbox}[wd=.7\paperwidth, ht=15pt, dp=5pt, sep=0pt, leftskip=.2cm]{palette primary}%
			\usebeamerfont{section in head/foot}\insertframetitle%
		\end{beamercolorbox}%
	\end{beamercolorbox}%
	\usebeamertemplate*{progress bar in head/foot}
}

% --- Continuation numbering for allowframebreaks: (i/n) ---
\newcounter{cont}
\setbeamertemplate{frametitle continuation}{%
	\setcounter{cont}{\beamer@endpageofframe}%
	\addtocounter{cont}{1}%
	\addtocounter{cont}{-\beamer@startpageofframe}%
	(\insertcontinuationcount/\arabic{cont})%
}

% --- Footnote rule (disabled) ---
% \renewcommand\footnoterule{}

% ==============================================================================
% 6. PACKAGE CONFIGURATION (tabularx, siunitx, highlight, icons)
% ==============================================================================
% --- tabularx: vertically centered cells ---
\RequirePackage{tabularx,multirow}
\newcolumntype{C}{>{\centering\arraybackslash}X}
\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{R}{>{\raggedleft\arraybackslash}X}
\newcolumntype{y}[1]{>{\centering\arraybackslash}m{#1}}
\renewcommand{\tabularxcolumn}[1]{m{#1}}

% --- siunitx ---
\RequirePackage{siunitx}
\sisetup{
	% Typeset numbers and units in math mode.
	% (Use "mode = match" to follow the surrounding text/math font instead.)
	% detect-all,
	mode = math,
	% Thin space between a number and its unit.
	number-unit-product = {\,},
	% Tighter spacing in math mode.
	tight-spacing = true,
	% Group the integer part in threes with a comma (from 3 digits on).
	group-separator = {,},
	group-digits = integer,
	group-minimum-digits = 3,
	% Round to 3 significant figures (e.g. 1.2345 -> 1.23) without zero padding.
	round-mode = figures,
	round-precision = 3,
	round-pad = false,
	% Ranges (\qtyrange etc.): " ~ " as the separator, unit printed once at the end.
	range-phrase = {~\text{\textasciitilde}~},
	range-units = single
}

% --- Highlighting: \hlb<overlay>{text} ---
\colorlet{emphcolor}{yellow!50!white}
\newcommand<>{\hlb}[1]{%
		\alt#2{%
			\tikz[baseline=(X.base)]{\node[fill=emphcolor, rounded corners=1pt, inner xsep=2pt, inner ysep=1pt ](X){\bfseries #1};}%
		}{%
			{#1}%
		}%
	}

% --- Icons and outlined text ---
\RequirePackage{fontawesome5}
\RequirePackage{contour}

% ==============================================================================
% 7. BIBLIOGRAPHY (biblatex)
% ==============================================================================
\RequirePackage[sorting=none, backend=biber, sortcites=true, backref=true]{biblatex}
\setbeamertemplate{bibliography item}[text]

% Ignore time-stamp fields written by Mendeley/BibDesk; otherwise every export
% changes the .bib file and triggers endless recompilation.
\DeclareSourcemap{
	\maps[datatype=bibtex]{
		\map{
			\step[fieldset=date-added, null]
			\step[fieldset=date-modified, null]
			\step[fieldset=bdsk-url-1, null]
		}
	}
}

\DefineBibliographyStrings{english}{
	andothers = {\textit{et al.}}
}

% --- Citation helpers ---
% Small font used for references on slides.
\setbeamerfont{reffont}{size=\fontsize{5pt}{0pt}\selectfont, family=\normalfont}
\newcommand{\inlinemycite}[1]{{\cite{#1} \citeauthor*{#1}(\citeyear{#1})}}
\newcommand{\nametitleyearcite}[1]{\cite{#1} \citeauthor*{#1} \citetitle*{#1} (\citeyear{#1})}

% Environment version of \citebox
\newenvironment{citeenv}%
{\noindent\begin{minipage}{\linewidth}\usebeamerfont{reffont}}%
{\end{minipage}}

% Bibliography list fonts
% \setbeamerfont{bibliography entry title}{size=\reffont, family=\rmfamily}
% \setbeamerfont{bibliography entry author}{size=\reffont, family=\rmfamily}
% \setbeamerfont{bibliography entry location}{size=\reffont, family=\rmfamily}
% \setbeamerfont{bibliography entry note}{size=\reffont, family=\rmfamily}

% ==============================================================================
% 8. TIKZ
% ==============================================================================
\RequirePackage{tikz}
% tikz-layers works with LuaLaTeX only, so it is skipped with the uplatex option.
\iftoggle{mybeamer@uplatex}{%
	\ClassWarning{mybeamer}{tikz-layers is not loaded with the uplatex option}%
}{%
	\RequirePackage{tikz-layers}%
}
\usetikzlibrary{
	positioning,                % relative node positioning
	arrows.meta,                % advanced arrow tips (Stealth, ...)
	fit,                        % grouping nodes
	calc,                       % coordinate calculations
	decorations.pathreplacing,  % braces
	decorations.pathmorphing,   % wavy lines (snake)
	shapes.geometric,           % basic shapes (diamond, ...)
	shapes.misc,                % additional shapes
	backgrounds,                % background layers
	tikzmark,                   % marking positions in the document
	overlay-beamer-styles,      % overlay-aware styles
	shapes.callouts,            % callout shapes
}

% --- Text measurement helpers ---
\newlength{\tikztextdepth}
\newlength{\tikztextheight}
\newsavebox{\tikzmeasurebox}
% Characters used to measure the line height of a cell
\newcommand{\tikzmeasurechars}{%
	ABCDEFGHIJKLMNOPQRSTUVWXYZ%
	abcdefghijklmnopqrstuvwxyz%
	0123456789%
}

% --- Styles ---
\tikzset{
	every node/.style={align=center,very thick,outer sep=0.5\pgflinewidth},
	every path/.style={very thick},
	% Boxes in the theme colors
	structure box/.style={draw=structure.fg,fill=palette secondary.bg},
	alerted box/.style={draw=alerted text.fg,fill=alerted text.bg},
	example box/.style={draw=example text.fg,fill=example text.bg},
	blue box/.style={draw=blue text.fg,fill=blue text.bg},
	red box/.style={draw=red text.fg,fill=red text.bg},
	% Cell node with a fixed line height
	cellnode/.style={%
			inner sep=0pt, outer sep=0pt, text width=.8\linewidth, align=center,
			execute at begin node={\vphantom{\tikzmeasurechars}},
		},
	% Numbered circles and cell outlines
	example circle/.style={circle,text=bg,inner sep=2pt,font=\bfseries,fill=example text.fg},
	alerted circle/.style={circle,text=bg,inner sep=2pt,font=\bfseries,fill=alerted text.fg},
	example cell fit/.style={draw=example text.fg,rounded corners,inner ysep=2pt,inner xsep=1pt},
	alerted cell fit/.style={draw=alerted text.fg,rounded corners,inner ysep=2pt,inner xsep=1pt},
}

% --- Overlay environment: zero-height box for remember-picture drawings ---
\newsavebox{\tikzoverlaybox}
\newenvironment{tikzoverlay}[1][]
{\par\nointerlineskip
	\vbox to 0pt\bgroup\tikzpicture[remember picture,overlay,#1]}
{\endtikzpicture\vss\egroup\par\nointerlineskip}

% ==============================================================================
% 9. TEXT MACROS AND ICONS
% ==============================================================================
\newcommand{\header}[2]{{\usebeamercolor[fg]{structure}#1}\hspace{3pt}\textbf{#2}}
\newcommand{\separator}{{\color{structure.fg}\rule{\linewidth}{1.5pt}}\par}

% Overlay-aware emphasis commands
\newcommand<>{\myexample}[1]{%
		\alt#2{%
			\ifmmode%
			{\usebeamercolor[fg]{example text}\bm{#1}}%
			\else%
			{\usebeamerfont{example text}\usebeamercolor[fg]{example text}#1}%
			\fi%
		}{%
			{#1}%
		}%
	}
\renewcommand<>{\alert}[1]{%
		\alt#2{%
			\ifmmode%
			{\usebeamercolor[fg]{alerted text}\bm{#1}}%
			\else%
			{\usebeamerfont{alerted text}\usebeamercolor[fg]{alerted text}#1}%
			\fi%
		}{%
			{#1}%
		}%
	}
\newcommand<>{\myblue}[1]{%
		\alt#2{%
			{\usebeamerfont{example text}\usebeamercolor[fg]{blue text}#1}%
		}{%
			{#1}%
		}%
	}
\newcommand<>{\myred}[1]{%
		\alt#2{%
			{\usebeamerfont{example text}\usebeamercolor[fg]{red text}#1}%
		}{%
			{#1}%
		}%
	}

% Math helpers
\everymath{\displaystyle}
\newcommand{\abs}[1]{\left\lvert#1\right\rvert}
\newcommand{\forallup}{{}^\forall}
\newcommand{\existsup}{{}^\exists}

% Misc and status icons
\newcommand{\code}[1]{\texttt{#1}}
\newcommand{\cmark}{{\usebeamercolor[fg]{example text}{\faCheckCircle}}}
\newcommand{\xmark}{{\usebeamercolor[fg]{alerted text}{\faTimesCircle}}}
\newcommand{\mmark}{{\color{gray!90}{\faMinusCircle}}}
\newcommand{\ck}{{\usebeamercolor[fg]{example text}{\faCheck}}}
\newcommand{\xk}{{\usebeamercolor[fg]{alerted text}{\faTimes}}}
\newcommand{\exclamation}{{\usebeamercolor[fg]{alerted text}{\faExclamationTriangle}}}

\endinput
