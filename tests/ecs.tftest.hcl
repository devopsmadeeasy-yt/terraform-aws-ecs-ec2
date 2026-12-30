mock_provider "aws" {}
variables {
  region = "us-west-2"
  cluster_arn = "arn:aws:ecs:us-west-2:123456789012:cluster/dme-dev"
  asg_provider = "dme-dev-asg"
  managed_provider = "dme-dev-managed"
  managed = false
  worker_image = "123456789012.dkr.ecr.us-west-2.amazonaws.com/worker:example"
  execution_role_arn = "arn:aws:iam::123456789012:role/ecsTaskExecutionRole"
}
run "ec2_contract" {
  command = plan
  assert {
    condition = one(aws_ecs_service.worker.capacity_provider_strategy).capacity_provider == var.asg_provider && one(aws_ecs_task_definition.worker.requires_compatibilities) == "EC2"
    error_message = "Expected ASG provider and EC2 compatibility."
  }
  assert {
    condition = aws_ecs_service.worker.desired_count == 2 && one(aws_ecs_service.worker.capacity_provider_strategy).weight == 1
    error_message = "Expected two tasks and weight one."
  }
}
run "managed_contract" {
  command = plan
  variables { managed = true }
  assert {
    condition = one(aws_ecs_service.worker.capacity_provider_strategy).capacity_provider == var.managed_provider && one(aws_ecs_task_definition.worker.requires_compatibilities) == "MANAGED_INSTANCES"
    error_message = "Expected managed provider and MANAGED_INSTANCES compatibility."
  }
  assert {
    condition = aws_ecs_task_definition.worker.network_mode == "host" && aws_ecs_service.worker.desired_count == 2
    error_message = "Expected two host-network worker tasks."
  }
}
