provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Entreprise       = "CloudHub221"
      GereParTerraform = true
      Owner            = "MM-THIAM"
    }
  }
}

resource "random_id" "suffixe" {
  byte_length = 3
}

module "bucket_equipe" {
  source        = "./modules/bucket_equipe"
  for_each      = toset(var.equipes)
  nom           = join("-", ["cloudhub221", each.value, var.env_deploie, random_id.suffixe.hex])
  environnement = var.env_deploie
  tags          = { equipes = each.value }
}

data "aws_s3_bucket" "bucket-secu" {
  bucket = "cloudhub221-securite-logs-mmt"
  lifecycle {
    postcondition {
      error_message = "Le bucket de securite doit etre en us-east-1"
      condition     = self.bucket_region == "us-east-1"
    }
  }
}