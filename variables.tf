
variable "service_name" {
  type    = string
  default = "remydevclass-cdn"
}

variable "domain_name" {
  type    = string
  default = "fastly.remydevclass.com"
}

variable "origin_address" {
  type    = string
  default = "3.94.163.160"
}

variable "origin_port" {
  type    = number
  default = 80
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "activate_service" {
  type    = bool
  default = false
}
