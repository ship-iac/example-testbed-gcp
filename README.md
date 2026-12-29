# example-testbed-gcp

The test repository of [shipmate](https://github.com/ship-iac/shipmate). It holds failures on purpose, a benchmark and settings to avoid, so do not copy it. Start from [example-tfvars-gcp](https://github.com/ship-iac/example-tfvars-gcp), [example-folders-gcp](https://github.com/ship-iac/example-folders-gcp) or [example-workspaces-gcp](https://github.com/ship-iac/example-workspaces-gcp).

| Component | Environments | Applies after | What it is for |
| --- | --- | --- | --- |
| [`dns`](dns) | `prod` | | a graph of five levels that crosses environments |
| [`network`](network) | `dev` | `dns` | the same graph |
| [`auth`](auth), [`workers`](workers) | `dev` | `network` | the same graph |
| [`app`](app) | `dev`, `prod` | `auth`, `workers` | the same graph |
| [`tenant`](tenant) | `dev`, `prod` | `app` | the same graph |
| [`failure`](failure) | `dev` | | fails when `terraform.tfvars` says so |
| [`box`](box) | `sandbox` | | applies on its own after its plan |
| [`bench/l0`](bench/l0) to `l3` | `dev` | the one before | the benchmark's fast chain |
| [`bench/s0`](bench/s0), `s1` | `dev` | the one before | its slow chain: `s0` waits 90 seconds when `release` changes |

Each component creates one storage object. [`.github/shipmate-config.yml`](.github/shipmate-config.yml) sets the environments, and `root.tm.hcl` generates `backend.tf` and `provider.tf`. [Terramate](https://terramate.io/) gives every run its own `TF_DATA_DIR`, set in `terramate.tm.hcl`.

The nightly sweep leaves out `failure` and `bench`, whose state differs from `main` after a closed pull request, and `app` and `tenant` in `prod`.

## Tests by hand

Each one starts with a new pull request, except the stale plan: it continues the failed apply on the same commit.

| Test | Do | Expect |
| --- | --- | --- |
| Failed plan | Set `fail = "plan"` in `failure/terraform.tfvars` | The plan fails with `Resource precondition failed` |
| Failed apply | Set `fail = "apply"`, comment `shipmate apply` | The apply fails and `shipmate / gate` stays pending |
| Stale plan | After the failed apply, comment `shipmate apply` again | OpenTofu refuses with `Saved plan is stale` |
| Automatic apply | Change `box` | It applies without a comment |
| Automatic apply that waits | Change `box` and `network` | `box` stays pending, also after `shipmate apply dev`. `shipmate apply` applies it |
| Refused review | Change `network`, run `test-approve.yml` with `REQUEST_CHANGES`, comment `shipmate apply` | shipmate refuses until `test-approve.yml` runs with `APPROVE` |
| Drift | Change `network`, comment `shipmate apply`, close the pull request, run `drift.yml` | A drift pull request opens. `shipmate apply dev` on it restores `main`, and it closes itself |
| Old generated code | Edit `root.tm.hcl` without `terramate generate` | The plan run refuses |

Give every change a value the component has not had yet, and close the pull requests without merging. Then run `drift.yml` and comment `shipmate apply` on each open drift pull request: that restores `box` and `network`. `failure` needs no reset.

## GitHub variables

[`.github/shipmate-config.yml`](.github/shipmate-config.yml) reads every id from a repository variable and passes the first two to the components. When one is missing, every run stops.

| Variable | Value |
| --- | --- |
| `GCP_PROJECT_ID` | the project's id |
| `GCP_PROJECT_NUMBER` | the project's number, which also ends the name of every bucket |
| `GCP_PROVIDER` | `projects/<number>/locations/global/workloadIdentityPools/<pool>/providers/<provider>` |
| `GCP_DEV_PLAN`, `GCP_DEV_APPLY`, `GCP_PROD_PLAN`, `GCP_PROD_APPLY`, `GCP_SANDBOX_APPLY` | the address of that service account |

- A change to a variable takes effect on the next run, without a pull request.
- Do not change the first two on their own. The number names the state buckets: with another one, every component starts from an empty state and plans to create what already exists. Move the state first, and then plan each open pull request again.
- The ids are not secret: Actions logs and plan comments can show them.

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
