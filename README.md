# DevOps + AIOps Series

> A full end-to-end DevOps project with AIOps integration — so you can connect the dots between how AI is helping automate DevOps tasks today.

---

## Welcome

Hey everyone!

Welcome to my DevOps + AI series where we build an end-to-end DevOps project with an AIOps integration.

A lot of you have been asking: *"when are you going to share a full DevOps project?"*

Well — here we are.

In this series we will:

- Build microservices locally
- Use Claude and AI tools to assist development
- Deploy everything step by step
- Migrate the system to the cloud on AWS EKS
- Set up a full CI/CD pipeline with GitHub Actions
- Implement GitOps workflows with ArgoCD
- Integrate AIOps capabilities with AWS Bedrock

By the end of this series, you won't just know tools — you'll understand how real DevOps systems are designed and deployed.

---

## Repository Structure

```
DevOps-Practice-Guide/
├── docs/
│   ├── part1-system-design.md     # System design foundations (Part 1)
│   ├── part2-workflow.md          # Full workflow with AIOps (Part 2)
│   └── claude-setup.md            # Claude Code + MCP server setup
├── projects/
│   ├── README.md                  # EKS deployment guide (Part 3)
│   ├── boutique-microservices/    # The application (7 services)
│   ├── Infrastructure/            # Terraform for AWS provisioning
│   └── aiops-assistant/           # Bedrock Agent — Kira (Part 4)
├── gitops/
│   ├── base/                     # Shared Boutique Kubernetes manifests
│   └── overlays/                 # Dev, staging, and prod settings
├── argocd/
│   └── applicationset.yaml       # Generates the three Boutique Applications
└── .github/
    └── workflows/ci.yml           # GitHub Actions CI pipeline
```

---

## Deploy Boutique with Argo CD

Use one Argo CD installation as the management instance. The [Terraform environment guide](terraform/README.md) covers cluster provisioning. Run the following from the repository root with AWS credentials for each workload account. Use the applicable AWS profile for each cluster if the accounts differ.

```bash
for environment in dev staging prod; do
  cluster="eks-cluster-$environment"
  aws eks update-kubeconfig --region us-east-1 --name "$cluster" --alias "$cluster" || exit
done
```

Log in with the Argo CD CLI to the management instance and register each target cluster with the exact name used by the [ApplicationSet](argocd/applicationset.yaml).

```bash
argocd cluster add eks-cluster-dev --name eks-cluster-dev
argocd cluster add eks-cluster-staging --name eks-cluster-staging
argocd cluster add eks-cluster-prod --name eks-cluster-prod
argocd cluster list
```

| Application | Cluster registration | Manifest path | Namespace |
| --- | --- | --- | --- |
| `boutique-dev` | `eks-cluster-dev` | `gitops/overlays/dev` | `boutique` |
| `boutique-staging` | `eks-cluster-staging` | `gitops/overlays/staging` | `boutique` |
| `boutique-prod` | `eks-cluster-prod` | `gitops/overlays/prod` | `boutique` |

Before the first sync, make sure the exact `kiruthik067/<service>:<tag>` images in the selected overlay and the `kiruthik067/postgres:15-alpine` image are available to that cluster. The manual release workflow publishes the seven app images to Docker Hub and advances dev. Promote a verified app tag to staging and prod by updating the corresponding overlays. Provision an image pull Secret if the repositories are private.

The target cluster needs the Prometheus Operator ServiceMonitor CRD and the `monitoring` namespace from the monitoring stack. PostgreSQL uses the existing `standard` StorageClass reference. Verify that a compatible StorageClass exists and can provision a volume in each target cluster before syncing.

### Provision credentials per cluster

Create a `boutique-secrets` Secret in the `boutique` namespace of each cluster from that environment's secret store. Use a different PostgreSQL password and signing secret for each environment. The required keys are `POSTGRES_PASSWORD`, `JWT_SECRET`, `AUTH_DB_URL`, `PRODUCTS_DB_URL`, `ORDERS_DB_URL`, and `USERS_DB_URL`.

Each database URL uses role `postgres`, host `boutique-postgres`, port `5432`, and the appropriate database name (`auth_db`, `products_db`, `orders_db`, or `users_db`). Percent-encode the password in URLs and use the original password in `POSTGRES_PASSWORD`. If using temporary local env files, restrict their permissions and remove them after provisioning. The overlay-local `secrets.env` paths are Git-ignored.

For each environment, set `environment` to its name and populate the corresponding local env file from the secret store before running:

```bash
cluster="eks-cluster-$environment"
kubectl --context "$cluster" apply -f gitops/base/namespace.yml
kubectl --context "$cluster" -n boutique create secret generic boutique-secrets \
  --from-env-file="gitops/overlays/$environment/secrets.env" \
  --dry-run=client -o yaml | kubectl --context "$cluster" apply --server-side -f -
```

### Register and sync the Applications

Set `ARGOCD_CONTEXT` to the kubeconfig context of the management cluster. Review the migration section below first if `boutique` already exists.

```bash
kubectl --context "$ARGOCD_CONTEXT" apply -f argocd/applicationset.yaml
kubectl --context "$ARGOCD_CONTEXT" -n argocd get applications
argocd app diff boutique-dev
argocd app sync boutique-dev
```

Review and sync `boutique-staging` and `boutique-prod` separately. Argo CD detects Git changes and waits for manual sync. For a fresh database, run the [existing one-time restore job](projects/README.md#restore-the-database) after PostgreSQL becomes ready.

### Migrate the existing Boutique Application

1. Identify the cluster and database volume managed by the existing `boutique` Application. Back up the database and confirm whether that cluster is one of the new targets.
2. Rotate the previously committed PostgreSQL credentials. They remain in Git history. For an existing PostgreSQL volume, coordinate the database role password change with updates to the Secret and its dependent workloads. Changing the Secret alone affects database initialization only on a fresh volume and does not change the existing role. Provision a new `JWT_SECRET` for the user service.
3. If a generated Application will adopt workloads on the same cluster, retire the old Application without cascading deletion before syncing the replacement. Confirm the correct Argo CD context, then use `argocd app delete boutique --cascade=false`. Keep the existing namespace, Secret, and PostgreSQL PVC.
4. Review the new Application diff before the first sync and leave pruning disabled during adoption. The base now preserves the monitoring resources' declared `monitoring` namespace. If the old build put copies in `boutique`, verify the new objects work and review those copies separately.
5. If the destination is a different cluster, migrate PostgreSQL data explicitly. A new Application does not move persistent data between clusters.

Use `kubectl apply -k gitops` for a local cluster without the Prometheus Operator after loading the configured images onto its nodes. The environment overlays include the monitoring resources and require the operator and `monitoring` namespace.

To check the manifests locally without deploying:

```bash
for environment in dev staging prod; do
  kubectl kustomize "gitops/overlays/$environment" > /dev/null || exit
done
```

---

## Series Structure

### Claude Setup — AI Assistant Configuration
[`docs/claude-setup.md`](docs/claude-setup.md)

Before jumping into the project, this step walks through how Claude Code is configured as the AI assistant throughout this series.

Three things are set up:

**CLAUDE.md** — a project instruction file at the repo root that Claude reads automatically at the start of every session. It puts Claude in safe execution mode: explain what you're about to do and why before taking any action. This is important when working with live AWS infrastructure where silent commands can have real consequences.

**MCP Servers** — background processes that extend Claude's built-in capabilities. Four servers are configured in `~/.claude/settings.json`:

| Server | What it unlocks |
|--------|----------------|
| `awslabs.eks-mcp-server` | Query EKS clusters, inspect pods, stream logs, apply manifests |
| `awslabs.terraform-mcp-server` | Run Terraform commands, search provider docs, run Checkov scans |
| `awslabs.aws-pricing-mcp-server` | Live AWS pricing lookups and cost analysis reports |
| `awslabs.core-mcp-server` | MCP orchestration layer (deprecated, kept for compatibility) |

**Skills** — domain-specific knowledge packs that improve how Claude reasons about certain topics. The `terraform-skill` is installed, giving Claude deeper context for Terraform module patterns, testing strategies, security scanning, and CI/CD workflows specific to infrastructure-as-code.

---

### Part 1 — System Design Foundations
[`docs/part1-system-design.md`](docs/part1-system-design.md)

We start with system design concepts specifically for cloud and DevOps. This is important whether you're a beginner, intermediate, or senior engineer — because companies don't choose tools randomly. They think about architecture patterns, deployment strategies, scalability, reliability, and cost tradeoffs.

We cover 12 core system design pillars used in modern DevOps architectures, and connect each one directly to something running in this project.

---

### Part 2 — Understanding the Workflow
[`docs/part2-workflow.md`](docs/part2-workflow.md)

Before writing any code or deployment configs, you need to understand how the entire system flows:

- What services we're building and how they communicate
- How the pipeline works
- How code moves from developer → CI → deployment → production → AIOps

This is where the full picture comes together — including how AI fits into the workflow.

---

### Part 3 — DevOps Project Implementation
[`projects/README.md`](projects/README.md)

Then we actually build the project. You'll see:

- Docker containers and Docker Compose
- Kubernetes deployments on EKS
- CI/CD pipelines with GitHub Actions
- GitOps automation with ArgoCD
- Infrastructure provisioning with Terraform
- Observability with Prometheus and Grafana

---

### Part 4 — AIOps Integration
[`projects/aiops-assistant/README.md`](projects/aiops-assistant/README.md)

Finally, we explore how AI helps with:

- Monitoring and anomaly detection
- Log analysis at scale
- Incident response automation
- DevOps troubleshooting

Because modern DevOps is no longer just automation — it's **automation + intelligence**.

---

## Bonus Challenge

You'll get access to this entire repository.

But there's a catch.

The repository includes **intentional issues and troubleshooting tasks**.

Why? Because AI has made things easier. But if you want to grow as an engineer, you must learn how to break systems, debug systems, and fix systems.

Once you implement the project:

1. Fork the repository
2. Deploy the system
3. Troubleshoot the issues
4. Share what you learned — and tag me so I know you're building along

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Application | React, Node.js, PostgreSQL |
| Containers | Docker, Docker Compose |
| Orchestration | Kubernetes (AWS EKS) |
| Infrastructure | Terraform |
| CI/CD | GitHub Actions |
| GitOps | ArgoCD + Kustomize |
| Monitoring | Prometheus + Grafana |
| Log Forwarding | AWS Fluent Bit → CloudWatch |
| AIOps | AWS Bedrock Agent (Kira) |
| AI Assistant | Claude Code + MCP Servers |
