# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}


resource "azurerm_resource_group" "main" {
  name     = var.name
  location = var.location
  tags = {
    vaUCID         = var.app
    environment = var.environment
    creator     = var.creator
  }
}

resource "null_resource" "nada" {

}

resource "aws_instance" "example" {
  ami           = "ami-005e54dee72cc1d00"
  instance_type = "t3.micro"
  region = "eu-central-1"

  tags = {
    vaUCID = "HelloWorld"
  }
}
