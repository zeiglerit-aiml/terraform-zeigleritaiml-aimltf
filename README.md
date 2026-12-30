# Neural Network Build Platform — Terraform

A generic, white-label Terraform project for preparing an existing Kubernetes cluster (including Azure Kubernetes Service) to host neural-network and deep-learning build workloads.

## Project layout

- `modules/neural-weight-build-platform/` — reusable Terraform module.
- `examples/aks/` — root deployment example for an existing AKS cluster.
- `docs/architecture.svg` — platform architecture overview.

The reusable module provisions a namespace, restricted worker service account, resource quota, shared artifact PVC, and configurable Python, Rust, and C++ worker Deployments. The example composes the module for AKS. This demonstrates a complete Terraform project rather than only a module directory.

## Scope and boundaries

- The module targets an **existing** Kubernetes cluster. It does not create AKS, node pools, virtual networks, or other Azure infrastructure.
- Kubernetes schedules worker pods onto eligible existing nodes. No node names, pools, or placement assumptions are hardcoded.
- The default shared volume uses the `azurefile-csi` StorageClass and `ReadWriteMany`; verify that this class exists and is enabled in the target cluster.
- Worker containers are long-running toolchain environments, not a job queue, compiler service, or model trainer. Replace the sample images with reviewed, application-specific images before production use.
- Terraform creates the execution foundation. Training, neural-weight generation, model validation, and artifact publishing are workload responsibilities.
- The example does not configure GPU scheduling. Add GPU resource requests, node selectors/tolerations, and suitable images only when the target cluster has compatible GPU capacity.

## Deploy to an existing AKS cluster

1. Authenticate to Azure and obtain Kubernetes credentials:

   ```bash
   az login
   az aks get-credentials --resource-group <resource-group> --name <cluster-name>
   ```

2. Change to `examples/aks`.
3. Initialize and inspect:

   ```bash
   terraform init
   terraform fmt -check -recursive
   terraform validate
   terraform plan
   ```

4. Review the plan, then run `terraform apply` only when the proposed resources and costs are understood.

To remove resources managed by this example, run `terraform destroy` from the same directory after reviewing the destroy plan.

## Configuration

The module exposes worker image references, replica counts, namespace, storage class and size, CPU/memory requests and limits, and additional labels. Pin production images by immutable digest and use an approved image registry.

## Validation status

The project is a reusable deployment baseline. A successful Terraform initialization, validation, plan, or AKS apply is not implied by this repository commit. Run those checks in the intended environment before deployment.
