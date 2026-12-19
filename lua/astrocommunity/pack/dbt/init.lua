return {
  { import = "astrocommunity.pack.yaml" },
  {
    "dobsontom/dbt-ft.nvim",
    -- detects the `dbt` filetype and hooks yamlls, so it can't wait for a trigger
    lazy = false,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "dbt" })
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "dbt" })
    end,
  },
}
