# 1. SECRET PARA A DATABASE
resource "kubernetes_secret" "db_pass" {
  metadata {
    name      = "db-pass"
    namespace = kubernetes_namespace.projeto_final.metadata[0].name
  }
  data = {
    password = var.db_password
  }
}

# 2. STATEFULSET (Postgres)
resource "kubernetes_stateful_set" "postgres" {
  metadata {
    name      = "postgres"
    namespace = kubernetes_namespace.projeto_final.metadata[0].name
  }
  spec {
    service_name = "postgres-service"
    replicas     = 1
    selector {
      match_labels = { app = "postgres" }
    }
    template {
      metadata {
        labels = { app = "postgres" }
      }
      spec {
        container {
          name  = "postgres"
          image = "postgres:15"
          
          env {
            name  = "POSTGRES_DB"
            value = "djangodb"
          }
          env {
            name  = "POSTGRES_USER"
            value = "user123"
          }
          env {
            name  = "POSTGRES_PASSWORD"
            value_from {
              secret_key_ref {
                name = kubernetes_secret.db_pass.metadata[0].name
                key  = "password"
              }
            }
          }
          port { container_port = 5432 }

          volume_mount {
            name       = "postgres-storage"
            mount_path = "/var/lib/postgresql/data"
          }
        }
        volume {
          name = "postgres-storage"
          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim.db_pvc.metadata[0].name
          }
        }
      }
    }
  }
}

# 3. SERVICE (Postgres)
resource "kubernetes_service" "postgres_service" {
  metadata {
    name      = "postgres-service"
    namespace = kubernetes_namespace.projeto_final.metadata[0].name
  }
  spec {
    selector = { app = "postgres" }
    port {
      port        = 5432
      target_port = 5432
    }
    type = "ClusterIP"
  }
}