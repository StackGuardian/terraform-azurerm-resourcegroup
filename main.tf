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
tags = {
    vaUCID         = var.app
    environment = var.environment
    creator     = var.creator
  }
}
