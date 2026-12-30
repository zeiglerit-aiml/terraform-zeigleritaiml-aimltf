variable "namespace" {
  description = "Namespace for neural network build workloads."
  type        = string
  default     = "neural-build"
}

variable "python_image" {
  description = "Python execution worker image. Pin to a reviewed digest for production."
  type        = string
  default     = "python:3.12-slim"
}

variable "rust_image" {
  description = "Rust compilation worker image. Pin to a reviewed digest for production."
  type        = string
  default     = "rust:1.84-bookworm"
}

variable "cpp_image" {
  description = "C++ compilation worker image. Pin to a reviewed digest for production."
  type        = string
  default     = "gcc:14"
}

variable "python_replicas" {
  description = "Number of Python worker replicas."
  type        = number
  default     = 1
  validation {
    condition     = var.python_replicas >= 0 && floor(var.python_replicas) == var.python_replicas
    error_message = "python_replicas must be a non-negative integer."
  }
}

variable "rust_replicas" {
  description = "Number of Rust worker replicas."
  type        = number
  default     = 1
  validation {
    condition     = var.rust_replicas >= 0 && floor(var.rust_replicas) == var.rust_replicas
    error_message = "rust_replicas must be a non-negative integer."
  }
}

variable "cpp_replicas" {
  description = "Number of C++ worker replicas."
  type        = number
  default     = 1
  validation {
    condition     = var.cpp_replicas >= 0 && floor(var.cpp_replicas) == var.cpp_replicas
    error_message = "cpp_replicas must be a non-negative integer."
  }
}

variable "artifact_storage_size" {
  description = "Requested capacity for the shared artifact workspace PVC."
  type        = string
  default     = "20Gi"
}

variable "storage_class_name" {
  description = "StorageClass supporting ReadWriteMany, such as azurefile-csi on AKS."
  type        = string
  default     = "azurefile-csi"
}

variable "worker_cpu_request" {
  description = "CPU request per worker container."
  type        = string
  default     = "250m"
}

variable "worker_memory_request" {
  description = "Memory request per worker container."
  type        = string
  default     = "512Mi"
}

variable "worker_cpu_limit" {
  description = "CPU limit per worker container."
  type        = string
  default     = "2"
}

variable "worker_memory_limit" {
  description = "Memory limit per worker container."
  type        = string
  default     = "2Gi"
}

variable "labels" {
  description = "Additional labels applied to platform resources."
  type        = map(string)
  default     = {}
}
