# Boutique Microservices — DevSecOps CI/CD

![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?logo=githubactions&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes&logoColor=white)
![Argo CD](https://img.shields.io/badge/Argo_CD-GitOps-EF7B4D?logo=argo&logoColor=white)
![Trivy](https://img.shields.io/badge/Trivy-Security-1904DA)

## Overview

A GitHub Actions-based DevSecOps pipeline for the Boutique Microservices application. It separates pull request validation from release publishing and uses GitOps to deliver containerized applications to Kubernetes.

The pipeline validates application code, detects secrets, checks infrastructure configurations, builds and scans seven Docker images, publishes validated images to Docker Hub, and updates Kubernetes manifests. Argo CD can then reconcile the updated desired state to the target cluster, such as Amazon EKS.

### Objectives

- Prevent unvalidated or insecure changes from entering the main branch through required PR checks.
- Run independent validation and service builds in parallel.
- Scan the actual release images before publishing them to Docker Hub.
- Tag release images with the full source Git commit SHA for traceability.
- Update GitOps manifests only after every service image has been successfully published.
- Separate CI responsibilities from Kubernetes deployment and reconciliation.

## Architecture

```mermaid
flowchart TD
    A[Developer opens PR to main] --> B[PR Validation Workflow]
    B --> C[Actionlint + Kustomize + Kubeconform]
    B --> D[Frontend lint + tests + build]
    B --> E[Gitleaks secret scan]
    B --> F[Trivy configuration scan]
    B --> G[Docker build + Trivy scan: 7 services]
    C --> H{PR checks}
    D --> H
    E --> H
    F --> H
    G --> H
    H -->|Failure| I[Merge blocked if check is required]
    H -->|Success| J[Merge PR to main]
    J --> K[Manually dispatch CI release]
    K --> L[Build 7 service images in parallel]
    L --> M[Trivy image vulnerability scan]
    M --> N[Authenticate to Docker Hub]
    N --> O[Push and verify SHA-tagged images in Docker Hub]
    O --> P{All image jobs successful?}
    P -->|No| Q[Release fails; manifests unchanged]
    P -->|Yes| R[Verify main still matches source commit]
    R --> S[Update and validate GitOps manifests]
    S --> T[Commit and push manifest changes]
    T --> U[Release Status]
    T --> V[Argo CD watches Git repository]
    O -. Images available .-> W[Target Kubernetes cluster / EKS]
    V -->|Sync if configured| W
```

> Argo CD synchronization and Kubernetes rollout health are outside the scope of these two GitHub Actions workflows. A successful CI release does not prove the application is healthy in the cluster.

## Repository structure

Relevant paths used by the workflows (other project files are omitted):

```text
.
├── .github/
│   ├── workflows/
│   │   ├── pr-validation.yml
│   │   └── ci.yaml
│   └── dependabot.yml                 # Optional dependency automation
├── projects/
│   └── boutique-microservices/
│       ├── backend/
│       │   └── services/
│       │       ├── auth/
│       │       ├── gateway/
│       │       ├── orders/
│       │       ├── order-service/
│       │       ├── product-service/
│       │       └── user-service/
│       └── frontend/
│           ├── Dockerfile
│           ├── package.json
│           └── package-lock.json
├── gitops/
│   ├── base/                           # Shared Kubernetes manifests
│   └── overlays/
│       ├── dev/kustomization.yaml      # Updated by release CI
│       ├── staging/kustomization.yaml
│       └── prod/kustomization.yaml
└── README.md
```

Each backend service directory must contain its own Dockerfile. The structure above reflects the supplied workflow paths; it is not a complete repository inventory.

## Technology stack

| Tool | Responsibility |
| --- | --- |
| GitHub Actions | CI orchestration, parallel jobs, quality gates and run summaries |
| Node.js 22, npm, ESLint | Frontend dependencies, linting, tests and production build |
| Actionlint | GitHub Actions workflow validation |
| Kustomize | Kubernetes manifest rendering |
| Kubeconform | Kubernetes resource schema validation |
| Gitleaks | Secret detection in PR commit history |
| Trivy | Container image vulnerability and infrastructure misconfiguration scanning |
| Docker | Container image build and publication |
| Docker Hub | Container image registry |
| Argo CD | GitOps synchronization and reconciliation (external to CI) |
| Kubernetes / Amazon EKS | Application runtime (external to CI) |

## Workflow 1 — PR validation

**File:** [`.github/workflows/pr-validation.yml`](.github/workflows/pr-validation.yml)

**Trigger:** Pull requests targeting `main`.

**Permissions:** `contents: read` only. No AWS credentials or deployment permissions are required.

**Concurrency:** A newer run for the same PR cancels the older run.

### Jobs

| Job ID | Validation | Timeout |
| --- | --- | --- |
| `lint` | Actionlint, Kustomize rendering and Kubeconform schema validation | 10 min |
| `test` | Cached npm dependencies, `npm ci`, ESLint, frontend unit tests and production build | 15 min |
| `secrets` | Gitleaks scan of the PR commit range | 10 min |
| `misconfig` | Trivy configuration scan across the repository | 15 min |
| `images` | Docker build and Trivy vulnerability scan for each of seven services | 25 min |
| `required` | Aggregates upstream results and generates the PR validation summary | 5 min |

The first five jobs run independently, with `images` expanded into seven matrix jobs. The final `PR checks` job runs after all dependencies finish and fails unless every dependency reports success. Failed, cancelled and skipped dependencies do not pass the quality gate.

### Security and quality checks

- **Workflow linting:** Actionlint validates GitHub Actions syntax and supported workflow semantics.
- **Kubernetes validation:** Kustomize renders the GitOps root; Kubeconform validates available Kubernetes schemas in strict mode.
- **Frontend validation:** `npm ci` installs locked dependencies, ESLint validates code, unit tests run in CI mode, and `npm run build` checks production compilation.
- **Secret detection:** Gitleaks scans the commits reachable from the PR head but not the base, using full Git history and redacted scanner output.
- **Configuration security:** Trivy scans supported infrastructure configuration files and fails on reported HIGH or CRITICAL misconfigurations.
- **Image security:** Each image is built locally and scanned for HIGH or CRITICAL vulnerabilities with available fixes. PR images are not pushed to Docker Hub.

### Merge enforcement

The `PR checks` job must be configured as a required status check in GitHub branch protection or repository rulesets to actually prevent merging failed PRs. See [Branch protection and GitOps writes](#branch-protection-and-gitops-writes).

## Workflow 2 — Boutique CI release

**File:** [`.github/workflows/ci.yaml`](.github/workflows/ci.yaml)

**Trigger:** Manual `workflow_dispatch`. Release jobs run only for `refs/heads/main`.

**Concurrency:** Release runs on the same ref do not cancel an in-progress release. GitHub concurrency is not a guaranteed FIFO queue; a newer pending run may replace an older pending run.

**Image tag:** `${{ github.sha }}` — the full source commit SHA selected for the release.

### Jobs

| Job ID | Responsibility | Timeout |
| --- | --- | --- |
| `build-and-push` | Build, scan, authenticate, publish and verify all seven images using a matrix | 30 min |
| `update-manifests` | Verify source freshness, update image references, validate manifests, commit and push | 10 min |
| `release-status` | Aggregate release results and generate the release summary | 5 min |

### Stage 1 — Build, scan and publish

For each service, the workflow:

1. Checks out the selected source commit and validates its Docker build context.
2. Builds the Docker image with the commit SHA tag.
3. Runs Trivy vulnerability scanning and blocks publishing if the configured severity policy fails.
4. Authenticates to Docker Hub with the repository token.
5. Pushes the validated image and verifies its manifest on Docker Hub.
6. Generates a build summary and logs out of Docker Hub.

Image builds use `fail-fast: false`, so results from all services are available even if one fails. Publishing is per service: some images may reach Docker Hub before another service fails. However, the GitOps update will not run unless every matrix job succeeds.

### Stage 2 — GitOps manifest update

Once all seven images are published successfully, the workflow:

1. Checks out the exact source commit used for the builds.
2. Fetches `main` and verifies that it still points to the source commit.
3. Updates all seven image references in `gitops/overlays/dev/kustomization.yaml`.
4. Renders the updated GitOps manifests with Kustomize.
5. Validates rendered manifests using Kubeconform and checks the Git diff.
6. Rechecks `main` before committing the updates.
7. Commits and pushes the changes using the GitHub Actions bot identity.

The `update-manifests` job alone has `contents: write`. If the desired image tags already match, no redundant Git commit is created. A normal, non-force push protects against conflicting changes reaching `main` during the final push.

Example commit message:

```text
ci: update image tags to <source-commit-sha>
```

### Stage 3 — Release status and GitOps reconciliation

The `Release Status` job runs even when a preceding job fails and verifies that both release stages succeeded. GitHub Actions step summaries show image publication results, manifest changes and the release status.

Argo CD detects the dev overlay commit. Sync `boutique-dev` manually to deploy it.

The CI workflow does not need direct Kubernetes API credentials; Argo CD handles deployment separately.

## Service matrix and image naming

| Service / Docker Hub repository | Docker build context (relative to project root) | GitOps manifest (relative to repository root) |
| --- | --- | --- |
| `auth` | `backend/services/auth` | `gitops/overlays/dev/kustomization.yaml` |
| `gateway` | `backend/services/gateway` | `gitops/overlays/dev/kustomization.yaml` |
| `orders` | `backend/services/orders` | `gitops/overlays/dev/kustomization.yaml` |
| `order-service` | `backend/services/order-service` | `gitops/overlays/dev/kustomization.yaml` |
| `product-service` | `backend/services/product-service` | `gitops/overlays/dev/kustomization.yaml` |
| `user-service` | `backend/services/user-service` | `gitops/overlays/dev/kustomization.yaml` |
| `frontend` | `frontend` | `gitops/overlays/dev/kustomization.yaml` |

Project root: `projects/boutique-microservices/`.

Release image format:

```text
kiruthik067/<service>:<GIT_COMMIT_SHA>
```

Example (illustrative account and commit):

```text
kiruthik067/auth:0123456789abcdef0123456789abcdef01234567
```

A commit SHA tag identifies the source revision but does not by itself guarantee immutable image content. Immutable Docker Hub tags or digest-pinned manifests can provide stronger guarantees.

## Prerequisites and setup

### 1. Application and GitOps prerequisites

- Both workflow files must be present under `.github/workflows/`.
- GitHub Actions must be enabled, and the runner must have Docker, Git, and kubectl available.
- Frontend `package-lock.json` must be committed and synchronized with `package.json`; lint, test and build dependencies and scripts must work with Node.js 22.
- All seven Docker build contexts must contain valid Dockerfiles.
- `kubectl kustomize gitops/overlays/<environment>` must render nonempty Kubernetes manifests for each overlay.
- The listed GitOps manifest files must contain unquoted, tag-based service image references matching the release workflow's replacement logic.

### 2. Configure Docker Hub publishing

Create the seven app repositories under `kiruthik067`. Set the GitHub Actions repository secret `DOCKERHUB_TOKEN` to a Docker Hub token that can push to those repositories.

### 3. Configure Argo CD and the Kubernetes cluster

- Register the target clusters and apply the ApplicationSet using the [deployment guide](../../README.md#deploy-boutique-with-argo-cd). The generated Applications use manual sync.
- Ensure target Kubernetes nodes or the configured image pull mechanism have permission to pull the private Docker Hub images.
- Configure application health checks, readiness probes and appropriate rollout settings in the Kubernetes manifests.

These are external deployment prerequisites, not resources provisioned by the CI workflows.

## Branch protection and GitOps writes

Configure a ruleset or branch protection rule targeting `main`:

1. Require pull requests before merging.
2. Require the status check named `PR checks` from the PR validation workflow (select the exact check displayed by GitHub).
3. Require branches to be up to date before merging if appropriate.
4. Block force pushes and restrict bypass permissions.

**Important integration constraint:** The supplied `ci.yaml` directly commits manifest changes to `main` using `GITHUB_TOKEN`. A ruleset that requires PRs or status checks may reject that direct push. Granting `contents: write` does not bypass those rules.

Choose a deployment model before enabling enforcement:

| Model | Description |
| --- | --- |
| Manifest-update PR (recommended for the same repository) | Modify CI to open a PR for GitOps changes using an appropriately scoped GitHub App or other approved identity; run required checks and merge normally. |
| Separate GitOps repository | Publish images from the application repository and update desired state in a separate repository using scoped credentials and its own protection policy. |
| Approved direct-write automation | Retain the supplied direct-push workflow only if repository policy explicitly permits the automation identity to write. Avoid broadly disabling protection. |

The first two models require workflow changes; they are not implemented by the supplied YAML. If using a manifest-update PR, ensure its creation mechanism can trigger the required validation workflows; events created with `GITHUB_TOKEN` generally do not trigger another workflow run (some exceptions apply).

## How to run the pipelines

### Pull request validation

```bash
git switch -c feature/my-change
# Make application or infrastructure changes.
git add .
git commit -m "feat: describe application change"
git push -u origin feature/my-change
```

Open a PR targeting `main`. Inspect all checks and fix failures before merging. The `PR checks` summary provides the aggregated validation result.

### Manual release through GitHub

1. Merge a validated PR into `main`.
2. Open **Actions → Boutique CI Pipeline → Run workflow**.
3. Select the `main` branch and run the workflow.
4. Verify the seven image build and scan jobs, GitOps manifest update, and `Release Status`.
5. Verify Argo CD sync and health independently.

Alternatively, with the authenticated GitHub CLI:

```bash
gh workflow run ci.yaml --ref main
gh run list --workflow ci.yaml
gh run watch <run-id>
```

If `main` moves while images are building, the release intentionally stops before publishing the GitOps update. Dispatch another release using the current `main` commit.

## Verify a release

Check the published image in Docker Hub (repeat for other services as needed):

```bash
docker manifest inspect kiruthik067/frontend:<commit-sha>
```

Confirm the GitOps commit and updated image references:

```bash
git fetch origin main
git log -1 origin/main
git show origin/main:gitops/overlays/dev/kustomization.yaml
```

Check Argo CD and Kubernetes from an authorized workstation:

```bash
argocd app get <application-name>
argocd app wait <application-name> --sync --health --timeout 300

kubectl get deployments,pods -n <namespace>
kubectl rollout status deployment/<deployment-name> -n <namespace> --timeout=300s
```

Replace placeholders with actual values. If automated synchronization is disabled, an authorized operator must sync the application before waiting for synchronization and health.

## Security controls

| Control | Implementation |
| --- | --- |
| Least privilege | Read-only default GitHub permissions; write permission limited to the manifest update job |
| Action supply chain | GitHub Actions pinned to full commit SHAs in the supplied workflows; scanner container images use version tags |
| Credential exposure | Read-only jobs do not persist checkout credentials. Docker Hub login runs after release scanning. |
| Secret detection | Gitleaks scans PR history with redacted output |
| Configuration security | Trivy fails PR validation on reported HIGH/CRITICAL misconfigurations |
| Image vulnerability policy | HIGH/CRITICAL vulnerabilities with available fixes block PR validation and release publishing |
| Reproducible dependencies | Frontend `npm ci` uses committed lockfile |
| Release traceability | Full Git commit SHA image tags and manifest-update commit |
| Stale-release protection | Source SHA checked against `main` before manifest changes are published |
| Quality gates | `PR checks` and `Release Status` aggregate upstream job results |
| Deployment separation | CI updates desired state; Argo CD reconciles Kubernetes |

### Current policy limitations

- `ignore-unfixed: true` excludes unfixed image vulnerabilities from the blocking scan results. A passing scan is not proof of a vulnerability-free image.
- Kubeconform uses `-ignore-missing-schemas`; resources without available schemas, including some CRDs, may be skipped. Kubernetes API admission policies and runtime behavior are not checked.
- PR CI validates all three overlays. Release CI renders the dev overlay it updates.
- Scanner image tags are not digest-pinned. Stronger supply-chain controls would pin scanner images by digest and verify action pins against trusted releases.
- The supplied Gitleaks workflow prints commit subjects while checking the commit range. Avoid putting secrets in commit messages; for stronger protection, log commit hashes only and explicitly cover commit-message scanning if required.
- Backend unit tests, API integration tests, end-to-end tests, SBOM generation, image signing and runtime deployment verification are not implemented by these workflows.

## PR validation vs. release CI

| Capability | PR validation | Release CI |
| --- | :---: | :---: |
| Trigger | Pull request | Manual dispatch on `main` |
| Workflow lint | Yes | No |
| Frontend lint, tests and build | Yes | No |
| Gitleaks secret scan | Yes | No |
| Trivy configuration scan | Yes | No |
| Docker build for seven services | Yes | Yes |
| Trivy image vulnerability scan | Yes | Yes |
| Docker Hub authentication | No | Yes |
| Publish images to Docker Hub | No | Yes |
| Kubernetes rendering and schema validation | Yes | Yes |
| Update GitOps image references | No | Yes |
| Direct Kubernetes deployment | No | No |
| Aggregated job summary and gate | Yes | Yes |

Release scanning intentionally repeats image validation because the actual image published to Docker Hub may differ from the image built during PR validation.

## Troubleshooting

| Symptom | Likely cause / resolution |
| --- | --- |
| `npm ci` fails | Commit a synchronized frontend `package-lock.json`; confirm the project supports standalone installation with workspaces disabled. |
| Frontend test or build fails | Verify scripts, dependencies, framework-specific test flags and required build-time configuration. |
| Kustomize render fails | Check the GitOps root, missing resources, invalid patches and duplicate resource identifiers. |
| Kubeconform skips resources | Configure the appropriate Kubernetes version and schemas for custom resources. |
| Gitleaks fails | Investigate the redacted finding; revoke/rotate exposed credentials and remediate the affected history. Do not simply disable the scanner. |
| Trivy finds HIGH/CRITICAL issues | Upgrade vulnerable dependencies or base images, correct infrastructure configuration, and rerun validation. |
| Docker build context not found | Verify service directory names and Dockerfiles match the matrix paths. |
| Docker cannot pull a private base image | Check credentials for the base image registry. |
| Docker Hub login failure | Verify that the token belongs to the publishing account. |
| Docker Hub push fails | Verify repository names and token write access. |
| Docker Hub verification fails | Check the pushed repository and tag. |
| Immutable image tag already exists | A previous run may have published the same SHA. Implement safe retry/reuse verification instead of overwriting an immutable release. |
| `main moved during the build` | Dispatch a fresh release from the current `main` commit. |
| Git push rejected | Check repository rulesets, required PRs and automation permissions; use a manifest PR or separate GitOps repository when appropriate. |
| Manifest image reference not found | Check the file path and expected unquoted, tag-based image format. |
| Argo CD OutOfSync or Degraded | Inspect source revision, sync policy, application events, Kubernetes rollout and Docker Hub pull permissions. |

## Rollback strategy

Use GitOps to roll back desired state instead of editing live workloads directly.

1. Identify the last known healthy GitOps revision and its Docker Hub image references.
2. Confirm the previous images still exist in Docker Hub.
3. Restore the previous manifest image references through the repository's approved change process (for example, a PR reverting the relevant manifest-update commit).
4. Synchronize Argo CD and verify application health and Kubernetes rollouts.

The current CI workflow does not automate rollback. Retain sufficient Docker Hub image history for recovery and account for database migration compatibility before restoring an earlier application version.

## Future enhancements

- Add a backend lint and unit-test matrix tailored to each service's framework, plus integration and end-to-end tests.
- Replace direct manifest writes with an approved GitOps PR or separate GitOps repository; consider Kustomize image transformations instead of text replacement.
- Add BuildKit caching, immutable image tags with safe retries, and digest-based deployments.
- Generate SBOMs, sign release images, and publish provenance attestations.
- Validate all environment overlays and CRD schemas; scan rendered Kubernetes configurations and enforce admission policies.
- Add Dependabot for GitHub Actions and application dependency updates.
- Introduce deployment health verification, environment approvals, notifications and progressive delivery as needed.

## References

- [GitHub Actions documentation](https://docs.github.com/en/actions)
- [GitHub Actions security hardening](https://docs.github.com/en/actions/security-for-github-actions/security-guides/security-hardening-for-github-actions)
- [Docker Hub documentation](https://docs.docker.com/docker-hub/)
- [Actionlint](https://github.com/rhysd/actionlint)
- [Kubeconform](https://github.com/yannh/kubeconform)
- [Gitleaks](https://github.com/gitleaks/gitleaks)
- [Trivy](https://trivy.dev/)
- [Argo CD documentation](https://argo-cd.readthedocs.io/en/stable/)
- [Kubernetes Kustomize documentation](https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/)

---

**Pipeline responsibility:** PR validation protects code quality and security; CI release builds, scans and publishes artifacts; GitOps records desired state; Argo CD reconciles the cluster.

**Documentation scope:** This README describes the two supplied upgraded YAML workflows. Repository contents, action release pins, AWS resources, branch rules and live pipeline execution have not been independently tested as part of this documentation task.
