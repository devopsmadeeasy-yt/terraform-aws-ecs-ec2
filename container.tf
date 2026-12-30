locals {
  worker = {
    name      = "worker"
    image     = var.worker_image
    essential = true
    user      = "10001"
  }
}
