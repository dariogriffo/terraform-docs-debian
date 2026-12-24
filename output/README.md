<div align="center">

# terraform-docs

**Generate documentation from Terraform and OpenTofu modules.**

![GitHub Release](https://img.shields.io/github/v/release/terraform-docs/terraform-docs?display_name=tag)
![GitHub License](https://img.shields.io/github/license/terraform-docs/terraform-docs)

</div>

## About

terraform-docs reads a Terraform or OpenTofu module (its variables, outputs,
providers, requirements, modules and resources) and writes the reference
documentation for it, so a module's README never drifts from its code.

```sh
terraform-docs markdown table ./my-module
terraform-docs markdown table --output-file README.md ./my-module
terraform-docs markdown table --output-file README.md --output-check ./my-module
terraform-docs json ./my-module
```

Output formats: Markdown (table or document), AsciiDoc (table or document),
JSON, YAML, TOML, XML, `tfvars hcl`, `tfvars json` and coloured `pretty`
terminal output. `--output-file` injects the result between
`<!-- BEGIN_TF_DOCS -->` and `<!-- END_TF_DOCS -->` markers, `--recursive`
also documents the submodules under `modules/`, and a `.terraform-docs.yml`
in the module keeps the settings with the code.

terraform-docs parses the `.tf` and `.tofu` files itself: neither `terraform`
nor `tofu` needs to be installed. The one exception is `--output-values` without
`--output-values-from`, which runs `terraform output -json` in the module
directory; with OpenTofu, run `tofu output -json > outputs.json` and pass
`--output-values-from outputs.json`.

Bash, zsh and fish completions are included.

**[Read the documentation](https://terraform-docs.io/)**
