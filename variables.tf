variable "region" { type = string }
variable "cluster_arn" { type = string }
variable "asg_provider" { type = string }
variable "managed_provider" { type = string }
variable "managed" { type = bool }
variable "worker_image" { type = string }
variable "execution_role_arn" { type = string }
