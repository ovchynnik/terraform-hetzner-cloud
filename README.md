# Terraform Hetzner Cloud

Hetzner Cloud: Jira VM, primary IPv4, restricted firewall, SSH public key and data volume.

## Вимоги

Terraform >= 1.17.3, < 2.0; `hetznercloud/hcloud 1.71.0` (зафіксована версія для QA). S3 backend із lockfile, окремий bucket з versioning, encryption, обмеженими IAM-правами. Доступи SSH/HTTP/HTTPS обмежено заданими CIDR. Новий volume форматує провайдер при створенні; не підключайте існуючий диск через цей ресурс. Захист від видалення увімкнено. Виберіть доступні server_type/location.

## Використання

```bash
terraform fmt -recursive
terraform init -backend=false
terraform validate
```

Для реального розгортання скопіюйте `terraform.tfvars.example` у `terraform.tfvars`, `backend.hcl.example` у `backend.hcl`. Замініть усі placeholders локально. Введіть `TF_VAR_hcloud_token` без запису в shell history (наприклад `read -rsp 'Token: ' TF_VAR_hcloud_token; export TF_VAR_hcloud_token; echo`). AWS credentials через IAM role або profile; не у backend.hcl. Повторно ініціалізуйте backend (`terraform init -reconfigure -backend-config=backend.hcl`), створіть `terraform plan -out=plan.out` і перевірте план. Лише після явного підтвердження у тестовому середовищі: `terraform apply plan.out`. Зберігайте lockfile провайдерів `.terraform.lock.hcl` у Git після успішного init; state і plan — ніколи. Видалення інфраструктури не автоматизоване. Цей приклад не є міграцією існуючого Terraform state.

## Перевірки

Перед застосуванням перевіряйте конфігурацію у власному тестовому середовищі. Див. `SECURITY.md`. GitHub Actions ще не налаштовано.

## CI and license

GitHub Actions runs static checks and available local tests on push and pull requests. No live deployment or credentials are required. See `LICENSE` for license terms.
