# gcp-private-lab-infra

GCPプロジェクト `tokusan-private-lab` のインフラをTerraformで管理するリポジトリ。

## 構成

```
gcp-private-lab-infra/
├── environments/
│   └── prod/                  # 本番環境の定義
│       ├── main.tf            # モジュール呼び出し
│       ├── variables.tf       # 変数定義
│       ├── outputs.tf         # 出力定義
│       └── terraform.tfvars.example
├── modules/
│   ├── artifact-registry/     # Artifact Registryリポジトリ
│   ├── bigquery/              # BigQueryデータセット
│   ├── budget/                # 予算アラート
│   ├── gcs/                   # GCSバケット
│   └── iam/                   # サービスアカウント
└── README.md
```

## 管理対象

| モジュール | リソース | 説明 |
|---|---|---|
| BigQuery | tenhou_raw, tenhou_staging, tenhou_warehouse, tenhou_marts | 天鳳分析用データセット |
| 予算アラート | private-lab monthly budget | ¥1,000/月、50%/80%/100%でメール通知 |
| GCS | tenhou-log-raw | 天鳳ログの生データ保存 |
| Artifact Registry | tenhou-apps, cloud-run-source-deploy, streamlit-itunes-music | Dockerイメージ管理 |
| IAM | github-actions, mahjong-dashboard, nba-analysis-viewer | サービスアカウント |

## セットアップ

### 前提条件

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5
- GCP認証済み
  ```bash
  gcloud auth application-default login --project=<YOUR_PROJECT_ID>
  ```
- Billing Account IDの確認（`gcloud billing accounts list`）
- Project Numberの確認（`gcloud projects describe <YOUR_PROJECT_ID> --format='value(projectNumber)'`）

### 初回セットアップ

```bash
# 1. tfvarsを作成
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
# terraform.tfvars に実際の値を記入

# 2. 初期化
terraform init

# 3. 差分確認
terraform plan

# 4. 適用
terraform apply
```

### 日常運用

```bash
cd environments/prod

# 差分確認
terraform plan

# 適用
terraform apply
```

## 今後の拡張予定

- [ ] Cloud Run管理（サービス定義のみ、デプロイはCI側）
- [ ] Workload Identity Federation管理
- [ ] リモートステート（GCSバックエンド）
- [ ] 新しいプロジェクトのリソース追加
