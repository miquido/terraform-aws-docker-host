# aws-docker-host <a href="https://miquido.com"><img align="right" src="https://cdn.miquido.dev/miquido-logo.png" width="150" /></a>

AWS EC2 Docker host with Traefik, OIDC runner, and WAL-G backups

## Development

```bash
make init   # run once after cloning
make readme # regenerate README.md
make lint   # lint terraform code
```

## Usage

```hcl
module "docker_host" {
  source = "git@gitlab.miquido.com:miquido/terraform/aws-docker-host.git?ref=v1.0.0"

  project     = "myproject"
  environment = "dev"
  region      = "eu-central-1"

  ami_id          = "ami-0a1b2c3d4e5f67890"
  instance_type   = "t3.small"
  subnet_id       = "subnet-0a1b2c3d4e5f67890"
  ssh_ip_range    = "10.0.0.0/8"
  domain          = "dev.example.com"
  acme_email      = "ops@example.com"
  route53_zone_id = "Z1234567890ABC"

  oidc_jwks_url      = "https://gitlab.com/-/jwks"
  oidc_audience      = "https://gitlab.com"
  oidc_expected_subs = ["project_path:mygroup/myrepo:ref_type:branch:ref:main"]
  ip_allowlist       = "0.0.0.0/0"
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | ~> 3.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.51.0 |
| <a name="provider_random"></a> [random](#provider\_random) | 3.9.1 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_docker_host"></a> [docker\_host](#module\_docker\_host) | git::https://github.com/miquido/terraform-docker-host.git | v2.7.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [aws_cloudwatch_dashboard.traefik](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_dashboard) | resource |
| [aws_cloudwatch_log_group.docker](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_group) | resource |
| [aws_dlm_lifecycle_policy.data](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dlm_lifecycle_policy) | resource |
| [aws_ebs_volume.data](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ebs_volume) | resource |
| [aws_eip.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eip) | resource |
| [aws_eip_association.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/eip_association) | resource |
| [aws_iam_instance_profile.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_instance_profile) | resource |
| [aws_iam_role.dlm](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role.instance](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role.walg_replication](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy.cloudwatch](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy.dlm](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy.ecr](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy.route53_acme](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy.walg_replication](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy_attachment.ssm](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_instance.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_route53_record.apex](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_route53_record.wildcard](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_s3_bucket.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_lifecycle_configuration.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_public_access_block.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_replication_configuration.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_replication_configuration) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.walg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_security_group.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_ssm_maintenance_window.patch](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_maintenance_window) | resource |
| [aws_ssm_maintenance_window_target.host](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_maintenance_window_target) | resource |
| [aws_ssm_maintenance_window_task.patch](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_maintenance_window_task) | resource |
| [aws_volume_attachment.data](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/volume_attachment) | resource |
| [random_password.registry](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_acme_email"></a> [acme\_email](#input\_acme\_email) | Email for Let's Encrypt ACME registration | `string` | n/a | yes |
| <a name="input_ami_id"></a> [ami\_id](#input\_ami\_id) | Ubuntu 22.04 LTS AMI ID (region-specific) | `string` | n/a | yes |
| <a name="input_cloudwatch_log_retention_days"></a> [cloudwatch\_log\_retention\_days](#input\_cloudwatch\_log\_retention\_days) | Number of days to retain CloudWatch logs. | `number` | `30` | no |
| <a name="input_create_apex_record"></a> [create\_apex\_record](#input\_create\_apex\_record) | Create the A record for the apex of domain. Set to false to leave the apex pointing elsewhere (e.g. while migrating a live hostname onto this host: test it via /etc/hosts, then switch the record). The wildcard record, and with it docker.<domain>, is always created. | `bool` | `true` | no |
| <a name="input_data_volume_size"></a> [data\_volume\_size](#input\_data\_volume\_size) | n/a | `number` | `20` | no |
| <a name="input_data_volume_snapshot_id"></a> [data\_volume\_snapshot\_id](#input\_data\_volume\_snapshot\_id) | Snapshot to create the data volume from, e.g. to restore after losing the host. Only read when the volume is created (`tofu apply -replace=...aws_ebs_volume.data`); changing it on an existing volume does nothing. | `string` | `null` | no |
| <a name="input_docker_compose_runner_image"></a> [docker\_compose\_runner\_image](#input\_docker\_compose\_runner\_image) | n/a | `string` | `"ghcr.io/miquido/gitlab-docker-compose-host:v1.5.0"` | no |
| <a name="input_docker_prune_schedule"></a> [docker\_prune\_schedule](#input\_docker\_prune\_schedule) | Cron schedule for Docker image pruning via Ofelia. Set to empty string to disable. | `string` | `"0 3 * * *"` | no |
| <a name="input_domain"></a> [domain](#input\_domain) | Base domain (e.g. dmc.example.com). Wildcard cert will be issued for *.domain. | `string` | n/a | yes |
| <a name="input_ebs_snapshot_retention_count"></a> [ebs\_snapshot\_retention\_count](#input\_ebs\_snapshot\_retention\_count) | Number of daily data volume snapshots to keep. | `number` | `14` | no |
| <a name="input_ebs_snapshot_time"></a> [ebs\_snapshot\_time](#input\_ebs\_snapshot\_time) | UTC time (HH:MM) of the daily data volume snapshot. | `string` | `"23:45"` | no |
| <a name="input_ecr_login_healthcheck_interval"></a> [ecr\_login\_healthcheck\_interval](#input\_ecr\_login\_healthcheck\_interval) | Interval of the healthcheck of the ecr-login service after the start (it only gates docker-compose-runner; the token is refreshed every 6 h by the loop in the service). During the start it is checked every 2 s. Every check is a docker exec (about 150 ms of CPU). | `string` | `"1h"` | no |
| <a name="input_ecr_registry_url"></a> [ecr\_registry\_url](#input\_ecr\_registry\_url) | ECR registry URL (e.g. 123456789.dkr.ecr.us-east-1.amazonaws.com). Leave empty to skip ECR setup. | `string` | `""` | no |
| <a name="input_enable_autoheal"></a> [enable\_autoheal](#input\_enable\_autoheal) | Run willfarrell/autoheal (multi-arch, runs on Graviton), which restarts containers that Docker reports as `unhealthy`. Opt-in per container: only those with the label `autoheal=true` and a HEALTHCHECK are touched, so enabling it changes nothing until a project labels a container. It mounts the Docker socket, like the runner. | `bool` | `true` | no |
| <a name="input_enable_ebs_snapshots"></a> [enable\_ebs\_snapshots](#input\_enable\_ebs\_snapshots) | Take daily EBS snapshots of the data volume with Data Lifecycle Manager. | `bool` | `true` | no |
| <a name="input_enable_metrics"></a> [enable\_metrics](#input\_enable\_metrics) | Ship Docker logs to CloudWatch Logs (awslogs driver) and Traefik metrics through the CloudWatch Agent. | `bool` | `true` | no |
| <a name="input_enable_registry"></a> [enable\_registry](#input\_enable\_registry) | Run a docker registry on the host (registry.<domain>) instead of ECR, protected with basic auth. Credentials are generated unless registry\_username/registry\_password/registry\_htpasswd are given; read them from the registry\_* outputs. | `bool` | `false` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | n/a | `string` | n/a | yes |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | n/a | `string` | `"t3.small"` | no |
| <a name="input_ip_allowlist"></a> [ip\_allowlist](#input\_ip\_allowlist) | CIDR range allowed to access the docker-compose-runner endpoint | `string` | n/a | yes |
| <a name="input_oidc_audience"></a> [oidc\_audience](#input\_oidc\_audience) | Expected OIDC audience for docker-compose-runner | `string` | n/a | yes |
| <a name="input_oidc_expected_subs"></a> [oidc\_expected\_subs](#input\_oidc\_expected\_subs) | List of expected OIDC subjects for docker-compose-runner | `list(string)` | n/a | yes |
| <a name="input_oidc_jwks_url"></a> [oidc\_jwks\_url](#input\_oidc\_jwks\_url) | JWKS URL for docker-compose-runner OIDC authentication | `string` | n/a | yes |
| <a name="input_patch_window_schedule"></a> [patch\_window\_schedule](#input\_patch\_window\_schedule) | SSM maintenance window (cron or rate expression, time zone Europe/Warsaw) in which AWS-RunPatchBaseline installs the OS updates and reboots the host only if one needs it (a new kernel). unattended-upgrades of the Ubuntu image already installs the security updates daily but never reboots. Null (default) creates no window. | `string` | `null` | no |
| <a name="input_postgres_ingress_cidr_blocks"></a> [postgres\_ingress\_cidr\_blocks](#input\_postgres\_ingress\_cidr\_blocks) | CIDR blocks allowed to reach port 5432 (Traefik's TLS-routed Postgres entrypoint). Set to [] when no Postgres is published through Traefik. | `list(string)` | <pre>[<br/>  "0.0.0.0/0"<br/>]</pre> | no |
| <a name="input_project"></a> [project](#input\_project) | n/a | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | n/a | `string` | n/a | yes |
| <a name="input_registry_htpasswd"></a> [registry\_htpasswd](#input\_registry\_htpasswd) | Override: htpasswd entries (bcrypt, comma-separated) for the built-in registry. Default: one entry for registry\_username with a generated password. | `string` | `""` | no |
| <a name="input_registry_password"></a> [registry\_password](#input\_registry\_password) | Override: password for registry\_username. Default: generated (see the registry\_password output). | `string` | `""` | no |
| <a name="input_registry_username"></a> [registry\_username](#input\_registry\_username) | Override: user of the built-in registry (and the one the host logs in with). Default: ci. | `string` | `""` | no |
| <a name="input_root_volume_size"></a> [root\_volume\_size](#input\_root\_volume\_size) | n/a | `number` | `20` | no |
| <a name="input_route53_zone_id"></a> [route53\_zone\_id](#input\_route53\_zone\_id) | Route53 hosted zone ID for the domain | `string` | n/a | yes |
| <a name="input_service_healthcheck_interval"></a> [service\_healthcheck\_interval](#input\_service\_healthcheck\_interval) | Interval of the image healthchecks of ofelia and autoheal (the test commands are the images' own). Every check is a docker exec (about 150 ms of CPU). | `string` | `"1m"` | no |
| <a name="input_ssh_ip_range"></a> [ssh\_ip\_range](#input\_ssh\_ip\_range) | CIDR allowed SSH access. Null opens no SSH port at all (use SSM Session Manager). | `string` | `null` | no |
| <a name="input_ssh_public_keys"></a> [ssh\_public\_keys](#input\_ssh\_public\_keys) | List of SSH public keys added to the ubuntu user's authorized\_keys on the EC2 instance. | `list(string)` | `[]` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | n/a | `string` | n/a | yes |
| <a name="input_swap_size_gb"></a> [swap\_size\_gb](#input\_swap\_size\_gb) | Size in GB of a swap file on the root volume, created at first boot. 0 disables it. Only a new instance gets it (user\_data is not re-applied to an existing one). | `number` | `2` | no |
| <a name="input_swappiness"></a> [swappiness](#input\_swappiness) | vm.swappiness when swap\_size\_gb is set. A low value keeps the hot working set in RAM and moves only cold pages out. | `number` | `20` | no |
| <a name="input_traefik_access_log"></a> [traefik\_access\_log](#input\_traefik\_access\_log) | Enable the Traefik access log (JSON, one line per request, including the client address) on stdout. With enable\_metrics it is shipped to CloudWatch Logs together with the other container logs. Traefik is the only place that sees the real client IP, so this is the only record of who called a service. | `bool` | `false` | no |
| <a name="input_traefik_rate_limit"></a> [traefik\_rate\_limit](#input\_traefik\_rate\_limit) | Rate limit per client address for every router (one Traefik middleware on the websecure entrypoint): average requests per period, burst, and ip\_depth, the position counted from the right of X-Forwarded-For that is the client (1 = the address the last trusted proxy appended). Behind a CDN set it with traefik\_trusted\_ips or trust\_prefix\_list\_ranges. Null = no limit. | <pre>object({<br/>    average  = number<br/>    burst    = number<br/>    period   = optional(string, "1s")<br/>    ip_depth = optional(number, 1)<br/>  })</pre> | `null` | no |
| <a name="input_traefik_trusted_ips"></a> [traefik\_trusted\_ips](#input\_traefik\_trusted\_ips) | Addresses (CIDR) of the proxies in front of Traefik whose X-Forwarded-* headers it trusts. Without trusted proxies Traefik replaces X-Forwarded-For with the address of the connection, so behind a CDN every visitor looks like the CDN. | `list(string)` | `[]` | no |
| <a name="input_trust_prefix_list_ranges"></a> [trust\_prefix\_list\_ranges](#input\_trust\_prefix\_list\_ranges) | Also trust the address ranges of the managed prefix lists in web\_ingress\_prefix\_list\_ids (for the CloudFront list: the whole CDN). | `bool` | `false` | no |
| <a name="input_use_spot"></a> [use\_spot](#input\_use\_spot) | Use EC2 Spot instance (persistent, stop on interruption). Reduces cost ~70% for dev environments. | `bool` | `false` | no |
| <a name="input_walg_backup_retention_days"></a> [walg\_backup\_retention\_days](#input\_walg\_backup\_retention\_days) | Number of days to retain WAL-G backups in S3 before automatic deletion. | `number` | `30` | no |
| <a name="input_walg_bucket_versioning"></a> [walg\_bucket\_versioning](#input\_walg\_bucket\_versioning) | Keep object versions in the WAL-G bucket, so an overwritten or deleted backup/WAL object can be recovered for walg\_noncurrent\_version\_retention\_days. | `bool` | `true` | no |
| <a name="input_walg_noncurrent_version_retention_days"></a> [walg\_noncurrent\_version\_retention\_days](#input\_walg\_noncurrent\_version\_retention\_days) | Days to keep noncurrent versions (overwritten or deleted objects) of the WAL-G bucket. Only has an effect with walg\_bucket\_versioning. | `number` | `14` | no |
| <a name="input_walg_replication_destination_bucket_arn"></a> [walg\_replication\_destination\_bucket\_arn](#input\_walg\_replication\_destination\_bucket\_arn) | ARN of a bucket (normally in a dedicated backup account) to replicate the WAL-G bucket into, one-way and without deletions. The destination must be versioned and its policy must accept the role named <project>-<environment>-walg-replication (output walg\_replication\_role\_arn). null disables replication. | `string` | `null` | no |
| <a name="input_web_http_enabled"></a> [web\_http\_enabled](#input\_web\_http\_enabled) | Open port 80 (Traefik, plain HTTP) as well as 443. The ACME DNS challenge and an https-only CloudFront origin do not need it. | `bool` | `true` | no |
| <a name="input_web_ingress_cidr_blocks"></a> [web\_ingress\_cidr\_blocks](#input\_web\_ingress\_cidr\_blocks) | CIDR blocks allowed to reach ports 80 and 443 (Traefik). Default is the whole internet; restrict it for an internal-only service, or set it to [] and use web\_ingress\_prefix\_list\_ids. The ACME DNS challenge does not need the ports open. | `list(string)` | <pre>[<br/>  "0.0.0.0/0"<br/>]</pre> | no |
| <a name="input_web_ingress_prefix_list_ids"></a> [web\_ingress\_prefix\_list\_ids](#input\_web\_ingress\_prefix\_list\_ids) | Managed prefix lists allowed to reach the web ports, next to web\_ingress\_cidr\_blocks. Typical use behind CloudFront: set web\_ingress\_cidr\_blocks = [] and pass the id of the AWS-managed list com.amazonaws.global.cloudfront.origin-facing, so nothing is open to the internet. That list has about 55 entries and counts as that many rules per port, which fits the default quota of 60 rules per security group for ONE port only: also set web\_http\_enabled = false, or raise the quota. The list covers every CloudFront distribution, so keep checking a secret header in Traefik. | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_data_volume_id"></a> [data\_volume\_id](#output\_data\_volume\_id) | ID of the EBS data volume |
| <a name="output_domain"></a> [domain](#output\_domain) | Base domain |
| <a name="output_public_ip"></a> [public\_ip](#output\_public\_ip) | Elastic IP address of the instance |
| <a name="output_registry_password"></a> [registry\_password](#output\_registry\_password) | Password of the built-in registry (generated unless registry\_password was given) |
| <a name="output_registry_url"></a> [registry\_url](#output\_registry\_url) | Hostname of the built-in registry (empty when enable\_registry is false) |
| <a name="output_registry_username"></a> [registry\_username](#output\_registry\_username) | User of the built-in registry |
| <a name="output_walg_backup_bucket"></a> [walg\_backup\_bucket](#output\_walg\_backup\_bucket) | S3 bucket name for WAL-G backups |
| <a name="output_walg_replication_role_arn"></a> [walg\_replication\_role\_arn](#output\_walg\_replication\_role\_arn) | ARN of the role that replicates the WAL-G bucket (null when replication is off); the destination bucket must allow it |
<!-- END_TF_DOCS -->

## License

[MIT](LICENSE)
