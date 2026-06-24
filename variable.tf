variable "dynamo_table_name" {
  type        = string
  default     = "rbb-multi-env-table"
  description = "this is table name for Dynamodb"
}

variable "ami_id" {
  default     = "ami-08f44e8eca9095668"
  type        = string
  description = "this is ami id for EC2"

}

variable "instance_type" {
  default     = "t2.micro"
  type        = string
  description = "this is instance type for ec2"

}