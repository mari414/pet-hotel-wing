import {
  to = azurerm_resource_group.shed
  id = "/subscriptions/7f344f24-e464-4836-866f-0584205790dc/resourceGroups/rg-owels-home-shed"
}

resource "azurerm_resource_group" "shed" {
  name     = "rg-owels-home-shed"
  location = var.location
  tags     = local.tags
}
