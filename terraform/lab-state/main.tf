terraform {
  required_version = ">= 1.5.0"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }

  backend "local" {
    path = "state-novo/terraform.tfstate"
  }
}

resource "local_file" "nota" {
  filename = "${path.module}/saida/nota.txt"
  content  = "Meu primeiro recurso criado pelo OpenTofu.\n"
}
