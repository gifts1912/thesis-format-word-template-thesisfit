# Thesis Format & Word Template · ThesisFit (`dsh-thesis-format-word-template-thesisfit`)

Fit a thesis draft into your school's Word template inside DeepSeek Harness:

- Model skill: the model runs the bundled CLI. ThesisFit reads the template and the draft, finds headings, captions and references by rules, and hands only the paragraphs and references it cannot decide to the model; every answer is checked against the draft before the formatted .docx is written next to it.
- The result: template styles for headings, body and captions; one section per chapter, Roman page numbers for the front matter; odd/even headers with the chapter title (STYLEREF field); a TOC field; caption numbers as SEQ fields; references re-formatted to GB/T 7714—2015 or 2025; a "check by hand" list.
- Right sidebar: the welcome page and a ThesisFit button on open documents open it: pick the school template first, then the thesis; confirm items by hand and download the .docx.
- `/thesisfit template=<file.docx> draft=<file.docx>` command.

Files are parsed and written on your computer; only uncertain paragraphs (phone numbers, student IDs, ID numbers and e-mail addresses masked) and unsplittable references go to your model. When Word asks to update fields, answer Yes; in WPS, right-click the TOC and update the field. Check the result against your school's rules.

https://zhiyuanv.com/thesisfit.html

To open it without a file, click “+” in the right sidebar and pick the **ThesisFit** card.
