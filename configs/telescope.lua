local config = function()
    local builtin = require("telescope.builtin")
    local find_ignored = function()
        builtin.find_files({ no_ignore = true, hidden = true })
    end
    local grep_ignored = function()
        builtin.live_grep({ no_ignore = true, hidden = true })
    end
    vim.keymap.set('n', '<leader>tif', find_ignored,         { desc = 'Telescope ignored find files' })
    vim.keymap.set('n', '<leader>tf',  builtin.find_files,   { desc = 'Telescope find files' })
    vim.keymap.set('n', '<leader>tig', grep_ignored,         { desc = 'Telescope ignored live grep'  })
    vim.keymap.set('n', '<leader>tg',  builtin.live_grep,    { desc = 'Telescope live grep'  })
    vim.keymap.set('n', '<leader>tb',  builtin.buffers,      { desc = 'Telescope buffers'    })
    vim.keymap.set('n', '<leader>th',  builtin.help_tags,    { desc = 'Telescope help tags'  })
    require('telescope').load_extension('ascii')
end

return config 
