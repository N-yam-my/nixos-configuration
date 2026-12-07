local function luasnip_jump(direction, fallback)
  return function()
    local ls = require("luasnip")

    if ls.jumpable(direction) then
      ls.jump(direction)
      return
    end

    local key = vim.api.nvim_replace_termcodes(fallback, true, false, true)
    vim.api.nvim_feedkeys(key, "n", false)
  end
end
local spec = {
  {
    'L3MON4D3/LuaSnip',
    event = 'InsertEnter',
    keys = {
      {
        "<C-L>",
        luasnip_jump(1, "<C-L>"),
        mode = { "i", "s" },
        desc = "LuaSnip jump forward",
        { noremap = true, silent = true },
      },
      {
        "<C-H>",
        luasnip_jump(-1, "<C-H>"),
        mode = { "i", "s" },
        desc = "LuaSnip jump backward",
        { noremap = true, silent = true },
      },
      -- {
      --   "<C-E>",
      --   function()
      --     local ls = require("luasnip")
      --     if ls.choice_active() then
      --       ls.change_choice(1)
      --     end
      --   end,
      --   mode = { 'i', 's' },
      --   desc = 'LuaSnip choice',
      --   { noremap = true, silent = true },
      -- },
    },
  },
}
return spec
