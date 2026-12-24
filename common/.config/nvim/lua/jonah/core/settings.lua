vim.opt.guicursor = ""

-- line numbering
vim.opt.nu = true
vim.opt.relativenumber = false

-- indenting
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

-- highlight the current line number
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

-- line wrap sucks
vim.opt.wrap = false

-- Set clipboard to system clipboard
vim.opt.clipboard = "unnamedplus"

-- Reload buffers changed on disk by external tools/agents
vim.opt.autoread = true
vim.opt.updatetime = 500

local live_reload_group = vim.api.nvim_create_augroup("LiveReload", { clear = true })
vim.api.nvim_create_autocmd(
	{ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI", "TermClose" },
	{
		group = live_reload_group,
		callback = function()
			vim.cmd("silent! checktime")
		end,
	}
)
