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

output "fastly_tls_dns_challenges" {
  description = "DNS records required to validate the Fastly-managed TLS certificate"
  value       = fastly_tls_subscription.website_tls.managed_dns_challenges
}