# 第7回 解答

## 演習

<!-- アカウント ID・メールアドレス・トークン・パスワード・画面の URL は書かないでください。`aws sts get-caller-identity` の `Arn` にはメールアドレスが含まれるので貼りません。plan は、problem.md の STEP 3 の手順 5 のコマンド（`terraform show -no-color day7.tfplan | sed ...`）の結果から貼ります。終わらなかった STEP は、空欄のままでかまいません。 -->

- STEP 3 の plan の最後の行：Plan: 36 to add, 0 to change, 0 to destroy.
- STEP 3 の plan のうち、`aws_lambda_function.chat` のブロック（`# aws_lambda_function.chat will be created` の行から、対応する `}` まで）：

```text
  # aws_lambda_function.chat will be created
  + resource "aws_lambda_function" "chat" {
      + architectures                  = (known after apply)
      + arn                            = (known after apply)
      + code_sha256                    = (known after apply)
      + filename                       = "./.build/chat_lambda.zip"
      + function_name                  = "simplechat-chat"
      + handler                        = "index.lambda_handler"
      + id                             = (known after apply)
      + invoke_arn                     = (known after apply)
      + last_modified                  = (known after apply)
      + memory_size                    = 128
      + package_type                   = "Zip"
      + publish                        = false
      + qualified_arn                  = (known after apply)
      + qualified_invoke_arn           = (known after apply)
      + region                         = "us-east-1"
      + reserved_concurrent_executions = -1
      + response_streaming_invoke_arn  = (known after apply)
      + role                           = (known after apply)
      + runtime                        = "python3.14"
      + signing_job_arn                = (known after apply)
      + signing_profile_version_arn    = (known after apply)
      + skip_destroy                   = false
      + source_code_hash               = "97za2F2JQ5p2DkQFhVZZKgsRebHPG5rElraaqnXIPoM="
      + source_code_size               = (known after apply)
      + tags_all                       = {
          + "Environment" = "Dev"
          + "ManagedBy"   = "Terraform"
          + "Project"     = "simplechat"
        }
      + timeout                        = 30
      + version                        = (known after apply)

      + environment {
          + variables = {
              + "MODEL_ID"                = "us.amazon.nova-lite-v1:0"
              + "SHARED_BEDROCK_ROLE_ARN" = "arn:aws:iam::801829805030:role/simplechat-shared-bedrock"
            }
        }

      + ephemeral_storage (known after apply)

      + logging_config (known after apply)

      + tracing_config (known after apply)
    }
```

- STEP 4 の apply の最後の行：Apply complete! Resources: 36 added, 0 changed, 0 destroyed.
- STEP 4 の `cloudfront_distribution_id`：E3UNV67A467DGV
- STEP 5 のログイン前の API の結果（`curl` の 1 行目）：HTTP/2 401 
- STEP 5 の Lambda のログ（STEP 5 の手順 7 のコマンドで表示された行）：

```text
2026-12-01T16:11:36.673000+00:00 2026/12/01/[$LATEST]8291f2fb90f24eedaed10852895d9d30 Using model: us.amazon.nova-lite-v1:0
2026-12-01T16:11:39.526000+00:00 2026/12/01/[$LATEST]8291f2fb90f24eedaed10852895d9d30 Bedrock response: {"output": {"message": {"content": [{"text": "\"Bedrock\"（ベッドロック）とは、英語で「基盤」や「根底」を意味する言葉です。具体的には、以下のように使われることがあります：\n\n1. **地質学**：地表の下にある、連続的な固い岩盤のことを指します。土壌やその他の堆積物が積み重なっている場所では、この岩盤が地表の最下層として存在します。\n\n2. **比喩的意味**：基盤や根本を意味する比喩的な用法です。例えば、組織やシステムの基礎となる重要な部分や、考え方の根底にある原則などを指すことができます。\n\n例えば、以下のように使われることがあります：\n- \"The company's success is built on a bedrock of innovation.\" （その会社の成功は革新の基盤の上に築かれている。）\n- \"The bedrock of the education system is the quality of teachers.\" （教育システムの根底にあるものは、教師の質である。）\n\nまた、\"Bedrock\" はまた、アメリカのアニメシリーズ \"The Flintstones\"（原始家族フリントストーン）に登場する架空の町の名前としても知られています。この町は石器時代に設定されていますが、現代的な要素も含んでいます。"}], "role": "assistant"}}, "stopReason": "end_turn", "usage": {"inputTokens": 3, "outputTokens": 283, "totalTokens": 286, "cacheReadInputTokenCount": 0, "cacheWriteInputTokenCount": 0}}
2026-12-01T16:11:39.534000+00:00 2026/12/01/[$LATEST]8291f2fb90f24eedaed10852895d9d30 REPORT RequestId: 88ee27f4-a726-4fd7-bc28-86260898f189    Duration: 4642.66 ms    Billed Duration: 5085 ms   Memory Size: 128 MB     Max Memory Used: 90 MB  Init Duration: 442.29 ms
```

- 気づき・疑問：terraform の state が S3に保存されていない

## 宿題

<!-- 基礎・実装・発展1・発展2の順に進め、できたところまで書いて提出します。 -->

- どこまで進んだか：基礎
- やったこと：初回デプロイを完了し、動作を確かめる
- 基礎の記録（動作・公開範囲・構成・月額試算。実装・発展1・発展2 は下の欄に書きます）：
  - 動作：
    - 時刻：2026-12-02T01:11:36
    - 使ったモデル：us.amazon.nova-lite-v1:0
    - トークン数：input 3, output 283
    - 実行時間：4642.66 ms
  - 公開範囲：
  　- 誰が使えるか
     - 画面の URL：ログイン画面は誰でも表示でき、ログインできる人しかその先に進めない
     - API：認証手段が不明で誰も使えない
     - サインアップ：誰でも画面は表示できる
    - ログインしないと何ができないか：chat
  - 構成：
     - 画面の配信（CDN）：aws_cloudfront_distribution.website
     - 画面ファイルの保存：aws_s3_object.index_html
     - 利用者の認証：aws_cognito_user.allowed[0]
     - API の入口：aws_api_gateway_stage.prod
     - アプリの処理：aws_lambda_function.chat
     - 回答の生成：aws_iam_role.chat_lambda
     - ログ：aws_cloudwatch_log_group.chat_lambda
  - 月額試算：
    - 質問数 = 利用者 100 人 × 1 日 10 回 × 20 日 = 20,000 回
    - 入力単価 = $0.06/1Mトークン
    - 出力単価 = $0.24/1Mトークン
    - 入力トークン数/回 = (1+2+...+10)×300トークン = 16,500トークン
    - 出力トークン数/回 = (1+2+...+10)×300トークン = 16,500トークン
    - 質問数 ×（入力トークン数 × 入力単価 ＋ 出力トークン数 × 出力単価）<br/>
      = 20,000 ×（16,500 × $0.06 ＋ 16,500 × $0.24）/ 1,000,000 = $990
- AI ツールを使った箇所と、自分で確かめた範囲：AIツール未使用、全て自分で確かめた
- 気づき・疑問：us.amazon.nova-lite-v1:0のチャットの回答はほとんど役に立たない

### 実装 の記録

<!-- 実装まで進んだら書きます。 -->

- 変更したところと理由：
- plan の差分（最後の行と、変わるリソース）：
- 変更の前後の結果（同じ質問での違い）：
- 戻し方と、戻した結果：

### 発展1 の記録

<!-- 発展1 まで進んだら書きます。API キーは書きません。 -->

- 接続先と、使ったモデル：
- API の仕様（認証・リクエストとレスポンスの形）：
- API キーの渡し方：
- 観測した失敗と、その原因・修正の根拠：
- 動作の結果（Lambda のログなど）：
- 元に戻した結果（発展2 に進む場合。plan の最後の行と、ログの `Using model:`）：

### 発展2 の記録

<!-- 発展2 まで進んだら書きます。plan やログは、必要な部分を貼り付けてかまいません（アカウント ID・メールアドレスは伏せます。plan は STEP 3 の手順 5 のコマンドの結果から貼ります）。 -->

- 2-1 判断の基準（Green を出す前に決めたもの）：
- 2-1 Green の変更：
- 2-1 各段階の plan の最後の行（エイリアス化・カナリア・切り替え・切り戻し）：
- 2-1 カナリアの結果（バージョンごとの回数、ログで見た違い）：
- 2-1 切り替えたか、切り戻したか、その理由：
- 2-1 切り戻しにかかった時間：
- 2-1 Terraform を通さずに切り戻したときの plan と、どちらにそろえたか：
- 2-2 使った AI と、指示（貼り付け）：
- 2-2 ① デプロイの報告と、自分の判断：
- 2-2 ② カナリアの状況の報告と、自分の判断：
- 2-2 ③ 切り替えの報告と、自分の判断：
- 2-2 AI の誤り・ルールに反した動き、自分で行った 2-1 との違い：

## 片付け

<!-- 宿題まで書き終え、もう AWS を使わないと決めたときに片付けて、この欄を書いて push します。
     期限を過ぎても発展を続ける場合は「後で行う」を選んで予定の時期を書き、片付けたらこの欄を書き直して push します。 -->

- 片付けの状況：済 / 後で行う（予定の時期：　　）
- `terraform destroy` の最後の行：
- state 用のバケットの削除（`delete-state-bucket.sh` の最後の行。バケット名に含まれるアカウント ID は伏せます）：
