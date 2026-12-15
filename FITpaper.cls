% -*- coding: utf-8; mode: latex; -*-
%
% FIT2024 向け LaTeX クラスファイル
% https://github.com/trueroad/FITpaper-class
%
% Copyright (C) 2018, 2019, 2022-2024 Masamichi Hosoda.
% All rights reserved.
%
% Redistribution and use in source and binary forms, with or without
% modification, are permitted provided that the following conditions
% are met:
%
% * Redistributions of source code must retain the above copyright notice,
%   this list of conditions and the following disclaimer.
%
% * Redistributions in binary form must reproduce the above copyright notice,
%   this list of conditions and the following disclaimer in the documentation
%   and/or other materials provided with the distribution.
%
% THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
% AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
% IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
% ARE DISCLAIMED.
% IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
% FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
% DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
% OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
% HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
% LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
% OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
% SUCH DAMAGE.
%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{FITpaper}[2024/05/08 FIT2024 paper class]

%%
%% エンジン判定
%%

\RequirePackage{iftex}

\ifLuaTeX\else\ifpTeX\else
  \ClassError{FITpaper}{LuaLaTeX or (u)pLaTeX is required.}{\@ehc}
  \expandafter\expandafter\expandafter\endinput
\fi\fi

%%
%% クラスオプション
%%

\newif\if@fitclass@no@ja@font
\newif\if@fitclass@no@lgc@font
\newif\if@fitclass@no@math@font

\@fitclass@no@ja@fontfalse
\@fitclass@no@lgc@fontfalse
\@fitclass@no@math@fontfalse

\DeclareOption{no_jafont_settings}{\@fitclass@no@ja@fonttrue}
\DeclareOption{no_lgcfont_settings}{\@fitclass@no@lgc@fonttrue}
\DeclareOption{no_mathfont_settings}{\@fitclass@no@math@fonttrue}
\ProcessOptions

%%
%% 前提条件
%%

%
% FIT2024
% Web 記載のページ設定
% https://www.ipsj.or.jp/event/fit/fit2024/paper_require.html
%
% 用紙サイズ
%   A4 (210 mm x 297 mm)
% マージン
%   上 30 mm、下 25 mm、左 20 mm、右 20 mm、カラム間 7 mm （いずれも目安）
%
% ※ Web では「カラム間」ではなくて「コラム間」表記
%

%
% FIT2024 サンプルファイル FITpaper.docx 設定より
%
% 本文フォントサイズ
%   9 ポイント = 9 bp
% 本文行送り
%  12 ポイント = 12 bp
%

%%
%% 横方向の計算
%%

% jlreq.cls にはカラム幅（一行の長さ）を指定すれば
% 和文文字幅の整数倍に補正してくれる機能があるが、
% ここでは二段組であり、カラム間も調整したいので自前で計算する。

% カラム幅
% (横 210 mm - 左 20 mm - 右 20 mm - カラム間 7 mm) ÷ 2 = 81.5 mm
% = 231.023622 bp

% カラム一行当たりの和文文字数
% 231.023622 bp ÷ 9 bp = 25 文字 あまり 6.02362205 bp

% 修正後カラム幅（カラム幅を和文文字幅の整数倍に修正する）
% 9 bp × 25 文字 = 225 bp

% 修正すると両カラムそれぞれ幅が 6.02362205 bp 短くなる
% 修正前後で両カラムそれぞれの左右中央を一致させるには、
% カラム間を長くする（増加させる）必要がある。

% カラム間増加分
% 6.02362205 bp = 2.125 mm

% 修正後のカラム間
% カラム間 7 mm + 増加分 2.125 mm = 9.125 mm

% 左右マージンは左右対称になればよいので jlreq.cls に計算してもらう
% （二段組として修正後カラム幅と修正後カラム間のみ指定する）

%%
%% 縦方向の計算
%%

% カラム高さ
% (縦 297 mm - 上 30 mm - 下 25 mm) = 242 mm
% = 685.984252 bp

% カラムの行数
% 685.984252 bp ÷ 行送り 12 bp = 57.1653543 行

%%
%% 版面設定して jlreq.cls をロード
%%

% 和欧文フォントサイズ比
% LuaLaTeX では 1: 和文を基準として欧文をフォント設定で拡大する
\def\fitclass@jafontscale{1}
\ifptex
  % (u)pLaTeX では 0.952381 = 1/1.05: 欧文を 5 % 拡大相当にする
  \def\fitclass@jafontscale{0.952381}
\fi

\LoadClass[%
  twocolumn,%          二段組
  paper=a4,%           用紙サイズ A4
  jafontsize=9bp,%     本文フォントサイズ 9 ポイント
  jafontscale=\fitclass@jafontscale,% 和欧文フォントサイズ比
  line_length=25zw,%   カラム幅は和文文字幅 25 文字分
  head_space=30mm,%    上マージン 30 mm
  foot_space=25mm,%    下マージン 25 mm
  baselineskip=12bp,%  行送り（JLReq コメント出るが FITpaper 設定値）
  column_gap=9.125mm,% カラム間
  jlreq_notes%         JLReq コメントを表示
]{jlreq}

% ノンブル無し
\pagestyle{empty}

% 和欧文スケール比を設定
\ifx\Cjascale\@undefined
  \edef\Cjascale{\fitclass@jafontscale}
\fi

%%
%% フォント設定
%%

%
% LuaLaTeXでいずれかのフォント設定する場合はfontspecを読み込む
%
\ifLuaTeX
  \if@fitclass@no@ja@font
    \if@fitclass@no@lgc@font
      \if@fitclass@no@math@font
        % いずれのフォントも設定しないので読み込まない
      \else
        \RequirePackage[no-math]{fontspec}
      \fi
    \else
      \RequirePackage[no-math]{fontspec}
    \fi
  \else
    \RequirePackage[no-math]{fontspec}
  \fi
\fi

%
% 和文フォント設定
%
\if@fitclass@no@ja@font
\else

\ifLuaTeX
%
% LuaLaTeX 用和文フォント設定
%

% LuaTeX-ja を使う
% （LuaLaTeX を使っていれば jlreq.cls が自動的にロードする）
% haranoaji: 和文フォントは原ノ味フォントを使う
% deluxe:    複数のウェイトを使う
% match:     欧文フォントのファミリ指定と連動させる
% nfss-only: luatexja-fontspec を使わない（メモリ・時間節約）
% jfm_...:   JFM は jlreq のものを使う
%
\RequirePackage[haranoaji,deluxe,match,nfssonly,%
  jfm_yoko=jlreq,jfm_tate=jlreqv]{luatexja-preset}

\fi

\fi

%
% 欧文 (LGC) フォント設定
%
\if@fitclass@no@lgc@font
\else

\ifLuaTeX

%
% LuaLaTeX 用欧文フォント設定
%
% ここでは和欧文ファミリ連動の考慮はしない。
% 和文フォント設定時に luatexja-preset または luatexja-fontspec に対して
% match オプションを使うなどの必要がある。
%
% セリフフォントは STIX 2 を使用
% サンセリフフォント、等幅フォントは TeX Gyre を使用
% 和文と同サイズだと小さく見えるため 5% 拡大
%
\setmainfont[Scale=1.05]{STIX Two Text}
\setsansfont[Scale=1.05]{TeX Gyre Heros}
\setmonofont[Scale=1.05]{TeX Gyre Cursor}

\else\ifptex

%
% (u)pLaTeX 用欧文フォント設定
%
% TeX Gyre を使用
%
\RequirePackage[T1]{fontenc}
\RequirePackage{tgtermes}% TeX Gyre Termes
\RequirePackage{tgheros}%  TeX Gyre Hereos
\RequirePackage{tgcursor}% TeX Gyre Cursor

\fi\fi

\fi

%
% 数式フォント設定
%
\if@fitclass@no@math@font
\else

\ifLuaTeX

%
% LuaLaTeX 用数式フォント設定
%
% 数式フォントは STIX 2 を使用
% 和文と同サイズだと小さく見えるため 5% 拡大
%
\RequirePackage{amsmath}
\RequirePackage{unicode-math}
\unimathsetup{math-style=ISO,bold-style=ISO}
\setmathfont[Scale=1.05]{STIX Two Math}

\else\ifptex

%
% (u)pLaTeX 用数式フォント設定
%
% newtx を使用
%
\RequirePackage{amsmath}
\RequirePackage{newtxmath}

\fi\fi

\fi

%%
%% 所属
%%

% 著者名の右肩につける所属番号
\newcommand{\affmark}[1]{\footnotemark[#1]}

% 脚注に出す所属名
\def\fitpaper@affiliations{}
\newcommand{\afftext}[2]{%
  \expandafter\def\expandafter\fitpaper@affiliations\expandafter{%
    \fitpaper@affiliations \footnotetext[#1]{#2}}}

%%
%% タイトル設定
%%

% 段抜きでタイトル、脚注に所属名を出力
% 所属名のフォントサイズは FITpaper.docx 設定値
\renewcommand\maketitle{%
  \twocolumn[\@maketitle]%
  {\let\footnotesize\normalsize \fitpaper@affiliations}}

%
% 和文タイトル：
%   明朝・セリフ系フォント、サイズ 12 bp （FITpaper.docx 設定値）
%   行送りは本文のサイズ／行送り比と同等に設定
%   （FITpaper.docx 設定値は「行間 1 行」だが、これはフォント依存の設定？）
%   段落前のアキ 10 bp （FITpaper.docx 設定値）
%   段落後のアキ 0 行（FITpaper.docx 設定値）
% 欧文タイトル：
%   ゴシック・サンセリフ系フォント、サイズ 12 bp （FITpaper.docx 設定値）
%   行送りは本文のサイズ／行送り比と同等に設定
%   （FITpaper.docx 設定値は「行間 1 行」だが、これはフォント依存の設定？）
%   段落前後のアキ 0 行（FITpaper.docx 設定値）
% 著者（和文）:
%   ゴシック・サンセリフ系フォント、サイズ 10.5 bp （FITpaper.docx 設定値）
%   行送りは本文のサイズ／行送り比と同等に設定
%   （FITpaper.docx 設定値は「行間 1 行」だが、これはフォント依存の設定？）
%   段落前のアキ 5 bp （FITpaper.docx 設定値）
%   段落後のアキ 0 行（FITpaper.docx 設定値）
% 著者（英文）:
%   ゴシック・サンセリフ系フォント、サイズ 10.5 bp （FITpaper.docx 設定値）
%   行送りは本文のサイズ／行送り比と同等に設定
%   （FITpaper.docx 設定値は「行間 1 行」だが、これはフォント依存の設定？）
%   段落前後のアキ 0 行（FITpaper.docx 設定値）
% タイトル後のアキ 9 bp はタイトル部と本文部のアキを
% 目視で確認して適当に設定したもの
%
\def\@maketitle{%
  \centering

  \vspace{10bp}

  {\jafontsize{12bp}{16bp}\selectfont{\fitpaper@jtitle}}\par
  {\jafontsize{12bp}{16bp}\selectfont\sffamily\gtfamily{\fitpaper@etitle}}\par

  \vspace{5bp}

  {\jafontsize{10.5bp}{14bp}\selectfont\sffamily\gtfamily
    \edef\@tempa{\noexpand\begin{tabular}{\fitpaper@authors}}\@tempa
      \fitpaper@jauthors \\
      \fitpaper@eauthors
    \end{tabular}

    \ifx \fitpaper@authorstwo \@undefined
    \else

    \vspace{5bp}

    \edef\@tempa{\noexpand\begin{tabular}{\fitpaper@authorstwo}}\@tempa
      \fitpaper@jauthorstwo \\
      \fitpaper@eauthorstwo
    \end{tabular}

    \fi

  } \par

  \vspace{9bp}
}

% タイトル設定
\newcommand{\jtitle}[1]{\def\fitpaper@jtitle{#1}}% 和文
\newcommand{\etitle}[1]{\def\fitpaper@etitle{#1}}% 欧文
% 著者 1 段目設定
\newcommand{\authors}[1]{\def\fitpaper@authors{#1}}% 著者数
\newcommand{\jauthors}[1]{\def\fitpaper@jauthors{#1}}% 和文
\newcommand{\eauthors}[1]{\def\fitpaper@eauthors{#1}}% 欧文
% 著者 2 段目設定
\newcommand{\authorstwo}[1]{\def\fitpaper@authorstwo{#1}}% 著者数
\newcommand{\jauthorstwo}[1]{\def\fitpaper@jauthorstwo{#1}}% 和文
\newcommand{\eauthorstwo}[1]{\def\fitpaper@eauthorstwo{#1}}% 欧文

%%
%% 見出し
%%

%
% \section, \subsection, \subsubsection
%
% フォントサイズ、行送り、前後のアキ（いずれも FITpaper.docx の設定値）
% ゴシック太字からゴシックへ変更
%
\ModifyHeading{section}{%
  font={\jafontsize{10.5bp}{12bp}\selectfont\sffamily\gtfamily\mdseries},%
  lines=1, before_lines=0, after_lines=0,%
  before_space=8bp, after_space=6bp}
\ModifyHeading{subsection}{%
  font={\jafontsize{10bp}{12bp}\selectfont\sffamily\gtfamily\mdseries},%
  lines=1, before_lines=0, after_lines=0,%
  before_space=6bp, after_space=6bp}
\ModifyHeading{subsubsection}{%
  font={\normalsize\sffamily\gtfamily\mdseries},%
  lines=1, before_lines=0, after_lines=0,%
  before_space=0pt, after_space=0pt}

%
% \paragraph, \subparagprah
%
% 特に FITpaper.docx には設定されていないが使えるようにしておく
% ゴシック太字からゴシックへ変更
%
\ModifyHeading{paragraph}{%
  font={\normalsize\sffamily\gtfamily\mdseries}}
\ModifyHeading{subparagraph}{%
  font={\normalsize\sffamily\gtfamily\mdseries}}

%
% caption 関係
%
% フォントサイズ、行送り（いずれも FITpaper.docx の設定値）
% フォントをゴシック太字からゴシックへ変更
%
\jlreqsetup{%
  caption_font={\normalsize\sffamily\gtfamily\mdseries},%
  caption_label_font={\normalsize\sffamily\gtfamily\mdseries}}

%
% 謝辞と参考文献
%
% フォントサイズ、行送り、前後のアキ（いずれも FITpaper.docx の設定値）
% フォントをゴシック太字からゴシックへ変更
% 節番号のような数字をつけない、センタリング
%
\NewBlockHeading{ackbibsection}{1}{%
  font={\normalsize\sffamily\gtfamily\mdseries},%
  lines=1, before_lines=0, after_lines=0,%
  before_space=6bp, after_space=2pt, label_format={},%
  align=center}
\newcommand{\toclevel@ackbibsection}{1}

%%
%% 参考文献
%%

%
% 参考文献の行長を字幅の整数倍にする
% https://gist.github.com/trueroad/80630e95df5af0234e36270b019e6458
% を改変
% ・フォントサイズ（FITpaper.docx の設定値）
% ・行送りは本文のサイズ／行送り比と同等に設定
%   （FITpaper.docx 設定値は「行間 1 行」だが、これはフォント依存の設定？）
% ・見出しを参考文献用に変更
%
\renewenvironment{thebibliography}[1]{%
  \jlreq@oldfontcommand@enable
  \jafontsize{8bp}{10.666667bp}\selectfont% 追加：フォントサイズ・行送り変更
  \ackbibsection{\refname}% 変更：section* -> ackbibsection
  \@mkboth{\refname}{\refname}%
  \list{\@biblabel{\@arabic\c@enumiv}}%
      {\settowidth\labelwidth{\@biblabel{#1}}%
      \@tempdima\linewidth
      \advance\@tempdima-\labelwidth
      \advance\@tempdima-\labelsep
      \@tempdimb\@tempdima
      \@tempdimc 1\zw
      \divide\@tempdima\@tempdimc
      \multiply\@tempdima\@tempdimc
      \advance\@tempdimb-\@tempdima
      \advance\labelsep\@tempdimb
      \leftmargin\labelwidth
      \advance\leftmargin\labelsep
      \itemindent=0pt
      \@openbib@code
      \usecounter{enumiv}%
      \let\p@enumiv\@empty
      \renewcommand\theenumiv{\@arabic\c@enumiv}}%
  \sloppy
  \clubpenalty4000
  \@clubpenalty\clubpenalty
  \widowpenalty4000%
  \sfcode`\.\@m
}{%
  \def\@noitemerr
    {\@latex@warning{Empty `thebibliography' environment}}%
  \endlist
  \jlreq@oldfontcommand@disable
}

%%
%% 謝辞
%%

\newcommand{\acknowledgment}[1]{%
  \ackbibsection{謝辞}
  #1}

%%
%% ipsjunsrt.bst対策
%%

%
% .bibのurlが\urlで囲われている場合といない場合の
% 両方に対応する対策として内部マクロ\fitclass@autourlを用意する。
% \urlがあり、かつ、引数が\urlで囲われていない場合は\urlで囲う、
% そうでない場合は引数をそのままとする。
%

\ExplSyntaxOn

% \fitclass@autourl の本定義をする内部関数 \fitclass@setup@autourl を用意
\cs_new_protected:Npn \fitclass@setup@autourl {
  \cs_if_exist:NTF \url {
    % \url がある
    \cs_set:Npn \fitclass@autourl ##1 {
      \tl_if_blank:nF { ##1 }{
        % 引数から前後の空白を除いた状態で先頭トークンが \url か判定
        \tl_if_head_eq_meaning:nNTF { ##1 } \url
          { ##1 }%       すでに \url があるので引数そのまま
          { \url{##1} }% \url が無いので引数を \url で囲む
      }
    }
  }{
    % \url が無い：引数そのまま
    \cs_set:Npn \fitclass@autourl ##1 { ##1 }
  }
}

% \fitclass@autourl の仮定義（引数そのまま、本定義前でもエラーにしない）
\cs_new:Npn \fitclass@autourl #1 { #1 }

\ExplSyntaxOff

% 本文開始時に本定義を実施
% （プリアンブルでurlパッケージをロードするか否かで動作が変わる）
\AtBeginDocument{\fitclass@setup@autourl}

%
% ipsjunsrt.bstで使用されている各種マクロを定義
%

% From ipsj.cls for ipsjunsrt.bst
\def\：{\nobreak\protect\makebox[1\zw][l]{：}\ignorespaces}
\def\refdatej#1{\normalfont （参照{#1}）\<}
\def\refdatee#1{\normalfont (accessed {#1})}
\def\doi#1{\normalfont DOI: #1}
% 内部マクロを使用する定義
\def\urlj#1{%
  \normalfont 入手先$\langle$\nobreak{%
    \fitclass@autourl{#1}}\nobreak$\rangle$}
\def\urle#1{%
  \normalfont available from $\langle$\nobreak{%
    \fitclass@autourl{#1}}\nobreak$\rangle$}
