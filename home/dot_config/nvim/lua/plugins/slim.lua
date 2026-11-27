-- AllenNvim 精简：去掉语言服务链路（LSP / Mason / none-ls）和调试器。
-- 界面（标签栏、文件树、终端、状态栏）和视觉效果（高亮、todo、git 标记）全部保留。
-- 想恢复某个插件，把对应那行删掉，重开 nvim 即可。

---@type LazySpec
return {
  -- 语言服务：打开文件时约 32ms，还会拉起 pyright 等后台进程
  { "neovim/nvim-lspconfig", enabled = false },
  { "AstroNvim/astrolsp", enabled = false },
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", enabled = false },
  { "nvimtools/none-ls.nvim", enabled = false },
  { "jay-babu/mason-null-ls.nvim", enabled = false },
  { "folke/lazydev.nvim", enabled = false }, -- 只服务于 lua_ls

  -- 调试器：原来就关着，这里集中放
  { "mfussenegger/nvim-dap", enabled = false },
  { "rcarriga/nvim-dap-ui", enabled = false },
  { "rcarriga/cmp-dap", enabled = false },
  { "jay-babu/mason-nvim-dap.nvim", enabled = false },

  -- 没有 Mason 就没有 tree-sitter 命令，自动安装会报错，也会在打开新文件类型时联网。
  -- 已装的 23 个语法解析器照常高亮；要加新语言：brew install tree-sitter-cli 后 :TSInstall <lang>
  {
    "AstroNvim/astrocore",
    opts = { treesitter = { auto_install = false } },
  },
}
