output "external_ip" {
  description = "Публичный IP виртуальной машины"
  value       = yandex_compute_instance.web.network_interface[0].nat_ip_address
}

output "bucket_url" {
  description = "URL бакета"
  value       = "https://${yandex_storage_bucket.data.bucket}.storage.yandexcloud.net"
}

output "db_host" {
  description = "Хост базы данных"
  value       = yandex_mdb_postgresql_cluster.pg_cluster.host[0].fqdn
}

output "sa_id" {
  description = "ID сервисного аккаунта"
  value       = yandex_iam_service_account.sa.id
}

output "access_key" {
  description = "Ключ доступа к бакету"
  value       = yandex_iam_service_account_static_access_key.sa-key.access_key
  sensitive   = true
}

output "secret_key" {
  description = "Секретный ключ доступа к бакету"
  value       = yandex_iam_service_account_static_access_key.sa-key.secret_key
  sensitive   = true
}
