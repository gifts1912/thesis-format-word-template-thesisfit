FROM node:24-alpine

WORKDIR /app

RUN npm install -g thesis-format-word-template-thesisfit-mcp@latest

ENTRYPOINT ["thesisfit", "mcp"]
