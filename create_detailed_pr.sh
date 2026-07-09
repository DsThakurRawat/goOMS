#!/bin/bash
set -e

git checkout -b feature/full-repo-migration
git add .
git commit -m "feat: Migrate entire oms-repo into goOMS workspace with updated namespaces"
git push -u origin feature/full-repo-migration

gh pr create \
  --title "feat: Complete Migration and Namespace Update for goOMS" \
  --body "## Description
This PR introduces the complete codebase from the upstream \`oms-repo\` into the \`goOMS\` workspace, successfully updating all module imports and project references to use the \`github.com/DsThakurRawat/goOMS\` namespace.

## Key Changes
- **Workspace Integration:** Added \`go.work\` and \`go.work.sum\` to establish a multi-module workspace.
- **Service Implementations:**
  - Added \`gateway\` for HTTP routing and gRPC API composition.
  - Added \`kitchen\` consumer and gateway.
  - Added \`orders\` processing service (gRPC handler, AMQP consumer, MongoDB datastore pattern).
  - Added \`payments\` service with Stripe and In-memory processors.
  - Added \`stock\` inventory service.
- **Common Module Enhancements:**
  - Updated API protobuf definitions (\`oms.proto\`, \`oms.pb.go\`, \`oms_grpc.pb.go\`).
  - Added Consul and In-Memory discovery mechanisms.
  - Configured RabbitMQ broker event constants.
- **Namespace Refactoring:** Mass-replaced all \`github.com/sikozonpc\` identifiers with \`github.com/DsThakurRawat/goOMS\`.
- **Dependency Management:** Ran \`go mod tidy\` on modules to ensure smooth dependency resolution across the updated namespaces.

## Impact
This brings the entire microservice architecture (Orders, Kitchen, Payments, Stock, Gateway) locally while ensuring all inter-service gRPC and message broker communications use your personalized GitHub namespace." \
  --head feature/full-repo-migration \
  --base main

sleep 2

gh pr merge feature/full-repo-migration --merge --delete-branch
git checkout main
git pull
git branch -D feature/full-repo-migration
