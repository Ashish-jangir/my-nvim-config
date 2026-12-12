local plugins = {
  -- GitHub Copilot integration
  {
    "zbirenbaum/copilot.lua",
    enabled = true,
    lazy = true,
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup({
        suggestion = {
          auto_trigger = true,
          keymap = {
            accept = "<C-l>", --Ctrl+l to accept suggestion
            next = "<M-]>", -- Alt+] to go to next suggestion
            prev = "<M-[>",
            dismiss = "<C-]>",
          },
        },
        panel = { enabled = false },
        filetypes = {
          markdown = true,
          help = true,
          lua = true,
          cpp = true,
        },
      })
    end,
  },
}
return plugins
