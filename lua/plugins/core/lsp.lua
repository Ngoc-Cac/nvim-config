-- show lsp diagnostic
vim.diagnostic.config({
  severity_sort = true,  -- sort the severity in the statuscol
  virtual_text = false,
  virtual_lines = false,
  signs = { text = { [vim.diagnostic.severity.HINT] = "" } },
  float = {
    source = true,
    header = "Diagnostics:",
    border = "rounded",
    max_width = 80,
    close_events = { "CursorMoved", "BufLeave", "WinLeave", "InsertEnter" },
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function()
    vim.keymap.set(
      "n", "K", function()
        vim.lsp.buf.hover({ border = "rounded" })
      end, { desc = "vim.lsp.buf.hover()", buffer = true }
    )
  end
})

local lsp_capabilities = {
  capabilities = {
    textDocument = {
      foldingRange = {
        dynamicRegistration = false,
        lineFoldingOnly = true
      }
    }
  }
}
local lsp_servers = {
  "jsonls", "yamlls", "tombi", "cssls",
  "markdown_oxide", "html",

  "shuck", "lua_ls", "ts_ls", "texlab",
  "ruff", "basedpyright",  -- NOTE: pyrightconfig.json will override ls conf
}
return {
  -- progress report for lsps
  { "j-hui/fidget.nvim", lazy = true, opts = {} },
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {
      -- log_level = vim.log.levels.DEBUG,  -- enable when issue
    }
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim", "neovim/nvim-lspconfig", "j-hui/fidget.nvim",
    },
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      ensure_installed = lsp_servers,
      automatic_enable = lsp_servers,
    },
    config = function(_, opts)
      vim.lsp.inlay_hint.enable(true)
      for _, server in ipairs(lsp_servers) do
        vim.lsp.config(server, lsp_capabilities)
      end

      local qmlls_capabilities = vim.tbl_extend(
        "force",
        lsp_capabilities,
        -- on Arch, this is symlinked as qmlls6 for some reason
        { cmd = { vim.fn.executable('qmlls6') == 1 and 'qmlls6' or 'qmlls' } }
      )
      vim.lsp.config("qmlls", qmlls_capabilities)
      vim.lsp.enable("qmlls")

      require("mason-lspconfig").setup(opts)
    end
  }
}
