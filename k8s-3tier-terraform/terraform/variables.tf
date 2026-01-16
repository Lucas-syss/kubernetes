variable "namespace_name" {
  description = "Nome do namespace do projeto"
  type        = string
  default     = "3tier-app"
}

variable "db_password" {
  description = "Password para a base de dados Postgres"
  type        = string
  sensitive   = true # para esconder a palavra-pass
}

variable "backend_replicas" {
  description = "Número de instâncias do Backend a correr"
  type        = number
  default     = 2
}

variable "frontend_replicas" {
  description = "Número de instâncias do Frontend a correr"
  type        = number
  default     = 2
}

variable "db_storage_size" {
  description = "Tamanho do disco da base de dados"
  type        = string
  default     = "1Gi"
}