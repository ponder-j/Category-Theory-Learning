# 学习笔记总指导(新会话必读)

这是用户自学 **Bartosz Milewski《Category Theory for Programmers》(CTFP)** 的学习项目。
用户是程序员,沟通用中文,学习方式是:让 agent **逐步讲解、翻译、总结**,并**跑通书里的实验代码**。

## 教材与工具

- 教材 PDF:`/Users/ponder/Study/Category Theory/category-theory-for-programmers.pdf`(498 页,v1.3.0,2019)
- **不要用 Read 工具直接读 PDF**(会按图片渲染,无法提取文字)。用 pypdf 提取:
  ```bash
  source /opt/miniconda3/etc/profile.d/conda.sh && conda activate propdf && python3 -c "..."
  # 例如: r = pypdf.PdfReader(路径); r.pages[i].extract_text()  (i 从 0 开始)
  ```
- 示例语言是 **Haskell**,运行实验代码用 `ghci`(详见 `runbook.md`)。

## 如何在课本里快速定位答案

书内印刷页码 + 18 ≈ PDF 页码(PDF 第 20 页 = 书内第 2 页 = 第 1 章)。
完整对照表见 [`toc.md`](toc.md):每章列出了书内页码、PDF 页码和主题关键词。

## 学习记录文件

| 文件 | 作用 |
|------|------|
| [`toc.md`](toc.md) | 全目录:章节 → 书内页码 → PDF 页码 → 主题关键词 |
| [`progress.md`](progress.md) | **进度总表**:已完成/当前/待办/遗留疑问。每次学习结束必须更新 |
| [`runbook.md`](runbook.md) | 运行环境手册:ghci 用法、PDF 提取命令、常见坑 |
| `ch01.md` … `ch31.md` | 逐章学习笔记(按需创建,记录定义、例子、跑过的代码、习题) |

## 协作规范(agent 请遵守)

1. **每次会话结束时**,更新 `progress.md`:记录本次讲了哪些节、当前停在哪、遗留问题。
2. 每学完一章,把该章关键内容沉淀到 `chNN.md`(定义 + 代码 + 自己跑过的实验 + 习题解答)。
3. 讲解节奏:先给直觉,再给严格定义,最后配可运行的代码;代码要**真的跑一遍**,不要只贴。
4. 用户提到"之前学过/我记在笔记里",先查 `progress.md` 和对应章节笔记,不要凭记忆假设。
5. 中文输出,公式和代码保持原样(英文)。
6. 环境问题(装包、ghci 报错)优先在 `runbook.md` 记录解法,避免下次重复踩坑。
7. **实验代码统一放 `experiments/` 文件夹**,规则:
   - 按章节建子文件夹,如 `experiments/ch01/`、`experiments/ch02/`;
   - 章节内按顺序编号,如 `experiments/ch01/01-composition.hs`、`experiments/ch01/02-identity.hs`;
   - 一次性/测试性质的代码(如 HLS 验证)放 `experiments/_test/`,并加注释说明用途;
   - 正式学习的实验不得散落在根目录或 notes 里,ghci 里试的片段可临时跑,但要留档就进 experiments。
