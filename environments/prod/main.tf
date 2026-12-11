terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  # リモートステート（GCSバケットを使う場合はコメントを外す）
  # backend "gcs" {
  #   bucket = "tokusan-private-lab-tfstate"
  #   prefix = "terraform/state"
  # }
}

provider "google" {
  project               = var.project_id
  region                = var.region
  user_project_override = true
  billing_project       = var.project_id
}

# --- BigQuery datasets ---
module "bigquery" {
  source = "../../modules/bigquery"

  project_id = var.project_id
  location   = var.region

  datasets = {
    tenhou_raw = {
      description = "天鳳 - Pythonローダーが書き込むrawデータ"
    }
    tenhou_staging = {
      description = "天鳳 - dbt staging層 + intermediate層"
    }
    tenhou_warehouse = {
      description = "天鳳 - DIM/FACTテーブル"
    }
    tenhou_marts = {
      description = "天鳳 - レポート・可視化用の集計テーブル"
    }
  }

  labels = {
    managed_by = "terraform"
    project    = "tenhou-analytics"
  }
}

# --- Budget alert ---
module "budget_overall" {
  source = "../../modules/budget"

  billing_account_id = var.billing_account_id
  project_id         = var.project_id
  project_number     = var.project_number
  display_name       = "private-lab monthly budget"
  budget_amount      = var.budget_amount
  currency_code      = "JPY"
  alert_thresholds   = [0.5, 0.8, 1.0]
}

# --- GCS buckets ---
module "gcs" {
  source = "../../modules/gcs"

  project_id = var.project_id

  buckets = {
    tenhou-log-raw = {
      location = "US"
    }
  }

  labels = {
    managed_by = "terraform"
    project    = "tenhou-analytics"
  }
}

# --- Artifact Registry ---
module "artifact_registry" {
  source = "../../modules/artifact-registry"

  project_id = var.project_id
  location   = var.region

  repositories = {
    cloud-run-source-deploy = {
      description = "Cloud Run source deployments"
    }
    streamlit-itunes-music = {
      description = "Streamlit iTunes Music app"
    }
    tenhou-apps = {
      description = "天鳳分析アプリ用Dockerイメージ"
    }
  }

  labels = {
    managed_by = "terraform"
  }
}

# --- IAM: Service Accounts ---
module "iam" {
  source = "../../modules/iam"

  project_id = var.project_id

  service_accounts = {
    github-actions = {
      display_name = "GitHub Actions CI/CD"
    }
    mahjong-dashboard = {
      display_name = "Mahjong Dashboard"
    }
    nba-analysis-viewer = {
      display_name = "nba-analysis-viewer"
      description  = "StreamlitのNBA分析アプリ用"
    }
  }
}
