resource "aws_ecr_repository" "chat-gpt-backend" {
  name = "chat-gpt-backend"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }

  count = local.deploy_global_resources
}

resource "aws_ecr_lifecycle_policy" "chat-gpt-backend-policy"{
  repository = aws_ecr_repository.chat-gpt-backend[0].name

  count = local.deploy_global_resources

  policy = <<EOF
{
    "rules": [
        {
            "rulePriority": 1,
            "description": "Delete untagged images after 7 days",
            "selection": {
                "tagStatus": "untagged",
                "countType": "sinceImagePushed",
                "countUnit": "days",
                "countNumber": 1
            },
            "action": {
                "type": "expire"
            }
        }
    ]
}
EOF
}