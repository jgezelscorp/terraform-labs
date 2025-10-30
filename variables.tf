variable "rg_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the resource group"
  type        = string
  default     = "canadacentral"
}

variable "vnet_name" {
  description = "Azure Vnet Name"
  type        = string
  default     = "vnet-without-name"
}

variable "subnet_prefix" {
  description = "Subnet Prefix"
  type        = string
  default     = "10.72.0.0/24"
}

variable "saname" {
  description = "Name of the Storage Account"
  type        = string
  default     = "youshouldpickaname"
}

variable "tags" {
  type = map(string)
  default = {
    "environment" = "lab",
    "owner"       = "User1-56081316@LODSPRODMCA.onmicrosoft.com"
  }
}

variable "lawname" {
  description = "LogAnalytics Workspace name"
  type        = string
  default     = "law-demo-dev"
}