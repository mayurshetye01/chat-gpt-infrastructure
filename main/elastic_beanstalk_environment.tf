resource "aws_elastic_beanstalk_environment" "chat-gpt-backend-env" {
  name = "${var.env}-chat-gpt-backend"
  application = "chat-gpt backend"
  solution_stack_name = "64bit Amazon Linux 2023 v4.0.0 running Docker"
  tier = "WebServer"
  cname_prefix = "${var.env}-chat-gpt-backend"

  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name = "IamInstanceProfile"
    value = "aws-elasticbeanstalk-ec2-role"
  }

  setting {
    namespace = "aws:ec2:instances"
    name = "InstanceTypes"
    value = var.instance_type
    resource = ""
  }

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name = "EnvironmentType"
    value = var.environment_type
    resource = ""
  }

  setting {
    namespace = "aws:ec2:vpc"
    name = "VPCId"
    value = var.eb_vpc_id
  }

  setting {
    namespace = "aws:autoscaling:asg"
    name = "MinSize"
    value = var.autoscale_min
    resource = ""
  }

  setting {
    namespace = "aws:autoscaling:asg"
    name = "MaxSize"
    value = var.autoscale_max
    resource = ""
  }

  // Enable once the backend application is ready
  /*
  setting {
    namespace = "aws:elasticbeanstalk:environment:process:default"
    name = "HealthCheckPath"
    value = "/"
  }
  */

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name = "LoadBalancerType"
    value = var.loadbalancer_type
  }

  setting {
    namespace = "aws:elbv2:listener:default"
    name = "ListenerEnabled"
    value = "true"
  }

  /*
  // Disable the SSL listener for now
  setting {
    namespace = "aws:elbv2:listener:443"
    name = "ListenerEnabled"
    value = "true"
  }

  setting {
    namespace = "aws:elbv2:listener:443"
    name = "Protocol"
    value = "HTTPS"
  }

  setting {
    namespace = "aws:elbv2:listener:443"
    name = "SSLPolicy"
    value = var.loadbalancer_type == "application" ? var.loadbalancer_ssl_policy : ""
  }

  setting {
    namespace = "aws:elbv2:listener:443"
    name = "SSLCertificateArns"
    value = var.elb_certificate_arn
  }
  */

  setting {
    namespace = "aws:ec2:vpc"
    name = "Subnets"
    value = var.ec2_subnets
  }

  setting {
    namespace = "aws:ec2:vpc"
    name = "ELBSubnets"
    value = var.eb_subnets
  }

  setting {
    namespace = "aws:ec2:vpc"
    name = "ELBScheme"
    value = var.elb_schema
  }

  setting {
    namespace = "aws:elasticbeanstalk:cloudwatch:logs"
    name = "StreamLogs"
    value = "false"
    resource = ""
  }

  setting {
    namespace = "aws:elasticbeanstalk:cloudwatch:logs"
    name = "DeleteOnTerminate"
    value = var.logs_delete_on_terminate
    resource = ""
  }

  setting {
    namespace = "aws:elasticbeanstalk:cloudwatch:logs"
    name = "RetentionInDays"
    value = var.logs_retention_in_days
    resource = ""
  }

  dynamic "setting" {
    for_each = var.eb_environment_variables
    content {
      namespace = setting.value["namespace"]
      name = setting.value["name"]
      value = setting.value["value"]
      resource = setting.value["resource"]
    }
  }
}
