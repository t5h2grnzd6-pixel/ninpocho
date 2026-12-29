# 木ノ葉三つ巴忍法帖 無料サーバー版

版：2026-12-30 08:19

Museの共有リンクが古いままでも関係なしもじゃ。このフォルダの中身を
GitHubに置いてRender（またはRailway）の無料サーバーにつなぐと、
友達はURLを開くだけで最新版で対戦できるもじゃ。
アカウントも権限設定もいらないし、支払い登録もなしで無料もじゃ。

## 初回デプロイ（10分くらい）

1. このzipを解凍するもじゃ（スマホならファイルアプリでzipをタップ）。
2. [GitHub](https://github.com/signup)でアカウントを作るもじゃ。
   右上の「+」→「New repository」で、名前を `mitsudomoe` にして
   「Create repository」を押すもじゃ。
3. 次の画面の「uploading an existing file」を押して、解凍した中身の
   **ファイル全部**（Dockerfile、server.js、index.html など）を選んで
   アップロードするもじゃ。`source` フォルダは上げなくてOKもじゃ
   （上げても大丈夫）。最後に「Commit changes」を押すもじゃ。
4. [Render](https://render.com/docs/your-first-deploy)でアカウントを
   作るもじゃ（GitHubでログインすると楽もじゃ）。
   ダッシュボードで「New +」→「Blueprint」を押して、さっきの
   リポジトリを選ぶもじゃ。
5. このフォルダの `render.yaml` が無料プランや自動デプロイまで全部
   設定してくれるから、「Apply」を押すだけもじゃ。
   コマンド入力はいらないもじゃ。
6. 数分待つと `https://mitsudomoe-xxxx.onrender.com` みたいなURLが
   出るもじゃ。それを友達に送れば、開くだけで対戦できるもじゃ！

Railwayでも同じ中身でデプロイできるもじゃ
（New Project → Deploy from GitHub repo。`railway.json` が設定を
持ってるもじゃ）。

## 更新のしかた（ももに更新させたら）

ももにゲームの更新を頼むたびに、ゲーム画面の「🆓 無料サーバー」
ボタンの中のzipも新しい版になるもじゃ。無料サーバー版も新しく
するには、この1分作業だけもじゃ：

1. 新しいzipをダウンロードして解凍するもじゃ。
2. GitHubのリポジトリで「Add file」→「Upload files」から、中身の
   ファイル全部をアップロードするもじゃ
   （同じ名前のファイルは自動で差し替わるもじゃ）。
3. 「Commit changes」を押すだけで、Renderが**自動デプロイ**する
   もじゃ。数分でURLはそのまま最新版になるから、友達に送り直す
   必要もないもじゃ。

GitHubはソラのアカウントだから、ももが直接書き換えることは
できないもじゃ。その代わり、差し替えはファイルを選んでCommitする
だけにしたもじゃ。更新できたかは、無料サーバー版の
「🆓 無料サーバー」パネルに出る版の日付で確認できるもじゃ。

## 注意もじゃ

- 無料枠は**15分使わないと寝る**もじゃ。久しぶりに開くと起きるまで
  **最大1分**待つことがあるけど、壊れてないからそのまま待って
  ほしいもじゃ。
- 寝ている間や再デプロイのときに、部屋と勝利数はリセットされる
  もじゃ。対戦は毎回すぐ作り直せるもじゃ。
- ホーム画面に追加したいときは、ゲーム画面の「📱 アプリ」ボタンに
  やり方があるもじゃ。

## ファイルの説明

| ファイル | 役割 |
| --- | --- |
| `server.js` | サーバー本体（ビルド済み・1ファイル） |
| `index.html` | ゲーム画面（ビルド済み・1ファイル） |
| `Dockerfile` | Render/Railwayが起動に使う設定 |
| `render.yaml` | Render用：無料プラン＋自動デプロイ設定 |
| `railway.json` | Railway用：ビルド＋ヘルスチェック設定 |
| `manifest.webmanifest` / `icon-*.png` | ホーム画面アプリ用 |
| `VERSION.txt` | このパッケージの版 |
| `source/` | ソース一式（デプロイには不要。作り直し用） |

## ソースから作り直すとき

```sh
cd source
bun install
bun run build   # dist/server.js と dist/index.html ができる
bun dist/server.js
```

ローカルで試すだけなら、このフォルダで `bun server.js` して
`http://localhost:3000` を開くもじゃ。
