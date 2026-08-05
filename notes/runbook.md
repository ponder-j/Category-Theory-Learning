# 运行环境手册

## 1. Haskell(ghci)

教材示例代码的主要运行环境。

- **安装**:GHCup(2026-08-05 安装,版本如下)
  - GHCup v0.2.6.2 → GHC **9.10.3**、cabal 3.16.1.0、**HLS 2.14.0.0**(语言服务器,给 VSCode 插件用)
  - 路径:`~/.ghcup/bin`(ghc/ghci/ghcup/cabal/HLS 的符号链接都在这)
- **PATH**:`~/.zshrc` 已加入 `~/.ghcup/env` 加载逻辑。**新开的终端窗口**才能用 `ghc`;当前已打开的终端要重新开一个。在命令里临时生效可手动 `source ~/.ghcup/env`
- **HLS 可执行文件名是 `haskell-language-server-wrapper`**,不是 `haskell-language-server`(没有裸名的命令)
- 安装后验证:
  ```bash
  ghc --version          # 9.10.3
  haskell-language-server-wrapper --version   # 2.14.0.0 (GHC: 9.10.3)
  ```
- **启动 ghci**:在终端输入 `ghci` 即可进入交互式解释器
- **常用操作**:
  ```haskell
  :load myfile.hs      -- 加载脚本文件
  :reload               -- 修改文件后重新加载
  :t 表达式            -- 查看表达式类型
  :info 名字           -- 查看定义信息
  :quit                 -- 退出
  ```
- 写实验代码时统一放到 `experiments/` 文件夹,规则见 README.md 协作规范第 7 条:
  按章节建子文件夹(`ch01/`、`ch02/`…),章节内按顺序编号(`01-…`、`02-…`…)。
  例:`experiments/ch01/01-composition.hs`,在 ghci 里用 `:load` 加载。

## 2. 从教材 PDF 提取文字(重点)

**不要用 agent 的 Read 工具读 PDF**(按图片渲染,无法提取文字)。用 pypdf:

```bash
source /opt/miniconda3/etc/profile.d/conda.sh && conda activate propdf
python3 -c "
import pypdf
r = pypdf.PdfReader('/Users/ponder/Study/Category Theory/category-theory-for-programmers.pdf')
print(r.pages[i].extract_text())   # i 从 0 开始
"
```

页码换算:书内页码 + 18 ≈ PDF 页码(例如第 1 章书内 p.2 → PDF p.20 → 索引 19)。
若需大段提取会撑爆 agent 上下文,应优先**只提取需要的页码**,并把结果沉淀到笔记文件里。

## 3. 目录

- 完整目录与页码对照:`toc.md`
- 学习进度:`progress.md`
- 新会话入口:先读 `README.md`

## 4. 已知坑 / 已解决问题

- **`haskell-language-server` 命令找不到**(2026-08-05):HLS 的可执行名是
  `haskell-language-server-wrapper`(或 `haskell-language-server-<GHC版本>`),没有裸名命令。
  用 `haskell-language-server-wrapper --version` 验证。
- **装完后新终端才生效**:GHCup 通过 `~/.ghcup/env` 注入 PATH,已在 `~/.zshrc` 里引用。
  已打开的终端需要重开;VSCode 改了 PATH 后要重启。
- **Homebrew 装 ghc 的问题已无关紧要**(2026-08-05 决定弃用 Homebrew GHC,改用 GHCup,
  已 `brew uninstall ghc`,避免两套 GHC 冲突)。
