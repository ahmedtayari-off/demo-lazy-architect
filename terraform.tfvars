# Terraform variable values — edit before apply

# app_alb
app_alb_name = "app-alb"
app_alb_internal = false
app_alb_listeners = {}
app_alb_tags = {}
app_alb_target_groups = {}
app_alb_load_balancer_type = "application"

# app_service
app_service_cluster_name = "app-cluster"
app_service_tags = {}
app_service_autoscaling_capacity_providers = {}
app_service_default_capacity_provider_use_fargate = "true"
app_service_fargate_capacity_providers = {}

# app_db
app_db_family = "postgres15"
app_db_db_name = "appdb"
app_db_multi_az = true
app_db_username = "appuser"
app_db_identifier = "app-db"
app_db_engine_version = "15"
app_db_instance_class = "db.t3.medium"
app_db_allocated_storage = 50
app_db_deletion_protection = true
app_db_skip_final_snapshot = false
app_db_tags = {}
app_db_storage_encrypted = "true"
app_db_engine = "postgres"
app_db_major_engine_version = "15"

# app_cache
app_cache_node_type = "cache.t3.micro"
app_cache_engine_version = "7.0"
app_cache_num_cache_clusters = 2
app_cache_replication_group_id = "app-cache"
app_cache_transit_encryption_enabled = "true"
app_cache_engine = "redis"
app_cache_tags = {}
app_cache_at_rest_encryption_enabled = "true"
app_cache_create_subnet_group = false
app_cache_create_security_group = false

# app_assets
app_assets_bucket_prefix = "app-assets"
app_assets_force_destroy = false
app_assets_lifecycle_rule = []
app_assets_versioning = {}
app_assets_tags = {}
app_assets_server_side_encryption_configuration = {}

# rds_postgresql_2
rds_postgresql_2_engine = "postgres"
rds_postgresql_2_engine_version = "14"
rds_postgresql_2_family = "postgres15"
rds_postgresql_2_instance_class = "db.t3.micro"
rds_postgresql_2_username = "postgres"
rds_postgresql_2_allocated_storage = 20
rds_postgresql_2_multi_az = false
rds_postgresql_2_deletion_protection = false
rds_postgresql_2_skip_final_snapshot = false
rds_postgresql_2_storage_encrypted = true
rds_postgresql_2_tags = {}
rds_postgresql_2_identifier = "db2"
rds_postgresql_2_major_engine_version = "14"

# sg_alb
sg_alb_name = "alb"
sg_alb_description = "Allow inbound HTTP/HTTPS from the internet"
sg_alb_tags = {}
sg_alb_ingress_with_cidr_blocks = [{
      protocol = "tcp"
      from_port = "80"
      to_port = "80"
      cidr_blocks = "0.0.0.0/0"
    }, {
      protocol = "tcp"
      from_port = "443"
      to_port = "443"
      cidr_blocks = "0.0.0.0/0"
    }]
sg_alb_egress_with_cidr_blocks = [{
      protocol = "-1"
      from_port = "0"
      to_port = "0"
      cidr_blocks = "0.0.0.0/0"
    }]

# sg_ecs
sg_ecs_name = "ecs"
sg_ecs_description = "Allow traffic from ALB only"
sg_ecs_tags = {}
sg_ecs_egress_with_cidr_blocks = [{
      protocol = "-1"
      from_port = "0"
      to_port = "0"
      cidr_blocks = "0.0.0.0/0"
    }]

# ecs_task_role
ecs_task_role_role_name = "app-ecs-task-role"
ecs_task_role_trusted_role_services = ["ecs-tasks.amazonaws.com"]
ecs_task_role_create_instance_profile = false
ecs_task_role_custom_role_policy_arns = ["arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"]
ecs_task_role_tags = {}
ecs_task_role_role_requires_mfa = "false"
ecs_task_role_create_role = "true"

# sg_redis
sg_redis_name = "redis"
sg_redis_description = "Allow Redis from ECS only"
sg_redis_tags = {}
sg_redis_egress_with_cidr_blocks = [{
      protocol = "-1"
      from_port = "0"
      to_port = "0"
      cidr_blocks = "0.0.0.0/0"
    }]

# sg_rds
sg_rds_name = "rds"
sg_rds_description = "Allow PostgreSQL from ECS only"
sg_rds_tags = {}
sg_rds_egress_with_cidr_blocks = [{
      protocol = "-1"
      from_port = "0"
      to_port = "0"
      cidr_blocks = "0.0.0.0/0"
    }]

# main_vpc
main_vpc_azs = ["us-east-1a", "us-east-1b"]
main_vpc_cidr = "10.0.0.0/16"
main_vpc_name = "main-vpc"
main_vpc_public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
main_vpc_private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]
main_vpc_database_subnets = ["10.0.21.0/24", "10.0.22.0/24"]
main_vpc_enable_nat_gateway = true
main_vpc_single_nat_gateway = true
main_vpc_enable_dns_hostnames = true
main_vpc_elasticache_subnets = ["10.0.151.0/24", "10.0.152.0/24"]
