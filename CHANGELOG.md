## (Unreleased)

BUG FIXES:

* Fixes `clusterToAdvancedCluster` (clu2adv) dropping root `disk_size_gb`, `provider_disk_iops`, `provider_volume_type` and `auto_scaling_*` settings when a cluster has no `replication_specs`.

## 1.2.0 (Sep 15, 2025)

ENHANCEMENTS:

* Adds command advancedClusterToV2 (adv2v2) to convert previous mongodbatlas_advanced_cluster configurations to the new Provider 2.0.0 schema with simplified structure.
* Updates documentation so each command has its own documentation page
* Supports variable `num_shards` even out of `dynamic` blocks

## 1.1.0 (Mar 25, 2025)

ENHANCEMENTS:

* Supports `dynamic` blocks for `tags`, `labels`, `regions_config` and `replication_specs`

## 1.0.0 (Mar 6, 2025)

NOTES:

* First official release
