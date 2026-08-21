# mac-bootstrap

まっさらな macOS から [mydotfiles](https://github.com/pencilrocketman/mydotfiles)（private）をセットアップするための、公開リポジトリの薄いブートストラップスクリプト。

`mydotfiles` は private のため、新しい Mac には最初 `git` も `gh` も認証情報も無い、という依存関係の壁がある。このリポジトリはその壁を越えるためだけに存在する:

1. Xcode Command Line Tools をインストール（未インストールの場合）
2. Homebrew をインストール（未インストールの場合）
3. GitHub CLI (`gh`) をインストール
4. `gh auth login` でブラウザ経由のデバイス認証を実行（表示されるコードとURLを、ログイン済みのスマートフォンなど別デバイスで入力すればよい）
5. private の `mydotfiles` をクローンし、`install.sh` にそのまま処理を引き継ぐ

## 使い方

新しい Mac のターミナルで以下を実行する。

```bash
curl -fsSL https://raw.githubusercontent.com/pencilrocketman/mac-bootstrap/main/bootstrap.sh | bash
```

以降の実際の設定内容（Homebrew Bundle・stow・macOS の `defaults write` など）はすべて `mydotfiles` 側で管理する。このリポジトリには秘密情報も個人固有の設定も置かない。
