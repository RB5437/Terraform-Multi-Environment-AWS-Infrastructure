resource "aws_dynamodb_table" "rbb_table" {

  name         = "${var.my_env}-rbb-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Environment = var.my_env
  }
}