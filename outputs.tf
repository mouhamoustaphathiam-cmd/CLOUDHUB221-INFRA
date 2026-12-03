    output "equipes_arn_bucket" {
    description = "ARN de chaque equipe"
    value       = { for equipe, bucket in module.bucket_equipe : equipe => bucket.arn_bucket }
    }
