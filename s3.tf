resource "aws_s3_bucket" "rbb-s3-bucket" {
  #arguments
  bucket = "rbb-multi-env"
  tags = {
    Name = "rbb-multi-env"
  }
}