# Thesis Format & Word Template · ThesisFit

Thesis format and Word template fitting: fit a thesis or dissertation (.docx) to your school Word template, auto-build table of contents, section page numbers, headers, captions and GB/T 7714 bibliography locally.

![ThesisFit Live UI Demo](https://www.zhiyuanv.com/gifs/demo-thesisfit-en.gif)

## Features

- Map every heading and paragraph of your draft onto your university's Word template
- Build the table of contents, chapter sections and odd/even page headers
- Number figure and table captions automatically by chapter
- Unify references to GB/T 7714, choosing the 2015 or 2025 edition
- Files are parsed and written on your computer; only paragraphs it cannot classify go to your own AI model

# 毕业论文排版与论文格式调整 · ThesisFit

把论文稿套进学校的 Word 论文模板：各级标题、正文、图表题注换成模板里的样式，按章分节、前置部分和正文分别编页码，奇偶页页眉不同且自动显示章标题，目录和题注编号都是 Word 的域，参考文献统一成 GB/T 7714—2015 或 2025。导师改了一轮，再排一遍就行。结果仅供参考，提交前请对照学校的格式要求复核。

![论文排版·ThesisFit 真实界面演示](https://www.zhiyuanv.com/gifs/demo-thesisfit-zh.gif)

## 能做什么

- **用学校模板做底**：输出文件以学校模板为底，保留它的样式、多级编号、页面设置、页眉页脚和主题；论文稿的内容搬进去。论文稿和模板本身都不会被改动，结果写成 `<论文稿>-排版.docx`。
- **认结构**：按标题样式、大纲级别和“第1章 / 1.1 / 1.1.1 / 一、”这类编号认出各级标题；认出封面、摘要、Abstract、旧目录、参考文献、致谢、附录；认出“图1.1 / 表2-1 / Figure 3”这类题注。
- **套样式**：标题、正文、题注、参考文献换成模板对应的样式（中文版 Word 的样式 ID 是数字，按样式名识别），稿件里零散的字体、字号、颜色去掉，加粗、斜体、上下标保留。模板标题自带编号时去掉稿件里手写的“第1章”“1.1”；模板不编号而稿件靠自动编号时，把编号写成文字。图片所在的段落改成单倍行距（学校模板的正文多是固定行距，图片会被裁成一行高），表格里的文字不带正文的首行缩进。
- **分节与页码**：封面不编页码；摘要、目录等前置部分用罗马数字（Ⅰ、Ⅱ…）从 1 起；正文用阿拉伯数字从 1 起；每章另起一页（可选从奇数页开始，双面打印用）。
- **页眉**：奇偶页不同，一边是模板的页眉文字（如“××大学硕士学位论文”），另一边用 STYLEREF 域自动显示本章标题；也可以照用模板原来的页眉。
- **目录和题注**：目录是 TOC 域（三级，可改），写法和 Word 自己插入的“自动目录”一样：放在目录内容控件里，每条链接到标题上的书签、页码是 PAGEREF 域，不更新域的程序里也能看到带引导点的条目并点过去；题注编号是 SEQ 域，按章编号（图 3-2）或全文连续（图 12）。题注编号变了的，正文里还写着旧编号的地方会列出来。
- **参考文献**：按 GB/T 7714—2015 或 2025 重新著录（顺序编码制）：作者超过 3 人取前 3 人加“等 / et al.”；2015 版外文姓全大写、拼音名缩写，2025 版不再大写、拼音名写全；有网址或 DOI 的加 /OL；2025 版新增预印本 [PP]，网络资源要写引用日期；数据集 [DS]、光盘等载体（[M/CD]）两版都认。译者（“徐超,译”）、版本说明（“刻本”“5th ed.”）、报告号、专利页码照录；被拆成两段的条目并回上一条。规则拆出的条目先过内容核对：著录前后除著者外的字和数字必须一样，对不上的不动原文、列进确认清单。APA 格式的英文文献也能转。还会检查正文引用：首次引用顺序、没被引用的文献、引用了不存在的编号。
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
4. 插件生成 docx：排版时逐段核对，封面、正文、表格的文字排版前后一字不差（对不上就不生成文件）；写出后解压回读，检查部件、关系、样式、编号、分节和域都完整。

没有回答或被退回的项按正文 / 原文处理，并列进“仍需人工确认”。

## 隐私

文件在本机解析和生成。交给模型的只有认不准的段落（附前后各一段）和拆不开的参考文献；交出去之前，手机号、身份证号、银行卡号、邮箱和标明的学号（“学号：…”）会换成〔手机1〕〔学号1〕这样的代号。封面不会交给模型。ThesisFit 本身不调用任何模型。排版任务存在本机 `~/.thesisfit/jobs/`，保留最近 20 个。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/thesisfit.cjs install` 登记 MCP 服务，对模型说“把论文按学校模板排版”。工具：`prepare_thesis_format`、`get_format_batch`、`submit_format_answers`、`build_formatted_thesis`、`format_references`、`inspect_thesis_template`、`open_thesisfit_panel` |
| DeepSeek Harness | 插件包 `dsh-thesis-format-word-template-thesisfit`：模型技能、右侧栏页面、`/thesisfit template=<学校模板> draft=<论文稿>` 指令 |
| 本机页面 | `thesisfit serve`：先放学校模板（没有的话先选通用的本科或硕博模板），再放论文（按钮、拖放、当前文件夹里现成的都行），点“照模板排我的论文”。先列出和模板不一致的地方，每条都有排版前后的对比图；没付款时看前三条和其余问题各有几条，付款后看全部、预览整篇、下载 .docx。上传的模板存在本机，下次直接选，可删除；论文改过后切回页面会提醒，一点再排，文字没变的确认项沿用；可以只排标题、正文、图表标题、参考文献里的某几部分 |
| 命令行 | 见下 |

```sh
thesisfit inspect --template 学校模板.docx                              # 模板里各级标题、正文、题注用哪个样式
thesisfit prepare --template 学校模板.docx --draft 论文.docx --edition 2015 --json   # 开始排版，列出要确认的项
thesisfit answer --job <编号> --answers answers.json --json             # 交回答（- 表示从标准输入读），逐项核对
thesisfit batch --job <编号> --json                                    # 还要确认的项（含被退回的）
thesisfit build --job <编号> [--out 输出.docx] --json                  # 生成并回读校验
thesisfit refs --file 参考文献.txt --edition 2025                       # 只统一参考文献；有拆不了的退出码 1
```

排版选项（prepare / build 都能给）：`--modules headings,body,captions,references`（只排写出来的部分，其他部分保留论文里原来的样子；页面设置、页眉页码和目录总是按模板）、`--edition 2015|2025`、`--caption-numbering chapter|continuous`、`--caption-separator -|.`、`--chapter-start nextPage|oddPage`、`--header chapter|template`、`--chapter-header-on odd|even`、`--header-text <文字>`、`--no-toc`、`--toc-levels 1-3`、`--cover draft|template`、`--citations keep|superscript`、`--punctuation half|gb`。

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

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->
