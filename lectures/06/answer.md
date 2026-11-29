# 第6回 解答

## 演習

<!-- [tool call] の行は、表示された行をそのまま貼り付けてください。終わらなかった STEP は、空欄のままでかまいません。 -->

- STEP 1 のツールの名前：glossary_search_glossar
- STEP 2 の [tool call]：glossary_search_glossary({'query': '3レベル'})
- STEP 3 の [tool call]：fetch_fetch({'url': 'https://modelcontextprotocol.io/'})
- STEP 4 の [tool call]：
  - aws_aws___search_documentation({'topics': ['general'], 'search_phrase': 'Amazon S3 バージョニング'})
  - aws_aws___search_documentation({'search_phrase': 'S3 バージョニング 概要', 'topics': ['general']})
  - fetch_fetch({'url': 'https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html'})
- 気づき・疑問：
  - --trace オプションなしで実行すると以下のエラーが発生
    - pydantic_ai.exceptions.UnexpectedModelBehavior: Tool 'fetch_fetch' exceeded max retries count of 1

## 宿題

<!-- 基礎・実装・発展のどれか1つに取り組めば完了です。 -->

- 取り組んだレベル：基礎
- やったこと：app/mcp_server.pyに1行追加
- 結果：--list-toolsで [glossary_get_lecture_summary]もリストに含まれ、--trace "第2回では何を学びますか？" でそのtoolが呼ばれる
- 気づき・疑問：MCPServer.tool()は関数を返す
