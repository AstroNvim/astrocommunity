return {
  { import = "astrocommunity.pack.yaml" },
  {
    "AstroNvim/astrocore",
    optional = true,
    ---@type AstroCoreOpts
    opts = {
      treesitter = { ensure_installed = { "jinja", "jinja_inline", "sql" } },
    },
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
  {
    "dobsontom/dbt-ft.nvim",
    -- detects the `dbt` filetype, extends the `jinja` queries, and hooks yamlls, so it can't wait for a trigger
    lazy = false,
  },
}
