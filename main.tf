module "dev_app" {
  source         = "./aws_modules"
  my_env         = "dev"
  instance_type  = "t2.micro"
  ami_id         = "ami-08f44e8eca9095668"
  instance_count = 1
}

module "stg_app" {
  source         = "./aws_modules"
  my_env         = "stg"
  instance_type  = "t2.medium"
  ami_id         = "ami-08f44e8eca9095668"
  instance_count = 2
}

module "prod_app" {
  source         = "./aws_modules"
  my_env         = "prod"
  instance_type  = "t2.large"
  ami_id         = "ami-08f44e8eca9095668"
  instance_count = 3
}