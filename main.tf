terraform {
  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "~> 3.0"
    }
  }
}

resource "aws_codestarconnections_host" "gitlab_host" {
  name              = "gitlab-self"
  provider_endpoint = "https://80-port-${var.session_id}.labs.kodekloud.com/"
  provider_type     = "GitLabSelfManaged"
}

variable "session_id" {
  description = "The lab session ID for the endpoint"
  type        = string
}

variable "gitlab_token" {
  description = "GitLab personal access token"
  type        = string
  sensitive   = true
}

provider "gitlab" {
  base_url = "http://gitlab.kodekloud.com/api/v4/"
  token    = var.gitlab_token
}

resource "aws_codestarconnections_connection" "gitlab_connection" {
  name      = "gitlab-connection"
  host_arn  = aws_codestarconnections_host.gitlab_host.arn
}

resource "gitlab_project" "crypto_app" {
  name             = "crypto-app"
  description      = "Terraform-managed GitLab repository"
  visibility_level = "public"
}
