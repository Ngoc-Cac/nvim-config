local blink_opts = {
  keymap = {
    preset = "super-tab",
    ["<Esc>"] = { "hide", "hide_documentation", "hide_signature", "fallback" },
  },
  appearance = { nerd_font_variant = "normal" },
  cmdline = { enabled = false },
  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 300,
      treesitter_highlighting = true
    },
    ghost_text = { enabled = true }
  },
  signature = {
    enabled = true,
    window = {
      treesitter_highlighting = false,
      show_documentation = true,
    }
  },
  sources = {
    default = { "lsp", "snippets", "path", "buffer" },
    per_filetype = {
      lua = { inherit_defaults = true, "lazydev" }
    },
    providers = {
      -- setting up a provider for lazydev
      lazydev = {
        name = "LazyDev",
        module = "lazydev.integrations.blink",
        -- make lazydev completions top priority (see `:h blink.cmp`)
        score_offset = 100,
      },
    },
  },
  fuzzy = { implementation = "prefer_rust_with_warning" }
}

return {
  -- extends the base lua LSP to recognize the neovim apis and plugins' apis.
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      }
    }
  },
  {
    "saghen/blink.cmp",
    dependencies = { "rafamadriz/friendly-snippets" },
    version = "1.*",
    event = { "InsertEnter", }, -- add "CmdwinEnter" if cmdline completion is enabled
    opts = blink_opts,
    opts_extend = { "sources.default" }
  },
}
