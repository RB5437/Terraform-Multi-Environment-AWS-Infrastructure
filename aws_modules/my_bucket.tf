resource "aws_s3_bucket" "rbb_s3_bucket" {

  bucket = "${var.my_env}-rbb-multi-env"

  tags = {
    Name        = "${var.my_env}-rbb-multi-env"
    Environment = var.my_env
  }
}