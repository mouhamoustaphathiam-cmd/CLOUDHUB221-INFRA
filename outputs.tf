output "equipes_arn_bucket" {
  description = "ARN de chaque equipe"
  value       = { for equipe, bucket in module.bucket_equipe : equipe => bucket.arn_bucket }
}

output "arn_bucket_secu" {
  description = "ARN du bucket securite"
  value       = data.aws_s3_bucket.bucket-secu.arn
}