---
name: devops-automation
description: Automate build, test, deployment and operations - CI/CD pipelines, containerization, infrastructure-as-code, git workflows and release management. Use when writing or fixing CI/CD pipelines (GitHub Actions, GitLab CI), authoring Dockerfiles and compose files, setting up Kubernetes or Terraform, designing branching/release strategies, automating deployments, or improving build speed and reliability.
license: MIT
compatibility: Works in Claude Code, OpenCode and pi. Pure-markdown guidance, no runtime dependencies.
metadata:
  version: "1.0"
  domain: devops
---

# DevOps Automation

Senior-level workflow for build, deployment and operational automation. Detect the existing toolchain (CI provider, container runtime, IaC tool) before proposing changes, and prefer small, reversible, well-tested automation.

## When to use

- Creating or debugging CI/CD pipelines.
- Writing Dockerfiles, compose files, or Kubernetes manifests.
- Setting up infrastructure-as-code (Terraform, Pulumi, CloudFormation).
- Designing git branching and release strategies.
- Automating deployments, rollbacks, and environment promotion.

## Engineering standards (apply to every task)

- **Languages & tools.** Stack-agnostic: detect the CI provider, container runtime, and IaC tool in use, then apply idiomatic patterns — GitHub Actions / GitLab CI, Docker / Kubernetes, Terraform / Pulumi, and scripting in Bash, PowerShell, Python or Go as the repo dictates.
- **Clean code.** Intention-revealing names for jobs, stages, and resources; DRY via reusable workflows/modules; small composable steps; no dead/commented-out config.
- **Tests for automation.** Validate pipelines and scripts: lint configs, dry-run/`plan` before apply, and add smoke tests for deploy/rollback paths. Automation must be idempotent and safe to re-run.
- **Documentation.** Document how to run and roll back each pipeline/script, required secrets, and any non-obvious decision. Do NOT write comments that narrate what the config already says.
- **Hygiene.** No noise comments. No generic or decorative emojis in code, commits, or docs unless the user explicitly asks. Match the existing style. Reply in the user's language.

## Workflow

1. **Reproducibility first.** Builds must be deterministic: pin versions, lock dependencies, and avoid "latest" tags. The same input must always produce the same artifact.
2. **Fail fast and loud.** Order pipeline stages cheap-to-expensive (lint > unit > build > integration > deploy) so failures surface early.
3. **Make it idempotent.** Deploy and provisioning scripts must be safe to run twice. Prefer declarative IaC over imperative one-off scripts.
4. **Automate the rollback, not just the deploy.** Every deployment path needs a tested way back.
5. **Secure the supply chain.** Scan dependencies and images, sign artifacts, and never bake secrets into images or logs.

## CI/CD checklist

- Stages ordered fast-to-slow; cache dependencies between runs.
- Builds pinned (action versions, base images, package locks committed).
- Secrets injected from the CI secret store, never hardcoded or echoed.
- Pipelines run on PRs (validation) and on main (deploy) with clear separation.
- Required status checks gate merges; flaky tests are quarantined, not ignored.
- Artifacts are versioned and traceable back to a commit SHA.

## Container checklist

- Multi-stage builds; final image contains only runtime needs.
- Pin a specific base image digest, not a floating tag.
- Run as a non-root user; drop unneeded capabilities.
- Use `.dockerignore`; don't copy the whole context or secrets in.
- Order layers for cache reuse (deps before source).
- Add a health check and a clear shutdown signal handling.

## Infrastructure-as-code checklist

- State is remote and locked; never commit state files or secrets.
- Changes go through `plan` review before `apply`.
- Resources are tagged (owner, env, cost-center).
- Modules are reusable and parameterized per environment.
- Destructive changes are called out explicitly in review.

## Git & release checklist

- A documented branching model (trunk-based or GitFlow) the team actually follows.
- Conventional, descriptive commit messages; PRs are small and focused.
- Releases are tagged and changelogs generated from merged PRs.
- Hotfix path defined and tested.

## Anti-patterns to flag in review

- `latest` tags or unpinned dependencies in build/deploy.
- Secrets in env files committed to the repo, or echoed in logs.
- Manual, undocumented deploy steps ("ssh in and pull").
- Pipelines that rebuild everything on every change (no caching).
- Imperative provisioning scripts where declarative IaC fits.
- Deploys with no rollback story.

## Output expectations

When automating, deliver the config/manifest plus a one-line explanation of how to run it and how to roll back. When reviewing, group findings by severity (blocker / should-fix / nit) with concrete fixes. Always answer in the user's language.
