output "website_url" {
  value = azurerm_storage_account.pantry.primary_web_endpoint
}

output "guest_count" {
  value = length(var.guests)
}
