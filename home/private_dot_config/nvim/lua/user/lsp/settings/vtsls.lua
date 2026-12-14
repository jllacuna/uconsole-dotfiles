local opts = {
  settings = {
    vtsls = { autoUseWorkspaceTsdk = true },
    typescript = {
      tsserver = {
        maxTsServerMemory = 1024,
        useSyntaxServer = "never",
      },
    },
    javascript = {
      tsserver = {
        maxTsServerMemory = 1024,
      },
    },
  },
}

return opts
