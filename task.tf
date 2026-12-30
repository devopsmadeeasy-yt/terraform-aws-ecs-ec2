resource "aws_ecs_task_definition" "worker" {
  family                   = "dme-dev-worker"
  requires_compatibilities = [local.compatibility]
  network_mode             = "host"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = var.execution_role_arn
  container_definitions    = jsonencode([local.worker])
}
