resource "aws_ecs_service" "worker" {
  name            = "dme-dev-worker"
  cluster         = var.cluster_arn
  task_definition = aws_ecs_task_definition.worker.arn
  desired_count   = 2
  capacity_provider_strategy {
    capacity_provider = local.cp
    weight            = 1
  }
}
