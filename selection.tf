locals {
  cp = var.managed ? var.managed_provider : var.asg_provider
  compatibility = var.managed ? "MANAGED_INSTANCES" : "EC2"
}
