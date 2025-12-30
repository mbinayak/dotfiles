local function setColorScheme(theme)
  local color = theme or "monokai-pro"
  vim.cmd.colorscheme(color)
end

return {
  -- Configure LazyVim to load kanagawa
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa",
    },
  },
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    lazy = false,
    enabled = true,
    opts = {
      compile = true, -- enable compiling the colorscheme
      undercurl = true, -- enable undercurls
      transparent = true,
      dimInactive = false,
      terminalColors = true, -- define vim.g.terminal_color_{0,17}
      theme = "dragon", -- wave, dragon, lotus
      background = {
        dark = "wave",
        light = "lotus",
      },
    },
    config = function(_, opts)
      require("kanagawa").setup(opts)
      setColorScheme("kanagawa")
    end,
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    enabled = false,
    opts = {
      flavour = "frappe", -- latte, frappe, macchiato, mocha
      background = { -- :h background
        light = "latte",
        dark = "frappe",
      },
      transparent_background = true, -- disables setting the background color.
      float = {
        transparent = true, -- enable transparent floating windows
        solid = false, -- use solid styling for floating windows, see |winborder|
      },
      auto_integrations = true,
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      setColorScheme("catppuccin")
    end,
  },
  {
    "loctvl842/monokai-pro.nvim",
    name = "monokai-pro",
    priority = 1000,
    lazy = false,
    enabled = false,
    opts = {
      filter = "pro", -- pro | classic | octagon | machine | ristretto | spectrum
      transparent_background = true,
      terminal_colors = true,
      devicons = true, -- highlight the icons of `nvim-web-devicons`
      override = function(c)
        return {
          -- Directories in file explorers usually link to this
          Directory = { fg = c.base.blue, bold = true },

          -- Line numbers
          LineNr = { fg = c.base.dimmed2 },
          CursorLineNr = { fg = c.base.text, bold = true },
          -- Optional if your Neovim supports them:
          LineNrAbove = { fg = c.base.dimmed3 },
          LineNrBelow = { fg = c.base.dimmed3 },
        }
      end,
    },
    config = function(_, opts)
      -- require("monokai-pro").setup(opts)
      -- setColorScheme("monokai-pro")
    end,
  },
}
