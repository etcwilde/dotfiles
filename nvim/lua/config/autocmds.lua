local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- FileTypes

augroup("SetFileTypes", { clear = true })
autocmd({'FileType'}, {
  group = 'SetFileTypes',
  pattern = "cmake",
  command = "setlocal commentstring=#\\ %s"
})

-- Resize Window

augroup('ResizeWindow', { clear = true })
autocmd('VimResized', {
    group = 'ResizeWindow',
    command = 'wincmd =',
})

-- Buffer Behaviours

augroup('BufferBehaviour', { clear = true })
autocmd({'BufWritePost'}, {
  group = 'BufferBehaviour',
  pattern = '*.snippets',
  command = ":call UltiSnips#RefreshSnippets()",
})

autocmd({'TermOpen'}, {
  group = 'BufferBehaviour',
  command = 'set nospell',
})
