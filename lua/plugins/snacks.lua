return {
  {
    "snacks.nvim",
    auto_enable = true,
    -- snacks makes a global, and then lazily loads itself
    lazy = false,
    -- priority only affects startup plugins
    -- unless otherwise specified by a particular handler
    priority = 1000,
    after = function(plugin)
      local img = nixInfo(nil, "info", "header_image")

      require("snacks").setup({
        dashboard = {
            sections = {
                    { section = "header" },
                    { section = "keys" },
                    {
                        pane = 2,
                        section = "terminal",
                        cmd = "chafa " .. img .. " --stretch; sleep 0.11",
                        padding = 1,
                        height = 25,
                        align = "center"
                    }
            },
            preset = {
                pick = nil,
                header = [[
                            ฅ^•ﻌ•^ฅ                                   
         ███╗   ██╗██╗   ██╗ █████╗ ██╗   ██╗██╗███╗   ███╗           
         ████╗  ██║╚██╗ ██╔╝██╔══██╗██║   ██║██║████╗ ████║           
         ██╔██╗ ██║ ╚████╔╝ ███████║██║   ██║██║██╔████╔██║           
         ██║╚██╗██║  ╚██╔╝  ██╔══██║╚██╗ ██╔╝██║██║╚██╔╝██║           
         ██║ ╚████║   ██║   ██║  ██║ ╚████╔╝ ██║██║ ╚═╝ ██║           
         ╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝           
            ]],
                -- stylua: ignore
                ---@type snacks.dashboard.Item[]
                keys = {
                    { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
                    { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
                    { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
                    { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
                    { icon = " ", key = "s", desc = "Restore Session", section = "session" },
                    { icon = " ", key = "q", desc = "Quit", action = ":qa" },
                },
            },
        },
        statuscolumn = {
            enabled = true,
            left = { "mark", "git" }, -- priority of signs on the left (high to low)
            right = { "sign", "fold" }, -- priority of signs on the right (high to low)
            folds = {
                open = false, -- show open fold icons
                git_hl = false, -- use Git Signs hl for fold icons
            },
            git = {
                -- patterns to match Git signs
                patterns = { "GitSign", "MiniDiffSign" },
            },
            refresh = 50, -- refresh at most every 50ms
        },
        image = { enabled = true },
        input = {
            enabled = true,
            icon = " ",
            icon_hl = "SnacksInputIcon",
            icon_pos = "left",
            prompt_pos = "title",
            win = { style = "input" },
        },
        notifier = { enabled = true },
        explorer = { enabled = true, replace_netrw = false },
        picker = {
            sources = {
                explorer = {
                    auto_close = true,
                    layout = {
                        layout = {
                            position = "right"
                        },
                    },
                },
            },
        },
        styles = {
            input = {
                backdrop = false,
                position = "float"
            },
        },
    })
    vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local arg = vim.fn.argv(0)
        if arg == "" then return end
        if vim.fn.isdirectory(arg) == 1 then
        -- Set cwd to the directory
        vim.cmd.cd(arg)
        -- Delete the directory buffer
        local buf = vim.api.nvim_get_current_buf()
            vim.api.nvim_buf_delete(buf, { force = true })
            -- Open the dashboard
            vim.schedule(function()
                Snacks.dashboard.open()
            end)
        end
    end,
    })
    vim.keymap.set("n", "-", function() Snacks.explorer.open() end, { desc = 'Snacks file explorer' })
    vim.keymap.set("n", "<c-\\>", function() Snacks.terminal.open() end, { desc = 'Snacks Terminal' })
    vim.keymap.set('n', "<leader>ff", function() Snacks.picker.smart() end, { desc = "Smart Find Files" })
    vim.keymap.set("n", ":", function()
        Snacks.input.input({
            prompt = "Command",
            completion = "command",
        }, function(value)
            if value and value ~= "" then
                vim.cmd(value)
            end
        end)
    end)
    end
  },

  --     {
--     "snacks.nvim",
--     auto_enable = true,
--     -- snacks makes a global, and then lazily loads itself
--     lazy = false,
--     -- priority only affects startup plugins
--     -- unless otherwise specified by a particular handler
--     priority = 1000,
--     after = function(plugin)
--       -- I also like this color
--       vim.api.nvim_set_hl(0, "MySnacksIndent", { fg = "#32a88f" })
--       require('snacks').setup({
--         explorer = { replace_netrw = true, },
--         picker = {
--           sources = {
--             explorer = {
--               auto_close = true,
--             },
--           },
--         },
--         git = {},
--         terminal = {},
--         scope = {},
--         indent = {
--           scope = {
--             hl = 'MySnacksIndent',
--           },
--           chunk = {
--             -- enabled = true,
--             hl = 'MySnacksIndent',
--           }
--         },
--         statuscolumn = {
--           left = { "mark", "git" }, -- priority of signs on the left (high to low)
--           right = { "sign", "fold" }, -- priority of signs on the right (high to low)
--           folds = {
--             open = false, -- show open fold icons
--             git_hl = false, -- use Git Signs hl for fold icons
--           },
--           git = {
--             -- patterns to match Git signs
--             patterns = { "GitSign", "MiniDiffSign" },
--           },
--           refresh = 50, -- refresh at most every 50ms
--         },
--         -- make sure lazygit always reopens the correct program
--         -- hopefully this can be removed one day
--         lazygit = {
--           config = {
--             os = {
--               editPreset = "nvim-remote",
--               edit = vim.v.progpath .. [=[ --server "$NVIM" --remote-send '<cmd>lua nixInfo.lazygit_fix({{filename}})<CR>']=],
--               editAtLine = vim.v.progpath .. [=[ --server "$NVIM" --remote-send '<cmd>lua nixInfo.lazygit_fix({{filename}}, {{line}})<CR>']=],
--               openDirInEditor = vim.v.progpath .. [=[ --server "$NVIM" --remote-send '<cmd>lua nixInfo.lazygit_fix({{dir}})<CR>']=],
--               -- this one isnt a remote command, make sure it gets our config regardless of if we name it nvim or not
--               editAtLineAndWait = nixInfo(vim.v.progpath, "progpath") .. " +{{line}} {{filename}}",
--             },
--           },
--         },
--       })
--       -- Handle the backend of those remote commands.
--       -- hopefully this can be removed one day
--       nixInfo.lazygit_fix = function(path, line)
--         local prev = vim.fn.bufnr("#")
--         local prev_win = vim.fn.bufwinid(prev)
--         vim.api.nvim_feedkeys("q", "n", false)
--         if line then
--           vim.api.nvim_buf_call(prev, function()
--             vim.cmd.edit(path)
--             local buf = vim.api.nvim_get_current_buf()
--             vim.schedule(function()
--               if buf then
--                 vim.api.nvim_win_set_buf(prev_win, buf)
--                 vim.api.nvim_win_set_cursor(0, { line or 0, 0})
--               end
--             end)
--           end)
--         else
--           vim.api.nvim_buf_call(prev, function()
--             vim.cmd.edit(path)
--             local buf = vim.api.nvim_get_current_buf()
--             vim.schedule(function()
--               if buf then
--                 vim.api.nvim_win_set_buf(prev_win, buf)
--               end
--             end)
--           end)
--         end
--       end
--       -- NOTE: we aren't loading this lazily, and the keybinds already are so it is fine to just set these here

--       vim.keymap.set("n", "<leader>_", function() Snacks.lazygit.open() end, { desc = 'Snacks LazyGit' })

--       vim.keymap.set('n', "<leader><leader>s", function() Snacks.picker.buffers() end, { desc = "Search Buffers" })
--       -- find
--       vim.keymap.set('n', "<leader>ff", function() Snacks.picker.files() end, { desc = "Find Files" })
--       vim.keymap.set('n', "<leader>fg", function() Snacks.picker.git_files() end, { desc = "Find Git Files" })
--       -- Grep
--       vim.keymap.set('n', "<leader>sb", function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
--       vim.keymap.set('n', "<leader>sB", function() Snacks.picker.grep_buffers() end, { desc = "Grep Open Buffers" })
--       vim.keymap.set('n', "<leader>sg", function() Snacks.picker.grep() end, { desc = "Grep" })
--       vim.keymap.set({ "n", "x" }, "<leader>sw", function() Snacks.picker.grep_word() end, { desc = "Visual selection or ord" })
--       -- search
--       vim.keymap.set('n', "<leader>sb", function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
--       vim.keymap.set('n', "<leader>sd", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
--       vim.keymap.set('n', "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, { desc = "Buffer Diagnostics" })
--       vim.keymap.set('n', "<leader>sh", function() Snacks.picker.help() end, { desc = "Help Pages" })
--       vim.keymap.set('n', "<leader>sj", function() Snacks.picker.jumps() end, { desc = "Jumps" })
--       vim.keymap.set('n', "<leader>sk", function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
--       vim.keymap.set('n', "<leader>sl", function() Snacks.picker.loclist() end, { desc = "Location List" })
--       vim.keymap.set('n', "<leader>sm", function() Snacks.picker.marks() end, { desc = "Marks" })
--       vim.keymap.set('n', "<leader>sM", function() Snacks.picker.man() end, { desc = "Man Pages" })
--       vim.keymap.set('n', "<leader>sq", function() Snacks.picker.qflist() end, { desc = "Quickfix List" })
--       vim.keymap.set('n', "<leader>sR", function() Snacks.picker.resume() end, { desc = "Resume" })
--       vim.keymap.set('n', "<leader>su", function() Snacks.picker.undo() end, { desc = "Undo History" })
--     end
--   },
--  {
--     "snacks.nvim",
    
--     after = function({
--       indent = { enabled = true },
--       input = { enabled = true },
--       notifier = { enabled = true },
--       scope = { enabled = true },
--       scroll = { enabled = true },
--       statuscolumn = { enabled = false }, -- we set this in options.lua
--       toggle = { map = LazyVim.safe_keymap_set },
--       words = { enabled = true },
--     }),
--     -- stylua: ignore
--     -- keys = {
--     --   { "<leader>n", function()
--     --     if Snacks.config.picker and Snacks.config.picker.enabled then
--     --       Snacks.picker.notifications()
--     --     else
--     --       Snacks.notifier.show_history()
--     --     end
--     --   end, desc = "Notification History" },
--     --   { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
--     -- }
--   },
}
