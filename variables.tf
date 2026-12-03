variable "equipes" {
  description = "les equipes de CLOUDHUB221"
  type        = list(string)
  default     = ["finance", "marketing", "logistique"]

}

variable "env_deploie" {
  description = "environement de deploiement"
  type        = string
  default     = "dev"
}