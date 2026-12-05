# Terraform environments

Each root provisions its own VPC, EKS cluster and managed node group, ECR repositories, Argo CD, and monitoring stack through the shared modules. AWS names and the `Environment` tag identify the environment. The cluster-local `argocd` and `monitoring` namespaces retain the names used by GitOps and carry an environment label.

| Environment | VPC CIDR | EKS cluster | Worker capacity | Min / desired / max | ECR prefix |
| --- | --- | --- | --- | --- | --- |
| Dev | `10.10.0.0/16` | `eks-cluster-dev` | Spot with two eligible instance types | 1 / 1 / 2 | `dev/` |
| Staging | `10.20.0.0/16` | `eks-cluster-staging` | On-Demand | 1 / 2 / 3 | `staging/` |
| Prod | `10.30.0.0/16` | `eks-cluster-prod` | On-Demand | 3 / 3 / 6 | `prod/` |

All three roots use three availability zones. Prod starts with more worker capacity and blocks deletion of nonempty ECR repositories. The node group sizing bounds leave room to scale. This stack does not install a cluster autoscaler.

## Deploy

Use Terraform 1.10 or later and AWS credentials with access to the workload account, EKS API, and the pre-existing S3 backend bucket. Set the bucket and its region in each `backend.s3.tfbackend` if they differ from the defaults. Each root uses its own encrypted state object and S3 lockfile. Grant access to the corresponding state and lockfile paths. Use the `default` CLI workspace in each root.

Run from the repository root. Review each saved plan before applying it.

```bash
terraform -chdir=terraform/environments/dev init -backend-config=backend.s3.tfbackend
terraform -chdir=terraform/environments/dev plan -out=dev.tfplan
terraform -chdir=terraform/environments/dev apply dev.tfplan

terraform -chdir=terraform/environments/staging init -backend-config=backend.s3.tfbackend
terraform -chdir=terraform/environments/staging plan -out=staging.tfplan
terraform -chdir=terraform/environments/staging apply staging.tfplan

terraform -chdir=terraform/environments/prod init -backend-config=backend.s3.tfbackend
terraform -chdir=terraform/environments/prod plan -out=prod.tfplan
terraform -chdir=terraform/environments/prod apply prod.tfplan
```

For a new environment, run its `init` first, then bootstrap EKS before the full plan so the Helm and Kubernetes providers have a live API endpoint. For example, use the following for dev and substitute the environment name for staging or prod.

```bash
terraform -chdir=terraform/environments/dev plan -target=module.stack.module.eks -out=bootstrap.tfplan
terraform -chdir=terraform/environments/dev apply bootstrap.tfplan
```

After the full deployment, use the root's `ecr_urls` output to publish Boutique images. Update the GitOps image references for that cluster and sync the application. The existing Kubernetes manifests deploy PostgreSQL.

## Existing state

If the former root was deployed, freeze changes to it and back up its state before transferring ownership. Confirm which source states actually exist and that their intended destinations are empty. With the previous backend defaults and the new roots' default CLI workspaces, the mappings are:

| Previous workspace | Previous S3 key | New S3 key |
| --- | --- | --- |
| `dev` | `env:/dev/eks-cluster/terraform.tfstate` | `environments/dev/terraform.tfstate` |
| `stagging` | `env:/stagging/eks-cluster/terraform.tfstate` | `environments/staging/terraform.tfstate` |
| `prod` | `env:/prod/eks-cluster/terraform.tfstate` | `environments/prod/terraform.tfstate` |

State transfer is a separate operation before the first plan against an existing environment. The included `moved` blocks tell Terraform about the new module addresses once the corresponding state is available to the new root. Review the first plan for unexpected creates, deletions, or replacements, and use only the new root to manage each transferred stack.

- **Dev** changes existing On-Demand workers to Spot. Expect node group replacement and plan for workload disruption. An already deployed Spot group may also need replacement if its instance types differ.
- **Staging** corrects the `stagging` suffix and ECR prefix. An existing deployment can require replacement of the EKS cluster, node group, IAM roles, and ECR repositories. Plan for image and persistent data migration and a GitOps cutover before retiring the old cluster. The old repositories were configured to allow deletion with images still present.
- **Prod** increases desired and minimum capacity. Review any changes to immutable node group settings against the deployed stack.
- The former **default** workspace used `eks-cluster/terraform.tfstate` with unsuffixed names and different network CIDRs. It has no automatic mapping. If it holds the original deployment, decide which environment it should become and plan a separate cutover. Direct adoption with the new names and CIDRs can replace the VPC, subnets, cluster, node group, IAM roles, and ECR repositories.

## Local checks

```bash
terraform fmt -check -recursive terraform
for environment in dev staging prod; do
  terraform -chdir="terraform/environments/$environment" init -backend=false -lockfile=readonly || exit
  terraform -chdir="terraform/environments/$environment" validate || exit
done
```
