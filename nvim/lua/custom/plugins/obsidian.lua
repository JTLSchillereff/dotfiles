local function obsidian_root(path)
	local dir = path

	if not dir or dir == '' then
		dir = vim.fn.getcwd()
	else
		dir = vim.fn.fnamemodify(dir, ':p')

		if vim.fn.isdirectory(dir) == 0 then
			dir = vim.fs.dirname(dir)
		end
	end

	local obsidian_dir = vim.fs.find('.obsidian', {
		path = dir,
		upward = true,
		type = 'directory',
	})[1]

	return obsidian_dir and vim.fs.dirname(obsidian_dir) or nil
end

local function current_obsidian_workspace()
	return obsidian_root(vim.api.nvim_buf_get_name(0)) or obsidian_root(vim.fn.getcwd())
end

local function load_obsidian_if_vault(path)
	if not obsidian_root(path) then
		return
	end

	vim.opt_local.conceallevel = 1
	require('lazy').load { plugins = { 'obsidian.nvim' } }
end

return {
	'obsidian-nvim/obsidian.nvim',
	version = '*',
	lazy = true,
	init = function()
		local group = vim.api.nvim_create_augroup('custom_obsidian_lazy_load', { clear = true })

		vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
			group = group,
			pattern = '*.md',
			callback = function(args)
				load_obsidian_if_vault(args.file)
			end,
		})

		vim.api.nvim_create_autocmd('VimEnter', {
			group = group,
			callback = function()
				local file = vim.api.nvim_buf_get_name(0)
				load_obsidian_if_vault(file ~= '' and file or vim.fn.getcwd())
			end,
		})

		vim.api.nvim_create_autocmd('DirChanged', {
			group = group,
			callback = function()
				load_obsidian_if_vault(vim.v.event.cwd or vim.fn.getcwd())
			end,
		})
	end,
	opts = {
		legacy_commands = false,
		workspaces = {
			{
				name = 'vault',
				path = current_obsidian_workspace,
			},
		},
		completion = {
			blink = true,
			min_chars = 2,
		},
		picker = {
			name = 'telescope.nvim',
		},
	},
}
