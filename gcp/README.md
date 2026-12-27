# Google Cloud administration

`gcp/tip-calculator` contains the existing project, Firebase Android and iOS
registrations, and import blocks from [infra-gcp-core](https://github.com/glitchedmob/infra-gcp-core).
See the [migration warning](../README.md). The state key remains
`gcp-core/terraform.tfstate`.

For adoption, supply the current project, Android and iOS display names.
Only list services already enabled and verified in the project. Review the
first plan for imports only. Keep renames, billing changes, project placement
and Play publishing separate.
