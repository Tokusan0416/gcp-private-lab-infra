# CLAUDE.md

## プロジェクト概要

GCPプロジェクト `tokusan-private-lab`（ID: `invertible-vine-477701-j8`）のインフラをTerraformで管理する。

## 技術スタック

- **IaC**: Terraform >= 1.5
- **クラウド**: GCP (asia-northeast1)
- **Provider**: hashicorp/google ~> 6.0

## ディレクトリ構成

- `environments/prod/` — 本番環境のルートモジュール
- `modules/budget/` — 予算アラートモジュール
- `modules/bigquery/` — BigQueryデータセットモジュール
- `modules/gcs/` — GCSバケットモジュール
- `modules/artifact-registry/` — Artifact Registryモジュール
- `modules/iam/` — サービスアカウントモジュール

## GCPプロジェクト情報

- プロジェクトID: `invertible-vine-477701-j8`
- プロジェクト名: `tokusan-private-lab`
- リージョン: `asia-northeast1`

## コーディング規約

- Terraform: `terraform fmt` でフォーマット
- モジュールには必ず `variables.tf`, `outputs.tf` を含める
- 機密情報（billing_account_id等）は `.tfvars` で管理（.gitignore済み）
- Budget APIはプロジェクト番号（project_number）を使用する（プロジェクトIDでは動かない）
- 通貨はBilling Accountに合わせてJPYを使用する
