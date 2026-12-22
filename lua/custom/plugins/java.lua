vim.pack.add { 'https://codeberg.org/mfussenegger/nvim-jdtls' }

-- stop anything else from starting a second jdtls client
vim.lsp.enable('jdtls', false)

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-java', { clear = true }),
  pattern = 'java',
  callback = function(args)
    if vim.fn.executable 'jdtls' == 0 then
      vim.notify('jdtls not found, install it with: yay -S jdtls', vim.log.levels.WARN)
      return
    end

    local jdtls = require 'jdtls'
    local root = vim.fs.root(args.buf, {
      { 'gradlew', 'mvnw', 'settings.gradle', 'settings.gradle.kts' },
      { 'build.gradle', 'build.gradle.kts', 'pom.xml', '.git' },
    }) or vim.fn.getcwd()

    -- one workspace per project
    local workspace = vim.fn.stdpath 'cache' .. '/jdtls/' .. root:gsub('[/\\]', '%%')

    local ok, blink = pcall(require, 'blink.cmp')

    jdtls.start_or_attach {
      cmd = { 'jdtls', '-data', workspace },
      root_dir = root,
      capabilities = ok and blink.get_lsp_capabilities() or nil,
    }

    local function map(mode, keys, func, desc)
      vim.keymap.set(mode, keys, func, { buffer = args.buf, desc = 'Java: ' .. desc })
    end

    map('n', '<leader>jo', jdtls.organize_imports, 'Organize imports')
    map('n', '<leader>jv', jdtls.extract_variable, 'Extract variable')
    map('x', '<leader>jm', function() jdtls.extract_method(true) end, 'Extract method')
    map('n', '<leader>jb', function()
      vim.cmd 'botright new'
      vim.fn.jobstart({ './gradlew', 'build' }, { cwd = root, term = true })
    end, 'Gradle build')
  end,
})
