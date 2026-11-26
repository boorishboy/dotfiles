return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      -- Enter accepts the highlighted completion.
      preset = "enter",

      -- Super-tab: <Tab> / <S-Tab> cycle through the completion menu (wrapping around).
      -- With no menu open they jump through snippet fields, then fall back to a normal Tab.
      ["<Tab>"] = {
        "select_next",
        LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }),
        "fallback",
      },
      ["<S-Tab>"] = {
        "select_prev",
        "snippet_backward",
        "fallback",
      },
    },
    completion = {
      list = {
        -- Don't pre-highlight the first item, otherwise the first <Tab> would skip to the 2nd.
        -- auto_insert previews each item in the buffer as you cycle; <CR> confirms it.
        selection = { preselect = false, auto_insert = true },
        cycle = { from_top = true, from_bottom = true },
      },
    },
  },
}

