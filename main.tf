resource "azurerm_resource_group" "main" {
  name     = var.name
  location = var.location
  #tags = {
   # vaUCID         = var.app
    #environment = var.environment
    #creator     = var.creator
  #}
}

resource "null_resource" "nada" {

}

resource "aws_instance" "example" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  tags = {
    Name = "HelloWorld"
  }
}
