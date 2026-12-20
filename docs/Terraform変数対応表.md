## パラメータシートとTerraform変数の対応表

| パラメータシートの項目 | Terraformの変数名 | 設定値 |
| --- | --- | --- |
| リージョン | region | ap-northeast-1 |
| VPC名 | vpc_name | prod-vpc |
| VPCのCIDR | vpc_cidr | 10.1.0.0/16 |
| 共通タグ（Project） | common_tags.Project | aws-practice |
| 共通タグ（Env） | common_tags.Env | prod |
| サブネット名 | subnetsのキー | prod-public-a、prod-app-a、prod-db-a、prod-public-c、prod-app-c、prod-db-c |
| サブネットのCIDR | subnetsのcidr_block | パラメータシート2.2の各CIDR |
| サブネットのAZ | subnetsのavailability_zone | ap-northeast-1a、ap-northeast-1c |
| サブネットの区分・用途 | subnetsのtier | public、app、db |
| サブネットのルートテーブル | subnetsのroute_table_name | パラメータシート2.2の各ルートテーブル名 |
| インターネットゲートウェイ名 | igw_name | prod-igw |
| NATゲートウェイの作成 | enable_nat_gateway | true |
| NATゲートウェイ名 | nat_gatewaysのキー | prod-nat-a、prod-nat-c |
| NATゲートウェイの配置先 | nat_gatewaysの値 | prod-public-a、prod-public-c |
| NATゲートウェイの種類 | nat_gateway_type | public |
| ルートテーブル名 | route_tablesのキー | prod-rt-public、prod-rt-app-a、prod-rt-app-c、prod-rt-db |
| ルートの種類 | route_tablesのroute_type | igw、nat、local |
| NATゲートウェイ向けルート | route_tablesのnat_gateway_name | prod-nat-a、prod-nat-c |
| デフォルトルートの送信先 | default_route_cidr | 0.0.0.0/0 |
| S3 VPCエンドポイントの関連付け | route_tablesのs3_endpoint | アプリ用はtrue、その他はfalse |
| S3 VPCエンドポイントの種類 | s3_endpoint_type | Gateway |

Elastic IPはNATゲートウェイごとに1つ作成するため、
nat_gatewaysの設定に基づいて合計2つ作成する。
VPC内通信用のlocalルートはAWSによって自動的に設定される。

本社とのVPN接続およびECR VPCエンドポイントは
構築対象外のため、変数やリソースを定義していない。
決済代行へのIP登録作業と変更期限についても、
Terraformによる設定の対象外とする。

### セキュリティ設計書との対応

| セキュリティ設計書の項目 | Terraformの変数名 |
| --- | --- |
| セキュリティグループ名 | security_groups |
| インバウンド・アウトバウンドの区分 | security_group_rulesのdirection |
| 適用先SG | security_group_rulesのsecurity_group |
| ポート番号 | security_group_rulesのport |
| 送信元・送信先CIDR | security_group_rulesのcidr_ipv4 |
| 送信元・送信先SG | security_group_rulesのreferenced_sg |
