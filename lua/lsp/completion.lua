local border = "none";

local ai_completion = false;
local model = "qwen2.5-coder-7b";
local ai_completions_count = 1;

local sources = { "lsp", "path", "buffer", "env", "dictionary", "thesaurus", "latex" };

local cmp = require("blink.cmp");
cmp.build():pwait();

-- TODO: Remove when blink-cmp-latex finally starts supporting blink v2
package.loaded["blink.cmp.lib.async"] = (function()
	local task = require("blink.lib.task")
	task.empty = task.resolve
	task.on_completion = task.on_resolve
	task.on_failure = task.on_reject
	task.task = task
	return task
end)()

if ai_completion then
	table.insert(sources, "minuet")
	require("minuet").setup({
		provider = "openai_fim_compatible",
		n_completions = ai_completions_count,
		context_window = 8192,
		context_ratio = 0.65,
		provider_options = {
			openai_fim_compatible = {
				api_key = function()
					return "lm-studio"
				end,
				name = "LMStudio",
				end_point = "http://localhost:1234/v1/completions",
				model = model,
				optional = {
					max_tokens = 64,
					top_p = 0.9,
					temperature = 0.0,
					-- stop = { "<|endoftext|>", "<|file_sep|>", "<|fim_pad|>" },
				},
			},
		},
	})
end

cmp.setup({
	keymap = require("keybinds").blink,

	appearance = {
		use_nvim_cmp_as_default = true,
		nerd_font_variant = "mono",
	},

	fuzzy = { implementation = "prefer_rust_with_warning" },

	snippets = { preset = "default" },

	signature = {
		enabled = true,
		window  = { border = border },
	},

	completion = {
		trigger = {
			show_on_keyword                      = true,
			show_on_trigger_character            = true,
			show_on_accept_on_trigger_character  = true,
			show_on_backspace_after_insert_enter = true,
		},

		accept = { auto_brackets = { enabled = true } },

		list = {
			selection = { preselect = true, auto_insert = false },
			cycle = { from_bottom = true, from_top = true },
		},

		ghost_text = { enabled = true },
		menu = {
			enabled            = true,
			auto_show          = true,
			min_width          = 10,
			max_height         = 18,
			border             = border,
			direction_priority = { "s", "n" },
			draw               = {
				gap     = 1,
				padding = 1,
				columns = {
					{ "kind_icon" },
					{ "label" },
				},
			},
		},

		documentation = {
			auto_show               = true,
			auto_show_delay_ms      = 200,
			treesitter_highlighting = true,
			window                  = { border = border },
		},

		keyword = { range = "prefix" },
	},


	sources = {
		default = sources,

		providers = {
			lsp = {
				name = "LSP",
				module = "blink.cmp.sources.lsp",
				score_offset = 90,
				min_keyword_length = 0,
				max_items = 40,
			},

			path = {
				name = "Path",
				module = "blink.cmp.sources.path",
				score_offset = 50,
			},

			buffer = {
				score_offset = 25,
				min_keyword_length = 3,
				max_items = 20,
				opts = {
					get_bufnrs = function()
						local bufs = vim.fn.getbufinfo({ buflisted = 1 })
						table.sort(bufs, function(a, b)
							return a.lastused > b.lastused
						end)

						local result = {}
						for i, buf in ipairs(bufs) do
							if i > 10 then break end
							table.insert(result, buf.bufnr)
						end

						return result
					end,
				},
			},

			env = {
				name = "env",
				module = "blink-cmp-env",
				score_offset = 30,
				min_keyword_length = 1,
				opts = {
					item_kind = require("blink.cmp.types").CompletionItemKind.Variable,
					show_braces = false,
					show_documentation_window = true,
				},
			},

			latex = {
				name = "Latex",
				module = "blink-cmp-latex",
				score_offset = 85,
				opts = {
					insert_command = true,
				},
			},

			thesaurus = {
				name = "blink-cmp-words",
				module = "blink-cmp-words.thesaurus",
				min_keyword_length = 4,
				max_items = 4,
				async = true,
				opts = {
					score_offset = 0,
					definition_pointers = { "!", "&", "^" },
				},
			},

			dictionary = {
				name = "blink-cmp-words",
				module = "blink-cmp-words.dictionary",
				min_keyword_length = 4,
				max_items = 4,
				async = true,
				opts = {
					score_offset = 0,
					definition_pointers = { "!", "&", "^" },
				},
			},

			minuet = {
				name = "minuet",
				module = "minuet.blink",
				max_items = ai_completions_count,
				async = true,
				timeout_ms = 5000,
				score_offset = 100,
			},

		},
	},
})
