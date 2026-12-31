resource "fastly_service_vcl" "cdn" {
  name          = "${var.service_name}-${var.environment}"
  activate      = var.activate_service
  comment       = "RemyDevClass CDN - Managed by Terraform"
  force_destroy = false

  backend {
    name          = "remigist-aws-nginx-origin"
    address       = var.origin_address
    port          = var.origin_port
    use_ssl       = false
    override_host = var.domain_name

    connect_timeout       = 1000
    first_byte_timeout    = 15000
    between_bytes_timeout = 10000

    weight = 100
  }
  request_setting {
    name      = "force-https"
    force_ssl = true
  }
}

resource "fastly_domain" "website" {
  fqdn        = var.domain_name
  service_id  = fastly_service_vcl.cdn.id
  description = "RemyDevClass public website"
}

resource "fastly_tls_subscription" "website_tls" {
  domains               = [var.domain_name]
  certificate_authority = "certainly"
}
