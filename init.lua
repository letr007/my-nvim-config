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
            local treesitter = require("nvim-treesitter")
            treesitter.setup({
                highlight = { enable = true }
            })
            treesitter.install { 'c', 'cpp', 'python' }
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
            require("nvim-tree").setup()
            vim.keymap.set('n', '<leader>t', ':NvimTreeToggle<CR>', { silent = true })
        end
    },
    -- snacks
    {
        "folke/snacks.nvim",
        priority = 1000,
        opts = {
            lazygit = {
                enabled = true,
                configure = true,
            },
            animate = {
                enabled = true,
            },
            picker = {
                enabled = true,
            },
            dashboard = {
                sections = {
                    { section = "header" },
                    { section = "keys", gap = 1, padding = 1 },
                    { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                    { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                    {
                    pane = 2,
                    icon = " ",
                    title = "Git Status",
                    section = "terminal",
                    enabled = function()
                        return Snacks.git.get_root() ~= nil
                    end,
                    cmd = "git status --short --branch --renames",
                    height = 5,
                    padding = 1,
                    ttl = 5 * 60,
                    indent = 3,
                    },
                    { section = "startup" },
                },
                }
        },
    },
    -- 多光标    
    {
    "brenton-leighton/multiple-cursors.nvim",
    version = "*",  -- Use the latest tagged version
    opts = {},  -- This causes the plugin setup function to be called
    keys = {
        {"<C-j>", "<Cmd>MultipleCursorsAddDown<CR>", mode = {"n", "x"}, desc = "Add cursor and move down"},
        {"<C-k>", "<Cmd>MultipleCursorsAddUp<CR>", mode = {"n", "x"}, desc = "Add cursor and move up"},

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

    -- telescope
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = {
            'nvim-lua/plenary.nvim',
            -- 可选：扩展插件
            'nvim-telescope/telescope-ui-select.nvim',
        },
        config = function()
            require('telescope').setup({ defaults = { preview = { treesitter = false } } })
            require('telescope').load_extension('ui-select')
            local builtin = require('telescope.builtin')
            vim.keymap.set('n', '<leader>ff', builtin.find_files)
            vim.keymap.set('n', '<leader>fg', builtin.live_grep)
            vim.keymap.set('n', '<leader>fb', builtin.buffers)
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
        local gemini = Terminal:new({
            cmd = "gemini",
            direction = "float",
            hidden = true,
        })

        -- 快捷键
        vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
        vim.keymap.set("n", "<leader>tf", function() float_term:toggle() end, { desc = "Float terminal" })
        vim.keymap.set("n", "<leader>tg", function() lazygit:toggle() end, { desc = "Lazygit" })
        vim.keymap.set("n", "<leader>tp", function() python:toggle() end, { desc = "Python REPL" })
        vim.keymap.set("n", "<leader>th", function() gemini:toggle() end, { desc = "gemini cli" })
        
        -- 终端模式快捷键
        vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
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
    }

    -- AI 
    --{
    --"yetone/avante.nvim",
    ---- 如果您想从源代码构建，请执行 `make BUILD_FROM_SOURCE=true`
    ---- ⚠️ 一定要加上这一行配置！！！！！
    --build = vim.fn.has("win32") ~= 0
    --    and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
    --    or "make",
    --event = "VeryLazy",
    --version = false, -- 永远不要将此值设置为 "*"！永远不要！
    -----@module 'avante'
    -----@type avante.Config
    --opts = {
    --    -- 在此处添加任何选项
    --    -- 例如
    --    provider = "openai",
    --    providers = {
    --        openai = {
    --            endpoint = "https://api.deepseek.com/v1/",
    --            model = "deepseek-chat",
    --            timeout = 60000,  -- 可适当延长
    --            extra_request_body = {
    --                temperature = 0.7,
    --                max_tokens = 4096,
    --                top_p = 0.95,
    --                frequency_penalty = 0.0,
    --                presence_penalty = 0.0,
    --                stream = true,  -- 如果插件支持流式响应
    --            },
    --        }
    --    },
    --},
    --dependencies = {
    --    "nvim-lua/plenary.nvim",
    --    "MunifTanjim/nui.nvim",
    --    --- 以下依赖项是可选的，
    --    "echasnovski/mini.pick", -- 用于文件选择器提供者 mini.pick
    --    "nvim-telescope/telescope.nvim", -- 用于文件选择器提供者 telescope
    --    "hrsh7th/nvim-cmp", -- avante 命令和提及的自动完成
    --    "ibhagwan/fzf-lua", -- 用于文件选择器提供者 fzf
    --    "nvim-tree/nvim-web-devicons", -- 或 echasnovski/mini.icons
    --    "zbirenbaum/copilot.lua", -- 用于 providers='copilot'
    --    {
    --    -- 支持图像粘贴
    --    "HakonHarnes/img-clip.nvim",
    --    event = "VeryLazy",
    --    opts = {
    --        -- 推荐设置
    --        default = {
    --        embed_image_as_base64 = false,
    --        prompt_for_file_name = false,
    --        drag_and_drop = {
    --            insert_mode = true,
    --        },
    --        -- Windows 用户必需
    --        use_absolute_path = true,
    --        },
    --    },
    --    },
    --    {
    --    -- 如果您有 lazy=true，请确保正确设置
    --    'MeanderingProgrammer/render-markdown.nvim',
    --    opts = {
    --        file_types = { "markdown", "Avante" },
    --    },
    --    ft = { "markdown", "Avante" },
    --    },
    --},
    --}
}

require("lazy").setup(plugins)

-- ==================== LSP 配置 ====================
local lspconfig = require('lspconfig')
local mason_lspconfig = require('mason-lspconfig')
local cmp_nvim_lsp = require('cmp_nvim_lsp')

-- 通用 LSP 配置
local on_attach = function(client, bufnr)
    -- 快捷键配置
    local opts = { buffer = bufnr, silent = true }
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<leader>D', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format { async = true } end, opts)
end

-- 增强的 LSP 能力配置
local capabilities = cmp_nvim_lsp.default_capabilities()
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
