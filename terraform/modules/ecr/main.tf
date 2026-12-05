variable "repositories" {
  type = list(string)
}

variable "force_delete" {
  type        = bool
  description = "Allow deletion of repositories that still contain images"
  default     = true
}

resource "aws_ecr_repository" "repos" {
  for_each = toset(var.repositories)

  name         = each.value
  force_delete = var.force_delete

  image_scanning_configuration {
    scan_on_push = true
  }

  image_tag_mutability = "MUTABLE"
}
