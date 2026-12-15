# mizo-beamer.cls

Metropolis テーマをベースにしたカスタム Beamer クラスです。LuaLaTeX（推奨）および upLaTeX に対応し、日本語設定・カスタムタイトルページ・強調マクロ・TikZ スタイル・`biblatex` 設定などをあらかじめ組み込んでいます。

## 必要環境・前提ファイル

* **エンジン**: LuaLaTeX（推奨）または upLaTeX (`dvipdfmx`)
* **参考文献**: `biber` (`biblatex`)
* **画像ディレクトリ**: `./img/` がデフォルトの検索パスに設定されています。
* **ロゴ画像**: タイトルページ右下に `logo.png` を配置します。`./img/logo_.png`（または `.tex` と同階層）に配置してください。

## クラスオプション

```latex
\documentclass[ja]{mybeamer}                % LuaLaTeX + 日本語（基本）
\documentclass[ja,handout]{mybeamer}        % 配布資料モード
\documentclass[ja,aspectratio=169]{mybeamer}% 16:9 ワイド画面
\documentclass[uplatex,ja]{mybeamer}        % upLaTeX + dvipdfmx + 日本語
\documentclass{mybeamer}                    % 英語のみ（LuaLaTeX）
```
