# knurl

Mid-century modernism for the working desk. Four themes, each in light and dark.

**Repository:** <https://github.com/knurl-theme/neovim>

## Enabling the colorscheme

`knurl-poster`, `knurl-brass`, `knurl-enamel` and `knurl-patina` follow `background`. Add `-light` or `-dark` to stay in one mode.

```lua
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    colorscheme = "knurl-poster",
  },
}
```
