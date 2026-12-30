output "msk_channels_arn" {
  description = "Map of arn values across all msk_channels, keyed the same as var.msk_channels except keys with no arn are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.arn if v.arn != null && length(v.arn) > 0 }
}
output "msk_channels_channel_name" {
  description = "Map of channel_name values across all msk_channels, keyed the same as var.msk_channels except keys with no channel_name are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.channel_name if v.channel_name != null && length(v.channel_name) > 0 }
}
output "msk_channels_cluster_arn" {
  description = "Map of cluster_arn values across all msk_channels, keyed the same as var.msk_channels except keys with no cluster_arn are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.cluster_arn if v.cluster_arn != null && length(v.cluster_arn) > 0 }
}
output "msk_channels_destination_type" {
  description = "Map of destination_type values across all msk_channels, keyed the same as var.msk_channels except keys with no destination_type are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.destination_type if v.destination_type != null && length(v.destination_type) > 0 }
}
output "msk_channels_encryption_configuration" {
  description = "Map of encryption_configuration values across all msk_channels, keyed the same as var.msk_channels except keys with no encryption_configuration are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.encryption_configuration if v.encryption_configuration != null && length(v.encryption_configuration) > 0 }
}
output "msk_channels_iceberg_destination" {
  description = "Map of iceberg_destination values across all msk_channels, keyed the same as var.msk_channels except keys with no iceberg_destination are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.iceberg_destination if v.iceberg_destination != null && length(v.iceberg_destination) > 0 }
}
output "msk_channels_logging_info" {
  description = "Map of logging_info values across all msk_channels, keyed the same as var.msk_channels except keys with no logging_info are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.logging_info if v.logging_info != null && length(v.logging_info) > 0 }
}
output "msk_channels_region" {
  description = "Map of region values across all msk_channels, keyed the same as var.msk_channels except keys with no region are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.region if v.region != null && length(v.region) > 0 }
}
output "msk_channels_s3_destination" {
  description = "Map of s3_destination values across all msk_channels, keyed the same as var.msk_channels except keys with no s3_destination are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.s3_destination if v.s3_destination != null && length(v.s3_destination) > 0 }
}
output "msk_channels_tags" {
  description = "Map of tags values across all msk_channels, keyed the same as var.msk_channels except keys with no tags are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.tags if v.tags != null && length(v.tags) > 0 }
}
output "msk_channels_tags_all" {
  description = "Map of tags_all values across all msk_channels, keyed the same as var.msk_channels except keys with no tags_all are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.tags_all if v.tags_all != null && length(v.tags_all) > 0 }
}
output "msk_channels_topic_configuration" {
  description = "Map of topic_configuration values across all msk_channels, keyed the same as var.msk_channels except keys with no topic_configuration are omitted"
  value       = { for k, v in aws_msk_channel.msk_channels : k => v.topic_configuration if v.topic_configuration != null && length(v.topic_configuration) > 0 }
}

