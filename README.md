# WebSSH Console

> インストール不要、ブラウザだけで動くファイル転送つき SSH ターミナル。

`Node.js`&nbsp;&nbsp;`xterm.js`&nbsp;&nbsp;`MIT`

───────────────

## Overview

Web ブラウザから直接 SSH 接続できる軽量なアプリケーション。ターミナルエミュレーターを入れなくても、どこからでもサーバーを操作できる。ブラウザからサーバーへのファイルアップロードにも対応する。

## Features

- ブラウザベース、追加ソフト不要
- WebSocket による低遅延の SSH 接続
- ブラウザから直接ファイルを転送
- xterm.js による完全なターミナルエミュレーション
- レスポンシブ UI（モバイル・デスクトップ対応）

## Architecture

```
Browser  ──WebSocket──  Node.js (Express + ws)  ──SSH──  Remote server
```

## Setup

```bash
git clone https://github.com/JP-WHack/WebSSH-Console.git
cd WebSSH-Console
npm install
npm start
```

既定で `http://localhost:3002` を開く。ポートは環境変数 `PORT` で変更できる。

## Security

パスワードは平文でネットワークを流れる。本番環境では必ず HTTPS / WSS を使い、認証レイヤーとアクセス制限を追加すること。信頼できないネットワークでの使用は避ける。

## License

MIT License — 誰でも自由に利用・改変・再配布できる。詳細は [LICENSE](LICENSE) を参照。

───────────────

<sub>MIT License · JP-WHack</sub>
