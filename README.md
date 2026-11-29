
# Shipyard Connect

## 1. プロジェクト概要

造船業における建造工程管理および協力会社間の情報共有を目的としたシステムのインフラ構築プロジェクトです。
AWSを利用したクラウドインフラの設計およびTerraformによるInfrastructure as Code（IaC）の実装を行っています。

## 2. 開発背景
思案者の地元では造船業が世界規模で盛んである。造船工場に勤める友人の話から今回の設計を試みることにしました。

造船業では、元請け企業と複数の協力会社が連携して船舶の建造を行います。
工程の進捗確認や作業報告、資料共有を一元化することで、情報共有の効率化と業務負担の軽減を目指します。
本プロジェクトでは、実際の業務利用を想定し、セキュリティ・可用性・運用性・コストを考慮したインフラ設計を行いました。

## 3. AWS構成図

![AWS Architecture](docs/AWS構成図%20GitHub用.png)

※構成図は本番想定のアーキテクチャです。
個人検証環境では、一部のリソースを縮小しています。

## 4. 使用技術

| 分類 | 使用技術 |
| --- | --- |
| クラウド | AWS（大阪リージョン） |
| IaC | Terraform / HCL |
| ネットワーク | VPC、Subnet、Route Table |
| リモートアクセス | AWS Client VPN |
| プライベート通信 | VPC Endpoint |
| コンテナ基盤 | Amazon ECS / AWS Fargate |
| コンテナレジストリ | Amazon ECR |
| 負荷分散 | Application Load Balancer |
| データベース | Amazon RDS for PostgreSQL |
| ストレージ | Amazon S3 |
| 認証 | Amazon Cognito |
| DNS | Amazon Route 53 |
| 権限管理 | AWS IAM |
| 暗号化 | AWS KMS、ACM |
| 機密情報管理 | AWS Secrets Manager |
| 監視 | Amazon CloudWatch |
| 監査 | AWS CloudTrail |
| 自動スケーリング | Application Auto Scaling |
| バージョン管理 | Git / GitHub |
| 設計 | Obsidian / draw.io |

## 5. アーキテクチャの特徴

### 5.1 セキュリティ

- Client VPNによる閉域アクセス
- クライアント証明書を利用した相互認証
- Internal ALBによるアプリケーションへのアクセス
- Security Groupによる最小権限の通信制御
- VPC Endpointを利用したAWSサービスへのプライベート通信
- IAM Roleによる権限管理
- KMSによる保存データの暗号化
- Secrets ManagerによるDB認証情報の管理
- Cognitoによる多要素認証
- 企業IDおよびRBACによる認可設計

### 5.2 可用性

- 2AZを利用したネットワーク設計
- ECS Serviceによるタスクの自動復旧
- CPU使用率に応じたAuto Scaling
- RDS Multi-AZ構成（本番想定）
- ローリングアップデート
- デプロイ失敗時の自動ロールバック

### 5.3 運用性

- Terraformによるインフラ構成のコード化
- CloudWatchによるメトリクス監視
- CloudWatch Logsによるログ管理
- CloudTrailによるAWS API操作の監査
- S3ライフサイクルによるログ保持期間の管理

### 5.4 コスト最適化

- Fargateによるサーバー管理負担の軽減
- S3 Gateway Endpointの利用
- 共通データベースによるリソース集約
- 個人検証環境におけるリソースの縮小
- 夜間のECSタスク停止（本番設計・未実装）

## 6. 主な設計判断

| 項目 | 採用構成 | 選定理由 |
| --- | --- | --- |
| コンピューティング | ECS Fargate | サーバー管理負担の軽減 |
| ネットワーク | 単一VPC・2AZ | 運用性と可用性の両立 |
| 外部接続 | Client VPN | アプリケーションのインターネット公開を回避 |
| AWSサービス接続 | VPC Endpoint | プライベート通信の実現 |
| DB | RDS PostgreSQL | データの整合性と管理負担の軽減 |
| DB構成 | 共通DB | 運用効率とコストの最適化 |
| 認証 | Cognito | 認証機能のマネージドサービス化 |
| IaC | Terraform | 再現性と構成管理の向上 |

各設計判断の詳細についてはADRに記載しています。

## 7. 本番想定環境と個人検証環境

| 項目 | 本番想定 | 個人検証 |
| --- | --- | --- |
| リージョン | 大阪 | 大阪 |
| VPC | 2AZ構成 | 2AZ構成 |
| ALB | 2AZ | 2AZ |
| ECS通常タスク数 | 2 | 1 |
| ECS最大タスク数 | 6 | 2 |
| RDS | Multi-AZ | Single-AZ |
| Client VPN関連付け | 2AZ | 1AZ |
| Interface Endpoint | 2AZ | 1AZ |
| RDSバックアップ保持期間 | 7日 | 1日 |
| RDSインスタンスタイプ | db.t4g.small | db.t4g.micro |

※ 初回インフラ構築試験では、アプリケーションが未実装のため、
ECSのdesired_countおよびAuto Scalingのmin_capacityを0に設定しています。

## 8. 設計ドキュメント

- [要件定義書](docs/1_要件定義.md)
- [基本設計書](docs/2_基本設計.md)
- [パラメータシート](docs/3_パラメータシート.md)
- [設計判断記録（ADR）](docs/4_Shipyard%20Connect%20設計判断記録（ADR）.md)

## 9. リポジトリ構成

```text
Shipyard-Connect/
├── docs/
│   ├── 要件定義書
│   ├── 基本設計書
│   ├── パラメータシート
│   ├── ADR
│   └── AWS構成図
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── subnets.tf
│   ├── route_tables.tf
│   ├── security_groups.tf
│   ├── vpc_endpoints.tf
│   ├── client_vpn.tf
│   ├── alb.tf
│   ├── ecs.tf
│   ├── ecr.tf
│   ├── rds.tf
│   ├── s3.tf
│   ├── cognito.tf
│   ├── iam.tf
│   ├── kms.tf
│   ├── secretmanager.tf
│   ├── route53.tf
│   ├── cloudwatch.tf
│   ├── cloudtrail.tf
│   └── autoscaling.tf
├── .gitignore
└── README.md
```

## 10. Terraform実行方法

2026年11月29日にTerraformによる主要インフラのapplyおよびdestroyに成功しました。

初回構築試験では、コンテナを起動せず、インフラリソースの作成・削除を検証しています。

アプリケーションの起動には、ECRへのコンテナイメージ登録、DB接続情報の設定などが別途必要です。


## 11. 現在の進捗

## 11. 現在の進捗

2026年11月29日時点

- [x] 要件定義
- [x] 基本設計
- [x] パラメータシート作成
- [x] 設計判断記録（ADR）作成
- [x] AWS構成図作成
- [x] Terraformによる主要インフラのコード化
- [x] Terraform validate
- [x] Terraform plan
- [x] Terraform apply
- [x] AWSコンソールでのリソース確認
- [x] Terraform destroy
- [x] Terraform Stateの残存リソース確認
- [ ] アプリケーション実装
- [ ] VPN接続・疎通試験
- [ ] 認証・認可試験
- [ ] 障害・復旧試験

### 11.1 構築時のトラブルシューティング

| 発生した問題 | 原因 | 対応 |
| --- | --- | --- |
| Client VPN作成失敗 | 証明書のドメイン名・拡張属性不足 | OpenSSLによる証明書再発行・ACMへの登録 |
| RDS作成失敗 | AWSのインスタンスタイプ制限 | db.t4g.microへの変更 |
| S3削除失敗 | CloudTrailログの残存 | バケット内のログ削除・destroy再実行 |
| AWS API操作失敗 | 一時認証情報の期限切れ | 認証情報の更新・処理再実行 |

### 11.2 構築試験結果

主要インフラリソースの作成および削除に成功しました。
Terraform Stateに管理対象リソースが残存していないことも確認済みです。

アプリケーションの動作および通信経路の疎通については、今後の検証対象としています。

## 12. 今後の実装予定

- Pythonによるバックエンドアプリケーション開発
- Dockerイメージの作成およびECRへの登録
- Cognitoとアプリケーションの連携
- 企業ID・RBACによるアクセス制御
- PostgreSQLによる業務データ管理
- Terraformのモジュール化
- Terraform Stateのリモート管理
- CI/CDパイプラインの構築
- 夜間停止の自動化
- SNS通知および監視機能の拡充

本プロジェクトは、クラウドインフラの設計・構築技術の習得を目的とした個人開発プロジェクトであり、継続的に改善を行っています。
