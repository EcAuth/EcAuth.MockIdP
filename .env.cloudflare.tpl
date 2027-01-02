# wrangler の認証情報を 1Password から注入するためのテンプレート。
#
#   eval $(op signin)
#   op run --env-file=.env.cloudflare.tpl -- pnpm exec wrangler deploy
#
# `wrangler login` の対話ログインの代わりに使う。復号値はサブプロセスの
# 環境変数にだけ渡り、ディスクには残らない。
#
# 注意: このファイルは **デプロイ用の認証情報** であり、Worker に注入する
# シークレット（.env.workers.tpl）とは別物。混ぜると Cloudflare の API トークンを
# Worker Secret として公開してしまうので絶対に統合しないこと。
#
# このトークンは Worker のデプロイと Secret の投入だけができる。KV は操作できない
# （KV namespace を作り直すときは README の「初回セットアップ」を参照）。

CLOUDFLARE_ACCOUNT_ID=op://skirnir-common/cloudflare-account/CLOUDFLARE_ACCOUNT_ID
CLOUDFLARE_API_TOKEN=op://EcAuth-production/cloudflare-workers-token/credential
