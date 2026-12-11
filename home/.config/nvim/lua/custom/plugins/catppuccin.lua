-- Catppuccin, installed but not enabled. Loaded at startup rather than lazily
-- so every variant shows up in :colorscheme completion and the Telescope
-- picker. The active scheme is still tokyonight-night, set in init.lua.
return {
	{
		'catppuccin/nvim',
		name = 'catppuccin',
		lazy = false,
		priority = 1000,
	},
}
