# dbt Language Pack

**Requirements:** your data warehouse must be one of dbt v2's [supported adapters](https://docs.getdbt.com/docs/dbt-versions/dbt-upgrade/upgrading-to-v2#supported-adapters), as the `dbt` language server is part of dbt v2

This plugin pack does the following:

- Adds `dbt` language server
- Adds [dbt-ft.nvim](https://github.com/dobsontom/dbt-ft.nvim) for the `dbt` filetype, with Jinja and SQL highlighted together, and dbt's schemas in a project's YAML. It installs the `dbt` Treesitter parser when the first model opens
- Adds [YAML language support](../yaml)

> [!NOTE]
> Mason installs dbt v2 as `dbt` and puts it first on Neovim's `PATH`, so `dbt` in Neovim's terminal is v2 even where your shell's is dbt Core.

> [!NOTE]
> nvim-lspconfig turns off the `dbt` server's formatting, which rewrites the file on disk rather than the buffer. See [`:help dbt-ft-formatting`](https://github.com/dobsontom/dbt-ft.nvim/blob/main/doc/dbt-ft.txt) for alternatives such as sqlfmt through conform.nvim.
