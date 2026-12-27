terraform {
  required_providers {
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "4.39.0"
    }
  }
  backend "gcs" {
    bucket = "storage-terraform-states"
    prefix = "terraform-gcp/terraform/state"
  }
}

provider "google-beta" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# Setup common resources
module "setup" {
  source     = "./setup"
  project_id = var.project_id
  region     = var.region
  zone       = var.zone
}

# Services
module "google_drive_api" {
  source     = "./services/google_drive_api"
  project_id = var.project_id
}

# module "streamlit_app" {
#   source                = "./services/streamlit_app"
#   project_id            = var.project_id
#   region                = var.region
#   service_account_email = module.setup.service_account_email
#   service_account_id    = module.setup.service_account_id
#   registry_repo_name    = module.setup.registry_repo_name
# }

# module "gwlito_bucket" {
#   source     = "./services/gwlito_bucket"
#   project_id = var.project_id
#   region     = var.region
#   zone       = var.zone
# }

# module "mysql_dumps_bucket" {
#   source     = "./services/mysql_dumps_bucket"
#   project_id = var.project_id
#   region     = var.region
#   zone       = var.zone
# }


# module "my_personal_bucket" {
#   source     = "./services/my_personal_bucket"
#   project_id = var.project_id
#   region     = var.region
#   zone       = var.zone
# }

# module "services_db" {
#   source                  = "./services/services_db"
#   project_id              = var.project_id
#   region                  = var.region
#   zone                    = var.zone
#   services_db_secret_data = var.service_db_secret_data
# }

# module "apis_monorepo_triggers" {
#   source                = "./services/apis_monorepo_triggers"
#   project_id            = var.project_id
#   region                = var.region
#   zone                  = var.zone
#   service_account_email = module.setup.service_account_email
#   registry_repo_name    = module.setup.registry_repo_name
#   webhook_token         = var.webhook_token
#   gitlab_pat            = var.gitlab_pat
# }

# Variables
variable "project_id" {
  description = "Project name"
  type        = string
  default     = ""
}

variable "region" {
  description = "Region name"
  type        = string
  default     = ""
}

variable "zone" {
  description = "Zone name"
  type        = string
  default     = ""
}

# variable "service_db_secret_data" {
#   description = "Services DB secret data"
#   type        = string
# }

output "service_account_key" {
  value     = module.setup.service_account_key
  sensitive = true
}

# variable "webhook_token" {
#   description = <<EOT
#   Webhook secret of a Gitlab Enterprise with SSL Verification enabled and the following event triggers:

#   "Merge request events", "Comments", "Push events", "Tag push events"
  
#   NOTE: Each project MUST have its own webhook! So you MUST create a connection resource to each Gitlab project
#   EOT
#   type        = string
# }

# variable "gitlab_pat" {
#   description = "A GitLab personal access token with the 'api' scope access"
#   type        = string
# }