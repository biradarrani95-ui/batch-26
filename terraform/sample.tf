terraform {
  backend "s3" {
    bucket = "terraform-state-rani"
    key = "terraform.tfstate"
    region = ""
    
  }
}
provider "aws" {
    region= "us-west-1"   
}

locals{
  availability_zones= ["us-east-la"]
}












resource "aws_instance" "myec2" {
    ami= ami-0ad73b3de6a14fc1b
    instance_type= "t3.micro"
    key_pair="rani-key"
    security_group= ["sg-02dec192a68c1a189"]
    tags= {
        name="myec2instance"
        name="rani"
        department = "IT"
        project = "marks"
    }
    availability_zone = local.availability_zones[count.index]
}
resource "aws_instance" "myec2" {
    count = 2
    ami = var.ami2
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = var.vpc_security_group_id
    tags = var.tags
  
}
resource "aws_instance" "myec2-3" {

    ami = data.aws_ami.myami.id
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = var.vpc_security_group_id
    tags = var.tags
    depends_on = [ aws_security_group.mysg ]
  
}
resource "aws_security_group" "mysg" {
  vpc_id = "vpc-0fssffeeg"
  name = "my-security-group"
  description = "my-security-group"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress  {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  }

}

data "aws_ami" "myami" {
    most_recent = true
    owners = [self]
    filter {
      name="name"
      values = ["my-custom-ami- *"]
    }
  
}
data "aws_security_group" "mysecuritygroup"{
    filter {
      name="group-name"
      values = ["my-security-group"]
    }
}