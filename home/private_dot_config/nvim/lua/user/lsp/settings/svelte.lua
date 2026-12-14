local opts = {
  -- TypeScript runs inside the server's own process, so the heap limit is the only way to cap its memory
  cmd_env = { NODE_OPTIONS = "--max-old-space-size=1024" },
  -- The upstream launcher ignores the environment above, so it is reimplemented here to pass it through.
  -- Prefers the project's own server so it matches the project's Svelte version.
  cmd = function(dispatchers, config)
    local cmd = "svelteserver"
    if config.root_dir then
      local local_cmd = vim.fs.joinpath(config.root_dir, "node_modules/.bin", cmd)
      if vim.fn.executable(local_cmd) == 1 then
        cmd = local_cmd
      end
    end
    return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers, { env = config.cmd_env })
  end,
}

return opts
