data "cloudflare_zone" "domains" {
  for_each = toset(var.domains)

  filter = {
    name = each.value
    account = {
      id = var.cloudflare_account_id
    }
  }
}

resource "cloudflare_r2_bucket" "site" {
  account_id    = var.cloudflare_account_id
  name          = var.r2_bucket_name
  location      = var.r2_location
  storage_class = "Standard"
}

resource "cloudflare_r2_custom_domain" "domains" {
  for_each = toset(var.domains)

  account_id  = var.cloudflare_account_id
  bucket_name = cloudflare_r2_bucket.site.name
  domain      = each.value
  enabled     = true
  zone_id     = data.cloudflare_zone.domains[each.value].id
  min_tls     = "1.2"
}

resource "cloudflare_ruleset" "index_rewrite" {
  for_each = toset(var.domains)

  zone_id     = data.cloudflare_zone.domains[each.value].id
  name        = "Rewrite directory paths to index.html"
  description = "R2 custom domains do not map directories to index.html."
  kind        = "zone"
  phase       = "http_request_transform"

  rules = [{
    ref         = "rewrite_trailing_slash_to_index"
    description = "Append index.html to paths that end with /"
    expression  = "(http.host eq \"${each.value}\" and ends_with(http.request.uri.path, \"/\"))"
    action      = "rewrite"
    enabled     = true
    action_parameters = {
      uri = {
        path = {
          expression = "concat(http.request.uri.path, \"index.html\")"
        }
      }
    }
  }]
}
