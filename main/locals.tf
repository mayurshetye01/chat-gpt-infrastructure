locals {
  app = "chat-gpt"

  env = var.env

  ami_id = "ami-0875357c9ed5e8424"

  deploy_global_resources = var.deploy_global_resources == true ? 1 : 0

  s3_origin_id = "${var.env}-chat-gpt-frontend-origin"
}
