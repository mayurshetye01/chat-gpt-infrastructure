/*data "aws_iam_policy_document" "s3_policy" {
  statement {
    actions = [
      "s3:GetObject"]
    resources = [
      "${aws_s3_bucket.chat-gpt-frontend.arn}/*"]

    principals {
      type = "AWS"
      identifiers = [
        aws_cloudfront_origin_access_identity.frontend-bucket-oci.iam_arn]
    }
  }
}

resource "aws_s3_bucket_policy" "frontend-bucket-policy" {
  bucket = aws_s3_bucket.chat-gpt-frontend.id
  policy = data.aws_iam_policy_document.s3_policy.json
}*/

resource "aws_s3_bucket" "chat-gpt-frontend" {
  bucket = "${var.env}-chat-gpt-frontend"
  //acl = "private"

  cors_rule {
    allowed_headers = ["Authorization", "Content-Length"]
    allowed_methods = ["GET", "HEAD"]
    // TODO - should allow only specific origins like var.domain, but since this is a test application use *
    allowed_origins = ["*"]
    max_age_seconds = 3000
  }

  website {
    index_document = "index.html"
    error_document = "index.html"
  }

  tags = {
    Name = "${var.env}-chat-gpt-frontend"
  }
}
