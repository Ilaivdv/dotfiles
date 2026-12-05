vim.o.tabstop = 2
vim.opt_local.textwidth = 80
set_line_limit(80)

vim.lsp.config("clang", {
	cmd = { "clangd", "--header-insertion=never" },
	filetypes = { "c", "h", "cpp", "hpp" },
	root_markers = { ".clangd", "compile_commands.json" },
})

vim.lsp.enable("clang")
