return {
	'okuuva/auto-save.nvim',
	event = { 'InsertLeave', 'TextChanged' },
	opts = {},
	keys = {
		{ '<leader>ta', '<cmd>ASToggle<cr>', desc = '[T]oggle [A]uto-save' },
	},
}
