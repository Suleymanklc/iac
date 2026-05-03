terraform {
  required_providers {
    railway = {
      source  = "terraform-community-providers/railway"
      version = "~> 0.4"
    }
  }
  required_version = ">= 1.3.0"
}

provider "railway" {
  # Reads RAILWAY_TOKEN env var (set via ~/.zshrc or CI secrets) — never hardcoded
  # CLI auth: run `railway login --browserless` once locally
}

# ── Existing Railway project (referenced by ID — not managed by Terraform) ───
locals {
  project_id = var.railway_project_id
}

# ── Environments ─────────────────────────────────────────────────────────────
resource "railway_environment" "staging" {
  project_id = local.project_id
  name       = "staging"
}

resource "railway_environment" "production" {
  project_id = local.project_id
  name       = "production"
}

# ── Service: Python backend ──────────────────────────────────────────────────
resource "railway_service" "backend" {
  project_id         = local.project_id
  name               = "backend"
  source_repo        = var.github_repo
  source_repo_branch = "main"
}

# ── Secret variables — injected per environment ──────────────────────────────
locals {
  secrets = {
    MONGO_URL        = var.mongo_url
    DB_NAME          = var.db_name
    EMERGENT_LLM_KEY = var.emergent_llm_key
    GEMINI_API_KEY   = var.gemini_api_key
  }

  # Subset already confirmed set on staging via API (provider import bug workaround)
  staging_via_api = toset(["DB_NAME", "GEMINI_API_KEY"])
  staging_via_tf  = { for k, v in local.secrets : k => v if !contains(tolist(local.staging_via_api), k) }
}

resource "railway_variable" "staging_secrets" {
  for_each = local.staging_via_tf

  environment_id = railway_environment.staging.id
  service_id     = railway_service.backend.id
  name           = each.key
  value          = each.value

  lifecycle {
    ignore_changes = [value]
  }
}

resource "railway_variable" "production_secrets" {
  for_each = local.secrets

  environment_id = railway_environment.production.id
  service_id     = railway_service.backend.id
  name           = each.key
  value          = each.value
}
