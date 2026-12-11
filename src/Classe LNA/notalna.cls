\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{notalna}[2026/12/08 v2.0 Classe para Notas Tecnicas do LNA]

% --- Opções via kvoptions ---
\RequirePackage{kvoptions}
\SetupKeyvalOptions{
  family=notalna,
  prefix=notalna@
}

\newif\ifnotalna@ingles
\notalna@inglesfalse

\DeclareVoidOption{portugues}{\notalna@inglesfalse}
\DeclareVoidOption{ingles}{\notalna@inglestrue}
\DeclareVoidOption{english}{\notalna@inglestrue}

\DeclareStringOption[1]{autores}
\DeclareStringOption[3]{revisores}

\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessKeyvalOptions*

\ifnum\notalna@revisores=2\relax
\else\ifnum\notalna@revisores=3\relax
  \else
    \ClassError{notalna}{Numero de revisores invalido (\notalna@revisores)}{Use revisores=2 ou revisores=3.}
  \fi\fi

% --- Classe base ---
\LoadClass[a4paper,12pt]{article}

% --- Codificação e idioma ---
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}

\ifnotalna@ingles
  \RequirePackage[brazil,english]{babel}
\else
  \RequirePackage[english,brazil]{babel}
\fi

% --- Fonte institucional Fira Sans ---
\RequirePackage[sfdefault]{FiraSans}
\renewcommand{\familydefault}{\sfdefault}

% --- Pacotes gerais e tipografia ---
\RequirePackage{amssymb,amsmath}
\RequirePackage{indentfirst}
\RequirePackage{graphicx}
\graphicspath{{./Fig/}}
\RequirePackage[final]{pdfpages}
\RequirePackage{xcolor}
\RequirePackage[normalem]{ulem}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{setspace}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{csquotes}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}

\setlength{\parindent}{1.25cm}

% --- Legendas e numeração ---
\RequirePackage[
  format=hang,
  font=small,
  labelfont=bf
]{caption}
\captionsetup[figure]{width=.8\linewidth}
\RequirePackage{subcaption}

\counterwithin{table}{section}
\counterwithin{figure}{section}
\setcounter{secnumdepth}{5}
\setcounter{tocdepth}{5}

% --- Geometria da página ---
\RequirePackage[
  a4paper,
  left=3cm,
  right=2.5cm,
  top=2cm,
  bottom=2.5cm,
  head=1.5cm,
  headsep=.5cm,
  includeheadfoot
]{geometry}

% --- Listas de descrição ---
\setlist[description]{%
  topsep=30pt,
  itemsep=5pt,
}

% --- Bibliografia (biblatex + biber) ---
\RequirePackage[
  style=abnt,
  backref=true,
  backend=biber,
  citecounter=true,
  backrefstyle=three,
  url=true,
  maxbibnames=99,
  mincitenames=1,
  maxcitenames=3,
  hyperref=true,
  giveninits=true,
  uniquename=false,
  scbib=false,
  indent=true,
  justify=true,
  noslsn,
  repeatfields,
  uniquelist=false
]{biblatex}

\RequirePackage{xpatch}
\xpatchbibmacro{name:andothers}{%
  \bibstring{andothers}%
}{%
  \bibstring[\emph]{andothers}%
}{}{}

% --- Acrônimos de periódicos da AAS ---
\newcommand\aj{Astronomical Journal}
\newcommand\psj{Planetary Science Journal}
\newcommand\araa{Annual Review of Astron and Astrophys}
\newcommand\apj{Astrophysical Journal}
\newcommand\apjl{Astrophysical Journal, Letters}
\newcommand\apjs{Astrophysical Journal, Supplement}
\newcommand\ao{Applied Optics}
\newcommand\apss{Astrophysics and Space Science}
\newcommand\aap{Astronomy and Astrophysics}
\newcommand\aapr{Astronomy and Astrophysics Reviews}
\newcommand\aaps{Astronomy and Astrophysics, Supplement}
\newcommand\azh{Astronomicheskii Zhurnal}
\newcommand\baas{Bulletin of the American Astronomical Society}
\newcommand\icarus{Icarus}
\newcommand\jaavso{The Journal of the American Association of Variable Star Observers}
\newcommand\jrasc{Journal of the Royal Astronomical Society of Canada}
\newcommand\memras{Memoirs of the Royal Astronomical Society}
\newcommand\mnras{Monthly Notices of the Royal Astronomical Society}
\newcommand\pra{Physical Review A: General Physics}
\newcommand\prb{Physical Review B: Solid State}
\newcommand\prc{Physical Review C}
\newcommand\prd{Physical Review D}
\newcommand\pre{Physical Review E}
\newcommand\prl{Physical Review Letters}
\newcommand\pasp{Publications of the American Society of the Pacific}
\newcommand\pasj{Publications of the Astronomical Society of Japan}
\newcommand\qjras{Quarterly Journal of the Royal Astronomical Society}
\newcommand\skytel{Sky and Telescope}
\newcommand\solphys{Solar Physics}
\newcommand\sovast{Soviet Astronomy}
\newcommand\ssr{Space Science Reviews}
\newcommand\zap{Zeitschrift fuer Astrophysik}
\newcommand\nat{Nature}
\newcommand\iaucirc{IAU Circulars}
\newcommand\aplett{Astrophysics Letters}
\newcommand\apspr{Astrophysics Space Physics Research}
\newcommand\bain{Bulletin Astronomical Institute of the Netherlands}
\newcommand\fcp{Fundamental Cosmic Physics}
\newcommand\gca{Geochimica Cosmochimica Acta}
\newcommand\grl{Geophysics Research Letters}
\newcommand\jcp{Journal of Chemical Physics}
\newcommand\jgr{Journal of Geophysics Research}
\newcommand\jqsrt{Journal of Quantitative Spectroscopy and Radiative Transfer}
\newcommand\nphysa{Nuclear Physics A}
\newcommand\physrep{Physics Reports}
\newcommand\physscr{Physica Scripta}
\newcommand\planss{Planetary Space Science}
\newcommand\procspie{Proceedings of the SPIE}
\newcommand\actaa{Acta Astronomica}
\newcommand\caa{Chinese Astronomy and Astrophysics}
\newcommand\cjaa{Chinese Journal of Astronomy and Astrophysics}
\newcommand\jcap{Journal of Cosmology and Astroparticle Physics}
\newcommand\na{New Astronomy}
\newcommand\nar{New Astronomy Review}
\newcommand\pasa{Publications of the Astron. Soc. of Australia}
\newcommand\rmxaa{Revista Mexicana de Astronomia y Astrofisica}
\newcommand\maps{Meteoritics and Planetary Science}
\newcommand\aas{American Astronomical Society Meeting Abstracts}
\newcommand\dps{American Astronomical Society/Division for Planetary Sciences Meeting Abstracts}

% --- Macros internas de metadados ---
\newcommand{\notalna@titulo}{T\'itulo da Nota T\'ecnica}
\newcommand{\notalna@autor}{Autor Principal}
\newcommand{\notalna@autorDois}{}
\newcommand{\notalna@autorTres}{}
\newcommand{\notalna@autorQuatro}{}
\newcommand{\notalna@filiacao}{Laborat\'orio Nacional de Astrof\'isica -- LNA/MCTI}
\newcommand{\notalna@email}{}
\newcommand{\notalna@codigo}{LNA/NT/202X-z}
\newcommand{\notalna@data}{\today}
\newcommand{\notalna@revisorUm}{}
\newcommand{\notalna@revisorDois}{}
\newcommand{\notalna@revisorTres}{}
\newcommand{\notalna@resumo}{}
\newcommand{\notalna@abstract}{}
\newcommand{\notalna@palavraschave}{}

% --- Comandos públicos de preâmbulo ---
\renewcommand{\title}[1]{\renewcommand{\notalna@titulo}{#1}}
\renewcommand{\author}[1]{\renewcommand{\notalna@autor}{#1}}
\renewcommand{\date}[1]{\renewcommand{\notalna@data}{#1}}

\newcommand{\autor}[1]{\renewcommand{\notalna@autor}{#1}}
\newcommand{\segundoautor}[1]{\renewcommand{\notalna@autorDois}{#1}}
\newcommand{\terceiroautor}[1]{\renewcommand{\notalna@autorTres}{#1}}
\newcommand{\quartoautor}[1]{\renewcommand{\notalna@autorQuatro}{#1}}

\newcommand{\filiacao}[1]{\renewcommand{\notalna@filiacao}{#1}}
\newcommand{\email}[1]{\renewcommand{\notalna@email}{#1}}
\newcommand{\codigo}[1]{\renewcommand{\notalna@codigo}{#1}}

\newcommand{\revisores}[3]{%
  \renewcommand{\notalna@revisorUm}{#1}%
  \renewcommand{\notalna@revisorDois}{#2}%
  \renewcommand{\notalna@revisorTres}{#3}%
}
\newcommand{\revisorum}[1]{\renewcommand{\notalna@revisorUm}{#1}}
\newcommand{\revisordois}[1]{\renewcommand{\notalna@revisorDois}{#1}}
\newcommand{\revisortres}[1]{\renewcommand{\notalna@revisorTres}{#1}}

\newcommand{\resumo}[1]{\renewcommand{\notalna@resumo}{#1}}
\renewcommand{\abstract}[1]{\renewcommand{\notalna@abstract}{#1}}
\newcommand{\palavraschave}[1]{\renewcommand{\notalna@palavraschave}{#1}}

% --- Estilos de página ---
\fancypagestyle{capa}{%
  \fancyhf{}%
  \rhead{\includegraphics[scale=.22]{marca_LNA_horiz_grad_nome_pos_RGB.pdf}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{contracapa}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{normal}{%
  \fancyhf{}%
  \rhead{\includegraphics[scale=.22]{marca_LNA_horiz_grad_nome_pos_RGB.pdf}}%
  \lfoot{\notalna@titulo}%
  \rfoot{\small\thepage}%
  \renewcommand{\headrulewidth}{1pt}%
  \renewcommand{\footrulewidth}{1pt}%
}

% --- Formatação dos autores conforme opção autores=1..4 ---
\newcommand{\notalna@listaAutores}{%
  \ifnum\notalna@autores=1
    \notalna@autor
  \else\ifnum\notalna@autores=2
      \notalna@autor\ \, \&\ \notalna@autorDois
    \else\ifnum\notalna@autores=3
        \notalna@autor, \notalna@autorDois\ \, \&\ \notalna@autorTres
      \else\ifnum\notalna@autores=4
          \notalna@autor, \notalna@autorDois, \notalna@autorTres\ \, \&\ \notalna@autorQuatro
        \else
          \ClassError{notalna}{Numero de autores invalido (\notalna@autores)}{Use autores=1, 2, 3 ou 4.}
        \fi\fi\fi\fi
}

\newcommand{\notalna@listaAutoresfiliacao}{%
  \ifnum\notalna@autores=1
    \notalna@autor\textsuperscript{1}
  \else\ifnum\notalna@autores=2
      \notalna@autor\textsuperscript{1}\ \, \&\ \notalna@autorDois
    \else\ifnum\notalna@autores=3
        \notalna@autor\textsuperscript{1}, \notalna@autorDois\ \, \&\ \notalna@autorTres
      \else\ifnum\notalna@autores=4
          \notalna@autor\textsuperscript{1}, \notalna@autorDois, \notalna@autorTres\ \, \&\ \notalna@autorQuatro
        \else
          \ClassError{notalna}{Numero de autores invalido (\notalna@autores)}{Use autores=1, 2, 3 ou 4.}
        \fi\fi\fi\fi
}

% --- Comando da Capa ---
\newcommand{\makecapa}{%
  \thispagestyle{capa}%
  \hfill\vspace{2cm}%
  \begin{center}
    \ifnotalna@ingles
    {\Large Technical Notes of the National Laboratory of Astrophysics}\par
    \else
    {\Large Notas T\'ecnicas do Laborat\'orio Nacional de Astrof\'isica}\par
    \fi
    \vspace{6cm}
    {\LARGE \textbf{\notalna@titulo}}\par
    \hfill\vspace{1cm}\par
    {\large \notalna@listaAutores}\par
    \vfill

    {\Large \notalna@codigo}\par

    {\Large \notalna@data}\par
  \end{center}
  \newpage
}

% --- Comando da Contracapa ---
\newcommand{\makecontracapa}{%
  \thispagestyle{normal}%
  \newpage
  \begin{center}
    \hfill\vspace{1cm}\par
    {\Large \textbf{\notalna@titulo}}\par
    \hfill\vspace{.5cm}\par
    {\large \notalna@listaAutoresfiliacao}\par
    \hfill\vspace{.5cm}\par
    \(^1\)\textit{\notalna@filiacao, \notalna@email}\par
    \vspace{1.5cm}
    \ifnotalna@ingles
      \begin{minipage}{15cm}
        \textbf{Abstract:} \notalna@abstract.%
      \end{minipage}\par
      \vspace{1.5cm}
      \begin{minipage}{15cm}
        \textbf{Resumo:} \notalna@resumo.%
      \end{minipage}\par
      \vspace{1.5cm}
      \begin{minipage}{15cm}
        \textbf{Keywords/Palavras-chave:} \notalna@palavraschave.%
      \end{minipage}\par
      \vspace{1.5cm}
      \begin{minipage}{15cm}
        \textbf{Submitted in:} \notalna@data.%
      \end{minipage}\par
      \vspace{1cm}\par
      \begin{minipage}{15cm}
        \textbf{Revised by:}\\[0.2cm]
        {\raggedright
          \renewcommand{\arraystretch}{1.0}%
          \begin{tabular}{ll}
            \hspace{.8cm} &                        \\
            \hspace{.8cm} & {\notalna@revisorUm}   \\
            \hspace{.8cm} &                        \\
            \hspace{.8cm} & {\notalna@revisorDois} \\
            \ifnum\notalna@revisores=3
              \hspace{.8cm} &                        \\
              \hspace{.8cm} & {\notalna@revisorTres} \\
            \fi
          \end{tabular}\par}
      \end{minipage}
    \else
      \begin{minipage}{15cm}
        \textbf{Resumo:} \notalna@resumo.%
      \end{minipage}\par
      \vspace{1.5cm}
      \begin{minipage}{15cm}
        \textbf{Abstract:} \notalna@abstract.%
      \end{minipage}\par
      \vspace{1.5cm}
      \begin{minipage}{15cm}
        \textbf{Palavras-chave/\textit{Keywords}:} \notalna@palavraschave.%
      \end{minipage}\par
      \vspace{1.5cm}
      \begin{minipage}{15cm}
        \textbf{Submetido em:} \notalna@data.%
      \end{minipage}\par
      \vspace{1cm}\par
      \begin{minipage}{15cm}
        \textbf{Revisado por:}\\[0.2cm]
        {\raggedright
          \renewcommand{\arraystretch}{1.0}%
          \begin{tabular}{ll}
            \hspace{.8cm} &                        \\
            \hspace{.8cm} & {\notalna@revisorUm}   \\
            \hspace{.8cm} &                        \\
            \hspace{.8cm} & {\notalna@revisorDois} \\
            \ifnum\notalna@revisores=3
              \hspace{.8cm} &                        \\
              \hspace{.8cm} & {\notalna@revisorTres} \\
            \fi
          \end{tabular}\par}
      \end{minipage}
    \fi
  \end{center}
  \newpage
}

% --- Ambiente de acrônimos e definições ---
\newenvironment{acronimos}{%
  \ifnotalna@ingles
    \section*{Acronyms and definitions}
    \addcontentsline{toc}{section}{Acronyms and definitions}
  \else
    \section*{Acr\^onimos e defini\c{c}\~oes}
    \addcontentsline{toc}{section}{Acr\^onimos e defini\c{c}\~oes}
  \fi
  \noindent
  \renewcommand{\arraystretch}{1.25}%
  \begin{tabular}{@{}p{0.12\linewidth}p{0.84\linewidth}@{}}
}{%
  \end{tabular}%
}

% --- Comando para imprimir referências ---
\newcommand{\printreferencias}{%
  \renewcommand{\baselinestretch}{1}%
  \setlength\bibitemsep{12pt}%
  \ifnotalna@ingles
    \printbibliography[heading=bibintoc,title={References}]
  \else
    \printbibliography[heading=bibintoc,title={Refer\^encias}]
  \fi
}

% --- hyperref por último ---
\RequirePackage[final,colorlinks]{hyperref}

\AtBeginDocument{%
  \hypersetup{
    debug=false,
    linkcolor=blue,
    citecolor=blue,
    urlcolor=magenta,
    bookmarksopen=true,
    pdftitle={\notalna@titulo},
    pdfauthor={\notalna@autor},
    pdfsubject={\notalna@codigo},
    pdfkeywords={\notalna@palavraschave}
  }%
}