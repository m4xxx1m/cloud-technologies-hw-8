variable "yc_token" {
  description = "IAM-токен для доступа к Yandex Cloud"
  type        = string
  sensitive   = true
}

variable "yc_cloud_id" {
  description = "ID облака"
  type        = string
}

variable "yc_folder_id" {
  description = "ID каталога"
  type        = string
}

variable "yc_zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
  default     = null
}

variable "db_name" {
  description = "Имя базы данных"
  type        = string
  default     = "webdb"
}

variable "bucket_name" {
  description = "Имя бакета (должно быть уникальным)"
  type        = string
  default     = null
}

variable "db_user" {
  description = "Пользователь БД"
  type        = string
  default     = "dbuser"
}

variable "db_password" {
  description = "Пароль пользователя БД"
  type        = string
  sensitive   = true
}

variable "name_prefix" {
  description = "Префикс для всех ресурсов"
  type        = string
  default     = "my-web-app"
}

variable "public_ssh_key" {
  description = "Публичный ssh ключ"
  type        = string
}
