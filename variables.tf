variable "msk_channels" {
  description = <<EOT
Map of msk_channels, attributes below
Required:
    - channel_name
    - cluster_arn
Optional:
    - region
    - tags
    - encryption_configuration (block):
        - kms_key_arn (required)
    - iceberg_destination (block):
        - append_only (required)
        - catalog (optional, block):
            - catalog_arn (optional)
            - warehouse_location (optional)
        - compression_type (optional)
        - data_freshness_in_seconds (optional)
        - dead_letter_queue_s3 (optional, block):
            - bucket_arn (required)
            - error_output_prefix (optional)
            - expected_bucket_owner (optional)
        - destination_table (optional, block):
            - destination_database_name (optional)
            - destination_table_name (optional)
            - partition_spec (optional, block):
                - partition_strategy (required)
                - source (optional, block):
                    - source_name (optional)
        - schema_evolution (optional, block):
            - enable_schema_evolution (optional)
        - service_execution_role_arn (required)
        - table_creation (optional, block):
            - enable_table_creation (optional)
    - logging_info (block):
        - cloudwatch_logs (optional, block):
            - enabled (required)
            - log_group (optional)
        - firehose (optional, block):
            - delivery_stream (optional)
            - enabled (required)
        - s3 (optional, block):
            - bucket (optional)
            - enabled (required)
            - prefix (optional)
    - s3_destination (block):
        - data_freshness_in_seconds (optional)
        - dead_letter_queue_s3 (optional, block):
            - bucket_arn (required)
            - error_output_prefix (optional)
            - expected_bucket_owner (optional)
        - service_execution_role_arn (required)
        - storage (optional, block):
            - bucket_arn (required)
            - compression_type (required)
            - expected_bucket_owner (optional)
            - output_key_template (optional)
            - output_prefix (optional)
            - storage_class (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
    - topic_configuration (block):
        - record_converter (optional, block):
            - value_converter (required)
        - record_schema (optional, block):
            - gsr_arn (required)
        - topic_arn (required)
EOT

  type = map(object({
    channel_name = string
    cluster_arn  = string
    region       = optional(string)
    tags         = optional(map(string))
    encryption_configuration = optional(list(object({
      kms_key_arn = string
    })))
    iceberg_destination = optional(list(object({
      append_only = bool
      catalog = optional(list(object({
        catalog_arn        = optional(string)
        warehouse_location = optional(string)
      })))
      compression_type          = optional(string)
      data_freshness_in_seconds = optional(number)
      dead_letter_queue_s3 = optional(list(object({
        bucket_arn            = string
        error_output_prefix   = optional(string)
        expected_bucket_owner = optional(string)
      })))
      destination_table = optional(list(object({
        destination_database_name = optional(string)
        destination_table_name    = optional(string)
        partition_spec = optional(list(object({
          partition_strategy = string
          source = optional(list(object({
            source_name = optional(string)
          })))
        })))
      })))
      schema_evolution = optional(list(object({
        enable_schema_evolution = optional(bool)
      })))
      service_execution_role_arn = string
      table_creation = optional(list(object({
        enable_table_creation = optional(bool)
      })))
    })))
    logging_info = optional(list(object({
      cloudwatch_logs = optional(list(object({
        enabled   = bool
        log_group = optional(string)
      })))
      firehose = optional(list(object({
        delivery_stream = optional(string)
        enabled         = bool
      })))
      s3 = optional(list(object({
        bucket  = optional(string)
        enabled = bool
        prefix  = optional(string)
      })))
    })))
    s3_destination = optional(list(object({
      data_freshness_in_seconds = optional(number)
      dead_letter_queue_s3 = optional(list(object({
        bucket_arn            = string
        error_output_prefix   = optional(string)
        expected_bucket_owner = optional(string)
      })))
      service_execution_role_arn = string
      storage = optional(list(object({
        bucket_arn            = string
        compression_type      = string
        expected_bucket_owner = optional(string)
        output_key_template   = optional(string)
        output_prefix         = optional(string)
        storage_class         = string
      })))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
    topic_configuration = optional(list(object({
      record_converter = optional(list(object({
        value_converter = string
      })))
      record_schema = optional(list(object({
        gsr_arn = string
      })))
      topic_arn = string
    })))
  }))
}

