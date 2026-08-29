\def\filename{uftpibic.dtx}
\def\fileversion{v2.0.0}
\def\filedate{2018/20/03}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass {uftpibic} [\filedate\ \fileversion\ Classe personalizada para projetos de pesquisa PIBIC e PIVIC da UFT]

\def\@@ptsize{12pt}
\DeclareOption{10pt}{\def\@@ptsize{10pt}}
\DeclareOption{11pt}{\def\@@ptsize{11pt}}
\DeclareOption{12pt}{\def\@@ptsize{12pt}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions \relax
\LoadClass[oneside,\@@ptsize]{book}

\RequirePackage{enumitem}
\RequirePackage{indentfirst}
\RequirePackage[sharp]{easylist}
\RequirePackage[normalem]{ulem}
% --------------- A codificação de fonte T1 é uma codificação de 8 bits e utiliza fontes que têm 256 glifos
\RequirePackage[T1]{fontenc}
% --------------- Idioma da texto, a acentuação pode ser escrita normalmente
\RequirePackage[english,brazil]{babel}
% --------------- Codificação do arquivo
\RequirePackage[utf8]{inputenc}
% --------------- Este pacote pode desativar toda a hifenização ou ativar a hifenização de fontes não-alfabéticos ou monoespaçadas.
\RequirePackage{hyphenat}
% --------------- Cabeçalho e rodapé
%\RequirePackage{fancyhdr}
% --------------- Utilização de cores
\RequirePackage{xcolor}
\definecolor{azul}{RGB}{000,074,128}
\definecolor{verde}{RGB}{000,133,119}
\definecolor{amarelo}{RGB}{253,185,019}
\definecolor{cinza}{RGB}{102,102,102}
\definecolor{cinza2}{RGB}{211,211,211}
\definecolor{preto}{RGB}{0,0,0}
\definecolor{branco}{RGB}{255,255,255}
\definecolor{cortexto}{RGB}{255,255,255}
\definecolor{cor}{RGB}{102,102,102}

% --------------- Margens
\RequirePackage[a4paper,top=5cm,bottom=2cm,left=2cm,right=2cm,headsep=3.2cm]{geometry} 

\geometry{
a4paper,
top=5cm,
bottom=2cm,
left=2cm,
right=2cm,
headheight=4cm,
headsep=0.5cm
}
\RequirePackage{pdfpages}
% --------------- Utilização da marca d'agua
\RequirePackage{wallpaper}  
% --------------- Usamos arquivos pdf/png como figuras
\RequirePackage{graphicx}
\RequirePackage{ae}
\RequirePackage{booktabs}
\RequirePackage{setspace}
\RequirePackage{ltxcmds}
\RequirePackage{etoolbox}
\RequirePackage{lastpage}
\RequirePackage{eqparbox}
\RequirePackage{amsfonts,amsthm,amsopn,amssymb,latexsym}
% --------------- Formatação das captions de figuras e tabelas
\RequirePackage[labelfont=bf,textfont=bf,labelsep=endash, singlelinecheck=false,justification=centering]{caption}
%\RequirePackage{newtxmath,newtxtext}
% --------------- Links em preto
\RequirePackage[pdftex,unicode=true,plainpages=false,pdfpagelabels,pagebackref,colorlinks=true,citecolor=black,linkcolor=black,urlcolor=blue,filecolor=black,bookmarksopen=true]{hyperref}
% --------------- soluciona o problema com o hyperref e capitulos
\RequirePackage[all]{hypcap}
\RequirePackage[nottoc,numbib]{tocbibind}
\RequirePackage{helvet}

\RequirePackage{lineno}

% --------------- Utilização de comandos básicos como \ifthenelse
\RequirePackage{ifthen}
% --------------- Garantir que dois ou mais blocos de texto ocupam o mesmo espaço horizontal na página.
\RequirePackage{eqparbox}
% --------------- Utilizado para construir a capa e folha de rosto
\RequirePackage{tabularx}

\RequirePackage[section]{placeins}
\RequirePackage[titles]{tocloft}

\RequirePackage[pagestyles]{titlesec} 
\RequirePackage{chngcntr}
\counterwithout{equation}{chapter}
\counterwithout{figure}{chapter}
\counterwithout{table}{chapter}

\renewcommand{\cftfigpresnum}{Figura }
\renewcommand{\cftfignumwidth}{5em}
\renewcommand{\cftfigaftersnum}{     -- }

\renewcommand{\cfttabpresnum}{Tabela }
\renewcommand{\cfttabnumwidth}{5em}
\renewcommand{\cfttabaftersnum}{     -- }

\newcommand{\mybox}[1]{\par\noindent\colorbox{cor}
{\parbox{\textwidth-2\fboxsep\relax}{\color{cortexto}\centering #1}}}

\renewcommand\title[1]{%
  \global\def\local@title{#1}%
}

\newcommand\reporttype[1]{%
  \ifthenelse{\equal{#1}{F}}
    {\global\def\local@reporttype{Final}}
    {\global\def\local@reporttype{Parcial}}
}

\newcommand\projecttype[1]{%
  \ifthenelse{\equal{#1}{bolsa}}
    {\global\def\local@projecttype{PIBIC}}
    {\global\def\local@projecttype{PIVIC}}
}

\newcommand\address[1]{%
  \global\def\local@address{#1}%
}

\newcommand\datainicio[1]{%
  \global\def\local@datainicio{#1}%
}

\newcommand\dataconclusao[1]{%
  \global\def\local@dataconclusao{#1}%
}

\newcommand\cep[1]{%
  \global\def\local@cep{#1}%
}

\newcommand\phone[1]{%
  \global\def\local@phone{#1}%
}

\newcommand\mail[1]{%
  \global\def\local@mail{#1}%
}

\newcommand\department[1]{%
  \global\def\local@department{#1}%
}

\newcommand\city[1]{%
  \global\def\local@city{#1}%
}

\newcommand\campus[1]{%
  \global\def\local@campus{#1}%
}

\newcommand\local[1]{%
  \global\def\local@local{#1}%
}

\newcommand\area[1]{%
  \global\def\local@area{#1}%
}

\newcommand\grupo[1]{%
  \global\def\local@grupo{#1}%
}

\newcommand\financiamento[1]{%
  \global\def\local@financiamento{#1}%
}

\newcounter{keywords}
\newcommand\keyword[1]{%
  \global\@namedef{uftKeyword:\expandafter\the\c@keywords}{#1}
  \global\addtocounter{keywords}{1}
}

\newcounter{equipe}
\newcommand\equipeexecutora[2]{%
  \global\@namedef{uftNome:\expandafter\the\c@equipe}{#1}
  \global\@namedef{uftCategoria:\expandafter\the\c@equipe}{#2}
  \global\addtocounter{equipe}{1}
}

\renewcommand\date[3]{%
  \day=#1
  \month=#2
  \year=#3
}

\newcommand\monthname{\ifcase\month\or
  Janeiro\or Fevereiro\or Mar{\c c}o\or Abril\or Maio\or Junho\or
  Julho\or Agosto\or Setembro\or Outubro\or Novembro\or Dezembro\fi}

\newcommand\global@monthname{\ifcase\month\or
  Janeiro\or Fevereiro\or Mar{\c c}o\or Abril\or Maio\or Junho\or
  Julho\or Agosto\or Setembro\or Outubro\or Novembro\or Dezembro\fi}

% ------------------------------------------------------------------------------------------------------ %
\newcommand\local@advisorstring{Orientador}
\newcommand\local@coadvisorstring{Coorientador}
\newcommand\foreign@advisorstring{Advisor}

\newcount\@advisor\@advisor0
\newcommand\advisor[4]{%
  \global\@namedef{uftAdvisorTitle:\expandafter\the\@advisor}{#1}
  \global\@namedef{uftAdvisorName:\expandafter\the\@advisor}{#2}
  \global\@namedef{uftAdvisorSurname:\expandafter\the\@advisor}{#3}
  \global\@namedef{uftAdvisorDegree:\expandafter\the\@advisor}{#4}
  \global\advance\@advisor by 1
  \ifnum\@advisor>1
    \renewcommand\local@coadvisorstring{Coorientador}
    \renewcommand\foreign@advisorstring{Advisors}
  \fi
}



\renewcommand\maketitle{
\newpage
\pagestyle{plain}


 
\setstretch{1}\selectfont
\begin{center}
\mybox{\MakeUppercase{\bf\local@title}} %\vspace{.25cm}
\end{center}

{\bf Nome do Aluno}: \@authname\ \@authsurn \par
{\bf Curso}: \local@department \par

\nohyphens{%
    \count1=0
    %\toks@={}
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
       {\bf\local@advisorstring}: \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \else
        {\bf\local@coadvisorstring}: \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \fi
    \advance\count1 by 1} \par
}


%{\bf campus}: \local@campus \par
%\MakeUppercase{\bf local de execução}: \local@local\par
%\MakeUppercase{\bf grande área do conhecimento}: \local@area \par \vspace{.75cm}
%\MakeUppercase{\bf fontes de financiamento}: \local@financiamento \par
%\MakeUppercase{\bf nome do grupo de pesquisa}: \local@grupo \par
{\bf Palavras-chave}: \count1=0 \count2=1
\@whilenum \count1<\value{keywords} \do {%
    \ifnum\count2=\value{keywords}
        \csname uftKeyword:\the\count1 \endcsname.
    \else
        \csname uftKeyword:\the\count1 \endcsname,
    \fi
        \advance\count1 by 1
        \advance\count2 by 1}\par
% \MakeUppercase{\bf equipe executora}: \par

% \def\xyz{\par}
% \begin{tabularx}{16cm}[b]{p{11cm}p{5cm}}
% \hline{\bf Nome} & {\bf Categoria} \\ \hline
% \toks@={}
% \count1=0 
% \@whilenum \count1<\value{equipe} \do {%
% \ifcase\count1 % same as \ifnum0=\count1
%           \toks@=\expandafter{\csname uftNome:\the\count1%
%           \expandafter\endcsname\expandafter\space%
%           \expandafter&\expandafter\space
%           \csname uftCategoria:\the\count1\endcsname\\}
%         \else
%           \toks@=\expandafter\expandafter\expandafter{%
%             \expandafter\the\expandafter\toks@
%             %\expandafter&\expandafter\space
%             \csname uftNome:\the\count1\expandafter\endcsname%
%             \expandafter&\expandafter\space
%             \expandafter\space\csname uftCategoria:\the\count1\endcsname\\
%           }%
%         \fi
%         \advance\count1 by 1}
% \the\toks@
% \hline
% \end{tabularx}

% \par \vspace{.75cm}

% {\bf GRANDES ÁREAS DO CONHECIMENTO DA UFT: \par \vspace{.75cm}
% %CIÊNCIAS AGRÁRIAS \par
% %CIÊNCIAS BIOLÓGICAS E DA SAÚDE \par
% CIÊNCIAS EXATAS E DA TERRA \par
% %CIÊNCIAS HUMANAS, SOCIAIS APLICADAS E LETRAS \par 
% } 

\setstretch{1.5}\selectfont
}

\newcommand{\colorsection}[2]{%
\ifcase#1
  \colorbox{cor}{\parbox{\dimexpr\textwidth-2\fboxsep}{\color{cortexto}\MakeUppercase{#2}}}
\else
  \colorbox{cor}{\parbox{\dimexpr\textwidth-2\fboxsep}{\color{cortexto}\centering\MakeUppercase{#2}}}
 \fi}
\renewcommand{\thechapter}{\arabic{chapter}}
\titleformat{\chapter}		
  {\bf}
  {}
  {-5pt}
  {\colorsection\thechapter}
\titlespacing*{\chapter}{0pt}{-20pt}{\baselineskip}


\newcommand{\colorsectionss}[2]{%
  \colorbox{cor}{\parbox{\dimexpr\textwidth-2\fboxsep}{\color{cortexto} #1~--~#2}}}
%\renewcommand{\thesection}{\arabic{section}}
\titleformat{\section}[display]
  {\bf}
  {}
  {-5pt}
  {\colorsectionss\thesection}
\titlespacing*{\section}{0pt}{0pt}{\baselineskip}


\renewpagestyle{plain}{%
\sethead{}{
\noindent
\begin{minipage}{.85\textwidth}
\begin{minipage}{.1\textwidth}
\includegraphics[scale=.2]{logos/Caninde}\vspace{-2cm}
\end{minipage}
\begin{flushright}\renewcommand{\familydefault}{\sfdefault}\normalfont
UNIVERSIDADE FEDERAL DO {\bf TOCANTINS} \vspace{-.4\baselineskip} \\
PRÓ-REITORIA DE {\bf PESQUISA E PÓS-GRADUAÇÃO} \vspace{-.4\baselineskip} \\
COORDENAÇÃO DE {\bf INICIAÇÃO CIENTÍFICA} \vspace{-.4\baselineskip}\\
\noindent\makebox[\linewidth]{\rule{\textwidth}{.5pt}}\vspace{-.4\baselineskip}\\
\footnotesize\fontfamily{phv}\fontseries{mc}\selectfont
\local@address\ | \local@cep\ | \local@city /TO \vspace{-.4\baselineskip} \\
\local@phone\ | www.uft.edu.br | \local@mail 
\end{flushright}
\end{minipage}% This must go next to `\end{minipage}`
\begin{minipage}{.18\textwidth}
\centering
\includegraphics[scale=.3]{logos/logouft}
\end{minipage}
}{}
  \setfoot{}{}{\thepage}%
  
}
\AtEndDocument{\thispagestyle{plain}}
%\pagestyle{plain}

\tolerance=1
\emergencystretch=\maxdimen
\hyphenpenalty=10000
\hbadness=10000

\setlength{\parindent}{0cm}
\setstretch{1.5}\selectfont

   \def\l@chapter#1#2{\pagebreak[3]
     \vskip 0.0em plus 0pt 
    \@tempdima .65cm
\begingroup
    \def\numberline##1{\hb@xt@\@tempdima{##1~--\hfil}}%<------ this line added
     \parindent \z@ \rightskip \@pnumwidth 
     \bfseries
     \leavevmode     
    \uppercase{#1}\hfil \cftdotfill{\cftdotsep} \hbox to\@pnumwidth{\hss #2}\medskip\par
 \endgroup}

% ------------------------------------------------------------------------------------------------------ %
% Autores e afiliações (com numeração em sobrescrito + nota de rodapé)
% ------------------------------------------------------------------------------------------------------ %
\newcounter{numafiliacoes}
\newcommand\affiliation[2]{%
  % #1 = chave (identificador interno, ex: uft) | #2 = texto da afiliação
  \refstepcounter{numafiliacoes}%
  \expandafter\gdef\csname uftAfilTexto:#1\endcsname{#2}%
  \expandafter\xdef\csname uftAfilNum:#1\endcsname{\thenumafiliacoes}%
  \expandafter\gdef\csname uftAfilTextoNum:\thenumafiliacoes\endcsname{#2}%
}

\newcounter{numautores}
\renewcommand\author[3][]{%
  % uso: \author[chave1,chave2]{Nome}{Sobrenome}  (as chaves são opcionais)
  \refstepcounter{numautores}%
  \expandafter\gdef\csname uftAutorNome:\thenumautores\endcsname{#2}%
  \expandafter\gdef\csname uftAutorSobrenome:\thenumautores\endcsname{#3}%
  \expandafter\gdef\csname uftAutorAfil:\thenumautores\endcsname{#1}%
  % compatibilidade com opções antigas (report/professor), que usam \@authname/\@authsurn de um único autor
  \global\def\@authname{#2}%
  \global\def\@authsurn{#3}%
}

\newcommand{\uftimprimirsobrescrito}[1]{%
  \begingroup
  \edef\uft@chaves{#1}%
  \def\uft@primeiro{sim}%
  \ifx\uft@chaves\@empty\else
    \textsuperscript{\uft@imprimirchaves{\uft@chaves}}%
  \fi
  \endgroup
}
\def\uft@imprimirchaves#1{%
  \@for\uft@chave:=#1\do{%
    \ifx\uft@primeiro\@empty,\fi
    \csname uftAfilNum:\uft@chave\endcsname
    \gdef\uft@primeiro{}%
  }%
}

\newcommand{\imprimirautores}{%
  \count1=1
  \@whilenum \count1<\numexpr\value{numautores}+1\relax \do{%
    \csname uftAutorNome:\the\count1\endcsname\
    \csname uftAutorSobrenome:\the\count1\endcsname
    \uftimprimirsobrescrito{\csname uftAutorAfil:\the\count1\endcsname}%
    \ifnum\count1<\value{numautores}\\\fi
    \advance\count1 by 1
  }\par
}

\newcommand{\imprimirafiliacoes}{%
  \ifnum\value{numafiliacoes}>0
    \count1=1
    \renewcommand{\thefootnote}{\arabic{footnote}}%
    \@whilenum \count1<\numexpr\value{numafiliacoes}+1\relax \do{%
      \footnotetext[\the\count1]{\csname uftAfilTextoNum:\the\count1\endcsname}%
      \advance\count1 by 1
    }%
  \fi
}

\newcommand\term[2]{
  \global\def\@termyear{#1}
  \global\def\@termnumber{#2}
}

\DeclareOption{report}{

\addto\captionsbrazil{\renewcommand{\bibname}{Bibliografia}}

\newgeometry{top=5cm,bottom=3cm,left=2cm,right=2cm,headsep=3.2cm} 

\colorlet{cor}{branco}
\colorlet{cortexto}{preto}

\renewpagestyle{plain}{%
\sethead{}{
\begin{minipage}{.85\textwidth}
\begin{minipage}{.1\textwidth}
\includegraphics[scale=.2]{logos/Caninde}\vspace{-1.5cm}
\end{minipage}
\begin{flushright}\renewcommand{\familydefault}{\sfdefault}\setstretch{1.5}\normalfont
UNIVERSIDADE FEDERAL DO TOCANTINS \vspace{-.4\baselineskip} \\
PRÓ-REITORIA DE PESQUISA E PÓS-GRADUAÇÃO \vspace{-.4\baselineskip} \\
PROGRAMA INSTITUCIONAL DE BOLSAS DE INICIAÇÃO CIENTÍFICA \vspace{-.6\baselineskip}\\
\noindent\makebox[\linewidth]{\rule{\textwidth}{.5pt}}\vspace{-.4\baselineskip}\\
\footnotesize\fontfamily{phv}\fontseries{mc}\selectfont
\local@address\ | \local@cep\ | \local@city /TO \vspace{-.4\baselineskip} \\
\local@phone\ | www.uft.edu.br | \local@mail 
\end{flushright}
\end{minipage}
\begin{minipage}{.18\textwidth}
\centering
\includegraphics[scale=.3]{logos/logouft}
\end{minipage}
}{}
   \setfoot{}{}{%
\begin{minipage}{.8\textwidth}
\begin{flushright}
\thepage \\
\parbox{0.15\textwidth}{\includegraphics[scale=.2]{logos/cnpq}}
\parbox{-0.2\textwidth}{\includegraphics[scale=.12]{logos/logouft}}
\end{flushright}
\end{minipage}%
}%
}
% -- Linha removida:
% \AtEndDocument{\thispagestyle{plain}}

\renewcommand\maketitle{
\newpage
\thispagestyle{plain}
\noindent
\vspace{5pt}
\setstretch{1}\selectfont
\begin{center}
\mybox{\large\MakeUppercase{\bf\local@title}} %\vspace{.25cm}
\end{center}

\vspace{15pt}

\begin{flushright} 
\footnotesize

\@authname\ \@authsurn \par

\nohyphens{%
    \count1=0
    %\toks@={}
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
       \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \else
        \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \fi
    \advance\count1 by 1} \par
}
\end{flushright} 

\vspace{15pt}

{\bf GRANDE ÁREA DO CONHECIMENTO}: \local@area \par

\vspace{15pt}

\setstretch{1}\selectfont
\normalsize
{\bf Palavras-chave}: \count1=0 \count2=1
\@whilenum \count1<\value{keywords} \do {%
    \ifnum\count2=\value{keywords}
        \csname uftKeyword:\the\count1 \endcsname.
    \else
        \csname uftKeyword:\the\count1 \endcsname,
    \fi
        \advance\count1 by 1
        \advance\count2 by 1}\par

\setstretch{1.5}\selectfont
\normalsize
}
\pagestyle{plain}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\DeclareOption{finalreport}{

\addto\captionsbrazil{\renewcommand{\bibname}{Bibliografia}}

\newgeometry{top=2cm,bottom=2cm,left=2cm,right=2cm} 

\colorlet{cor}{branco}
\colorlet{cortexto}{preto}

% -- Linha removida:
% \AtEndDocument{\thispagestyle{plain}}

\newcommand{\uftcabecalhoinstitucional}{%
\noindent
\hbox to \textwidth{%
\begin{minipage}[t]{.11\textwidth}
\includegraphics[scale=.2]{logos/Caninde}
\end{minipage}%
\hspace{0pt plus 1fil}%
\begin{minipage}[c]{.78\textwidth}
\begin{flushright}\renewcommand{\familydefault}{\sfdefault}\setstretch{1.5}\normalfont
UNIVERSIDADE FEDERAL DO {\bf TOCANTINS} \vspace{-.4\baselineskip} \\
PRÓ-REITORIA DE {\bf PESQUISA E PÓS-GRADUAÇÃO} \vspace{-.4\baselineskip} \\
COORDENAÇÃO DE {\bf INICIAÇÃO CIENTÍFICA} \vspace{-.6\baselineskip}\\
\noindent\makebox[\linewidth]{\rule{\textwidth}{.5pt}}\vspace{-.4\baselineskip}\\[3pt]
\footnotesize\fontfamily{phv}\fontseries{mc}\selectfont
\local@address\ | \local@cep\ | \local@city /TO \vspace{-.4\baselineskip} \\
\local@phone\ | www.uft.edu.br | \local@mail 
\end{flushright}
\end{minipage}%
\hspace{0pt plus 1fil}%
\begin{minipage}[c]{.15\textwidth}
\centering\includegraphics[scale=.29]{logos/logouft}
\end{minipage}%
}%
}

\renewcommand\maketitle{
\newpage
\thispagestyle{plain}
\uftcabecalhoinstitucional
\noindent
\vspace{5pt}
\setstretch{1}\selectfont
\begin{center}
\mybox{\large\MakeUppercase{\bf\local@title}} %\vspace{.25cm}
\end{center}

\vspace{15pt}

\begin{flushright} 
\footnotesize

\imprimirautores

\nohyphens{%
    \count1=0
    %\toks@={}
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
       \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \else
        \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \fi
    \advance\count1 by 1} \par
}
\end{flushright} 
\imprimirafiliacoes

\vspace{15pt}

{\bf GRANDE ÁREA DO CONHECIMENTO}: \local@area \par

\vspace{15pt}

}

\newcommand{\printkeywords}{
\setstretch{1}\selectfont
\small
{\bf Palavras-chave}: \count1=0 \count2=1
\@whilenum \count1<\value{keywords} \do {%
    \ifnum\count2=\value{keywords}
        \csname uftKeyword:\the\count1 \endcsname.
    \else
        \csname uftKeyword:\the\count1 \endcsname,
    \fi
        \advance\count1 by 1
        \advance\count2 by 1}\par

\setstretch{1.5}\selectfont
\normalsize
}


\renewcommand{\colorsection}[2]{%
\ifcase#1
  \colorbox{cor}{\parbox{\dimexpr\textwidth-2\fboxsep}{\color{cortexto}\MakeUppercase{#2}}}
\else
  \colorbox{cor}{\parbox{\dimexpr\textwidth-2\fboxsep}{\color{cortexto}\MakeUppercase{#2}}}
 \fi}
\renewcommand{\thechapter}{\arabic{chapter}}
\titleformat{\chapter}		
  {\bf}
  {}
  {-5pt}
  {\colorsection\thechapter}
\titlespacing*{\chapter}{0pt}{20pt}{\baselineskip}

\renewpagestyle{plain}{%
\sethead{}{}{}
   \setfoot{}{}{%
\begin{minipage}{.8\textwidth}
\begin{flushright}
\thepage %\\
%\parbox{0.15\textwidth}{\includegraphics[scale=.2]{logos/cnpq}}
%\parbox{-0.2\textwidth}{\includegraphics[scale=.12]{logos/logouft}}
\end{flushright}
\end{minipage}%
}%
}

\pagestyle{plain}
}


\DeclareOption{consuni}{
   \colorlet{cor}{azul}
}

\DeclareOption{consepe}{
   \colorlet{cor}{verde}
}

\DeclareOption{geral}{
   \colorlet{cor}{amarelo}
   \colorlet{cortexto}{preto}
}

\DeclareOption{professor}{

\newgeometry{top=2.5cm,bottom=2.5cm,left=3cm,right=3cm} 
\renewpagestyle{plain}{%
\sethead{}{}{}
\setfoot{}{}{\thepage}
}
\renewcommand\maketitle{
\newpage
\thispagestyle{empty}
\noindent
\setstretch{1}\selectfont
\begin{center}
\mybox{\MakeUppercase{\bf\local@title}} %\vspace{.25cm}
\end{center}

\nohyphens{%
    \count1=0
    %\toks@={}
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
       {\bf\local@advisorstring}: \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \else
        {\bf\local@coadvisorstring}: \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \fi
    \advance\count1 by 1} \par
}

{\bf Curso}: \local@department \par
{\bf Local de execução da Pesquisa}: \local@local\par

{\bf Participantes do projeto de pesquisa:}
\count1=0 
\@whilenum \count1<\value{equipe} \do {%
\ifcase\count1 % same as \ifnum0=\count1
          \csname uftNome:\the\count1 \endcsname , \
        \else
           \csname uftNome:\the\count1 \endcsname%
        \fi
        \advance\count1 by 1}
{\bf Palavras-chave}: \count1=0 \count2=1
\@whilenum \count1<\value{keywords} \do {%
    \ifnum\count2=\value{keywords}
        \csname uftKeyword:\the\count1 \endcsname.
    \else
        \csname uftKeyword:\the\count1 \endcsname,
    \fi
        \advance\count1 by 1
        \advance\count2 by 1}\par
\pagestyle{plain}
}
\AtEndDocument{\thispagestyle{plain}}

}

\AtBeginDocument{
\setstretch{1.5}\selectfont
\normalsize
}

\ProcessOptions\relax