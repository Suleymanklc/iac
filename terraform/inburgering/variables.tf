variable "railway_project_id" {
  description = "Railway project ID for inburgering"
  type        = string
  default     = "962f3d90-02de-4b76-9259-09d5b8da4479"
}

variable "github_repo" {
  description = "GitHub repo in the format owner/repo"
  type        = string
  default     = "Suleymanklc/inburgering"
}

variable "mongo_url" {
  description = "MongoDB connection string (e.g. mongodb+srv://...)"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "MongoDB database name"
  type        = string
  sensitive   = true
}

variable "emergent_llm_key" {
  description = "Emergent LLM API key"
  type        = string
  sensitive   = true
  default     = ""
}

variable "gemini_api_key" {
  description = "Google Gemini API key"
  type        = string
  sensitive   = true
}
