resource "kubernetes_persistent_volume_claim" "db_pvc" {
  metadata {
    name      = "db-data"
    namespace = kubernetes_namespace.projeto_final.metadata[0].name
  }
  spec {
    access_modes = ["ReadWriteOnce"]
    resources {
      requests = {
        storage = var.db_storage_size
      }
    }
  }
}