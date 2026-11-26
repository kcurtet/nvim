-- Autocompletado estilo VS Code: ghost text multilínea (funciones enteras) con
-- GitHub Copilot. Plan Free: 2000 completaciones/mes. Primera vez: `:Copilot auth`.

local function has_words_before()
  local line, col = (unpack or table.unpack)(vim.api.nvim_win_get_cursor(0))
  return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match "%s" == nil
end

return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      panel = { enabled = false },
      suggestion = {
        auto_trigger = true,
        -- Tab lo arbitra blink.cmp (spec de abajo); el resto son atajos propios.
        -- Con passthrough: si no hay sugerencia, la tecla pasa al mapa original.
        keymap = {
          accept = false,
          accept_word = "<M-Right>",
          accept_line = "<M-Down>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      -- markdown/yaml vienen desactivados por defecto en copilot.lua
      filetypes = { markdown = true, yaml = true },
    },
    config = function(_, opts)
      require("copilot").setup(opts)
      -- Ocultar el ghost text mientras el menú de blink.cmp está abierto
      -- (blink es una UI custom, no un popupmenu nativo)
      vim.api.nvim_create_autocmd("User", {
        pattern = "BlinkCmpMenuOpen",
        callback = function() vim.b.copilot_suggestion_hidden = true end,
      })
      vim.api.nvim_create_autocmd("User", {
        pattern = "BlinkCmpMenuClose",
        callback = function() vim.b.copilot_suggestion_hidden = false end,
      })
    end,
  },
  -- Tab inteligente: si hay ghost text de Copilot, aceptarlo; si no, la cadena
  -- normal de blink (select_next → snippet_forward → show → fallback).
  -- Replica la cadena de AstroNvim con el check de Copilot prepended.
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      keymap = {
        ["<Tab>"] = {
          function()
            local suggestion = package.loaded["copilot.suggestion"]
            if suggestion and suggestion.is_visible() then
              suggestion.accept()
              return true
            end
          end,
          "select_next",
          "snippet_forward",
          function(cmp)
            if has_words_before() or vim.api.nvim_get_mode().mode == "c" then return cmp.show() end
          end,
          "fallback",
        },
      },
    },
  },
}
