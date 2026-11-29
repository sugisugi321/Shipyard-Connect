# ECR Repository

resource "aws_ecr_repository" "app" {
  name                 = "shipyard-dev-app"
  image_tag_mutability = "IMMUTABLE"

  encryption_configuration {
    encryption_type = "KMS"
    kms_key         = aws_kms_key.app.arn
  }

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "shipyard-dev-app"
  }
}

# ECR Lifecycle Policy

resource "aws_ecr_lifecycle_policy" "app" {
  repository = aws_ecr_repository.app.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep latest 10 images"

        selection = {
          tagStatus   = "any"
          countType   = "imageCountMoreThan"
          countNumber = 10
        }

        action = {
          type = "expire"
        }
      }
    ]
  })
}