variable "service_name" {
  description = "Name of the Fastly CDN service"
  type        = string
  default     = "advanced-terraform-cdn"
}

variable "domain_name" {
  description = "Public domain served through Fastly"
  type        = string
}

variable "origin_address" {
  description = "Hostname of the origin server"
  type        = string
}

variable "origin_hostname" {
  description = "Hostname used for origin TLS and HTTP Host header"
  type        = string
}

variable "origin_port" {
  description = "Origin server port"
  type        = number
  default     = 443
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "activate_service" {
  description = "Whether Terraform should activate the Fastly service"
  type        = bool
  default     = false
}