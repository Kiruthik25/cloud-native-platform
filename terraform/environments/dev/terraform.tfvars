region   = "us-east-1"
vpc_cidr = "10.10.0.0/16"

instance_types = ["m7i-flex.large", "m7i.large"]
capacity_type  = "SPOT"
min_size       = 1
desired_size   = 1
max_size       = 2
disk_size      = 30
