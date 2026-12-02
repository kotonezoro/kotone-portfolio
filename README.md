# 神崎琴音 ポートフォリオサイト

GitHub Pages で公開するためのファイル一式です。

## フォルダの中身

| 場所 | 中身 |
|---|---|
| `docs/` | 公開するサイト本体。GitHub Pages はこのフォルダを配信します |
| `site/` | 編集用の元ファイル（claude.ai のアーティファクトと同じもの） |
| `build-pages.ps1` | `site/` から `docs/` を作り直すスクリプト |

`docs/` の中身は `index.html`、`data/`（作品・写真のデータ）、`img/`（画像）、`.nojekyll` です。

## 初めて公開するとき

このパソコンには Git が入っていないため、画面で操作できる GitHub Desktop を使う手順にしています。

1. GitHub のアカウントを作る（https://github.com ）
2. GitHub Desktop を入れて、自分のアカウントでサインインする（https://desktop.github.com ）
3. GitHub Desktop で「File → New repository」を選び、リポジトリを作る
   - Name：たとえば `kotone-kanzaki`
   - Local path：このフォルダとは別の、好きな場所
4. 作ったリポジトリのフォルダに、このフォルダの `docs` フォルダをまるごとコピーする
5. GitHub Desktop に戻り、左下の Summary に「サイトを公開」などと入れて「Commit to main」を押す
6. 「Publish repository」を押す。このとき「Keep this code private」のチェックを外す（無料プランの GitHub Pages は公開リポジトリが必要です）
7. ブラウザで GitHub のリポジトリを開き、「Settings → Pages」を開く
   - Source：Deploy from a branch
   - Branch：`main`、フォルダ：`/docs` を選んで Save
8. 1〜2分後、同じ画面の上部に公開URLが表示されます
   - 例：`https://（ユーザー名）.github.io/kotone-kanzaki/`

`docs` フォルダは 292 ファイルあるため、ブラウザから GitHub に直接アップロードする方法（1回100ファイルまで）より、GitHub Desktop のほうが確実です。

## サイトを更新するとき

1. Claude に修正を頼むと、`site/` のファイルが更新されます
2. PowerShell でこのフォルダを開き、次を実行して `docs/` を作り直す

   ```powershell
   .\build-pages.ps1
   ```

3. 新しい `docs` フォルダを、リポジトリの `docs` に上書きコピーする
4. GitHub Desktop で Commit → 「Push origin」を押す。1〜2分で公開サイトに反映されます

## ページのURL

ページはURL末尾の `#` で切り替わります。直接開くこともできます。

- トップ：`…/`
- NEWS：`…/#news`
- 演じる・歌う・書く・教える：`…/#acting` `…/#singing` `…/#writing` `…/#teaching`
- 写真・年表：`…/#photo` `…/#history`
- 作品ページ：`…/#w-seizenso` など
