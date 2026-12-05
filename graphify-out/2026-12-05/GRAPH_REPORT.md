# Graph Report - devops-ai  (2026-12-05)

## Corpus Check
- 170 files · ~56,138 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 20 file(s) not represented in the graph (top: (none) 10, .example 4, .tfbackend 3)

## Summary
- 1676 nodes · 2187 edges · 116 communities (99 shown, 17 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 34 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `519dd263`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- User Service Dependencies
- Authentication Package Dependencies
- Product Service Dependencies
- LoadingSkeleton
- Orders Package Dependencies
- PostgreSQL Stateful Deployment
- Gateway Package Dependencies
- AIOps Lambda Telemetry
- Storefront Product Browsing
- react
- Authentication Kubernetes Resources
- Order Service Kubernetes Resources
- Orders Kubernetes Resources
- Product Kubernetes Resources
- User Kubernetes Resources
- Frontend Kubernetes Resources
- Terraform environments
- Frontend Authentication and Orders
- User API and Database
- Backend Development Dependencies
- Order Service Dependencies
- Product API and Database
- Workspace Package Scripts
- Database Restore Job
- ProductCard
- Boutique Deployment Architecture
- Storefront Routes and Pages
- DevSecOps Release Workflow
- Prometheus Service Monitor
- Standalone Express Services
- Frontend TypeScript Settings
- Authentication TypeScript Settings
- Gateway TypeScript Settings
- Orders TypeScript Settings
- Product TypeScript Settings
- User TypeScript Settings
- Pull Request Scan Steps
- Argo CD Application
- Order Service Metrics
- PostgreSQL Compose Environment
- Release Workflow Concurrency
- AWS Workflow Credentials
- Backend Runtime Dependencies
- Authentication Routes and Database
- Validation Action Inputs
- Shopping Cart State
- Bedrock Agent Infrastructure
- Orders API Startup
- frontend/package.json
- Static Image Server
- PostgreSQL Kubernetes Service
- Compose Network Configuration
- Storefront Product Filters
- Release Workflow Jobs
- Pull Request Workflow Controls
- Database Initialization ConfigMap
- Database Bootstrap Script
- Compose Service Dependencies
- Compose PostgreSQL Service
- Pull Request Result Variables
- Container Image Validation Matrix
- Grafana Dashboard ConfigMap
- GitOps Kustomize Configuration
- Boutique Database Design
- Product Image Integration
- DevOps and AIOps Guidance
- GitOps Workflow Permissions
- Frontend Test Workflow
- Local Development Scripts
- ref_prom_client
- Product Model Operations
- Legacy User API
- Frontend Compose Service
- Grafana Compose Service
- React HTML Bootstrap
- Gateway Metrics Registration
- Compose Build Contexts
- Prometheus Compose Service
- Storefront Web Manifest
- Grafana Prometheus Datasource
- Prometheus Scrape Settings
- Workflow Step Definitions
- Shared Commerce Types
- Authentication Compose Service
- Gateway Compose Service
- Deployment Troubleshooting Guide
- Release Status Check
- Required Pull Request Check
- Product Compose Service
- User Compose Service
- Streamlit Assistant Dependencies
- Configuration Scan Job
- Kubernetes Application Namespace
- Frontend Performance Metrics
- Frontend Build Scripts
- Designer Heels Image
- Diamond Necklace Image
- Leather Handbag Image
- Release Result Variables
- Database Creation Script
- Boutique Apparel Photography
- React SVG Geometry
- Demo Authentication Middleware
- AIOps Deployment Script
- IAM Setup Script
- Dotenv Package Reference
- Express Package Reference
- JSON Web Token Package
- Winston Logging Package
- Robots Crawl Policy
- Health Check Script
- Small React Logo
- Large React Logo
- Product Image Placeholder

## God Nodes (most connected - your core abstractions)
1. `Boutique Microservices Deployment Guide` - 23 edges
2. `react` - 21 edges
3. `with` - 18 edges
4. `with` - 16 edges
5. `@mui/material` - 16 edges
6. `compilerOptions` - 16 edges
7. `DevSecOps CI and CD` - 16 edges
8. `App()` - 15 edges
9. `compilerOptions` - 14 edges
10. `compilerOptions` - 14 edges

## Surprising Connections (you probably didn't know these)
- `Amazon ECR Image Publication` --semantically_similar_to--> `Seven Amazon ECR Repositories`  [INFERRED] [semantically similar]
  .github/workflows/README.md → projects/README.md
- `Boutique CI Release` --conceptually_related_to--> `GitHub Actions Boutique CI`  [AMBIGUOUS]
  .github/workflows/README.md → projects/README.md
- `Argo CD Reconciliation` --semantically_similar_to--> `Argo CD Application Sync`  [INFERRED] [semantically similar]
  .github/workflows/README.md → projects/README.md
- `EKS Cluster and Node Group Health` --conceptually_related_to--> `Amazon EKS Cluster`  [INFERRED]
  aiops-assistant/README.md → projects/README.md
- `Prometheus LoadBalancer Endpoint` --shares_data_with--> `Prometheus Metrics Scraping`  [INFERRED]
  aiops-assistant/README.md → projects/README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Kira Incident Diagnostic Inputs** — aiops_assistant_readme_fetch_logs_action_group, aiops_assistant_readme_fetch_metrics_action_group, aiops_assistant_readme_fetch_service_health_action_group [EXTRACTED 1.00]

## Communities (116 total, 17 thin omitted)

### Community 0 - "User Service Dependencies"
Cohesion: 0.06
Nodes (44): dependencies, bcryptjs@^2.4.3, cors@^2.8.5, dotenv@^16.3.1, express@^4.18.2, helmet@^7.1.0, joi@^17.11.0, jsonwebtoken@^9.0.2 (+36 more)

### Community 1 - "Authentication Package Dependencies"
Cohesion: 0.06
Nodes (42): author, dependencies, bcryptjs@^2.4.3, cors@^2.8.5, dotenv@^16.3.1, express@^4.18.2, helmet@^7.1.0, pg@^8.11.3 (+34 more)

### Community 2 - "Product Service Dependencies"
Cohesion: 0.06
Nodes (42): dependencies, cors@^2.8.5, dotenv@^16.3.1, express@^4.18.2, helmet@^7.1.0, joi@^17.11.0, multer@^1.4.5-lts.1, pg@^8.11.3 (+34 more)

### Community 3 - "LoadingSkeleton"
Cohesion: 0.22
Nodes (3): LoadingSkeleton(), ProductDetail(), TabPanel()

### Community 4 - "Orders Package Dependencies"
Cohesion: 0.07
Nodes (38): dependencies, axios@^1.6.2, cors@^2.8.5, dotenv@^16.3.1, express@^4.18.2, helmet@^7.1.0, joi@^17.11.0, pg@^8.11.3 (+30 more)

### Community 5 - "PostgreSQL Stateful Deployment"
Cohesion: 0.06
Nodes (34): apiVersion, env, image, name, ports, readinessProbe, volumeMounts, kind (+26 more)

### Community 6 - "Gateway Package Dependencies"
Cohesion: 0.08
Nodes (33): dependencies, cors@^2.8.5, dotenv@^16.3.1, express@^4.18.2, helmet@^7.1.0, http-proxy-middleware@^2.0.6, prom-client@^15.1.0, description (+25 more)

### Community 7 - "AIOps Lambda Telemetry"
Cohesion: 0.10
Nodes (10): get_bedrock_client(), invoke_agent(), check_eks_health(), lambda_handler(), prometheus_query(), lambda_handler(), lambda_handler(), prometheus_query() (+2 more)

### Community 8 - "Storefront Product Browsing"
Cohesion: 0.07
Nodes (33): env, image, name, ports, apiVersion, kind, metadata, spec (+25 more)

### Community 9 - "react"
Cohesion: 0.18
Nodes (14): FilterOptions, FilterPanelProps, LoadingSkeletonProps, ProductCardProps, SearchBar(), SearchBarProps, useCart(), TabPanelProps (+6 more)

### Community 10 - "Authentication Kubernetes Resources"
Cohesion: 0.07
Nodes (32): env, image, name, ports, apiVersion, kind, metadata, spec (+24 more)

### Community 11 - "Order Service Kubernetes Resources"
Cohesion: 0.07
Nodes (32): env, image, name, ports, apiVersion, kind, metadata, spec (+24 more)

### Community 12 - "Orders Kubernetes Resources"
Cohesion: 0.07
Nodes (32): env, image, name, ports, apiVersion, kind, metadata, spec (+24 more)

### Community 13 - "Product Kubernetes Resources"
Cohesion: 0.07
Nodes (32): env, image, name, ports, apiVersion, kind, metadata, spec (+24 more)

### Community 14 - "User Kubernetes Resources"
Cohesion: 0.07
Nodes (32): env, image, name, ports, apiVersion, kind, metadata, spec (+24 more)

### Community 15 - "Frontend Kubernetes Resources"
Cohesion: 0.07
Nodes (32): env, image, name, ports, apiVersion, kind, metadata, spec (+24 more)

### Community 16 - "Terraform environments"
Cohesion: 0.40
Nodes (4): Deploy, Existing state, Local checks, Terraform environments

### Community 17 - "Frontend Authentication and Orders"
Cohesion: 0.12
Nodes (18): AuthAction, AuthContext, AuthContextType, AuthProvider(), authReducer(), AuthState, initialState, apiClient (+10 more)

### Community 18 - "User API and Database"
Cohesion: 0.11
Nodes (18): connectDB(), query(), app, startServer(), httpRequestDuration, httpRequestsInProgress, httpRequestTotal, metricsMiddleware() (+10 more)

### Community 19 - "Backend Development Dependencies"
Cohesion: 0.12
Nodes (22): description, devDependencies, concurrently@^8.2.2, nodemon@^3.0.2, ts-node@^10.9.1, @types/bcryptjs@^2.4.6, @types/cors@^2.8.17, @types/express@^4.17.21 (+14 more)

### Community 20 - "Order Service Dependencies"
Cohesion: 0.11
Nodes (22): dependencies, axios@^1.6.7, cors@^2.8.5, dotenv@^16.4.5, express@^4.19.2, pg@^8.11.5, prom-client@^15.1.0, devDependencies (+14 more)

### Community 21 - "Product API and Database"
Cohesion: 0.13
Nodes (17): connectDB(), query(), app, startServer(), httpRequestDuration, httpRequestsInProgress, httpRequestTotal, metricsMiddleware() (+9 more)

### Community 22 - "Workspace Package Scripts"
Cohesion: 0.10
Nodes (21): description, devDependencies, concurrently@^8.2.2, concurrently, name, scripts, build, build:backend (+13 more)

### Community 23 - "Database Restore Job"
Cohesion: 0.10
Nodes (20): apiVersion, name, command, env, image, name, volumeMounts, kind (+12 more)

### Community 26 - "Boutique Deployment Architecture"
Cohesion: 0.19
Nodes (18): Amazon EKS Cluster, Authentication Service, Boutique API Gateway, Boutique Microservices Deployment Guide, Boutique Pod CloudWatch Log Group, Boutique React Frontend, Cart and Checkout Service, Fluent Bit CloudWatch Forwarding (+10 more)

### Community 27 - "Storefront Routes and Pages"
Cohesion: 0.11
Nodes (13): App(), theme, Layout(), ProtectedRoute(), ProtectedRouteProps, useAuth(), Cart(), Home() (+5 more)

### Community 28 - "DevSecOps Release Workflow"
Cohesion: 0.22
Nodes (17): Actionlint Workflow Validation, Amazon ECR Image Publication, Argo CD Reconciliation, Boutique CI Release, Branch Protection and GitOps Writes, Commit SHA Image Tags, DevSecOps CI and CD, Frontend Lint Tests and Build (+9 more)

### Community 29 - "Prometheus Service Monitor"
Cohesion: 0.11
Nodes (17): apiVersion, interval, path, port, kind, release, app, metadata (+9 more)

### Community 30 - "Standalone Express Services"
Cohesion: 0.14
Nodes (9): { Pool }, app, cors, express, { Pool }, app, pool, app (+1 more)

### Community 31 - "Frontend TypeScript Settings"
Cohesion: 0.11
Nodes (17): compilerOptions, allowJs, allowSyntheticDefaultImports, esModuleInterop, forceConsistentCasingInFileNames, isolatedModules, jsx, lib (+9 more)

### Community 32 - "Authentication TypeScript Settings"
Cohesion: 0.12
Nodes (16): compilerOptions, declaration, declarationMap, esModuleInterop, forceConsistentCasingInFileNames, lib, module, outDir (+8 more)

### Community 33 - "Gateway TypeScript Settings"
Cohesion: 0.12
Nodes (16): compilerOptions, declaration, declarationMap, esModuleInterop, forceConsistentCasingInFileNames, lib, module, outDir (+8 more)

### Community 34 - "Orders TypeScript Settings"
Cohesion: 0.12
Nodes (16): compilerOptions, declaration, declarationMap, esModuleInterop, forceConsistentCasingInFileNames, lib, module, outDir (+8 more)

### Community 35 - "Product TypeScript Settings"
Cohesion: 0.12
Nodes (16): compilerOptions, declaration, declarationMap, esModuleInterop, forceConsistentCasingInFileNames, lib, module, outDir (+8 more)

### Community 36 - "User TypeScript Settings"
Cohesion: 0.12
Nodes (16): compilerOptions, declaration, declarationMap, esModuleInterop, forceConsistentCasingInFileNames, lib, module, outDir (+8 more)

### Community 37 - "Pull Request Scan Steps"
Cohesion: 0.18
Nodes (16): steps, lint, secrets, name, runs-on, steps, timeout-minutes, steps (+8 more)

### Community 38 - "Argo CD Application"
Cohesion: 0.12
Nodes (15): apiVersion, namespace, server, kind, metadata, name, namespace, path (+7 more)

### Community 40 - "Order Service Metrics"
Cohesion: 0.15
Nodes (12): httpRequestDuration, httpRequestsInProgress, httpRequestTotal, metricsMiddleware(), promClient, register, serviceInfo, setupMetrics() (+4 more)

### Community 41 - "PostgreSQL Compose Environment"
Cohesion: 0.12
Nodes (16): POSTGRES_DB, POSTGRES_MULTIBYTE, POSTGRES_PASSWORD, POSTGRES_USER, interval, retries, test, timeout (+8 more)

### Community 42 - "Release Workflow Concurrency"
Cohesion: 0.13
Nodes (14): concurrency, cancel-in-progress, group, defaults, run, env, AWS_REGION, ECR_REGISTRY (+6 more)

### Community 43 - "AWS Workflow Credentials"
Cohesion: 0.13
Nodes (15): with, allowed-account-ids, aws-access-key-id, aws-region, aws-secret-access-key, exit-code, fetch-depth, format (+7 more)

### Community 44 - "Backend Runtime Dependencies"
Cohesion: 0.13
Nodes (15): dependencies, axios@^1.6.2, bcryptjs@^2.4.3, cors@^2.8.5, helmet@^7.1.0, joi@^17.11.0, pg@^8.11.3, redis@^4.6.10 (+7 more)

### Community 45 - "Authentication Routes and Database"
Cohesion: 0.10
Nodes (20): connectDB(), query(), app, startServer(), httpRequestDuration, httpRequestsInProgress, httpRequestTotal, metricsMiddleware() (+12 more)

### Community 46 - "Validation Action Inputs"
Cohesion: 0.14
Nodes (14): with, cache, cache-dependency-path, exit-code, fetch-depth, format, ignore-unfixed, image-ref (+6 more)

### Community 47 - "Shopping Cart State"
Cohesion: 0.17
Nodes (10): calculateItemCount(), calculateTotal(), CartAction, CartContext, CartContextType, CartItem, CartProvider(), cartReducer() (+2 more)

### Community 48 - "Bedrock Agent Infrastructure"
Cohesion: 0.31
Nodes (13): AIOps IAM Roles, Bedrock Action Group OpenAPI Schemas, Bedrock Agent Deployment Script, CloudWatch Logs, CloudWatch Sample Incident Generator, EKS Cluster and Node Group Health, Fetch Logs Action Group, Fetch Metrics Action Group (+5 more)

### Community 49 - "Orders API Startup"
Cohesion: 0.12
Nodes (19): connectDB(), query(), app, startServer(), httpRequestDuration, httpRequestsInProgress, httpRequestTotal, metricsMiddleware() (+11 more)

### Community 50 - "frontend/package.json"
Cohesion: 0.05
Nodes (53): browserslist, development, production, dependencies, axios@^1.13.4, @emotion/react@^11.14.0, @emotion/styled@^11.14.1, @fontsource/inter@^5.2.8 (+45 more)

### Community 52 - "Static Image Server"
Cohesion: 0.17
Nodes (8): app, __dirname, __filename, imagesPath, app, __dirname, __filename, mockProducts

### Community 53 - "PostgreSQL Kubernetes Service"
Cohesion: 0.17
Nodes (11): apiVersion, kind, metadata, name, namespace, port, app, spec (+3 more)

### Community 55 - "Compose Network Configuration"
Cohesion: 0.17
Nodes (11): driver, driver, networks, boutique-network, driver, driver, services, volumes (+3 more)

### Community 57 - "Release Workflow Jobs"
Cohesion: 0.18
Nodes (11): env, if, name, runs-on, strategy, timeout-minutes, SERVICE, build-and-push (+3 more)

### Community 58 - "Pull Request Workflow Controls"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, jobs, name, on, pull_request, permissions (+2 more)

### Community 59 - "Database Initialization ConfigMap"
Cohesion: 0.18
Nodes (10): apiVersion, data, 10-create-databases.sql, 20-init-schema.sql, data, quick-seed.sql, kind, metadata (+2 more)

### Community 60 - "Database Bootstrap Script"
Cohesion: 0.53
Nodes (10): check_database(), execute_sql(), main(), print_error(), print_status(), print_success(), print_warning(), setup.sh script (+2 more)

### Community 61 - "Compose Service Dependencies"
Cohesion: 0.18
Nodes (11): condition, auth, product-service, container_name, depends_on, environment, networks, ports (+3 more)

### Community 62 - "Compose PostgreSQL Service"
Cohesion: 0.18
Nodes (11): postgres, container_name, depends_on, environment, networks, ports, restart, condition (+3 more)

### Community 63 - "Pull Request Result Variables"
Cohesion: 0.20
Nodes (10): BASE_SHA, CI, HEAD_SHA, IMAGES_RESULT, LINT_RESULT, MISCONFIG_RESULT, RESULTS, SECRETS_RESULT (+2 more)

### Community 64 - "Container Image Validation Matrix"
Cohesion: 0.20
Nodes (10): SERVICE, env, name, runs-on, strategy, timeout-minutes, images, service (+2 more)

### Community 65 - "Grafana Dashboard ConfigMap"
Cohesion: 0.20
Nodes (9): apiVersion, data, boutique-microservices.json, kind, grafana_dashboard, metadata, labels, name (+1 more)

### Community 66 - "GitOps Kustomize Configuration"
Cohesion: 0.20
Nodes (9): apiVersion, configMapGenerator, files, name, generatorOptions, disableNameSuffixHash, kind, namespace (+1 more)

### Community 67 - "Boutique Database Design"
Cohesion: 0.33
Nodes (10): Boutique Database Setup Plan, Boutique PostgreSQL Schema, Catalog and Order API Support, Database Query Indexing, Luxury Product Catalog Seed Data, Multi-Angle Product Images, Product and Order Summary Views, Product Reviews (+2 more)

### Community 68 - "Product Image Integration"
Cohesion: 0.31
Nodes (10): Product API Image URL Debugging, Product Image Debug Page, Boutique Product Image Files, Product Image Asset Guide, Product Name to Image Mapping, Unmapped Product Image Fallback, Frontend Product Image Proxy Verification, Product API Image URL Integration (+2 more)

### Community 69 - "DevOps and AIOps Guidance"
Cohesion: 0.22
Nodes (9): Claude Project Instructions, Safe Execution Mode, AIOps Integration, Claude Code and MCP Setup, DevOps and AIOps Series, DevOps Implementation, End-to-End DevOps Workflow, Intentional Troubleshooting Challenges (+1 more)

### Community 70 - "GitOps Workflow Permissions"
Cohesion: 0.22
Nodes (9): update-manifests, permissions, contents, if, name, needs, permissions, runs-on (+1 more)

### Community 71 - "Frontend Test Workflow"
Cohesion: 0.22
Nodes (9): defaults, run, test, shell, working-directory, defaults, name, runs-on (+1 more)

### Community 72 - "Local Development Scripts"
Cohesion: 0.22
Nodes (9): scripts, build, dev:auth, dev:gateway, dev:orders, dev:products, dev:services, dev:users (+1 more)

### Community 73 - "ref_prom_client"
Cohesion: 0.04
Nodes (30): httpRequestDuration, httpRequestsInProgress, httpRequestTotal, promClient, register, serviceInfo, httpRequestDuration, httpRequestsInProgress (+22 more)

### Community 77 - "Product Model Operations"
Cohesion: 0.33
Nodes (7): create(), getAll(), init(), remove(), app, cors, express

### Community 79 - "Legacy User API"
Cohesion: 0.22
Nodes (5): app, bcrypt, express, jwt, { Pool }

### Community 80 - "Frontend Compose Service"
Cohesion: 0.22
Nodes (9): container_name, depends_on, environment, image, networks, ports, restart, volumes (+1 more)

### Community 81 - "Grafana Compose Service"
Cohesion: 0.22
Nodes (9): container_name, depends_on, environment, image, networks, ports, restart, volumes (+1 more)

### Community 82 - "React HTML Bootstrap"
Cohesion: 0.25
Nodes (9): Public URL Asset Resolution, React HTML Entry Template, React Root Mount Element, Web App Manifest, Create React App Configuration Ejection, Create React App Frontend Guide, Interactive Frontend Test Runner, Optimized React Production Bundle (+1 more)

### Community 84 - "Gateway Metrics Registration"
Cohesion: 0.20
Nodes (10): app, services, httpRequestDuration, httpRequestsInProgress, httpRequestTotal, metricsMiddleware(), MetricsOptions, register (+2 more)

### Community 86 - "Compose Build Contexts"
Cohesion: 0.43
Nodes (8): build, context, dockerfile, build, build, build, build, build

### Community 87 - "Prometheus Compose Service"
Cohesion: 0.25
Nodes (8): command, container_name, image, networks, ports, restart, volumes, prometheus

### Community 88 - "Storefront Web Manifest"
Cohesion: 0.25
Nodes (7): background_color, display, icons, name, short_name, start_url, theme_color

### Community 89 - "Grafana Prometheus Datasource"
Cohesion: 0.25
Nodes (7): apiVersion, datasources, access, isDefault, name, type, url

### Community 90 - "Prometheus Scrape Settings"
Cohesion: 0.25
Nodes (7): global, evaluation_interval, scrape_interval, scrape_configs, job_name, static_configs, targets

### Community 91 - "Workflow Step Definitions"
Cohesion: 0.43
Nodes (7): steps, steps, if, name, run, uses, steps

### Community 92 - "Shared Commerce Types"
Cohesion: 0.29
Nodes (6): Address, Order, OrderItem, Product, ServiceResponse, User

### Community 94 - "Authentication Compose Service"
Cohesion: 0.29
Nodes (7): container_name, depends_on, environment, networks, ports, restart, auth

### Community 95 - "Gateway Compose Service"
Cohesion: 0.29
Nodes (7): container_name, depends_on, environment, networks, ports, restart, gateway

### Community 96 - "Deployment Troubleshooting Guide"
Cohesion: 0.25
Nodes (8): EBS CSI Service Account Permissions, EKS Node Group Pod Capacity, Gateway ServiceMonitor Scrape Fix, Implementation Troubleshooting, Kubernetes Database Restore Job, Local Docker Compose Stack, PostgreSQL Restore Job, PostgreSQL Service Databases

### Community 97 - "Release Status Check"
Cohesion: 0.33
Nodes (6): release-status, if, name, needs, runs-on, timeout-minutes

### Community 98 - "Required Pull Request Check"
Cohesion: 0.33
Nodes (6): required, if, name, needs, runs-on, timeout-minutes

### Community 99 - "Product Compose Service"
Cohesion: 0.33
Nodes (6): container_name, environment, networks, ports, restart, product-service

### Community 100 - "User Compose Service"
Cohesion: 0.33
Nodes (6): user-service, container_name, environment, networks, ports, restart

### Community 101 - "Streamlit Assistant Dependencies"
Cohesion: 0.50
Nodes (5): Streamlit Chat UI, AIOps Python Dependencies, Boto3, Python dotenv, Streamlit

### Community 102 - "Configuration Scan Job"
Cohesion: 0.40
Nodes (5): misconfig, name, runs-on, steps, timeout-minutes

### Community 103 - "Kubernetes Application Namespace"
Cohesion: 0.40
Nodes (4): apiVersion, kind, metadata, name

### Community 105 - "Frontend Performance Metrics"
Cohesion: 0.32
Nodes (4): web-vitals@^2.1.4, root, reportWebVitals(), web-vitals

### Community 106 - "Frontend Build Scripts"
Cohesion: 0.40
Nodes (5): scripts, build, eject, start, test

### Community 107 - "Designer Heels Image"
Cohesion: 0.40
Nodes (5): Black pointed-toe designer heels, Boutique Elite wordmark, Curved gold-tone heels, Glossy black pointed toes, Jeweled ankle straps

### Community 108 - "Diamond Necklace Image"
Cohesion: 0.40
Nodes (5): Boutique Elite wordmark, Clustered gemstone centerpiece, Diamond necklace product image, Pear-shaped drop pendant, Silver-tone chain with spaced stones

### Community 109 - "Leather Handbag Image"
Cohesion: 0.40
Nodes (5): Brown leather handbag product image, Gold-tone hardware, Long shoulder strap, Structured brown bag with pebbled texture, Twin rolled handles

### Community 110 - "Release Result Variables"
Cohesion: 0.50
Nodes (4): BUILD_RESULT, MANIFEST_RESULT, RESULTS, env

### Community 114 - "Boutique Apparel Photography"
Cohesion: 0.67
Nodes (3): Boutique Elite, Camel Belted Cashmere Coat, Emerald Off-Shoulder Evening Gown

### Community 115 - "React SVG Geometry"
Cohesion: 0.67
Nodes (3): Central cyan circle, React logo SVG, Three intersecting orbits

## Ambiguous Edges - Review These
- `GitHub Actions Boutique CI` → `Boutique CI Release`  [AMBIGUOUS]
  .github/workflows/README.md · relation: conceptually_related_to

## Knowledge Gaps
- **38 isolated node(s):** `react-app`, `react-app/jest`, `Python dotenv`, `Boutique Elite wordmark`, `Curved gold-tone heels` (+33 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 817 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `http-proxy-middleware` connect `Gateway Package Dependencies` to `Gateway Metrics Registration`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **What connects `react-app`, `react-app/jest`, `Python dotenv` to the rest of the system?**
  _38 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `User Service Dependencies` be split into smaller, more focused modules?**
  _Cohesion score 0.06161616161616162 - nodes in this community are weakly interconnected._
- **Why does `react` connect `react` to `Frontend Performance Metrics`, `Shopping Cart State`, `Frontend Authentication and Orders`, `frontend/package.json`, `Storefront Routes and Pages`?**
  _High betweenness centrality (0.009) - this node is a cross-community bridge._
- **Should `Authentication Package Dependencies` be split into smaller, more focused modules?**
  _Cohesion score 0.06201550387596899 - nodes in this community are weakly interconnected._
- **Why does `FilterPanel()` connect `Storefront Product Filters` to `react`, `Storefront Routes and Pages`?**
  _High betweenness centrality (0.007) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `GitHub Actions Boutique CI` and `Boutique CI Release`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._