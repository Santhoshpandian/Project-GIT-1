resource "google_compute_instance" "vm" {

  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone

  tags = ["ssh-access"]

  boot_disk {
    initialize_params {
      image = "projects/debian-cloud/global/images/family/debian-12"
      size  = 20
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id

    access_config {
      // Allocate an ephemeral external IP
    }
  }

  service_account {
    email  = google_service_account.vm_sa.email
    scopes = ["cloud-platform"]
  }
}