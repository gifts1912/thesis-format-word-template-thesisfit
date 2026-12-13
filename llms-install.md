# Thesis Format & Word Template · ThesisFit

Thesis format and Word template fitting: apply your school's thesis template, build the table of contents, chapter headers, figure captions, and format references to GB/T 7714 (2015 or 2025). Your .docx files are processed on your computer.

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
