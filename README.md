# personal page

## Local setup

Install [Zola](https://www.getzola.org/documentation/getting-started/installation/) and Chrome or Chromium.

```bash
make build
make serve
make pdf
```

`make pdf` prints `/cv/` with headless Chrome. Override the browser with `make pdf CHROME=chromium` if needed.

## Local deploy (`make r2_upload`)

```bash
export CF_ACCOUNT_ID="<cloudflare-account-id>"
export AWS_ACCESS_KEY_ID="<r2-access-key-id>"
export AWS_SECRET_ACCESS_KEY="<r2-secret-access-key>"
export R2_BUCKET="personal-page" # optional, defaults to personal-page

make r2_upload
```

## GitHub Secrets (`.github/workflows/deploy-r2.yml`)

- `R2_ACCESS_KEY_ID` — R2 API token Access Key ID (Object Read & Write for `personal-page`)
- `R2_SECRET_ACCESS_KEY` — R2 API token Secret Access Key
- `CF_ACCOUNT_ID` — Cloudflare Account ID
- `R2_BUCKET` — R2 bucket name (`personal-page`)
- `CF_PURGE_API_TOKEN` — Cloudflare API token with `Zone:Cache Purge:Purge` for both zones
- `CF_ZONE_IDS` — Cloudflare Zone IDs for `ryabukha.pp.ua` and `riabukha.pp.ua` separated by a space

## Terraform (`infra/`)

```bash
export CLOUDFLARE_API_TOKEN="<cloudflare-api-token>"
export TF_VAR_cloudflare_account_id="<cloudflare-account-id>"

cd infra
terraform init
terraform apply
```
