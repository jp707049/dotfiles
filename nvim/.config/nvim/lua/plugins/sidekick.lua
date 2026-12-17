local sidekick = require("sidekick")

sidekick.setup({
  cli = {
    -- Optional: persist sessions via tmux or zellij
    mux = {
      enabled = false,
    },
    win = {
      layout = "right", -- "right" | "left" | "bottom" | "top" | "float"
      split = {
        width = 0.3,
      },
      float = {
        width = 0.9,
        height = 0.9,
      },
    },
  },
})
