resource "aws_s3_bucket" "buckets_2_obsidian" {
  bucket        = "buckets-2-obsidian"
  force_destroy = true

  tags = {
    Name = "Jenkins-Bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "buckets_2_obsidian_public" {
  bucket = aws_s3_bucket.buckets_2_obsidian.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "buckets_2_obsidian_policy" {
  bucket = aws_s3_bucket.buckets_2_obsidian.id

  depends_on = [aws_s3_bucket_public_access_block.buckets_2_obsidian_public]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.buckets_2_obsidian.arn}/*"
      }
    ]
  })
}

resource "aws_s3_object" "Webhook_run" {
  bucket       = aws_s3_bucket.buckets_2_obsidian.id
  key          = "Webhook-Run.png"
  source       = "./bucket-images/Webhook-Run.png"
  content_type = "image/png"
  etag         = filemd5("./bucket-images/Webhook-Run.png")
}

resource "aws_s3_object" "Armageddon_link" {
  bucket       = aws_s3_bucket.buckets_2_obsidian.id
  key          = "Armageddon-link.txt"
  source       = "./bucket-images/Armageddon-link.txt"
  content_type = "text/plain"
  etag         = filemd5("./bucket-images/Armageddon-link.txt")
}

resource "aws_s3_object" "Webhook_Successful_Build" {
  bucket       = aws_s3_bucket.buckets_2_obsidian.id
  key          = "Webhook-Successful-Build.png"
  source       = "./bucket-images/Webhook-Successful-Build.png"
  content_type = "image/png"
  etag         = filemd5("./bucket-images/Webhook-Successful-Build.png")
}


resource "aws_s3_object" "Pipeline_Overview" {
  bucket       = aws_s3_bucket.buckets_2_obsidian.id
  key          = "Pipeline-Overview.png"
  source       = "./bucket-images/Pipeline-Overview.png"
  content_type = "image/jpeg"
  etag         = filemd5("./bucket-images/Pipeline-Overview.png")
}

resource "aws_s3_object" "Jenkins_sever" {
  bucket       = aws_s3_bucket.buckets_2_obsidian.id
  key          = "Jenkins-EC2.png"
  source       = "./bucket-images/Jenkins-EC2.png"
  content_type = "image/jpeg"
  etag         = filemd5("./bucket-images/Jenkins-EC2.png")
}

resource "aws_s3_object" "S3_Bucket_Contents01" {
  bucket       = aws_s3_bucket.buckets_2_obsidian.id
  key          = "S3-Bucket-Contents01.png"
  source       = "./bucket-images/S3-Bucket-Contents01.png"
  content_type = "image/jpeg"
  etag         = filemd5("./bucket-images/S3-Bucket-Contents01.png")
}