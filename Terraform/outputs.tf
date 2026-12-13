output "resource_group" {
  value = module.resource_group.resource_group_name
}

output "app_service_plan" {
  value = module.app_service_plan.app_service_plan_id
}

output "linux_web_app" {
  value = module.linux_web_app.linux_web_app_id
}
