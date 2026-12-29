# 木ノ葉三つ巴忍法帖 無料サーバー版
# server.js / index.html はビルド済みファイルなので、依存パッケージの
# インストールなしでそのまま起動するもじゃ（デプロイが速くて失敗しにくい）。
FROM oven/bun:1
WORKDIR /app
COPY server.js index.html manifest.webmanifest icon-192.png icon-512.png apple-touch-icon.png ./
ENV PORT=10000
EXPOSE 10000
CMD ["bun", "server.js"]
