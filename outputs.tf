output "fastly_service_id" {
  description = "Fastly service identifier"
  value       = fastly_service_vcl.cdn.id
}

output "fastly_service_name" {
  description = "Fastly service name"
  value       = fastly_service_vcl.cdn.name
}

output "fastly_active_version" {
  description = "Currently active Fastly service version"
  value       = fastly_service_vcl.cdn.active_version
}

output "fastly_domain" {
  description = "Configured Fastly domain"
  value       = var.domain_name
}