variable "environnement" {
  description = "Environnement de deploiement "
  type        = string
}

variable "nom" {
  type        = string
  description = "Nom du compartiment (bucket)"


}
variable "tags" {
  description = "balise"
  type        = map(string)
  default     = {}
}

