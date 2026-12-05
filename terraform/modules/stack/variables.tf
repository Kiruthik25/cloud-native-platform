variable "environment" {
  type        = string
  description = "Environment identifier used in names and tags"
}

variable "availability_zone_suffixes" {
  type        = list(string)
  description = "Ordered availability zone suffixes for subnet creation"
  default     = ["a", "b", "c"]
}

variable "region" {
  type        = string
  description = "AWS region for the workload"
}

variable "vpc_cidr" {
  type        = string
  description = "IPv4 CIDR for the environment VPC"
}

variable "instance_types" {
  type        = list(string)
  description = "EC2 instance types for the EKS managed node group"
}

variable "capacity_type" {
  type        = string
  description = "EKS node group capacity type"
}

variable "min_size" {
  type        = number
  description = "Minimum worker nodes"
}

variable "desired_size" {
  type        = number
  description = "Desired worker nodes"
}

variable "max_size" {
  type        = number
  description = "Maximum worker nodes"
}

variable "disk_size" {
  type        = number
  description = "Worker node root volume size in GiB"
}
