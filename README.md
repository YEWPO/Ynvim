# Ynvim

面向日常编程的 Neovim 配置。使用 Catppuccin Mocha 深色主题，提供代码补全、语法高亮、诊断、格式化、Git 集成和浮动终端。

## 开始使用

需要 **Neovim 0.12 或更新版本** 和 Git。建议使用支持真彩色的终端和 JetBrainsMono Nerd Font Mono。首次启动需要连接 GitHub 下载插件。

已在使用这份配置时，直接重启 Neovim 即可。新用户可以先在独立目录中试用，不影响原有的配置和数据。

```sh
git clone https://github.com/YEWPO/Ynvim.git ~/.config/ynvim
NVIM_APPNAME=ynvim nvim
```

在 Linux 或 macOS 上，默认配置目录为 `~/.config/nvim`。如果选择默认安装，请先备份已有配置，并确保目标目录为空。

```sh
git clone https://github.com/YEWPO/Ynvim.git ~/.config/nvim
nvim
```

1. 运行 `:YnvimHealth` 查看插件、解析器、语言服务和外部命令的可用情况。
2. 按需运行 `:YnvimInstall`，保持编辑器开启，等待 Mason 和 Treesitter 完成下载与编译。再次运行可补齐缺失项。
3. 用 `:Mason` 查看工具安装进度，运行 `:messages` 查看解析器安装结果。安装完成后重新打开文件，再用 `:checkhealth vim.lsp` 确认语言服务状态。

日常启动只由 lazy.nvim 补齐缺失的插件。语言服务、格式化器和解析器需要主动安装。安装命令会检查 Mason 和当前 PATH 中的可执行文件，已有的工具会被复用。

### 外部依赖

| 用途 | 依赖 |
| --- | --- |
| 文件和全文搜索 | ripgrep 提供 `rg`，可选安装 `fd` |
| 安装解析器 | tree-sitter CLI 0.26.1 或更新版本、C 编译器、curl、tar |
| 安装语言服务 | Node.js、npm、unzip，部分包还需要 gzip 或 xz |
| 语言工具链 | 使用 Go 时安装 Go，使用 Rust 时安装 Rust 和 rustfmt |
| Git 界面 | 可选安装 lazygit |
| 系统剪贴板 | X11 可用 xclip，Wayland 可用 wl-clipboard |
| AI 补全 | 可选使用 GitHub Copilot，安装 Node.js 后运行 `:Copilot setup` 授权 |

### 语言支持

| 语言 | 语言服务 | 格式化器 |
| --- | --- | --- |
| C / C++ | clangd | clang-format |
| Rust | rust-analyzer | rustfmt |
| Go | gopls | gofmt |
| Python | Pyright | Ruff |
| Lua | Lua Language Server | StyLua |
| Shell（sh / Bash） | Bash Language Server | shfmt |

`gofmt` 随 Go 安装，`rustfmt` 可通过 `rustup component add rustfmt` 安装。C/C++ 项目建议提供 `compile_commands.json`，方便 clangd 找到头文件和编译选项。

**默认手动格式化**。使用 `:Format` 格式化当前文件，或在可视模式选择行后按 `Space cf`。外部格式化器不可用时会尝试支持格式化的语言服务。`:FormatToggle` 只切换当前缓冲区的保存时格式化，关闭缓冲区后重置。

## 快捷键

按下空格稍作停顿即可查看分组提示。下表中的 `Space ff` 表示依次按空格、f、f。首页按 `p` 搜索文件，`f` 浏览最近文件，较大的窗口还可以按 `1` 打开最近使用的文件。

| 按键 | 操作 |
| --- | --- |
| `Space ss / sq` | 保存 / 保存并退出 |
| `Space qq / qa / qf / qF` | 退出 / 全部退出 / 强制退出 / 强制全部退出 |
| `Space o / O` | 在下方 / 上方插入空行 |
| `Space y / p` | 复制选区到系统剪贴板 / 粘贴 |
| `Space ws / wv / ww` | 水平分屏 / 垂直分屏 / 切换窗口 |
| `Space wh / wj / wk / wl` | 向左 / 下 / 上 / 右移动焦点 |
| `Space bh / bl / bd` | 上一个 / 下一个 / 关闭当前缓冲区并保留分屏 |
| `Space ql / qr` | 关闭左侧 / 右侧标签 |
| `Space ee / eo / ec / ef` | 切换 / 打开 / 关闭文件树 / 定位当前文件 |
| `Space ff / fg / fw` | 搜索文件 / 全文 / 光标下的单词 |
| `Space fb / fo / fh / ft` | 搜索缓冲区 / 最近文件 / 帮助 / TODO |
| `Space hw / hl / hp` | 跳转到单词 / 行 / 匹配位置 |
| `Space A / fs` | 符号大纲 / 搜索当前文档符号 |
| `[a` / `]a` | 上一个 / 下一个符号 |
| `gd` / `grr` / `gri` / `K` | 定义 / 引用 / 实现 / 悬浮文档 |
| `Space ca / cr / ci` | 代码操作 / 重命名 / 切换内联提示 |
| `Space cf / cF` | 格式化 / 切换保存时格式化 |
| `[d` / `]d` | 上一个 / 下一个诊断 |
| `Space cd / P` | 当前行诊断 / Trouble 诊断面板 |
| `gcc` / `gc` | 注释当前行 / 注释选区 |
| `gsaiw"` / `gsd"` / `gsr"'` | 给单词加双引号 / 删除双引号 / 替换成单引号 |
| `[h` / `]h` | 上一个 / 下一个 Git 变更块 |
| `Space ch / cb / g` | 预览变更 / 当前行提交信息 / LazyGit |
| `Space t / m` | 切换浮动终端 / 打开 Mason |
| `Esc` | 在终端中进入普通模式 |

插入模式下用 `Ctrl-Space` 触发补全，`Tab` 和 `Shift-Tab` 选择候选项或跳转代码片段，回车确认已选项，`Ctrl-E` 取消补全，`Ctrl-J` 接受 Copilot 建议。

## 维护与排查

- **调整配置**　基础选项、键位和自动命令位于 `lua/core/`。插件按功能组织在 `lua/plugins/`。新增语言时同步调整 `lua/utils/tools.lua` 中的工具清单和格式化映射。
- **更新插件**　运行 `:Lazy update`，检查并保留 `lazy-lock.json` 的变更。更新 Treesitter 后执行 `:TSUpdate` 同步已安装的解析器。
- **恢复版本**　使用仓库中的锁文件运行 `:Lazy restore`。如果首次下载中断，检查 GitHub 网络连接，重启后用 `:Lazy install` 补齐缺失插件。
- **工具安装失败**　检查 `:MasonLog` 和 `:checkhealth nvim-treesitter`，修复依赖后重试。工具缺失时仍可正常编辑。格式化问题可通过 `:ConformInfo` 定位。
- **图标显示异常**　检查终端是否选用了 Nerd Font。剪贴板问题可通过 `:checkhealth vim.provider` 排查。

在配置仓库根目录运行以下检查。使用独立安装时，先设置 `export NVIM_APPNAME=ynvim`。

```sh
nvim --headless -n -i NONE +'luafile tests/smoke.lua'
stylua --check init.lua lua tests
```

## 许可

[MIT](LICENSE)
