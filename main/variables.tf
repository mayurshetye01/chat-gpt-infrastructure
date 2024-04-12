variable "region" {
  type = string
  default = "eu-central-1"
}

variable "domain" {
  type = string
  default = "dev.chat-gpt.xyz"
}

// Cannot use cloudfront since need to register for adding CNAME records
/*variable "cloudfront_viewer_certificate_arn" {
  type = string
  default = ""
}*/

variable "env" {
  type = string
  default = "dev"
}

# maps
variable "available_environments" {
  type = string
  default = "dev"
}

variable "deploy_global_resources" {
  type = bool
  default = false
}

variable "instance_type" {
  type = string
  default = "t3.small"
  description = "Instances type"
}

variable "autoscale_min" {
  type = number
  default = 1
  description = "Minumum instances to launch"
}

variable "autoscale_max" {
  type = number
  default = 1
  description = "Maximum instances to launch"
}

variable "loadbalancer_type" {
  type = string
  default = "application"
  description = "Load Balancer type, e.g. 'application' or 'classic'"
}

variable "loadbalancer_ssl_policy" {
  type = string
  default = "ELBSecurityPolicy-TLS-1-2-2017-01"
  description = "Specify a security policy to apply to the listener. This option is only applicable to environments with an application load balancer"
}

variable "logs_delete_on_terminate" {
  type = bool
  default = true
}

variable "logs_retention_in_days" {
  type = number
  default = 1
}

variable "environment_type" {
  type = string
  default = "LoadBalanced"
  description = "Environment type, e.g. 'LoadBalanced' or 'SingleInstance'.  If setting to 'SingleInstance', `rolling_update_type` must be set to 'Time', `updating_min_in_service` must be set to 0, and `loadbalancer_subnets` will be unused (it applies to the ELB, which does not exist in SingleInstance environments)"
}

variable "eb_vpc_id" {
  type = string
  description = "Vpc id for elastic beanstalk environment"
}

// Enable once the backend application is ready
/*
variable "eb_health_endpoint" {
  type = string
  default = "/"
  description = "application health endpoint"
}
*/

/*
variable "elb_certificate_arn" {
  type = string
  description = "https certificate arn"
}
*/

variable "eb_subnets" {
  type = string
  description = "vpc subnets for the load balancer (In case of more than 1 subnet they need to be comma separated)"
}

variable "ec2_subnets" {
  type = string
  description = "vpc subnets for ec2 instance (In case of more than 1 subnet they need to be comma separated)"
}


variable "elb_schema" {
  type = string
  default = "public"
  description = "vpc subnets for ec2 instance (In case of more than 1 subnet they need to be comma separated)"
}


variable "eb_environment_variables" {
  type = list(any)
  description = "application environment"
}