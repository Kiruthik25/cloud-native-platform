region   = "us-east-1"
vpc_cidr = "10.30.0.0/16"

instance_types = ["m7i-flex.large"]
capacity_type  = "ON_DEMAND"
min_size       = 3
desired_size   = 3
max_size       = 6
disk_size      = 30
