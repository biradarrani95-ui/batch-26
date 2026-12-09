variable "instance_type" {
    type = string
    description = "type of instance to be created"
    default = "marks"
  
}
variable "region" {
    type = string
    description = "region where the instance will be created"
    default = "value"
  
}
variable "key_name" {
    type = string
    description = "name of the key pair"
    default = "rani-key"
  
}
variable "ami" {
    type=string
    description = "ami id to be used for instance"
    default = "value"
  
}
variable "ami2" {
    type = string
    description = "ami id to be used"
    default = "ami-gfgggggrfvc"
  
}
variable "vpc_security_group_id" {
    type = list(string)
    description = "list of security group"
    default = [ "value" ]
  
}
variable "tags" {
    type = map(string)
    description = "tag to be applied"
    default = {
      "name" = "myec2instance"
    name= "rani"
    department="it"
    project="marks"
    }

  
}
