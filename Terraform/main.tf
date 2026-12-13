module "resource_group" {
  source = "./Modules/ResourceGroup"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "app_service_plan" {
  source = "./Modules/AppServicePlan"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  app_service_plan_name = var.app_service_plan_name
}

module "linux_web_app" {
  source = "./Modules/WebApp"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  app_service_plan_id = module.app_service_plan.app_service_plan_id
  linux_web_app_name  = var.linux_web_app_name
}