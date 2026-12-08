# Decoriyans

**crafted for you**

Handcrafted artisan ecommerce for **web, iOS, and Android** — powered by Flutter.

**Live:** [https://decoriyans.com](https://decoriyans.com)  
**Org:** [https://github.com/Decoriyans-X](https://github.com/Decoriyans-X)

## Stack

| Layer | Technology |
|-------|------------|
| App | Flutter 3 (web + iOS + Android) |
| State | Provider + SharedPreferences |
| Routing | go_router |
| Hosting | AWS S3 + CloudFront |
| DNS | AWS Route 53 (`decoriyans.com`) |
| IaC | Terraform |
| CI/CD | GitHub Actions |

## Features

- Logo-led teal & gold brand theme
- Responsive home, shop, product, Amazon affiliate finds, cart, checkout
- Unique AI-generated product & hero imagery
- About & Contact (no Artisans page)
- Free shipping threshold and order demo flow

## Local development

```bash
cd app
flutter pub get
flutter run -d chrome          # web
flutter run -d ios             # iOS simulator
flutter run -d android         # Android emulator
```

## Production web build

```bash
cd app
flutter build web --release
# output: app/build/web/
```

## AWS (Route 53 → CloudFront → S3)

```bash
cd infrastructure/terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
terraform output nameservers
terraform output s3_bucket_name
terraform output cloudfront_distribution_id
```

Point your domain registrar nameservers to the Route 53 values, then add GitHub Actions secrets
(repo **Settings → Secrets and variables → Actions → New repository secret**):

| Secret | Value |
|--------|-------|
| `S3_BUCKET_NAME` | `terraform output s3_bucket_name` |
| `CLOUDFRONT_DISTRIBUTION_ID` | `terraform output cloudfront_distribution_id` |
| `AWS_ROLE_ARN` *(recommended, keyless)* | `terraform output github_deploy_role_arn` |

Instead of `AWS_ROLE_ARN` you can set `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` for an IAM user
with S3 write and CloudFront invalidation access. The **Deploy Decoriyans Website** workflow checks
these secrets first and names any that are missing. Re-run it from the Actions tab
(**Run workflow**) after adding them.

## Brand

- Primary teal: `#2C4B4F`
- Accent gold: `#A38A58`
- Cream background: `#F7F4EE`
- Logo: `app/assets/brand/logo.png`

## License

Proprietary — © Decoriyans. All rights reserved.
