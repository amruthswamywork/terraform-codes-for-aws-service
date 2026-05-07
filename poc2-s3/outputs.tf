output "bucket_name" {
  value = aws_s3_bucket.demo_bucket1.bucket
}

output "bucket_arn" {
  value = aws_s3_bucket.demo_bucket1.arn
}