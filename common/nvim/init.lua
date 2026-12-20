local vim = vim

-- LEADER KEY AS SPACE
vim.g.mapleader = " "

local plugin_table = {
	-- file manager
	"https://github.com/stevearc/oil.nvim",

	-- file picker 
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",

	-- Compare to ~/.local/share/nvim/site/pack/core/opt for cleanup
}


-- DEFAULT TAB LENGTH WHEN NOT SPECIFIED PER-FILETYPE
local tab_len = 4

-- OPTIONS
vim.opt.expandtab = true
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
vim.opt.cmdheight = 1
vim.opt.showmode = false
vim.opt.winborder = "none"
vim.opt.signcolumn = "no" -- Useful only in combination with diagnostics
vim.opt.inccommand = "split"

-- COLORS: Neovim's default scheme, with cyan and blue turned into plain foreground.
-- Palette values from src/nvim/highlight_group.c.
local function plain_cyan_and_blue()
	local function get(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
	local fg, grey = get("Normal").fg, get("Visual").bg
	if not fg then return end
	local drop = {
		[0x8cf8f7] = true, [0x007373] = true, -- NvimLightCyan, NvimDarkCyan
		[0xa6dbff] = true, [0x004c73] = true, -- NvimLightBlue, NvimDarkBlue
	}
	for name, def in pairs(vim.api.nvim_get_hl(0, {})) do
		if not def.link and (drop[def.fg] or drop[def.bg] or drop[def.sp]) then
			if drop[def.fg] then def.fg, def.ctermfg = fg, nil end
			if drop[def.sp] then def.sp = fg end
			if drop[def.bg] then def.bg, def.ctermbg, def.bold = grey, nil, true end -- DiffText
			vim.api.nvim_set_hl(0, name, def)
		end
	end
end
vim.api.nvim_create_autocmd("ColorScheme", { callback = plain_cyan_and_blue })
vim.cmd.colorscheme("default")

-- KEYBINDS
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>") -- Clear search highlights

vim.keymap.set("n", "<leader>M", "<cmd>w<CR><cmd>make<CR>", { desc = "Make Program" })
vim.keymap.set("n", "<leader>q", "<cmd>copen<CR>", { desc = "Open Quickfix list" })
vim.api.nvim_create_autocmd("QuickFixCmdPost", { pattern = "make", command = "cwindow" })
--vim.keymap.set("n", "[q", "<cmd>cn<CR>", { desc = "Go to next element in quicklist" })
--vim.keymap.set("n", "]q", "<cmd>cp<CR>", { desc = "Go to previous element in quicklist" })
--vim.keymap.set("n", "[d", function() vim.diagnostic.jump({count=-1}) end, { desc = "Go to previous Diagnostic Message" })
--vim.keymap.set("n", "]d", function() vim.diagnostic.jump({count=1}) end, { desc = "Go to next Diagnostic Message" })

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

vim.keymap.set("n", "<leader><leader>", pickers.buffers, { desc = "[S]earch Buffers", })
vim.keymap.set("n", "<leader>sf", pickers.find_files, { desc = "[S]earch [F]iles", })
vim.keymap.set("n", "<leader>sw", pickers.grep_string, { desc = "[S]earch Current [W]ord", })
vim.keymap.set("n", "<leader>sg", pickers.live_grep, { desc = "[S]earch by [G]rep", }) -- needs ripgrep
vim.keymap.set("n", "<leader>sr", pickers.resume, { desc = "[S]earch [R]esume", })

vim.keymap.set("n", "<leader>sh", pickers.help_tags, { desc = "[S]earch [H]elp", })
vim.keymap.set("n", "<leader>sm", pickers.man_pages, { desc = "[S]earch [M]anuals", })

-- CUSTOM CWD for markdown notes
vim.keymap.set("n", "<leader>mfa", function() pickers.find_files({ cwd = "~/MD/active" }) end,
	{ desc = "[M]arkdown [F]iles [A]ctive", })
vim.keymap.set("n", "<leader>mga", function() pickers.live_grep({ cwd = "~/MD/active" }) end,
	{ desc = "[M]arkdown [G]rep [A]ctive", })
vim.keymap.set("n", "<leader>mfr", function() pickers.find_files({ cwd = "~/MD/archive" }) end,
	{ desc = "[M]arkdown [F]iles a[R]chived", })
vim.keymap.set("n", "<leader>mgr", function() pickers.live_grep({ cwd = "~/MD/archive" }) end,
	{ desc = "[M]arkdown [G]rep a[R]chived", })
