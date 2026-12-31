resource "fastly_service_vcl" "cdn" {
  name          = "${var.service_name}-${var.environment}"
  activate      = var.activate_service
  comment       = "RemyDevClass CDN - Managed by Terraform"
  force_destroy = false

  backend {
    name              = "remigist-aws-nginx-origin"
    address           = var.origin_address
    port              = var.origin_port
    use_ssl           = false
    override_host     = var.domain_name

    connect_timeout       = 1000
    first_byte_timeout    = 15000
    between_bytes_timeout = 10000

    weight = 100
  }
}

resource "fastly_domain" "website" {
  fqdn        = var.domain_name
  service_id  = fastly_service_vcl.cdn.id
  description = "RemyDevClass public website"
}

resource "fastly_tls_subscription" "website_tls" {
  domains               = [fastly_domain.website.fqdn]
  certificate_authority = "certainly"

  depends_on = [
    fastly_domain.website
  ]
}
