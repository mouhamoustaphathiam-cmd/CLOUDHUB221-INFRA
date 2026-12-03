resource "aws_s3_bucket" "this" {
  bucket = var.nom

  tags = merge({ environnement = "env" }, var.tags)
}