local vim = vim

-- LEADER KEY AS SPACE
vim.g.mapleader = " "

local plugin_table = {
	-- file manager
	"https://github.com/stevearc/oil.nvim",

	-- TODO: replace with native fuzzy picker
	-- file picker 
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",

	"https://github.com/mluders/comfy-line-numbers.nvim",

	-- colorscheme
	"https://github.com/zenbones-theme/zenbones.nvim",
	"https://github.com/rktjmp/lush.nvim", -- runtime dep

	-- lsp
	"https://github.com/neovim/nvim-lspconfig",

	-- Compare to ~/.local/share/nvim/site/pack/core/opt for cleanup
}

-- LSP Table
local lsp_table = {
	--"lua_ls",
	--"ccls",
	--"rust_analyzer",
	--"tinymist",
}


-- DEFAULT TAB LENGTH WHEN NOT SPECIFIED PER-FILETYPE
local tab_len = 4

-- OPTIONS
vim.opt.tabstop = tab_len
vim.opt.shiftwidth = tab_len
vim.opt.mouse = "a"
vim.opt.scrolloff = 10

vim.opt.undofile = true -- Save undo history
vim.opt.confirm = true
vim.opt.swapfile = false
vim.opt.history = 10000 -- Store command line history

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.title = true
vim.opt.wrap = false
vim.opt.breakindent = true
vim.opt.cmdheight = 1      -- TODO: Find solution for showing important info without > 0
vim.opt.winborder = "rounded"
vim.opt.signcolumn = "yes" -- Useful only in combination with diagnostics
vim.opt.inccommand = "split"

vim.opt.wildmenu = true 
vim.opt.wildoptions = "fuzzy,pum"


-- KEYBINDS
vim.keymap.set("n", "<leader>r", "<cmd>source ~/.config/nvim/init.lua<CR>")
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")                        -- Clear search highlights
vim.keymap.set("n", "<leader>td", "<cmd>find TODO.md<CR>")                 -- Clear search highlights

vim.keymap.set("v", "<leader>$", "di$$<esc>hp", { desc = "wrap $selection$" }) -- arch highlights

vim.keymap.set("n", "<leader>M", "<cmd>w<CR><cmd>make<CR>", { desc = "Make Program" })
vim.keymap.set("n", "<leader>q", "<cmd>copen<CR>", { desc = "Open Quickfix list" })
vim.keymap.set("n", "[q", "<cmd>cn<CR>", { desc = "Go to next element in quicklist" })
vim.keymap.set("n", "]q", "<cmd>cp<CR>", { desc = "Go to previous element in quicklist" })
vim.keymap.set("n", "[d", function() vim.diagnostic.jump({count=-1}) end, { desc = "Go to previous Diagnostic Message" })
vim.keymap.set("n", "]d", function() vim.diagnostic.jump({count=1}) end, { desc = "Go to next Diagnostic Message" })

vim.keymap.set("n", "<leader>tw", function()
	vim.wo.wrap = not vim.wo.wrap
	vim.wo.linebreak = vim.wo.wrap

	if vim.wo.wrap then
		vim.notify("Wrap enabled")
	else
		vim.notify("Wrap disabled")
	end
end, { desc = "[T]oggle [W]rap" })


-- PLUGIN IMPORTS
vim.pack.add(plugin_table)

vim.cmd.colorscheme("zenbones")

-- LSP
--vim.lsp.enable(lsp_table)

vim.keymap.set("n", "<leader>lf", function()
	vim.lsp.buf.format()
	print("Document formatted!")
end, { desc = "[L]SP [F]ormat" })


-- OIL
require "oil".setup({
	default_file_explorer = true,
	columns = {
		"permissions",
		"size",
		"mtime",
	},
	constrain_cursor = "name",
	view_options = {
		show_hidden = false,
	},
})
vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open file explorer" })


-- TELESCOPE
local pickers = require "telescope.builtin"

-- Emacs horizontal movement
-- vim.keymap.set("n", "<leader>sp", pickers.builtin, { desc = "[S]earch Builtin [P]ickers", })
vim.keymap.set("n", "<leader><leader>", pickers.buffers, { desc = "[S]earch Buffers", })
vim.keymap.set("n", "<leader>sf", pickers.find_files, { desc = "[S]earch [F]iles", })
vim.keymap.set("n", "<leader>sw", pickers.grep_string, { desc = "[S]earch Current [W]ord", })
vim.keymap.set("n", "<leader>sg", pickers.live_grep, { desc = "[S]earch by [G]rep", })
vim.keymap.set("n", "<leader>sr", pickers.resume, { desc = "[S]earch [R]esume", })

vim.keymap.set("n", "<leader>sh", pickers.help_tags, { desc = "[S]earch [H]elp", })
vim.keymap.set("n", "<leader>sm", pickers.man_pages, { desc = "[S]earch [M]anuals", })

-- CUSTOM CWD
vim.keymap.set("n", "<leader>mfa", function() pickers.find_files({ cwd = "~/MD/active" }) end,
	{ desc = "[M]arkdown [F]iles [A]ctive", })
vim.keymap.set("n", "<leader>mga", function() pickers.live_grep({ cwd = "~/MD/active" }) end,
	{ desc = "[M]arkdown [G]rep [A]ctive", })
vim.keymap.set("n", "<leader>mfr", function() pickers.find_files({ cwd = "~/MD/archive" }) end,
	{ desc = "[M]arkdown [F]iles a[R]chived", })
vim.keymap.set("n", "<leader>mgr", function() pickers.live_grep({ cwd = "~/MD/archive" }) end,
	{ desc = "[M]arkdown [G]rep a[R]chived", })


require "comfy-line-numbers".setup()
