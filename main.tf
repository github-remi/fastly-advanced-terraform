resource "fastly_service_vcl" "cdn" {

  name = "${var.service_name}-${var.environment}"

  activate = var.activate_service

  comment = "Remigist CDN - Managed by Terraform"

  default_host = var.origin_hostname

  backend {
    name    = "remigist-aws-nginx-origin"
    address = var.origin_address
    port    = var.origin_port

    # HTTPS between Fastly and AWS
    use_ssl = true

    # Verify the origin certificate
    ssl_check_cert = true

    # Origin HTTP Host header
    override_host = var.origin_hostname

    # TLS certificate validation
    ssl_cert_hostname = var.origin_hostname

    # TLS SNI
    ssl_sni_hostname = var.origin_hostname

    connect_timeout       = 1000
    first_byte_timeout    = 15000
    between_bytes_timeout = 10000

    weight = 100
  }

  force_destroy = false
}

# Associate your domain with the Fastly service
resource "fastly_domain" "website" {

  fqdn = var.domain_name

  service_id = fastly_service_vcl.cdn.id

  description = "Remigist public website"
}

# Request a Fastly-managed TLS certificate
resource "fastly_tls_subscription" "website_tls" {

  domains = [
    fastly_domain.website.fqdn
  ]

  certificate_authority = "certainly"

  depends_on = [
    fastly_domain.website
  ]
}