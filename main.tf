# Generate a random suffix for the bucket name
resource "random_id" "bucket_suffix" {
  byte_length = 4  # 8-character hex string
}

# Create the S3 bucket
resource "aws_s3_bucket" "bucket1" {
  bucket = "charissa-terraform-s3-${random_id.bucket_suffix.hex}"  # globally unique
  force_destroy = true
}