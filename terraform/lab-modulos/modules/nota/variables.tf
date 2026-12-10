variable "ambiente" {
  type        = string
  description = "Ambiente do arquivo: dev ou prod."

  validation {
    condition     = contains(["dev", "prod"], var.ambiente)
    error_message = "O ambiente deve ser 'dev' ou 'prod'."
  }
}

variable "texto" {
  type        = string
  description = "Texto que vai dentro do arquivo."
  default     = "Arquivo criado por um módulo."
}
