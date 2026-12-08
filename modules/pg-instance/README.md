## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_docker"></a> [docker](#requirement\_docker) | ~> 3.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_docker"></a> [docker](#provider\_docker) | ~> 3.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [docker_container.this](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs/resources/container) | resource |
| [docker_volume.data](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs/resources/volume) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_image_id"></a> [image\_id](#input\_image\_id) | ID на Postgres image-а (идва от root). | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Име на контейнера; volume-ът е <име>-data. | `string` | n/a | yes |
| <a name="input_password"></a> [password](#input\_password) | Парола на postgres. | `string` | n/a | yes |
| <a name="input_port"></a> [port](#input\_port) | Порт на хоста. | `number` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_connect_cmd"></a> [connect\_cmd](#output\_connect\_cmd) | n/a |
| <a name="output_volume_name"></a> [volume\_name](#output\_volume\_name) | n/a |
