local opencode_cmd = "opencode"
---@type snacks.terminal.Opts
local terminal_opts = { win = { position = "right", enter = false } }

return {
  "nickjvandyke/opencode.nvim",
  dependencies = {
    {
      "folke/snacks.nvim",
      opts = { input = { enabled = true }, picker = { enabled = true }, terminal = { enabled = true } },
    },
  },
  specs = {
    {
      "AstroNvim/astrocore",
      ---@type AstroCoreOpts
      opts = {
        options = {
          g = {
            ---@type opencode.Opts
            opencode_opts = {
              server = {
                start = function() require("snacks.terminal").open(opencode_cmd, terminal_opts) end,
              },
            },
          },
        },
      },
    },
    {
      "AstroNvim/astrocore",
      ---@param opts AstroCoreOpts
      opts = function(_, opts)
        local maps = assert(opts.mappings)
        local prefix = "<Leader>O"
        maps.n[prefix] = { desc = require("astroui").get_icon("OpenCode", 1, true) .. "OpenCode" }
        maps.n[prefix .. "t"] = {
          function() require("snacks.terminal").toggle(opencode_cmd, terminal_opts) end,
          desc = "Toggle embedded",
        }
        maps.n[prefix .. "a"] = {
          function() require("opencode").ask "@this: " end,
          desc = "Ask about this",
        }
        maps.n[prefix .. "+"] = {
          function() require("opencode").ask "@buffer: " end,
          desc = "Ask about buffer",
        }
        maps.n[prefix .. "e"] = {
          function() require("opencode").prompt "Explain @this and its context" end,
          desc = "Explain this code",
        }
        maps.n[prefix .. "s"] = {
          function() require("opencode").select() end,
          desc = "Select prompt",
        }

        maps.v[prefix] = { desc = require("astroui").get_icon("OpenCode", 1, true) .. "OpenCode" }
        maps.v[prefix .. "a"] = {
          function() require("opencode").ask "@this: " end,
          desc = "Ask about selection",
        }
        maps.v[prefix .. "s"] = {
          function() require("opencode").select() end,
          desc = "Select prompt",
        }
      end,
    },
    { "AstroNvim/astroui", opts = { icons = { OpenCode = "" } } },
  },
}
