// Not required since no website domain will be registered for test application
/*resource "aws_acm_certificate" "certificate_alb_dev" {
  domain_name = "*.chat-gpt.xyz"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}*/