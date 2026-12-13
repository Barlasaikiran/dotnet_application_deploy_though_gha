resource "azurerm_linux_web_app" "linux_web_app" {
  name                = var.linux_web_app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = var.app_service_plan_id
  site_config {
    application_stack {
      dotnet_version = "8.0"
    }
  }
  
}