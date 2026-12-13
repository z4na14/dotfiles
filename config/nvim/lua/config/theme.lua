-- Matugen supplies the colorscheme; only the editor background is cleared so
-- the terminal shows through.
local function clear_background()
	vim.cmd([[
	  highlight Normal guibg=none
	  highlight NonText guibg=none
	  highlight Normal ctermbg=none
	  highlight NonText ctermbg=none
	  highlight NoiceCmdline guibg=none
	  highlight NoiceCmdlinePopup guibg=none
	  highlight NoiceCmdlinePopupBorder guibg=none
	  highlight NoiceCmdlinePopupBorderSearch guibg=none
	]])
end

clear_background()

-- Matugen loads its palette asynchronously (and again on reload), each time
-- re-applying the colorscheme, so clear the background again afterwards.
vim.api.nvim_create_autocmd("ColorScheme", { callback = clear_background })
