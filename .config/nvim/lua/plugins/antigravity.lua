return {
  dir = vim.fn.stdpath("config") .. "/plugins/antigravity.nvim",
  name = "antigravity.nvim",
  event = "VeryLazy",
  opts = {
    -- Command used to spawn the Antigravity ACP stdio server.
    cmd = { "agy", "acp" },

    -- Path/name of the agy binary for auxiliary commands (`agy models`, `agy acp --login`).
    agy_cmd = "agy",

    -- Extra CLI flags appended to `cmd`, e.g. { "--sandbox" } or { "--dangerously-skip-permissions" }.
    extra_args = {},

    -- Optional initial model ID or alias applied on session start (e.g. "flash", "pro", or full model ID).
    default_model = nil,

    -- Optional initial mode ID applied on session start (e.g. "auto", "accept-edits", "plan").
    default_mode = nil,

    -- Permission policy for `session/request_permission`:
    --   false   -> always prompt user in Neovim
    --   "edits" -> auto-approve file read/edit tool calls, prompt for shell/other
    --   true    -> auto-approve all tool calls
    auto_approve = false,

    -- Timeout (ms) for control RPCs (initialize, session/new, session/list, etc.).
    -- Prompt turns (`session/prompt`) have no short timeout.
    rpc_timeout_ms = 30000,

    ui = {
      -- Chat layout: "right" | "left" | "bottom" | "top" | "vsplit" | "split" | "float"
      position = "right",
      -- Fraction of editor columns (< 1) or fixed column count (>= 1).
      width = 0.38,
      -- Fraction of editor lines (< 1) or fixed line count (>= 1) for "bottom"/"float".
      height = 0.38,
      -- Height (lines) of the prompt input pane at the bottom of the side-chat.
      input_height = 6,
      -- Window border style for floating windows/dialogs ("rounded", "single", "double", "solid", "none").
      border = "rounded",
      -- Render `agent_thought_chunk` reasoning blocks in the transcript.
      show_thoughts = true,
      -- Render `tool_call` / `tool_call_update` status lines in the transcript.
      show_tool_calls = true,
      -- Wrap long lines in transcript and input panes.
      wrap = true,
      -- Use Nerd Font icons (set false for plain ASCII icons).
      use_nerd_icons = true,
    },

    context = {
      -- Include a lightweight list of open buffers in prompts.
      include_open_buffers_list = true,
      -- Include the active buffer path + cursor line in prompts.
      include_cursor_location = true,
      -- Maximum bytes read per attached file when embedding context.
      max_file_bytes = 120000,
    },

    tracker = {
      -- Master switch for tracking Antigravity code changes.
      enabled = true,
      -- Automatically reload unmodified open buffers when changed externally.
      auto_reload = true,
      -- Show extmark gutter signs (+, ~, -) and line highlights for changed lines.
      signs = true,
      -- Show deleted lines from Antigravity edits as virtual lines above/at the hunk.
      virtual_deleted_lines = true,
      -- Attach diff tracking automatically when a file modified while closed is opened later.
      track_new_files = true,
      -- Fall back to `git show HEAD:<path>` if a file modified after session start has no in-memory snapshot.
      git_baseline = true,
    },

    -- Set any entry to `false` or `""` to disable that global keymap.
    keymaps = {
      toggle = "<leader>aa",
      ask = "<leader>ak",
      inline = "<leader>ai",
      fix = "<leader>af",
      model = "<leader>am",
      mode = "<leader>aM",
      changes = "<leader>ac",
      diff = "<leader>ad",
      sessions = "<leader>as",
      next_change = "]a",
      prev_change = "[a",
    },
  },
}
