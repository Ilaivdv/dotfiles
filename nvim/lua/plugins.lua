vim.pack.add({
	-- Lsp
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/saghen/blink.lib" },
	{ src = "https://github.com/saghen/blink.cmp" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },

	-- Aesthetic
	{ src = "https://github.com/rachartier/tiny-cmdline.nvim" },
	{ src = "https://github.com/nvim-mini/mini.icons" },
	{ src = "https://github.com/nvim-mini/mini.notify" },
	{ src = "https://github.com/nvim-mini/mini.indentscope" },
	{ src = "https://github.com/OXY2DEV/markview.nvim" },

	-- Colorschemes
	{ src = "https://github.com/catppuccin/nvim" },
	{ src = "https://github.com/folke/tokyonight.nvim" },
	{ src = "https://github.com/rebelot/kanagawa.nvim" },
	{ src = "https://github.com/shaunsingh/nord.nvim" },
	{ src = "https://github.com/ellisonleao/gruvbox.nvim" },
	{ src = "https://github.com/sainnhe/gruvbox-material" },
	{ src = "https://github.com/vague-theme/vague.nvim" },
	{ src = "https://github.com/rose-pine/neovim" },

	-- Utility
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = 'https://github.com/nvim-mini/mini.statusline',         version = 'stable' },
	{ src = "https://github.com/nvim-mini/mini.pick" },
	{ src = "https://github.com/nvim-mini/mini.pairs" },
	{ src = "https://github.com/nvim-mini/mini.diff" },
	{ src = "https://github.com/nvim-mini/mini-git" },
	{ src = "https://github.com/nvim-mini/mini.surround" },
	{ src = "https://github.com/nvim-mini/mini.ai" },
	{ src = "https://github.com/nvim-mini/mini.comment" },
	{ src = "https://github.com/nvim-mini/mini.clue" },
	{ src = "https://github.com/brenoprata10/nvim-highlight-colors" },
	{ src = "https://github.com/brianhuster/live-preview.nvim" },
	{ src = "https://github.com/christoomey/vim-tmux-navigator" },
	{ src = "https://github.com/vimpostor/vim-tpipeline",           event = "VeryLazy" },
	{ src = "https://github.com/folke/flash.nvim" },
	{ src = "https://github.com/Wansmer/treesj" },
	{ src = "https://github.com/mrcjkb/rustaceanvim" },

	-- Extra
	{ src = "https://github.com/Diogo-ss/42-header.nvim" },
})

-- Autosave and load view (folds) of current buffer
vim.api.nvim_create_autocmd({ "BufWinLeave" }, {
	pattern = { "*.*" },
	desc = "save view (folds), when closing file",
	command = "mkview",
})

vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
	pattern = { "*.*" },
	desc = "load view (folds), when opening file",
	command = "silent! loadview"
})

-- Auto-resize splits
vim.api.nvim_create_autocmd("VimResized", {
	group = vim.api.nvim_create_augroup("UserConfig", {}),
	callback = function()
		vim.cmd("tabdo wincmd =")
	end,
})

-- Show colorcolumn only if cursor is over line limit
function set_line_limit(max_line)
	vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
		callback = function()
			local cursor_pos = vim.api.nvim_win_get_cursor(0)[2] + 1
			if cursor_pos >= max_line then vim.o.colorcolumn = tostring(max_line) else vim.o.colorcolumn = "" end
		end,
	})
end

require("mason").setup()
require("vim._core.ui2").enable({ msg = { targets = "msg" } })
require("tiny-cmdline").setup()
require("markview").setup()
require("flash").setup()
require("oil").setup({
	view_options = { show_hidden = true },
	keymaps = { ["<BS>"] = { "actions.parent", mode = "n" } }
})
require("treesj").setup()
require("nvim-highlight-colors").setup({})

-- Mini
require("mini.icons").setup()
require("mini.diff").setup()
require("mini.git").setup()

require("mini.statusline").setup({
	function()
		local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
		local git           = MiniStatusline.section_git({ trunc_width = 40 })
		local diff          = MiniStatusline.section_diff({ trunc_width = 75 })
		local diagnostics   = MiniStatusline.section_diagnostics({ trunc_width = 75 })
		local lsp           = MiniStatusline.section_lsp({ trunc_width = 75 })
		local filename      = MiniStatusline.section_filename({ trunc_width = 140 })
		local fileinfo      = MiniStatusline.section_fileinfo({ trunc_width = 120 })
		local location      = MiniStatusline.section_location({ trunc_width = 75 })
		local search        = MiniStatusline.section_searchcount({ trunc_width = 75 })

		return MiniStatusline.combine_groups({
			{ hl = mode_hl,                 strings = { mode } },
			{ hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, lsp } },
			'%<', -- Mark general truncate point
			{ hl = 'MiniStatuslineFilename', strings = { filename } },
			'%=', -- End left alignment
			{ hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
			{ hl = mode_hl,                  strings = { search, location } },
		})
	end
})

require("mini.notify").setup({ lsp_progress = { enable = false } })
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.ai").setup()
require("mini.comment").setup()

local width = math.floor(0.618 * vim.o.columns)
require("mini.pick").setup({
	options = { content_from_bottom = true },
	window = {
		config = {
			anchor = "NW",
			height = 20,
			width = width,
			row = 0,
			col = math.floor(0.5 * (vim.o.columns - width))
		}
	}
})

local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		{ mode = { "n", "x" }, keys = "<Leader>" },
		{ mode = "n",          keys = "[" },
		{ mode = "n",          keys = "]" },
		{ mode = "i",          keys = "<C-x>" },
		{ mode = { "n", "x" }, keys = "g" },
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },
		{ mode = "n",          keys = "<C-w>" },
		{ mode = { "n", "x" }, keys = "z" },
		{ mode = { "n", "x" }, keys = "s" },
	},
	clues = {
		-- Enhance this by adding descriptions for <Leader> mapping groups
		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
	window = { delay = 250 }
})

require("mini.indentscope").setup({
	draw = {
		delay = 30,
		animation = require("mini.indentscope").gen_animation.linear({ duration = 10 })
	},
	symbol = "▏",
})

-- Lsp
require("nvim-treesitter").setup({
	main = "nvim-treesitter.configs",
	branch = "master",
	opts = {
		ensure_installed = {
			"bash",
			"markdown",
			"markdown_inline",
			"python",
			"rust",
		},
		auto_install = true,
		highlight = {
			enable = true,
			additional_vim_regex_highlighting = { "markdown" },
		},
	},
})

local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({ keymap = { preset = "enter" } })
