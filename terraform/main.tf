provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "main" {
  cidr_block = "192.168.2.0/24"

  tags = {
    Name      = "Drift-Demo-BOT"
    yor_trace = "2b2b1359-ccfb-4f06-ac7b-5c7d89007e31"
  }
}

resource "aws_s3_bucket" "drift_demo" {
  bucket = "aschnitzer-drift-detection-bot"

  tags = {
    Name      = "Drift-Demo-BOT"
    yor_trace = "9386b79a-94bc-4b1e-b249-7cb4a98b2e11"
  }
}

resource "aws_s3_bucket_ownership_controls" "drift_demo" {
  bucket = aws_s3_bucket.drift_demo.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "drift_demo" {
  bucket = aws_s3_bucket.drift_demo.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "drift_demo" {
  depends_on = [
    aws_s3_bucket_ownership_controls.drift_demo,
    aws_s3_bucket_public_access_block.drift_demo,
  ]

  bucket = aws_s3_bucket.drift_demo.id
  acl    = "public-read"
}
