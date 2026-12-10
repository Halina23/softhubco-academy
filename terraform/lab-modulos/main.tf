terraform {
  required_version = ">= 1.5.0"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

module "nota_dev" {
  source   = "./modules/nota"
  ambiente = "dev"
}

module "nota_prod" {
  source   = "./modules/nota"
  ambiente = "prod"
  texto    = "Arquivo de producao, criado pelo mesmo modulo."
}

output "arquivo_dev" {
  value = module.nota_dev.caminho
}

output "arquivo_prod" {
  value = module.nota_prod.caminho
}
