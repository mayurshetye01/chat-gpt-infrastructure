env = "dev"
domain = "dev.chat-gpt.xyz"
instance_type = "t3.small"
autoscale_min = 1
autoscal_max = 1
logs_delete_on_terminate = true
logs_retention_in_days = 1
eb_vpc_id = "vpc-02e09126cace4242f"
eb_subnets = "subnet-03487f373fd796c44,subnet-046e35f8fa3d67019"
ec2_subnets = "subnet-04d2d65cd127c0b0d,subnet-002569d787ff54504"
//elb_certificate_arn = "arn:aws:acm:eu-central-1:360179281804:certificate/c5549c5f-d051-488f-8799-738771a5e64d"
environment_type = "SingleInstance"

eb_environment_variables = [
  {
    namespace = "aws:elasticbeanstalk:application:environment"
    name = "QDRANT_URL"
    value = "%QDRANT_URL%"
    resource = ""
  },
  {
    namespace = "aws:elasticbeanstalk:application:environment"
    name = "QDRANT_PORT"
    value = "%QDRANT_PORT%"
    resource = ""
  },
  {
    namespace = "aws:elasticbeanstalk:application:environment"
    name = "COLLECTION_NAME"
    value = "%COLLECTION_NAME%"
    resource = ""
  },
  {
    namespace = "aws:elasticbeanstalk:application:environment"
    name = "OPENAI_API_KEY"
    value = "%OPENAI_API_KEY%"
    resource = ""
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "MinSize"
    value = 0
    resource = "downtime"
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "MaxSize"
    value = 0
    resource = "downtime"
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "DesiredCapacity"
    value = 0
    resource = "downtime"
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "Recurrence"
    value = "15 17 * * 1-5"
    resource = "downtime"

  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "MinSize"
    value = 1
    resource = "uptime"
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "MaxSize"
    value = 1
    resource = "uptime"
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "DesiredCapacity"
    value = 1
    resource = "uptime"
  },
  {
    namespace = "aws:autoscaling:scheduledaction"
    name = "Recurrence"
    value = "0 4 * * 1-5"
    resource = "uptime"
  }
]