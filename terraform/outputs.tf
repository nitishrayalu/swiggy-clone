output "vpc_id" {
  value = module.vpc.vpc_id
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  value = aws_ecs_service.app.name
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "pipeline_name" {
  value = aws_codepipeline.pipeline.name
}

output "s3_artifact_bucket" {
  value = aws_s3_bucket.artifact_bucket.id
}
