local map = require("config.mappings").map

require("snacks").setup({
  picker = {
    hidden = true,
    layout = {
      layout = {
        box = "vertical",
        backdrop = false,
        width = 0.9,
        height = 0.9,
        row = 1,
        {
          box = "vertical",
          border = true,
          title = "{title} {live} {flags}",
          { win = "input", height = 1, border = "bottom" },
          { win = "list" }
        },
        {
          border = true,
          title = "{preview}",
          win = "preview"
        }
      }
    },
    sources = {
      files = {
        hidden = true,
        matcher = {
          cwd_bonus = true,
          frecency = true,
          sort_empty = true
        }
      },
      git_diff = {
        layout = {
          config = function(layout)
            layout.layout[2].width = 0.7
          end,
          layout = {
            box = "horizontal"
          }
        },
        previewers = {
          diff = {
            style = "syntax"
          }
        }
      },
      lsp_references = {
        include_current = true
      },
      lsp_symbols = {
        sort = {
          fields = { "idx" }
        }
      }
    },
    win = {
      input = {
        keys = {
          ["<Esc>"]      = { "close", mode = { "n", "i" } },
          ["<PageDown>"] = { "preview_scroll_down", mode = { "n", "i" } },
          ["<PageUp>"]   = { "preview_scroll_up", mode = { "n", "i" } },
          ["<Tab>"]      = { "focus_preview", mode = { "n", "i" } }
        }
      },
      preview = {
        keys = {
          ["<Tab>"] = { "focus_input", mode = { "n" } }
        }
      }
    }
  }
})

map("n", "<leader>b", function()
  require("snacks").picker.buffers()
end)

map("n", "<leader>d", function()
  require("snacks").picker.diagnostics_buffer()
end)

map("n", "<leader>D", function()
  require("snacks").picker.diagnostics()
end)

map("n", "<leader>f", function()
  require("snacks").picker.files()
end)

map("n", "<leader>g", function()
  require("snacks").picker.git_diff()
end)

map("n", "<leader>h", function()
  require("snacks").picker.help()
end)

map("n", "<leader>H", function()
  require("snacks").picker.highlights()
end)

map("n", "<leader>j", function()
  require("snacks").picker.jumps()
end)

map("n", "<leader>m", function()
  require("snacks").picker.marks()
end)

map("n", "<leader>o", function()
  require("snacks").picker.recent()
end)

map("n", "<leader>'", function()
  require("snacks").picker.resume()
end)

map("n", "<leader>/", function()
  require("snacks").picker.grep()
end)

map("n", "<leader>?", function()
  require("snacks").picker.keymaps()
end)
