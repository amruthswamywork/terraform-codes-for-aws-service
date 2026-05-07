# Create S3 Bucket
resource "aws_s3_bucket" "demo_bucket1" {

  bucket = "my-terraform-demo-bucket-amruth-123456"

  tags = {
    Name        = "Terraform Demo Bucket"
    Environment = "Dev"
  }
}

# Enable Versioning

resource "aws_s3_bucket_versioning" "versioning" {

  bucket = aws_s3_bucket.demo_bucket1.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Block Public Access

resource "aws_s3_bucket_public_access_block" "public_access" {

  bucket = aws_s3_bucket.demo_bucket1.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}