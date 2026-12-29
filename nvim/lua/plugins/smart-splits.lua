local function focus_window(direction)
  vim.fn.system({ "/opt/homebrew/bin/omniwmctl", "command", "focus", direction })
end

-- smart-splits never calls at_edge from embedded floats such as the Snacks
-- explorer, so hand over to OmniWM here when one sits at the screen edge.
local function move(direction)
  local utils = require("smart-splits.utils")
  if utils.is_embedded_floating_window() and utils.is_floating_window_at_screen_edge(nil, direction) then
    local mux = require("smart-splits.mux").get()
    if not mux or mux.current_pane_at_edge(direction) then
      focus_window(direction)
      return
    end
  end
  require("smart-splits")["move_cursor_" .. direction]()
end

return {
  {
    "mrjones2014/smart-splits.nvim",
    opts = {
      ignored_buftypes = {
        "nofile",
        "quickfix",
        "prompt",
      },
      ignored_filetypes = { "snacks_explorer", "NvimTree", "neo-tree" },
      default_amount = 3,
      at_edge = function(ctx)
        focus_window(ctx.direction)
      end,
      float_win_behavior = "previous",
      move_cursor_same_row = false,
      cursor_follows_swapped_bufs = false,
      ignored_events = {
        "BufEnter",
        "WinEnter",
      },
      multiplexer_integration = nil,
      disable_multiplexer_nav_when_zoomed = true,
      kitty_password = nil,
      zellij_move_focus_or_tab = false,
      log_level = "info",
    },
    keys = {
      {
        "<C-Left>",
        function()
          require("smart-splits").resize_left()
        end,
        desc = "Resize Split Left",
      },
      {
        "<C-Down>",
        function()
          require("smart-splits").resize_down()
        end,
        desc = "Resize Split Down",
      },
      {
        "<C-Up>",
        function()
          require("smart-splits").resize_up()
        end,
        desc = "Resize Split Up",
      },
      {
        "<C-Right>",
        function()
          require("smart-splits").resize_right()
        end,
        desc = "Resize Split Right",
      },
      {
        "<C-h>",
        function()
          move("left")
        end,
        desc = "Move to Left Split",
      },
      {
        "<C-j>",
        function()
          move("down")
        end,
        desc = "Move to Below Split",
      },
      {
        "<C-k>",
        function()
          move("up")
        end,
        desc = "Move to Above Split",
      },
      {
        "<C-l>",
        function()
          move("right")
        end,
        desc = "Move to Right Split",
      },
      {
        "<C-\\>",
        function()
          require("smart-splits").move_cursor_previous()
        end,
        desc = "Move to Previous Split",
      },
      {
        "<leader><C-h>",
        function()
          require("smart-splits").swap_buf_left()
        end,
        desc = "Swap Split Left",
      },
      {
        "<leader><C-j>",
        function()
          require("smart-splits").swap_buf_down()
        end,
        desc = "Swap Split Down",
      },
      {
        "<leader><C-k>",
        function()
          require("smart-splits").swap_buf_up()
        end,
        desc = "Swap Split Up",
      },
      {
        "<leader><C-l>",
        function()
          require("smart-splits").swap_buf_right()
        end,
        desc = "Swap Split Right",
      },
    },
  },
}
