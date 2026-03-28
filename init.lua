-- ==================== 基础配置 ====================
vim.g.encoding = "UTF-8"
vim.g.fileencoding = "UTF-8"

-- 缩进设置
vim.o.tabstop = 4
vim.bo.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.bo.shiftwidth = 4
vim.o.shiftround = true
vim.o.expandtab = true
vim.bo.expandtab = true
vim.o.autoindent = true
vim.bo.autoindent = true
vim.o.smartindent = true

-- 界面设置
vim.wo.number = true
vim.wo.relativenumber = false
vim.wo.cursorline = true
vim.wo.signcolumn = "yes"
vim.wo.colorcolumn = "160"
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8
vim.wo.wrap = false
vim.o.whichwrap = "<,>,[,]"
vim.o.mouse = "a"

-- 搜索设置
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.incsearch = true

-- 性能设置
vim.o.updatetime = 300
vim.o.timeoutlen = 500
vim.o.cmdheight = 1

-- 文件处理
vim.o.autoread = true
vim.bo.autoread = true
vim.o.hidden = true
vim.o.backup = false
vim.o.writebackup = false
vim.o.swapfile = false

-- 主题设置
vim.o.termguicolors = true
vim.o.background = "dark"
vim.o.list = false


-- 键位映射
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 插入模式显示绝对行号，正常模式显示相对行号
vim.api.nvim_create_autocmd({"InsertEnter", "BufEnter", "FocusGained", "WinEnter"}, {
    pattern = "*",
    callback = function()
        if vim.o.nu and vim.api.nvim_get_mode().mode ~= "i" then
            vim.opt.relativenumber = false
        end
    end
})

vim.api.nvim_create_autocmd({"InsertLeave", "BufLeave", "FocusLost", "WinLeave"}, {
    pattern = "*",
    callback = function()
        if vim.o.nu then
            vim.opt.relativenumber = true
        end
    end
})

-- ==================== 插件管理 ====================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
    -- 语法高亮
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local ts = require('nvim-treesitter')

            ts.setup({
                install_dir = vim.fn.stdpath('data') .. '/site'
            })

            ts.install({ 'python', 'lua', 'c', 'cpp', 'vue', 'html', 'javascript', 'rust', 'kotlin', 'java' })

            vim.api.nvim_create_autocmd("FileType", {
                pattern = { 'python', 'lua', 'c', 'cpp', 'vue', 'html', 'javascript', 'rust', 'kotlin', 'java' },
                callback = function()
                    vim.treesitter.start()
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end,
            })
        end
    },
    -- 自动括号
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true
    },
    -- 文件树
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("nvim-tree").setup({
                sync_root_with_cwd = true,
                respect_buf_cwd = true,
                update_focused_file = {
                    enable = true,
                    update_root = true,
                },
                renderer = {
                    root_folder_label = "  " .. vim.fn.fnamemodify(vim.fn.getcwd(), ":t"),
                    highlight_git = true,          -- 给被修改的文件名染上 Git 颜色
                    highlight_opened_files = "none",
                    
                    indent_markers = {
                        enable = true,             -- 开启层级缩进线
                        inline_arrows = true,
                        icons = {
                            corner = "└",
                            edge = "│",
                            item = "│",
                            bottom = "─",
                            none = " ",
                        },
                    },
                    icons = {
                        webdev_colors = true,
                        git_placement = "before", -- Git 状态显示在图标前面
                        padding = " ",
                        symlink_arrow = " ➜ ",
                        glyphs = {
                            default = "󰈚",
                            symlink = "",
                            folder = {
                                arrow_open = "",
                                arrow_closed = "",
                                default = "",
                                open = "",
                                empty = "",
                                empty_open = "",
                                symlink = "",
                                symlink_open = "",
                            },
                            git = {
                                unstaged = "✗",
                                staged = "✓",
                                unmerged = "",
                                renamed = "➜",
                                untracked = "★",
                                deleted = "",
                                ignored = "◌",
                            },
                        },
                    },
                },
            })
            -- vim.api.nvim_create_autocmd("User", {
            --     pattern = "SnacksDashboardOpened",
            --     callback = function()
            --         api.tree.open({ focus = false })
            --     end,
            -- })

            vim.keymap.set('n', '<leader>t', ':NvimTreeToggle<CR>', { silent = true })
        end
    },
    -- snacks
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            lazygit = {
                enabled = true,
                configure = true,
            },
            terminal = {},
            animate = {
                enabled = true,
            },
            
            picker = {
                enabled = true,
            },
            image = {
                enabled = true,
                -- Neovide 环境下建议保持默认，它会自动识别渲染方式
                doc = {
                    inline = true,      -- 在文档内直接显示
                    float = true,       -- 悬浮预览
                    max_width = 80,
                    max_height = 40,
                },
            },
            indent = { enabled = true },    -- 启用缩进线
            input = { enabled = true },     -- 接管原生输入框
            notifier = { enabled = true },  -- 接管通知
            scope = { enabled = true },     -- 增强作用域感应
            words = { enabled = true },     -- 自动高亮相同词
            statuscolumn = { enabled = true }, -- 优化行号区显示
            bigfile = { enabled = true },   -- 打开大文件时自动禁用重度插件防止卡顿
            scroll = { enabled = true },
            dim = { enabled = true },
            dashboard = {
                sections = {
                    { section = "header" },
                    { section = "keys", gap = 1, padding = 1 },
                    { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                    { 
                        pane = 2, 
                        icon = " ", 
                        title = "Projects", 
                        section = "projects", 
                        indent = 2, 
                        padding = 1,
                    },
                    { section = "startup" },
                },
            },
        },
        keys = {
            -- 基础查找 (替代 Telescope)
            { "<leader>ff", function() Snacks.picker.files() end, desc = "查找文件" },
            { "<leader>fb", function() Snacks.picker.buffers() end, desc = "查找缓冲区" },
            { "<leader>fg", function() Snacks.picker.grep() end, desc = "全局搜索" },
            { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "搜索光标词", mode = { "n", "x" } },
            { "<leader>fr", function() Snacks.picker.recent() end, desc = "最近文件" },
            { "<leader>fp", function() Snacks.picker.projects() end, desc = "项目列表" },
            -- 辅助查找
            { "<leader>sh", function() Snacks.picker.help() end, desc = "帮助文档" },
            { "<leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix 列表" },
        }
    },

    -- dressing
    -- {
    --     "stevearc/dressing.nvim",
    --     opts = {},
    -- },

    -- 多光标    
    {
    "brenton-leighton/multiple-cursors.nvim",
    version = "*",  -- Use the latest tagged version
    opts = {},  -- This causes the plugin setup function to be called
    keys = {
        -- {"<C-j>", "<Cmd>MultipleCursorsAddDown<CR>", mode = {"n", "x"}, desc = "Add cursor and move down"},
        -- {"<C-k>", "<Cmd>MultipleCursorsAddUp<CR>", mode = {"n", "x"}, desc = "Add cursor and move up"},

        {"<C-Up>", "<Cmd>MultipleCursorsAddUp<CR>", mode = {"n", "i", "x"}, desc = "Add cursor and move up"},
        {"<C-Down>", "<Cmd>MultipleCursorsAddDown<CR>", mode = {"n", "i", "x"}, desc = "Add cursor and move down"},

        {"<C-LeftMouse>", "<Cmd>MultipleCursorsMouseAddDelete<CR>", mode = {"n", "i"}, desc = "Add or remove cursor"},

        {"<Leader>m", "<Cmd>MultipleCursorsAddVisualArea<CR>", mode = {"x"}, desc = "Add cursors to the lines of the visual area"},

        {"<Leader>a", "<Cmd>MultipleCursorsAddMatches<CR>", mode = {"n", "x"}, desc = "Add cursors to cword"},
        {"<Leader>A", "<Cmd>MultipleCursorsAddMatchesV<CR>", mode = {"n", "x"}, desc = "Add cursors to cword in previous area"},

        {"<Leader>d", "<Cmd>MultipleCursorsAddJumpNextMatch<CR>", mode = {"n", "x"}, desc = "Add cursor and jump to next cword"},
        {"<Leader>D", "<Cmd>MultipleCursorsJumpNextMatch<CR>", mode = {"n", "x"}, desc = "Jump to next cword"},

        {"<Leader>l", "<Cmd>MultipleCursorsLock<CR>", mode = {"n", "x"}, desc = "Lock virtual cursors"},
    },
    },

    -- codex plugin
    {
    'kkrampis/codex.nvim',
    lazy = true,
    cmd = { 'Codex', 'CodexToggle' }, -- Optional: Load only on command execution
    keys = {
        {
        '<leader>cc', -- Change this to your preferred keybinding
        function() require('codex').toggle() end,
        desc = 'Toggle Codex popup or side-panel',
        mode = { 'n', 't' }
        },
    },
    opts = {
        keymaps     = {
        toggle = nil, -- Keybind to toggle Codex window (Disabled by default, watch out for conflicts)
        quit = '<C-q>', -- Keybind to close the Codex window (default: Ctrl + q)
        },         -- Disable internal default keymap (<leader>cc -> :CodexToggle)
        border      = 'rounded',  -- Options: 'single', 'double', or 'rounded'
        width       = 0.8,        -- Width of the floating window (0.0 to 1.0)
        height      = 0.8,        -- Height of the floating window (0.0 to 1.0)
        model       = nil,        -- Optional: pass a string to use a specific model (e.g., 'o3-mini')
        autoinstall = true,       -- Automatically install the Codex CLI if not found
        panel       = false,      -- Open Codex in a side-panel (vertical split) instead of floating window
        use_buffer  = false,      -- Capture Codex stdout into a normal buffer instead of a terminal buffer
    },
    },

    -- opencode
    {
        "nickjvandyke/opencode.nvim",
        version = "*",
        dependencies = { "folke/snacks.nvim", "akinsho/toggleterm.nvim" },
        config = function()          
            -- 1. 预定义 toggleterm 实例
            local Terminal = require("toggleterm.terminal").Terminal
            local opencode_cmd = "opencode --port"

            -- 侧边栏实例
            local opencode_side = Terminal:new({
                cmd = opencode_cmd,
                direction = "vertical",
                size = function()
                    return vim.o.columns * 0.4
                end, -- 侧边栏宽度
                hidden = true,
            })

            -- 浮动窗口实例
            local opencode_float = Terminal:new({
                cmd = opencode_cmd,
                direction = "float",
                float_opts = { border = "rounded" },
                hidden = true,
            })

            -- 2. 告诉 opencode.nvim 如何管理 server
            -- 这样当你按 <leader>oa (提问) 时，它知道该去哪个窗口找后端
            vim.g.opencode_opts = {
                -- prompts = {
                --     explain_zh = "用中文解释这段代码: @this",
                -- },
                server = {
                    toggle = function() opencode_side:toggle() end,
                    start = function() opencode_side:open() end,
                    stop = function() opencode_side:close() end,
                }
            }

            local opencode = require("opencode")

            -- 3. 快捷键映射
            -- <leader>oo: 切换侧边栏
            vim.keymap.set({ "n", "t" }, "<leader>oo", function() 
                opencode_side:toggle() 
            end, { desc = "Opencode: 侧边栏" })

            -- <leader>of: 切换浮动窗口
            vim.keymap.set({ "n", "t" }, "<leader>of", function() 
                opencode_float:toggle() 
            end, { desc = "Opencode: 浮动窗口" })

            -- 提问 (自动关联到运行中的 server)
            vim.keymap.set({ "n", "x" }, "<leader>oa", function() 
                opencode.ask("@this: ", { submit = true }) 
            end, { desc = "Opencode: 提问" })

            -- 动作选择
            vim.keymap.set({ "n", "x" }, "<leader>ox", function() 
                opencode.select() 
            end, { desc = "Opencode: 动作选择" })
            
            -- Operator 模式
            vim.keymap.set({ "n", "x" }, "go", function() 
                return opencode.operator("@this ") 
            end, { desc = "Opencode: 范围操作", expr = true })
        end,
    },

    -- 状态栏
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup({
                options = { theme = 'auto' }
            })
        end
    },

    -- resizer
    {
        "simeji/winresizer",
        config = function()
            vim.g.winresizer_enable = 1
            vim.g.winresizer_gui_enable = 1
            vim.g.winresizer_vert_resize = 5   -- 垂直调整步长
            vim.g.winresizer_horiz_resize = 5  -- 水平调整步长
        end
    },

    -- buffline
    {
        'akinsho/bufferline.nvim',
        version = "*", -- 使用最新版本
        dependencies = 'nvim-tree/nvim-web-devicons',
        config = function()
            require('bufferline').setup({
                options = {
                    mode = "buffers",
                    separator_style = "slant", -- 或 "thick", "thin", "slope"
                    always_show_bufferline = true,
                    show_buffer_close_icons = true,
                    show_close_icon = false,
                    color_icons = true,
                    offsets = {
                        {
                            filetype = "NvimTree",
                            text = "File Explorer",
                            highlight = "Directory",
                            text_align = "center",
                        }
                    },
                    -- 鼠标支持
                    hover = {
                        enabled = true,
                        delay = 200,
                        reveal = {'close'}
                    },
                    close_command = "Bdelete %d",
                }
            })
            vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = '跳转到左边窗口' })
            vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = '跳转到右边窗口' })
            vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = '跳转到上边窗口' })
            vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = '跳转到下边窗口' })
            vim.keymap.set('n', '<A-h>', ':BufferLineCyclePrev<CR>', { desc = '上一个缓冲区' })
            vim.keymap.set('n', '<A-l>', ':BufferLineCycleNext<CR>', { desc = '下一个缓冲区' })
            vim.keymap.set('n', '<leader>w', ':Bdelete<CR>', { desc = '关闭缓冲区' })
        end
    },

    -- bdelete
    {
        'famiu/bufdelete.nvim',
        config = function()
            -- 基本配置即可
        end
    },

    -- lazy.nvim 配置
    {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
        require("toggleterm").setup({
        -- 基础配置
        size = 20,
        open_mapping = [[<c-\>]],
        hide_numbers = true,
        shade_filetypes = {},
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        persist_size = true,
        direction = "horizontal",
        close_on_exit = true,
        shell = vim.o.shell,
        
        -- 浮动终端配置
        float_opts = {
            border = "curved",
            winblend = 0,
            highlights = {
            border = "Normal",
            background = "Normal",
            },
        },
        })
        
        -- 自定义终端
        local Terminal = require("toggleterm.terminal").Terminal
        
        -- 浮动终端
        local float_term = Terminal:new({
        cmd = "cmd",
        direction = "float",
        hidden = true,
        })
        
        -- Lazygit 终端
        local lazygit = Terminal:new({
        cmd = "lazygit",
        direction = "float",
        hidden = true,
        on_open = function(term)
            vim.cmd("startinsert!")
        end,
        })
        
        -- Python 终端
        local python = Terminal:new({
        cmd = "python",
        direction = "horizontal",
        hidden = true,
        })
        
        -- gemini
        -- local gemini = Terminal:new({
        --     cmd = "gemini",
        --     direction = "float",
        --     hidden = true,
        -- })

        -- opencode
        -- local opencode_chat = Terminal:new({
        --     cmd = "opencode", -- 确保你已经在系统安装了 opencode cli
        --     direction = "float",
        --     hidden = true,
        --     float_opts = {
        --         border = "rounded",
        --     },
        --     -- 建议开启，这样在终端模式按 Esc 就能退出
        --     on_open = function(term)
        --         vim.cmd("startinsert!")
        --         -- 在这个终端里单独映射退出键，避免和一般的 shell 冲突
        --         -- vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<Esc>", "<C-\\><C-n>:q<CR>", {noremap = true, silent = true})


        -- 快捷键
        vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
        vim.keymap.set("n", "<leader>tf", function() float_term:toggle() end, { desc = "Float terminal" })
        vim.keymap.set("n", "<leader>tg", function() lazygit:toggle() end, { desc = "Lazygit" })
        vim.keymap.set("n", "<leader>tp", function() python:toggle() end, { desc = "Python REPL" })
        -- vim.keymap.set("n", "<leader>th", function() gemini:toggle() end, { desc = "gemini cli" })
        vim.keymap.set("n", "<leader>oo", function() opencode_chat:toggle() end, { desc = "Opencode Chat (ToggleTerm)" })
        
        -- 终端模式快捷键
        vim.keymap.set("t", "<leader><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
        vim.keymap.set("t", "<C-h>", "<Cmd>wincmd h<CR>", { desc = "Go left window" })
        vim.keymap.set("t", "<C-j>", "<Cmd>wincmd j<CR>", { desc = "Go down window" })
        vim.keymap.set("t", "<C-k>", "<Cmd>wincmd k<CR>", { desc = "Go up window" })
        vim.keymap.set("t", "<C-l>", "<Cmd>wincmd l<CR>", { desc = "Go right window" })
    end
    },

    -- 主题
    -- {
    --     "catppuccin/nvim",
    --     name = "catppuccin",
    --     priority = 1000,
    --     config = function()
    --         vim.cmd.colorscheme("catppuccin")
    --     end
    -- },
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("tokyonight-storm")
        end
    },

    -- LSP 相关插件
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        }
    },

    -- 补全引擎
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "hrsh7th/cmp-vsnip",
            "hrsh7th/vim-vsnip",
            "onsails/lspkind.nvim",
        }
    },

    -- Mason (LSP 安装管理器)
    {
        "williamboman/mason.nvim",
        config = true
    },

    -- 快速注释
    {
        "numToStr/Comment.nvim",
        config = function ()
            require("Comment").setup()
        end
    },

    -- which-key
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {

        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer本地键映射(which-key)",
            },
        },
    },

    -- gitsigns
    {
        "lewis6991/gitsigns.nvim",
        config = function ()
            require("gitsigns").setup({
                signs = {
                add          = { text = '┃' },
                change       = { text = '┃' },
                delete       = { text = '_' },
                topdelete    = { text = '‾' },
                changedelete = { text = '~' },
                untracked    = { text = '┆' },
                },
                -- 显示当前行代码作者
                current_line_blame = true,
            })
        end
    },

    -- git可视化
    {
        "rbong/vim-flog",
        lazy = true,
        cmd = { "Flog", "Flogsplit", "Floggit" },
        dependencies = {
            "tpope/vim-fugitive",
        },
    },
}

require("lazy").setup(plugins)

-- ==================== LSP 配置 ====================
vim.lsp.set_log_level("error")
local lspconfig = require('lspconfig')
local mason_lspconfig = require('mason-lspconfig')
local cmp_nvim_lsp = require('cmp_nvim_lsp')

local capabilities = cmp_nvim_lsp.default_capabilities()

-- 通用 LSP 配置
local on_attach = function(client, bufnr)
    local opts = { buffer = bufnr, silent = true }
    -- 核心：使用 Snacks Picker 替换原生 LSP 跳转
    vim.keymap.set('n', 'gd', function() Snacks.picker.lsp_definitions() end, opts)
    vim.keymap.set('n', 'gr', function() Snacks.picker.lsp_references() end, opts)
    vim.keymap.set('n', 'gi', function() Snacks.picker.lsp_implementations() end, opts)
    vim.keymap.set('n', '<leader>D', function() Snacks.picker.lsp_type_definitions() end, opts)
    
    -- 其他 LSP 功能保持原样
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format { async = true } end, opts)
    vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)
end

capabilities.textDocument.completion.completionItem.snippetSupport = true
capabilities.textDocument.completion.completionItem.resolveSupport = {
    properties = {
        'documentation',
        'detail',
        'additionalTextEdits',
    }
}

-- 自动安装的语言服务器列表
local servers = {
    'bashls',
    'clangd',
    'cssls',
    'dockerls',
    'html',
    'jsonls',
    'pyright',
    'rust_analyzer',
    'vimls',
    'yamlls'
}

-- 自动安装配置
mason_lspconfig.setup({
    ensure_installed = servers,
    automatic_installation = true,
})

-- 为每个语言服务器设置配置
for _, server in pairs(servers) do
    -- 创建或合并配置
    local config = vim.lsp.config[server] or {}
    
    -- 合并配置
    config = vim.tbl_deep_extend("force", config, {
        on_attach = on_attach,
        capabilities = capabilities,
    })
    
    -- 设置配置
    vim.lsp.config[server] = config
end

-- 启用所有配置的服务器
vim.lsp.enable(servers)

-- ==================== 补全配置 ====================
local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
    snippet = {
        expand = function(args)
            vim.fn["vsnip#anonymous"](args.body)
        end,
    },
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'vsnip' },
    }, {
        { name = 'buffer' },
        { name = 'path' }
    }),
    mapping = {
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }),
        ['<Tab>'] = cmp.mapping.select_next_item(),
        ['<S-Tab>'] = cmp.mapping.select_prev_item(),
    },
    formatting = {
        format = lspkind.cmp_format({
            with_text = true,
            maxwidth = 50,
            before = function(entry, vim_item)
                vim_item.menu = "[" .. string.upper(entry.source.name) .. "]"
                return vim_item
            end
        })
    },
})

-- 命令行补全
cmp.setup.cmdline(':', {
    sources = cmp.config.sources({
        { name = 'path' }
    }, {
        { name = 'cmdline' }
    })
})

cmp.setup.cmdline('/', {
    sources = {
        { name = 'buffer' }
    }
})

-- ==================== 其他配置 ====================

-- 禁用 netrw (使用 nvim-tree 替代)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- 应用颜色主题
-- vim.cmd.colorscheme("catppuccin")
-- neovide
vim.o.guifont = "Maple Mono NF CN:h12"
if vim.g.neovide then
    -- 丝滑的光标移动动画（配合 Snacks.scroll）
    vim.g.neovide_cursor_animation_length = 0.13
    vim.g.neovide_cursor_trail_size = 0.8
    -- 窗口浮动动画（让 Snacks Picker 弹出时更灵动）
    vim.g.neovide_floating_blur_amount_x = 2.0
    vim.g.neovide_floating_blur_amount_y = 2.0
end
