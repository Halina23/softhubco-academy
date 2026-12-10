<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_local"></a> [local](#requirement\_local) | >= 2.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_local"></a> [local](#provider\_local) | >= 2.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [local_file.this](https://registry.terraform.io/providers/hashicorp/local/latest/docs/resources/file) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ambiente"></a> [ambiente](#input\_ambiente) | Ambiente do arquivo: dev ou prod. | `string` | n/a | yes |
| <a name="input_texto"></a> [texto](#input\_texto) | Texto que vai dentro do arquivo. | `string` | `"Arquivo criado por um módulo."` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_caminho"></a> [caminho](#output\_caminho) | Caminho do arquivo criado. |
<!-- END_TF_DOCS -->