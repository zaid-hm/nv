return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
    servers = {
      clangd = {
        cmd = {
          "clangd",
          "--background-index",
          -- This allows clangd to query the PlatformIO compiler for headers
          "--query-driver=**/.platformio/packages/toolchain-**",
          "--all-scopes-completion",
          "--completion-style=detailed",
          "--header-insertion=never",
        },
      },
    },
  },
}
