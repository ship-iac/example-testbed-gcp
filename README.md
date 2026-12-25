# example-testbed-gcp

The test repository of [shipmate](https://github.com/ship-iac/shipmate). It holds failures on purpose, a benchmark and settings to avoid, so do not copy it. Start from [example-tfvars-gcp](https://github.com/ship-iac/example-tfvars-gcp), [example-folders-gcp](https://github.com/ship-iac/example-folders-gcp) or [example-workspaces-gcp](https://github.com/ship-iac/example-workspaces-gcp).

It has no components yet.

## Unsafe settings

- **`split: false` in `sandbox`.** Plans run with the account that applies, so code in a pull request can change `sandbox` before anyone reviews it. The account reaches only the two `sandbox` buckets.
- **Accounts shared with the example repositories.** The `dev` and `prod` accounts here also serve them, so code here can overwrite their objects and state.
- **GitHub Actions may approve pull requests.** [`test-approve.yml`](.github/workflows/test-approve.yml) needs it, and the setting holds for every workflow here.
- **No required review**, because one person maintains this repository.
- **`@main` in the workflows.** Every run uses shipmate's newest code.

## Lint

The `lint` check runs on every pull request and needs no cloud login:

| Tool | Refuses |
| --- | --- |
| `tofu fmt` | unformatted files |
| [tflint](https://github.com/terraform-linters/tflint) | a missing `main.tf`, `variables.tf` or `outputs.tf`, a variable or output declared in another file, and a name that is not snake case |
| [OPA](https://www.openpolicyagent.org/) | a `.tf` or `.tofu` file, or its `.json` form, not named `main.tf`, `variables.tf`, `outputs.tf`, `backend.tf` or `provider.tf` |

[`.github/workflows/lint.yml`](.github/workflows/lint.yml) holds the commands, and [`policy/`](policy) the OPA rules with their tests.

## License

Apache License 2.0. See [LICENSE](LICENSE).
