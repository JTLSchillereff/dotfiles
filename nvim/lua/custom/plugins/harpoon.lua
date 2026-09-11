return {
	{
		'ThePrimeagen/harpoon',
		branch = 'harpoon2',
		dependencies = { 'nvim-lua/plenary.nvim' },
		opts = {
			settings = {
				save_on_toggle = true,
				sync_on_ui_close = true,
			},
		},
		keys = function()
			local keys = {
				{
					'<leader>a',
					function()
						require('harpoon'):list():add()
					end,
					desc = 'Harpoon add file',
				},
				{
					'<leader>m',
					function()
						local harpoon = require 'harpoon'
						harpoon.ui:toggle_quick_menu(harpoon:list())
					end,
					desc = 'Harpoon menu',
				},
				{
					'<leader>[',
					function()
						require('harpoon'):list():prev()
					end,
					desc = 'Harpoon previous file',
				},
				{
					'<leader>]',
					function()
						require('harpoon'):list():next()
					end,
					desc = 'Harpoon next file',
				},
			}

			for i = 1, 5 do
				table.insert(keys, {
					'<leader>' .. i,
					function()
						require('harpoon'):list():select(i)
					end,
					desc = 'Harpoon file ' .. i,
				})
			end

			return keys
		end,
		config = function(_, opts)
			require('harpoon'):setup(opts)
		end,
	},
}
