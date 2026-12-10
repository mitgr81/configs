-- Treesitter pinned to the legacy-stable `master` branch (config API unchanged).
-- :TSUpdate on install/update is handled by the PackChanged hook in init.lua.
vim.pack.add {
  {
    src = 'https://github.com/nvim-treesitter/nvim-treesitter',
    version = 'master'
  },
  'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
  'https://github.com/nvim-treesitter/nvim-treesitter-context',
}

-- Workaround for nvim-treesitter/nvim-treesitter#8626 (closed "not planned"):
-- the heredoc-delimiter injection rule crashes on Neovim 0.12's treesitter API
-- ("attempt to call method 'range' (a nil value)"). Override bash's injections
-- query and drop only the heredoc rule; keep the rest (comment, regex, printf,
-- bind) intact.
vim.treesitter.query.set(
  'bash',
  'injections',
  [[
((comment) @injection.content
  (#set! injection.language "comment"))

((regex) @injection.content
  (#set! injection.language "regex"))

((command
  name: (command_name) @_command
  .
  argument: [
    (string) @injection.content
    (concatenation (string) @injection.content)
    (raw_string) @injection.content
    (concatenation (raw_string) @injection.content)
  ])
  (#eq? @_command "printf")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "printf"))

((command
  name: (command_name) @_command
  .
  argument: [(string) (raw_string)] @injection.content)
  (#eq? @_command "bind")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "readline"))
  ]]
)

-- Defer setup after first render to improve startup time of `nvim {filename}`.
vim.defer_fn(function()
  require('nvim-treesitter.configs').setup {
    ensure_installed = {
      'go',
      'lua',
      'python',
      'rust',
      'tsx',
      'javascript',
      'typescript',
      'vimdoc',
      'vim',
      'bash',
      'dockerfile',
      'markdown',
      'toml',
      'yaml',
      'rst',
    },

    auto_install = false,

    highlight = { enable = true },
    indent = { enable = true },
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = '<c-space>',
        node_incremental = '<c-space>',
        scope_incremental = '<c-s>',
        node_decremental = '<M-space>',
      },
    },
    textobjects = {
      select = {
        enable = true,
        lookahead = true,
        keymaps = {
          ['aa'] = '@parameter.outer',
          ['ia'] = '@parameter.inner',
          ['af'] = '@function.outer',
          ['if'] = '@function.inner',
          ['ac'] = '@class.outer',
          ['ic'] = '@class.inner',
        },
      },
      move = {
        enable = true,
        set_jumps = true,
        goto_next_start = {
          [']m'] = '@function.outer',
          [']]'] = '@class.outer',
        },
        goto_next_end = {
          [']M'] = '@function.outer',
          [']['] = '@class.outer',
        },
        goto_previous_start = {
          ['[m'] = '@function.outer',
          ['[['] = '@class.outer',
        },
        goto_previous_end = {
          ['[M'] = '@function.outer',
          ['[]'] = '@class.outer',
        },
      },
      swap = {
        enable = true,
        swap_next = {
          ['<leader>a'] = '@parameter.inner',
        },
        swap_previous = {
          ['<leader>A'] = '@parameter.inner',
        },
      },
    },
  }
end, 0)

require('treesitter-context').setup {}
