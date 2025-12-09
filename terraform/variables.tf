variable "aws_region" {
  description = "AWS Region"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project Name"
  default     = "swiggy-clone"
}

variable "github_repo_owner" {
  description = "GitHub Repository Owner"
  default     = "nitishrayalu"
}

variable "github_repo_name" {
  description = "GitHub Repository Name"
  default     = "swiggy-clone"
}

variable "github_branch" {
  description = "GitHub Branch"
  default     = "main"
}

variable "github_token" {
  description = "GitHub OAuth Token"
  type        = string
  sensitive   = true
}

variable "container_port" {
  description = "Container Port"
  default     = 3000
}
