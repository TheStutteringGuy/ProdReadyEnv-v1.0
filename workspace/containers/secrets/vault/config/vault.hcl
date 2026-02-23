ui            = true
disable_mlock = false

log_format = "json"
log_level  = "info"

storage "file" {
  path = "/vault/file"
}

listener "tcp" {
  address       = "0.0.0.0:8200"
  tls_cert_file = "/vault/config/tls/certificate.crt"
  tls_key_file  = "/vault/config/tls/private.key"
}