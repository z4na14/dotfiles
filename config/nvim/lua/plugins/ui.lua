-- Bar colors come from the colorscheme itself: bufferline reads the
-- scheme's TabLine* groups instead of hardcoding colors.
return {

	-- Tab for open files
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",

		opts = {
			options = {
				mode = "buffers",
				always_show_bufferline = true,
				show_buffer_close_icons = false,
				show_close_icon = false,
				separator_style = "thin",
				tab_size = 18,
				padding = 2,
				color_icons = true,
			},

			highlights = {
				fill = { bg = { attribute = "bg", highlight = "TabLineFill" } },

				background = {
					bg = { attribute = "bg", highlight = "TabLine" },
					fg = { attribute = "fg", highlight = "TabLine" },
				},

				buffer_visible = {
					bg = { attribute = "bg", highlight = "TabLine" },
					fg = { attribute = "fg", highlight = "TabLineSel" },
					bold = true,
				},
				buffer_selected = {
					bg = { attribute = "bg", highlight = "TabLineSel" },
					fg = { attribute = "fg", highlight = "TabLineSel" },
					bold = true,
				},

				-- these are what actually control the icon patch
				-- omit fg here so each filetype's own icon color is kept,
				-- only bg is taken from the current tab
				diagnostic_selected = { bg = { attribute = "bg", highlight = "TabLineSel" } },
				diagnostic_visible = { bg = { attribute = "bg", highlight = "TabLine" } },
				hint_selected = { bg = { attribute = "bg", highlight = "TabLineSel" } },
				hint_visible = { bg = { attribute = "bg", highlight = "TabLine" } },
				info_selected = { bg = { attribute = "bg", highlight = "TabLineSel" } },
				info_visible = { bg = { attribute = "bg", highlight = "TabLine" } },
				warning_selected = { bg = { attribute = "bg", highlight = "TabLineSel" } },
				warning_visible = { bg = { attribute = "bg", highlight = "TabLine" } },
				error_selected = { bg = { attribute = "bg", highlight = "TabLineSel" } },
				error_visible = { bg = { attribute = "bg", highlight = "TabLine" } },
			},
		},
	},


	-- File fuzzy finder
	{
		'nvim-telescope/telescope.nvim',
		version = '*',

		dependencies = {
			'nvim-lua/plenary.nvim',
			-- optional but recommended
			{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
		},

		keys = {
			{ '<leader>ff', function() require('telescope.builtin').find_files() end, desc = 'Telescope find files' },
			{ '<leader>fg', function() require('telescope.builtin').live_grep() end,  desc = 'Telescope live grep' },
			{ '<leader>fb', function() require('telescope.builtin').buffers() end,    desc = 'Telescope buffers' },
			{ '<leader>fh', function() require('telescope.builtin').help_tags() end,  desc = 'Telescope help tags' },
		},
	},


	-- Lower bar
	{
		"nvim-lualine/lualine.nvim",
		opts = {
			theme = "auto",
			extensions = { "neo-tree" },
		},
	},


	-- Git integration
	{
		"lewis6991/gitsigns.nvim",

		event = { "BufReadPre", "BufNewFile" },

		opts = {
			on_attach = function(buffer)
				local gs = package.loaded.gitsigns

				-- Preview diff (floating window / inline)
				vim.keymap.set("n", "<leader>gp", gs.preview_hunk, { buffer = buffer, desc = "Preview Hunk Diff" })
				vim.keymap.set("n", "<leader>gi", gs.preview_hunk_inline,
					{ buffer = buffer, desc = "Toggle Inline Hunk Diff" })

				-- Restore / Revert hunk under cursor
				vim.keymap.set("n", "<leader>gr", gs.reset_hunk, { buffer = buffer, desc = "Reset/Restore Hunk" })

				-- Restore selected visual lines
				vim.keymap.set("v", "<leader>gr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, { buffer = buffer, desc = "Reset/Restore Selected Lines" })
			end,
		},
	},


	-- File explorer
	{
		"nvim-neo-tree/neo-tree.nvim",

		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},

		lazy = false, -- neo-tree will lazily load itself
		cmd = "Neotree",

		keys = {
			{ "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Toggle file explorer (Neo-tree)" },
		},

		opts = {
			close_if_last_window = true,
			filesystem = {
				follow_current_file = { enabled = true },
				use_libuv_file_watcher = true,
				filtered_items = {
					visible = false,
					hide_dotfiles = false,
					hide_gitignored = true,
				},
			},
		},

		window = {
			width = 30,
			mappings = {
				["<CR>"] = "open",
			}
		},
	},


	-- Binding looker
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},


	-- CMDLine replacement
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		opts = {
			-- add any options here
		},
		dependencies = {
			-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
			"MunifTanjim/nui.nvim",
		}
	}

}
