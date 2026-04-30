variable "region" {
  type = string
}

variable "access_key" {
  type = string
}

variable "secret_key" {
  type = string
}

variable "ami" {
  type = string
  validation {
    condition     = can(regex("^ami-", var.ami))
    error_message = "The ami must start with 'ami-'."
  }
}

variable "subnet_id" {
  type = string
  validation {
    condition     = can(regex("^subnet-", var.subnet_id))
    error_message = "The subnet must start with 'subnet-'."
  }
}


variable "instance_type" {
  type = string
}

variable "key_name" {
  type = string
}

variable "hostname" {
  type = string
}
