terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

locals {
  wing_id = "rg-${replace(lower(var.wing_name), " ", "-")}"

  tags = {
    owner = var.owner
    wing  = var.wing_name
  }
}

resource "azurerm_resource_group" "wing" {
  name     = local.wing_id
  location = var.location
  tags     = merge(local.tags, { cleaned_by = var.owner })
}

resource "azurerm_storage_account" "pantry" {
  name                     = "petwing${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.wing.name
  location                 = azurerm_resource_group.wing.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  https_traffic_only_enabled = true
  tags = local.tags

  static_website {
    index_document = "index.html"
  }
}

resource "azurerm_storage_blob" "welcome" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.pantry.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"

  source_content = <<-HTML
    <meta charset="utf-8">
    <h1>Welcome to ${var.wing_name}!</h1>
    <p>Owner: ${var.owner}</p>
    <p>Our guests: ${join(", ", var.guests)}</p>
  HTML
}
