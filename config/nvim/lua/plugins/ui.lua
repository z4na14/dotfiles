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

			-- Reference the scheme's own BufferLine groups so the icon
			-- patches use exactly the same background as their tab.
			highlights = {
				fill = { bg = { attribute = "bg", highlight = "BufferLineFill" } },

				background = {
					bg = { attribute = "bg", highlight = "BufferLineBackground" },
					fg = { attribute = "fg", highlight = "BufferLineBackground" },
				},

				buffer_visible = {
					bg = { attribute = "bg", highlight = "BufferLineBufferVisible" },
					fg = { attribute = "fg", highlight = "BufferLineBufferVisible" },
				},
				buffer_selected = {
					bg = { attribute = "bg", highlight = "BufferLineBufferSelected" },
					fg = { attribute = "fg", highlight = "BufferLineBufferSelected" },
					bold = true,
				},

				diagnostic_selected = { bg = { attribute = "bg", highlight = "BufferLineBufferSelected" } },
				diagnostic_visible = { bg = { attribute = "bg", highlight = "BufferLineBufferVisible" } },
				hint_selected = { bg = { attribute = "bg", highlight = "BufferLineBufferSelected" } },
				hint_visible = { bg = { attribute = "bg", highlight = "BufferLineBufferVisible" } },
				info_selected = { bg = { attribute = "bg", highlight = "BufferLineBufferSelected" } },
				info_visible = { bg = { attribute = "bg", highlight = "BufferLineBufferVisible" } },
				warning_selected = { bg = { attribute = "bg", highlight = "BufferLineBufferSelected" } },
				warning_visible = { bg = { attribute = "bg", highlight = "BufferLineBufferVisible" } },
				error_selected = { bg = { attribute = "bg", highlight = "BufferLineBufferSelected" } },
				error_visible = { bg = { attribute = "bg", highlight = "BufferLineBufferVisible" } },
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
