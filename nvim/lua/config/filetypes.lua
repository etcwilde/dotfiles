vim.filetype.add({
  extension = {
    h = 'cpp', cpp = 'cpp', CC = 'cpp', ['c++'] = 'cpp', def = 'cpp',
    ll = 'llvm',
    td = 'tablegen',
    mm = 'objcpp',
    sil = 'sil',
    modulemap = 'modulemap',
    snippets = 'snippets',
    log = 'BuildLog',
    pbxproj = 'pbxproj',
    swiftinterface = function()
      return 'swift', function(bufnr) vim.bo[bufnr].textwidth = 0 end
    end,
  },
  filename = {
    ['lit.cfg'] = 'python',
    ['lit.site.cfg'] = 'python',
  },
  pattern = { ['.*consoleText'] = 'BuildLog' },
})

