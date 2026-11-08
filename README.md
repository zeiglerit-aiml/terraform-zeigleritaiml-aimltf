# Terraform — reusable infrastructure module workspace

## Current status

This repository currently contains no Terraform modules, root configurations, provider constraints, tests, or deployment workflows. It is a reserved workspace, not a deployable infrastructure project.

Terraform code currently lives with the applications and platform examples that own their deployment lifecycle. Do not assume this repository is the source of truth for those configurations.

## Intended purpose

When reusable modules are extracted, this repository should contain versioned, independently tested modules such as:

- cloud identity and workload federation
- network foundations and private connectivity
- Kubernetes cluster foundations
- artifact registries and storage
- observability foundations
- policy and security integration

## Contribution requirements

Each module must include provider/version constraints, typed variables, outputs, examples, validation, security notes, and a documented state/upgrade strategy. Add Terraform formatting, validation, static security scanning, and tests before publishing a module version.

Until a module is implemented and tested, keep this repository as a placeholder rather than copying application-specific Terraform into it.

## Portfolio ownership

Shared reusable Terraform modules only. Application-specific infrastructure remains in its owning application/platform repository; this repository is currently a documented placeholder.

Account-wide ownership, consolidation decisions, and repository status are maintained in the [WSP portfolio repository catalog](https://github.com/zeiglerit-aiml/WSP_Integrated_AI_SDLC_GVC_pl/blob/main/REPOSITORY_CATALOG.md).
