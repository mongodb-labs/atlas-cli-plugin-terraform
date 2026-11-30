resource "mongodbatlas_cluster" "no_replication_specs" {
  project_id                                      = var.project_id
  name                                            = var.cluster_name
  provider_name                                   = "AWS"
  provider_region_name                            = "US_EAST_1"
  provider_instance_size_name                     = "M30"
  disk_size_gb                                    = 100
  provider_disk_iops                              = 3000
  provider_volume_type                            = "PROVISIONED"
  auto_scaling_disk_gb_enabled                    = true
  auto_scaling_compute_enabled                    = false
  auto_scaling_compute_scale_down_enabled         = local.scale_down
  provider_auto_scaling_compute_min_instance_size = "M10"
  provider_auto_scaling_compute_max_instance_size = "M40"
}
