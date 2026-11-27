-- 外观：astrodark + 全透明，透出 Ghostty 的毛玻璃（background-opacity 0.8 + blur）
-- 规则：平铺的界面（编辑区、文件树、标签栏、状态栏）都不画背景，
--       靠文字亮暗区分当前/非当前，用和行号同色的细线分隔；只有光标行、选中项、补全菜单保留色块。

---@type LazySpec
return {
  {
    "AstroNvim/astrotheme",
    opts = {
      style = {
        transparent = true, -- 编辑区、浮窗、分隔线不画背景，并保留各自的文字颜色
        inactive = false, -- 非当前窗口不加深色底
        float = false, -- 浮窗不加深色底，靠边框区分
        neotree = false, -- 文件树不单独加深色底
        border = true,
      },
      highlights = {
        astrodark = {
          -- astrotheme 的透明模式没覆盖到下面这些，补齐
          modify_hl_groups = function(hl, c)
            local none = "NONE"
            local line = c.ui.border -- 细线颜色，和行号同色

            hl.TabLineFill = { bg = none }
            hl.TabLine = { fg = c.ui.text_inactive, bg = none }
            hl.TabLineSel = { fg = c.ui.text_active, bg = none, bold = true }
            hl.StatusLine = { fg = c.ui.text, bg = none }

            hl.WinSeparator = { fg = line, bg = none }
            hl.VertSplit = { fg = line, bg = none }
            hl.NeoTreeWinSeparator = { fg = line, bg = none }
            hl.NeoTreeVertSplit = { fg = line, bg = none }

            hl.NeoTreeTabActive = { fg = c.ui.text_active, bg = none, bold = true }
            hl.NeoTreeTabInactive = { fg = c.ui.text_inactive, bg = none }
            hl.NeoTreeTabSeparatorActive = { fg = line, bg = none }
            hl.NeoTreeTabSeparatorInactive = { fg = line, bg = none }

            -- 所有浮窗（which-key、搜索、终端、Lazy、补全菜单、文件树弹窗）统一用这个背景色
            -- 改成任意 "#rrggbb" 即可；Ghostty 开了 background-opacity-cells，所以它也是半透明的
            local float_bg = c.ui.float -- #14161B，比编辑区深一档
            hl.NormalFloat = { fg = c.ui.text, bg = float_bg }
            hl.FloatBorder = { fg = line, bg = float_bg }
            hl.FloatTitle = { fg = c.ui.title, bg = float_bg, bold = true }
            hl.Pmenu = { fg = c.ui.text, bg = float_bg }
            hl.NeoTreeFloatNormal = { link = "NormalFloat" }
            hl.NeoTreeFloatBorder = { link = "FloatBorder" }
            hl.NeoTreeFloatTitle = { link = "FloatTitle" }
            hl.Title = { fg = c.ui.title, bg = none, bold = true }

            hl.CursorLine = { bg = c.ui.current_line } -- 透明模式会去掉光标行，加回来
          end,
        },
      },
    },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = { colorscheme = "astrodark" },
  },
}
