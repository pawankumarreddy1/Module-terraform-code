provider "aws" {
  region = "ap-south-1"
}

module "sg" {
  source   = "./modules/security-group"
  name     = "terraform-sg"
  ssh_cidr = "0.0.0.0/0"   # ⚠️ restrict later
}

module "my_ec2" {
  source              = "./modules/ec2"
  ami                 = "ami-0ced6a024bb18ff2e"
  instance_type       = "t3.micro"
  name                = "My-First-EC2"
  key_name            = "terraform-key"
  security_group_id   = module.sg.security_group_id
  user_data           = file("./scripts/docker.sh")
}

module "dev_ec2" {
  source              = "./modules/ec2"
  ami                 = "ami-0ced6a024bb18ff2e"
  instance_type       = "t3.micro"
  name                = "Dev-EC2"
  key_name            = "terraform-key"
  security_group_id   = module.sg.security_group_id
  user_data           = file("./scripts/jenkins.sh")
}

module "prod_ec2" {
  source              = "./modules/ec2"
  ami                 = "ami-0ced6a024bb18ff2e"
  instance_type       = "t3.micro"
  name                = "Prod-EC2"
  key_name            = "terraform-key"
  security_group_id   = module.sg.security_group_id
  user_data           = file("./scripts/apache.sh")
}


