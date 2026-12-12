variable "cloudflare_account_id" {
  description = "Cloudflare account that owns the R2 bucket."
  type        = string
}

variable "r2_bucket_name" {
  description = "R2 bucket that stores the static site."
  type        = string
  default     = "personal-page"
}

variable "r2_location" {
  description = "Hint for where Cloudflare places the bucket. Honored only when the bucket is first created."
  type        = string
  default     = "eeur"
}

variable "domains" {
  description = "Custom domains served from the R2 bucket."
  type        = list(string)
  default     = ["ryabukha.pp.ua", "riabukha.pp.ua"]
}
