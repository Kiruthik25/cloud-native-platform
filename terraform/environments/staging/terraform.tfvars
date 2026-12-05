region   = "us-east-1"
vpc_cidr = "10.20.0.0/16"

instance_types = ["m7i-flex.large"]
capacity_type  = "ON_DEMAND"
min_size       = 1
desired_size   = 2
max_size       = 3
disk_size      = 30
