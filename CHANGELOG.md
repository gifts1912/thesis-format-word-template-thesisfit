# Changelog

## 0.1.32 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.1.27 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.26 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.25 - 2026-12-30

- Record a referred installation on first panel use without requiring an additional task or menu click.

## 0.1.24 - 2026-12-30

- Drop the template and paper together and resolve ambiguous file selections explicitly.

## 0.1.22 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.21 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.20 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.19 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.18 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.17 (2026-12-24)

- The page now goes step by step: first the school template, then the thesis, which is re-formatted to match it. Only the step you are at is open; the button to start appears once both files are there. A thesis opened from a document is kept while you pick the template.
- In DeepSeek Harness, when a conversation reaches the paid step, the payment page now opens beside the chat on that same piece of work, and the answer ends with the price and a link to it. Before, the answer only named a command to run.
- After paying, say “continue” in the conversation, or download the file on the page that opened.

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.14 (2026-12-22)

- New flow: add your school's template and your thesis, press "Format my thesis", and see what was wrong with a before/after picture for each problem. The built-in example is gone.
- Every paragraph is now compared with the template: fonts, size, bold, alignment, line spacing, space before and after, indents, page size and margins, header text, page numbers, table of contents, typed heading and caption numbers, reference style, spaces and blank lines used as layout.
- Pay per thesis: ¥9.9 in mainland China, $2.99 elsewhere, paid once, no renewal, 7-day full refund. The problems and the first three comparisons are free. After paying, the same thesis can be formatted again for a year without paying: after edits, with another template, or only some parts. Lifetime purchases made earlier keep working for every thesis.
- Edited versions of a paid thesis are recognised from a fingerprint of the text made on your computer. Only the fingerprint is sent, never the title, author, file name or text.
- Format only some parts: headings, body text, captions or references. The rest keeps the look it has in your draft. Also in the command line (`--modules`) and chat tools (`modules`).
- The whole formatted thesis can be previewed on the page before opening it in Word.
- "Save next to my thesis" writes the formatted file into the thesis's folder and shows where it went (in VS Code and Cursor it is the main button, since the editor has no download). An existing file is never overwritten.
- Fixed: a thesis with automatic equation numbers could not be formatted at all.
- Tried with two real school templates and three real theses. Fixed from that: a caption number typed with a non-breaking hyphen stopped the whole thesis; some lists copied from newer Word files made a file Word could not open; placeholder text of the template ("论文题目（宋体，小五）") was printed in every page header or after the page number (the header now shows your thesis title); the contents title kept Word's default blue; English text took a Chinese font when the template's sample did.
- Fixed: before/after pictures stayed empty for theses saved by Word itself. Such files carry marks our test drafts did not have.
- Fixed: with a template that has a different header for each part, the last one ("About the author") was printed on every even page. The header now comes from the template's chapter pages.
- Fixed: with some templates sections were numbered 1.3, 1.4, 1.5 instead of 1.1, 1.2, 1.3, and "附录Ⅰ" was counted as a chapter.
- The cover keeps the margins of your draft, so its lines stay on one page. Mixed chapter numbers ("1 绪论", then "第2章") are pointed out.
- Requirements written in a template's samples, such as "正文（宋体，小四，首行空两格）", are now followed directly.
- Short lines you centred yourself (algorithm titles, formulas on their own line) stay centred.
- References exported by EndNote and PubMed ("Smith LA. … Operations Research 1984;32:380-9") are now rewritten to GB/T 7714, and "Smith LA" is no longer read as given name "Smith". Organisation names in capitals are left as they are.
- Outdated figure and table numbers in the text are listed in one line instead of one line each.
- Fixed: lists of figures and tables were removed as if they were the old table of contents.
- Fixed: "北京，某某出版社，2018" (a comma instead of the colon after the place) is now corrected in references.
- You are told when the text says "图1.1" and the caption says "图1-1"; the text itself is never changed.
- When a font the template asks for is not installed, the comparison says so, since both pictures then look alike.
- When you edit the thesis in Word and come back, the page says so; confirmations are kept for text that did not change.

## 0.1.13 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.
- New page layout. The start screen shows what to do and why it is safe: choose a thesis, processed on this computer, the original is not changed. Theses in the current folder and earlier ones are listed there and open with one click; the ones you edited since are marked.
- The report opens with the content check: how many paragraphs, tables, headings and captions were compared before and after, and how many characters. What was not compared word by word (footnotes, content controls) is said there too. The same line is in the command line and chat report.
- After the report, the thesis stays in a bar at the top: format again, or pick another. When you edit and save the thesis in Word and come back, the page says so. The new report says what changed in numbers since the last draft.
- Confirmations are kept when you edit the thesis and format it again: an item whose text is exactly the same and unique is not asked again. Before, any edit meant confirming everything again.
- School template: its own card with a badge (generic or school), where to find your school's template, and a one-click suggestion when the current folder has one. Opening an earlier report selects the template it used.
- DeepSeek Harness: the start hint has one button, "Pick a thesis, get a free report". The example is on the page.

## 0.1.12 (2026-12-22)

- Signing in now lasts on computers where the plugin cannot write to the home folder, such as inside a sandbox: Pro no longer shows as locked again after you paid or signed in.
- Open a thesis and click the ThesisFit button: the page takes that .docx and shows its layout report straight away. The button now appears on .docx files only, and only files inside the session's folder are read.
- The first screen is one button, "Choose my thesis (.docx)", with drag and drop. Choosing a file is the only step: the report appears by itself. The generic undergraduate template is used until you pick another; reference standard, caption numbers, page header and chapter start moved to "More settings".
- "Upload school template" (.docx or .dotx): uploaded templates are kept on this computer (`~/.thesisfit/templates/`), can be picked again next time and deleted. Changing the template formats the same thesis again and keeps what you already confirmed.
- The report comes first and is written in plain words; items to confirm stay below it, and the report updates when you confirm one or change a setting.
- The example is secondary, and its result has a "Use my own thesis" button on top.
- Command line and chat tools: without Pro, `build` / `build_formatted_thesis` now return the same full free report as the page (exit code 0, `"preview": true`, no file written). Only the finished .docx needs Pro, as before.
- Anonymous counts (names only, never file names or content) now tell the example apart from your own thesis, and record why a file could not be read as a category.

## 0.1.11 (2026-12-22)

- Free without sign-in: inspecting school templates (including built-in GB/T 7713.1 undergraduate and graduate standard templates), reading your thesis draft, confirming uncertain paragraphs and references, and previewing the full layout and OOXML read-back verification report. Exporting the formatted `.docx` file or formatting a standalone reference list needs Pro (¥29.9 lifetime in mainland China / $5 lifetime elsewhere, 7-day full refund).
- The page no longer opens the purchase dialog by itself: it appears only when you download the formatted `.docx` or format a standalone reference list, and says what is free and what the step needs.
- The payment window can switch between WeChat Pay (¥29.9) and a bank card ($5) in one click.
- Improved accessibility labels, WCAG 2.1 AA light/dark contrast, double-submit protection, and Windows workspace file paths.

## 0.1.10 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.


## 0.1.9 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.


## 0.1.8 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.


## 0.1.7 (2026-12-19)

- Checked in Word and WPS, and fixed what showed up: the contents title no longer lists itself in the table of contents, the contents page has its own header, the last line before each section break is no longer stretched, and unnumbered titles (abstract, references) no longer show a 0 in the header when the template numbers its headings.
- New short description and search keywords.
- More reliable with files written by other programs: the XML reader is now saxes, parts are found regardless of letter case or percent-escapes, and Strict Open XML files are refused with advice to save as a normal .docx.
- The table of contents is written the way Word writes its own (a Table of Contents content control, entries linked to headings, PAGEREF page numbers), so Word offers "Update table" and WPS shows dotted leaders.
- Content brought over from the draft keeps working: numbering on copied styles and in footnotes, unique bookmark and picture ids.
- References: translators, edition notes, report numbers, patent pages and carriers such as [M/CD] are kept; names already written as "Family Initials" and institution names are no longer rearranged; a reference split over two paragraphs is joined. [DS] is no longer changed to [DB] for the 2015 edition.
- A content check: body text, tables, headings and captions must read the same before and after formatting, and a reference that would lose content is left as written and listed.
- Phone numbers with +86 or separators are now masked.

## 0.1.6 (2026-12-17)

- The DeepSeek Harness package now names its source repository, so the Harness plugin list can show its version and downloads.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the ThesisFit panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, ThesisFit no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 drafts, without sign-in. Everything done on the same draft within two hours is one use, and so is formatting one list of references; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `thesisfit install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `thesisfit serve <folder>` uses that folder, and a missing folder is reported instead of ignored.

## 0.1.1 (2026-12-14)

- Pro is now a subscription: ¥3.9 / month in mainland China (WeChat Pay) or $19.9 / year elsewhere (card), with a 7-day free trial for new subscribers after signing up; cancel any time. The 7-day trial without an account is gone. Earlier one-time purchases remain valid forever.

- Migrate Official MCP Registry namespace to `com.zhiyuanv/thesisfit` and mirror public repo on GitLab.

## 0.1.0

- First public release. Thesis format and Word template fitting: apply your school's thesis template, build the table of contents, chapter headers, figure captions, and format references to GB/T 7714 (2015 or 2025). Your .docx files are processed on your computer.
