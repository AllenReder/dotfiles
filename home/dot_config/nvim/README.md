# AllenNvim

基于 AstroNvim v6 的轻量配置，用来看内容、临时编辑。源文件在 dotfiles 仓库的 `home/dot_config/nvim`，修改和同步方式见仓库 README。

保留：标签栏、文件树、内置终端、状态栏、启动页、搜索、git 标记、语法高亮、todo 高亮、颜色预览、补全（buffer 词 / 路径）。

关闭：LSP、Mason、none-ls、lazydev、调试器（见 `lua/plugins/slim.lua`，删掉对应行即可恢复）。

treesitter 不再自动安装解析器；要加新语言，先装 `tree-sitter-cli`，再 `:TSInstall <lang>`。

## 文件

```text
lua/plugins/
├── user.lua       # 选项和键位（J/K 翻半页、jj 退出、系统剪贴板）
├── slim.lua       # 关掉的插件
├── dashboard.lua  # AllenNvim 启动画面
├── astroui.lua    # astrodark 全透明（配合 Ghostty 毛玻璃），浮窗统一背景色
├── astrocore.lua  # AstroNvim 模板（未启用）
└── treesitter.lua # AstroNvim 模板（未启用）
```

## 外观

- 平铺的界面（编辑区、文件树、标签栏、状态栏）不画背景，透出终端背景。
- 浮窗（which-key、搜索、终端、Lazy、补全菜单）统一用 `astroui.lua` 里的 `float_bg`。
- 分隔线、浮窗边框用和行号同色的细线（`line`）。
