# infra-admin

OpenTofu and Terragrunt manage LZ's AWS account, Google Cloud projects and GitHub repositories.

**Migration in progress.** `infra-aws-core` still owns the live AWS state.
Do not apply this checkout. The original state still contains the roles and SES
resources that now have separate configurations. Plans against it can propose
deleting them. Keep the temporary apply and destroy guard in `root.hcl` until
state ownership has been transferred and verified.

| Unit | Responsibility |
| --- | --- |
| `aws/foundation` | S3 state storage, S3 and DynamoDB locking, Identity Center and workload federation |
| `aws/github-actions` | GitHub OIDC and AWS permissions for existing deployment workflows |
| `aws/ses` | SES account settings, domain identity and shared sender policy |
| `gcp/tip-calculator` | Existing Google Cloud project, Firebase registrations and selected APIs |
| `github` | GitHub repository administration, starting with this repository |

`gcp/foundation/` is reserved for shared Google Cloud resources. It has no state.

From the repository root, inspect the units and validate without backend access:

```sh
terragrunt list --as plan
terragrunt hcl fmt --check
tofu fmt -check -recursive
terragrunt run --all -- init -backend=false -lockfile=readonly
terragrunt run --all --no-auto-init -- validate
```
