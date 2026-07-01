variable "cluster_identifier" {
  description = "The identifier for the Aurora cluster"
  type        = string
}

variable "engine_version" {
  description = "The version of the Aurora engine"
  type        = string
}

variable "engine" {
  description = "The Aurora engine type"
  type        = string
}

variable "master_username" {
  description = "The master username for the Aurora cluster"
  type        = string
}

variable "database_name" {
  description = "The name of the database to create"
  type        = string
}

variable "preferred_backup_window" {
  description = "The preferred backup window for the Aurora cluster"
  type        = string
  default     = "07:00-08:00"
}

variable "backup_retention_period" {
  description = "The number of days to retain backups for the Aurora cluster"
  type        = number
  default     = 0
}

variable "aurora_sg_id" {
  description = "The security group ID for the Aurora cluster"
  type        = string
}


variable "subnet_ids" {
  description = "The subnet IDs for the Aurora cluster"
  type        = list(string)
}
