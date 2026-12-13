# Thesis Format & Word Template · ThesisFit

Thesis format and Word template fitting: apply your school's thesis template, build the table of contents, chapter headers, figure captions, and format references to GB/T 7714 (2015 or 2025). Your .docx files are processed on your computer.

## Features

- Map every heading and paragraph of your draft onto your university's Word template
- Build the table of contents, chapter sections and odd/even page headers
- Number figure and table captions automatically by chapter
- Unify references to GB/T 7714, choosing the 2015 or 2025 edition
- Files are parsed and written on your computer; only paragraphs it cannot classify go to your own AI model

# 毕业论文排版与论文格式调整 · ThesisFit

把论文稿套进学校的 Word 论文模板：各级标题、正文、图表题注换成模板里的样式，按章分节、前置部分和正文分别编页码，奇偶页页眉不同且自动显示章标题，目录和题注编号都是 Word 的域，参考文献统一成 GB/T 7714—2015 或 2025。导师改了一轮，再排一遍就行。结果仅供参考，提交前请对照学校的格式要求复核。

## 能做什么

- **用学校模板做底**：输出文件以学校模板为底，保留它的样式、多级编号、页面设置、页眉页脚和主题；论文稿的内容搬进去。论文稿和模板本身都不会被改动，结果写成 `<论文稿>-排版.docx`。
- **认结构**：按标题样式、大纲级别和“第1章 / 1.1 / 1.1.1 / 一、”这类编号认出各级标题；认出封面、摘要、Abstract、旧目录、参考文献、致谢、附录；认出“图1.1 / 表2-1 / Figure 3”这类题注。
- **套样式**：标题、正文、题注、参考文献换成模板对应的样式（中文版 Word 的样式 ID 是数字，按样式名识别），稿件里零散的字体、字号、颜色去掉，加粗、斜体、上下标保留。模板标题自带编号时去掉稿件里手写的“第1章”“1.1”；模板不编号而稿件靠自动编号时，把编号写成文字。图片所在的段落改成单倍行距（学校模板的正文多是固定行距，图片会被裁成一行高），表格里的文字不带正文的首行缩进。
- **分节与页码**：封面不编页码；摘要、目录等前置部分用罗马数字（Ⅰ、Ⅱ…）从 1 起；正文用阿拉伯数字从 1 起；每章另起一页（可选从奇数页开始，双面打印用）。
- **页眉**：奇偶页不同，一边是模板的页眉文字（如“××大学硕士学位论文”），另一边用 STYLEREF 域自动显示本章标题；也可以照用模板原来的页眉。
- **目录和题注**：目录是 TOC 域（三级，可改），题注编号是 SEQ 域，按章编号（图 3-2）或全文连续（图 12）。题注编号变了的，正文里还写着旧编号的地方会列出来。
- **参考文献**：按 GB/T 7714—2015 或 2025 重新著录（顺序编码制）：作者超过 3 人取前 3 人加“等 / et al.”；2015 版外文姓全大写、拼音名缩写，2025 版不再大写、拼音名写全；有网址或 DOI 的加 /OL；2025 版新增预印本 [PP]、数据集 [DS]，网络资源要写引用日期。APA 格式的英文文献也能转。还会检查正文引用：首次引用顺序、没被引用的文献、引用了不存在的编号。
- **仍需人工确认清单**：没拆开的参考文献、按正文处理的段落、正文里的旧题注编号、横向页面、文本框、未处理的修订等，逐条列出。

只支持 .docx。旧版 .doc / .wps 请先在 Word 或 WPS 里另存为 .docx。

## 打开文件时

目录页码、页眉章标题和题注编号都是 Word 的域，打开时要更新一次：

- **Word**：打开时会问“此文档包含的域可能引用了其他文件，是否更新文档中的域？”，选“是”。
- **WPS**：不一定弹出这个提示。在目录上右键选“更新域”，或全选（Ctrl+A）后按 F9。
- 网页版 Word 不会更新目录域，请用桌面版打开一次。

## 模型做什么、插件做什么

排版本身由插件按规则完成，不用模型。认不准的地方才交给你正在用的模型：

1. 插件读模板和论文稿，认出能确定的结构，拆开带文献类型标识（[J]、[M]…）或 APA 格式的参考文献；
2. 没有编号、像标题又不确定的短段落，交给模型判断级别，模型要抄出这一段的开头；拆不开的参考文献，交给模型拆成著录项，每一项都要是原文里的字；
3. 插件逐项核对：引用的开头不在这一段里、著录项在原文里找不到（比如编出来的年份、页码、网址），都退回；
4. 插件生成 docx，写出后解压回读，检查部件、关系、样式、编号、分节和域都完整。

没有回答或被退回的项按正文 / 原文处理，并列进“仍需人工确认”。

## 隐私

文件在本机解析和生成。交给模型的只有认不准的段落（附前后各一段）和拆不开的参考文献；交出去之前，手机号、身份证号、银行卡号、邮箱和标明的学号（“学号：…”）会换成〔手机1〕〔学号1〕这样的代号。封面不会交给模型。ThesisFit 本身不调用任何模型。排版任务存在本机 `~/.thesisfit/jobs/`，保留最近 20 个。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/thesisfit.cjs install` 登记 MCP 服务，对模型说“把论文按学校模板排版”。工具：`prepare_thesis_format`、`get_format_batch`、`submit_format_answers`、`build_formatted_thesis`、`format_references`、`inspect_thesis_template`、`open_thesisfit_panel` |
| DeepSeek Harness | 插件包 `dsh-thesis-format-word-template-thesisfit`：模型技能、右侧栏页面、`/thesisfit template=<学校模板> draft=<论文稿>` 指令 |
| 本机页面 | `thesisfit serve`：选模板和论文稿、看样式对应和提纲、人工确认、下载 docx、单独统一参考文献；“一键示例”用的是随包的虚构模板和论文稿 |
| 命令行 | 见下 |

```sh
thesisfit inspect --template 学校模板.docx                              # 模板里各级标题、正文、题注用哪个样式
thesisfit prepare --template 学校模板.docx --draft 论文.docx --edition 2015 --json   # 开始排版，列出要确认的项
thesisfit answer --job <编号> --answers answers.json --json             # 交回答（- 表示从标准输入读），逐项核对
thesisfit batch --job <编号> --json                                    # 还要确认的项（含被退回的）
thesisfit build --job <编号> [--out 输出.docx] --json                  # 生成并回读校验
thesisfit refs --file 参考文献.txt --edition 2025                       # 只统一参考文献；有拆不了的退出码 1
thesisfit demo                                                         # 用虚构示例跑一遍
```

排版选项（prepare / build 都能给）：`--edition 2015|2025`、`--caption-numbering chapter|continuous`、`--caption-separator -|.`、`--chapter-start nextPage|oddPage`、`--header chapter|template`、`--chapter-header-on odd|even`、`--header-text <文字>`、`--no-toc`、`--toc-levels 1-3`、`--cover draft|template`、`--citations keep|superscript`、`--punctuation half|gb`。

回答格式：段落 `{"id":"P024","role":"h1|h2|h3|h4|body|caption","quote":"这一段开头的原文"}`；参考文献 `{"id":"R005","fields":{"type":"J","authors":["…"],"title":"…","container":"…","year":"…"}}`，拆不了就 `{"id":"R005","skip":true}`。

## 局限

- 公式、文本框里的文字、表格内部的格式（框线、字号、行距）不改，只去掉单元格从正文样式继承来的首行缩进；宽表格所在的横向页面重新分节后要手工设回横向。
- 批注不带到输出文件里（原稿不变）；未处理的修订原样带过去，建议先接受或拒绝。
- 正文里手写的“如图1.1所示”不会自动改成交叉引用，只会列出来。
- 参考文献只支持顺序编码制；“著者-出版年制”、学校自定的变体（比如中文用全角标点）请对照学校要求核对。`--punctuation gb` 会把中文条目里的逗号、冒号、括号换成全角。
- 封面里的姓名、学号等要填的字段不改动；`--cover template` 用模板的封面时，要自己把字段填上。
- GB/T 7714—2025 已发布，但不少学校仍要求 2015 版，请先确认学校的要求。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-thesis-format-word-template-thesisfit
```

### Claude Code, Codex and Cursor

```bash
npx -y thesis-format-word-template-thesisfit-mcp@latest install
```

The same program also runs as `thesisfit mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/thesisfit.html

```bash
thesisfit --help
```
