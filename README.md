<!-- -*- coding: utf-8 -*- -->
# FIT向けLaTeXクラスファイル

[https://github.com/trueroad/FITpaper-class
](https://github.com/trueroad/FITpaper-class)

[FIT2024第23回情報科学技術フォーラム
](https://www.ipsj.or.jp/event/fit/fit2024/)向けに
LaTeXで使えるクラスファイルを作ってみました。
LuaLaTeX、pLaTeX、upLaTeX に対応しています。
基本的には[サイトに記載のある紙サイズ、ページ設定（マージン等）
](https://www.ipsj.or.jp/event/fit/fit2024/paper_require.html#hdg1)や、
[サイトに掲載されている原稿見本のサンプルファイル
](https://www.ipsj.or.jp/event/fit/fit2024/paper_require.html#hdg2)
FITpaper.docx に
設定されているフォントサイズ、行送り、アキ等と
同様なものを指定しているつもりです。

## 必要なもの

TeX Live 2020 以降であれば使えます。

### LuaLaTeX で使う場合

* LuaLaTeX
* LuaTeX-ja
* [jlreq.cls](https://github.com/abenori/jlreq)
    + 2018/05/19 以降が必要です。
        - TeX Live 2019 以降
* 各種フォント（本クラスファイルのデフォルト設定で使用するフォント）
    + [原ノ味フォント](https://github.com/trueroad/HaranoAjiFonts)
        - TeX Live 2020 以降
    + STIX 2
        - TeX Live 2019 以降
    + TeX Gyre Heros
    + TeX Gyre Cursor

### pLaTeX / upLaTeX で使う場合

作成者は基本的に LuaLaTeX を使っているため、
うまく動かないことがあるかもしれません。

* pLaTeX または upLaTeX
* [jlreq.cls](https://github.com/abenori/jlreq)
    + 2018/05/19 以降が必要です。
        - TeX Live 2019 以降
* 各種フォント（本クラスファイルのデフォルト設定で使用するフォント）
    + newtx
    + TeX Gyre Terms
    + TeX Gyre Heros
    + TeX Gyre Cursor

## サンプル

2 種類のサンプルがあります。

* [sample.tex](./sample.tex)
    + サンプルファイル
* [sample2.tex](./sample2.tex)
    + サンプルファイル（著者が多い場合）

### LuaLaTeX でサンプルをコンパイル

LuaLaTeX の場合は、以下のようにするとサンプルファイルをコンパイルして、
PDF （sample.pdf と sample2.pdf）を得ることができます。

```
$ lualatex sample.tex
$ lualatex sample.tex
$ lualatex sample2.tex
```

もしくは、 GNU make と llmk があるなら、
`make` でサンプルファイル等をコンパイルすることもできます。

### pLaTeX / upLaTeX でサンプルをコンパイル

pLaTeX / upLaTeX の場合は、まず[sample.tex](./sample.tex)の

```tex
\documentclass{FITpaper}
```

の行にお使いの DVI ドライバオプションを追加してください。
dvipdfmx の場合は、以下のようになります。

```tex
\documentclass[dvipdfmx]{FITpaper}
```

llmk を使う場合はさらに

```tex
% +++
% latex = "lualatex"
% +++
```

の `lualatex` を `platex` や `uplatex` に変更してください。

それからコンパイルしてください。
コンパイルの方法は参考書などをご覧ください。

## 原稿の書き方

原稿の書き方は
[sample.tex](./sample.tex) や上記でコンパイルした sample.pdf
をご覧ください。
著者が多い場合の書き方は
[sample2.tex](./sample2.tex) や上記でコンパイルした sample2.pdf
をご覧ください。

## 履歴

* 2026-12-15
    + 「FIT向け」としてFIT2024のような年表示を取りやめ
        - ここ何年もフォーマットは変更されていないようなので
    + 各種改善
        - 旧版サポート削除
        - エンジン判定の改善
        - フォント設定の改善
        - ipsjunsrt.bst対応の追加
            - .bblに出力される
              `\：`, `\refdatej`, `\refdatee`, `\doi`, `\urlj`, `\urle`
              といったマクロをipsj.clsに似せて定義しました。
              さらに `\url` があって（urlパッケージなどを読み込んでいて）
              かつ.bibでurlが `\url` で囲まれていなければ囲います。
* 2026-06-30
    + FIT2026 向けに確認
        - フォーマットは変更されていないようです。
            - 原稿見本の FITpaper.docx / FITpaper.pdf は
              FIT2021 の同じ URL へのリンクになっています。
* 2024-05-08
    + FIT2024 向けに更新
        - フォーマットは変更されていないようです。
            - テンプレートファイル FITpaper.dotx
              サンプルファイル FITpaper.docx ともに FIT2023 とバイナリ一致。
              （FIT2022 以降すべて FIT2021 の同じ
              URL へのリンクになっています。）
* 2023-05-10
    + FIT2023 向けに更新
        - フォーマットは変更されていないようです。
            - テンプレートファイル FITpaper.dotx
              サンプルファイル FITpaper.docx ともに FIT2022 とバイナリ一致。
              （FIT2022/FIT2023 ともに FIT2021 の同じ
              URL へのリンクになっています。）
    + TeX Live 2023 では[
nidanfloat がエラーを起こす
](https://github.com/texjporg/nidanfloat/issues/5)
      ようなので、サンプルで代わりに flushend を使うように変更。
* 2022-05-12
    + [array パッケージ](https://www.ctan.org/pkg/array)
      を使うとエラーになってしまっていたのを修正
* 2022-04-09
    + FIT2022 向けに更新
        - フォーマットは FIT2019 から変更されていないようです。
            - テンプレートファイル FITpaper.dotx
              サンプルファイル FITpaper.docx ともに FIT2019 とバイナリ一致。
    + 和文フォントを[
原ノ味フォント
](https://github.com/trueroad/HaranoAjiFonts)に変更
        - TeX Live 2020 以降のデフォルト和文フォントです。
    + ビルド方法を latexmk から llmk へ変更
    + あわせて「必要なもの」の内容を更新
* 2019-06-09
    + `\paragraph` と `\subparagprah` を使えるようにしました。
      特に FITpaper.docx に該当する設定があるわけではありません。
    + `hyperref` パッケージ用に `ackbibsection` の toclevel を追加しました。
      これによって警告が出なくなります。
* 2019-05-21
    + LuaLaTeX で luatexja-fontspec を使わないようにしました。
      これによってメモリ使用量やコンパイル時間の低減が見込まれます。
    + ただし、 `no_jafont_settings` オプションを使って
      和文フォント設定をしなかった場合は和欧文ファミリ連携しなくなったため、
      自分で和文フォント設定する際に
      luatexja-preset または luatexja-fontspec に対して
      `match` オプションを使うなどの必要があります。
* 2019-04-21
    + FIT2019 向けに更新
        - フォーマットは FIT2018 から変更されていないようです。
            - テンプレートファイル FITpaper.dotx は FIT2018 とバイナリ一致、
              サンプルファイル FITpaper.docx は FIT2018 から変更があるものの
              原稿で使用するスタイル定義には変更なし。
    + あわせて「必要なもの」の内容を更新
* 2018-05-19
    + `\Cjascale` 設定追加に伴うバグを修正
    + jlreq 2018-05-19 に対応
* 2018-04-21
    + 和欧文スケール比 `\Cjascale` の設定を追加
    + フォントの設定を行わないクラスオプションの組み合わせによって
    エラーが発生したり、和欧文ファミリ連動しなくなったりすることを修正
* 2018-04-16
    + (u)pLaTeX に対応
    + フォントの設定を行わないクラスオプション
    `no_jafont_settingss`, `no_lgcfont_settings`, `no_mathfont_settings`
    を追加
* 2018-04-15
    + 初版

## 作者

細田 真道（千葉工業大学）

※本クラスファイルはFIT公式ではありません

## License

Copyright (C) 2018, 2019, 2022-2024, 2026 Masamichi Hosoda.
All rights reserved.

License: BSD-2-Clause

[LICENSE](./LICENSE) をご覧ください。
