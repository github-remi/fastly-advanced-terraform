variable "service_name" {
  type    = string
  default = "remydevclass-cdn"
}

variable "domain_name" {
  type    = string
  default = "remydevclass.com"
}

variable "origin_address" {
  type    = string
  default = "18.209.45.68"
}

variable "origin_hostname" {
  type    = string
  default = "remydevclass.com"
}

variable "origin_port" {
  type    = number
  default = 443
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "activate_service" {
  type    = bool
  default = false
}