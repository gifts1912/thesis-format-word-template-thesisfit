# Thesis Format & Word Template · ThesisFit

Thesis format and Word template fitting: fit a thesis or dissertation to your school's template, build the table of contents, section page numbers, chapter headers and figure captions, format the bibliography and citations to GB/T 7714.

## MCP configuration

```json
{
  "mcpServers": {
    "thesisfit": {
      "command": "npx",
      "args": ["-y", "thesis-format-word-template-thesisfit-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
