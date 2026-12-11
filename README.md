# gcp-private-lab-infra

GCPプロジェクト `tokusan-private-lab` のインフラをTerraformで管理するリポジトリ。

## 構成

```
gcp-private-lab-infra/
├── environments/
│   └── prod/              # 本番環境の定義
│       ├── main.tf        # モジュール呼び出し
│       ├── variables.tf   # 変数定義
│       ├── outputs.tf     # 出力定義
│       └── terraform.tfvars.example
├── modules/
│   ├── budget/            # 予算アラート
│   └── bigquery/          # BigQueryデータセット
└── README.md
```

## 管理対象

| リソース | 説明 |
|---|---|
| BigQueryデータセット | tenhou_raw, tenhou_staging, tenhou_warehouse, tenhou_marts |
| 予算アラート | 月額$5、50%/80%/100%でメール通知 |

## セットアップ

### 前提条件

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5
- GCP認証済み（`gcloud auth application-default login`）
- Billing Account IDの確認（`gcloud billing accounts list`）

### 初回セットアップ

```bash
# 1. tfvarsを作成
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
# terraform.tfvars に billing_account_id を記入

# 2. 初期化
terraform init

# 3. 既存リソースをインポート（初回のみ）
terraform import 'module.bigquery.google_bigquery_dataset.this["tenhou_raw"]' projects/<YOUR_PROJECT_ID>/datasets/tenhou_raw
terraform import 'module.bigquery.google_bigquery_dataset.this["tenhou_staging"]' projects/<YOUR_PROJECT_ID>/datasets/tenhou_staging
terraform import 'module.bigquery.google_bigquery_dataset.this["tenhou_warehouse"]' projects/<YOUR_PROJECT_ID>/datasets/tenhou_warehouse
terraform import 'module.bigquery.google_bigquery_dataset.this["tenhou_marts"]' projects/<YOUR_PROJECT_ID>/datasets/tenhou_marts

# 4. 差分確認
terraform plan

# 5. 適用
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

- [ ] GCSバケット管理
- [ ] Cloud Run管理
- [ ] IAM/サービスアカウント管理
- [ ] Workload Identity Federation管理
- [ ] リモートステート（GCSバックエンド）
- [ ] 新しいプロジェクトのBigQueryデータセット追加
