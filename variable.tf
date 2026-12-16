variable "project_id" {
    description = "GCP Project ID"
    type        = string
}

variable "region" {
    description = "GCP region"
    type        = string
}


variable "zone" {
    description = "gcp zone"
    type        = string
}

variable "vpc_name" {
    description = "GCP VPC name"
    type        = string
}

variable "VPC Subnet_cidr" {
    description = " VPC subnet cidr range"
    type        = string
}

variable "VM name" {
    description = "gcp VM name"
    type        = string
}

variable "GCP machinetype {
    description = " machinetype"
    type        = string
}

variable "ssh_source range" {
    description = " SSH key"
    type        = string
}