return {
	typos_lsp = {},
	bashls = {},
	asm_lsp = {},
	pylsp = {},
	marksman = {},
	phpactor = {},
	emmet_language_server = {},
	cssls = {},

	-- TODO: Verify if that's correct lsp config entry
	ts_ls = {
		settings = {
			typescript = {
				inlayHints = {
					includeInlayParameterNameHints = "all",
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
				}
			},
			javascript = {
				inlayHints = {
					includeInlayParameterNameHints = "all",
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
				}
			}
		}
	},



	rust_analyzer = {
		settings = {
			["rust-analyzer"] = {
				checkOnSave = {
					enable = true,
					command = "clippy",
					extraArgs = {
						"--",
						"-D", "clippy::all",

						"-D", "clippy::unwrap_used",
						"-D", "clippy::expect_used",
						"-D", "clippy::panic",
						"-D", "clippy::unimplemented",

						"-W", "clippy::pedantic",
						"-W", "clippy::nursery",

						"-W", "clippy::cargo",
						"-W", "clippy::todo",

						"-W", "clippy::let_and_return",

						"-A", "clippy::or_fun_call",
					},
				},
				cargo = {
					allFeatures = true,
					buildScripts = { enable = true },
				},
				procMacro = {
					enable = true,
					ignored = {
						["async-trait"] = { "async_trait" },
						["napi-derive"] = { "napi" },
					},
				},
				inlayHints = {
					bindingModeHints = { enable = false },
					chainingHints = { enable = true },
					closingBraceHints = { enable = true, minLines = 25 },
					parameterHints = { enable = true },
					typeHints = { enable = true },
				},
				diagnostics = {
					enable = true,
					experimental = {
						enable = true,
					}
				},
				completion = {
					autoimport = {
						insertQualifiedPath = true,
					},

					fullFunctionSignatures = {
						enable = true
					}
				}
			}
		}
	},

	glsl_analyzer = {
		cmd = { "glsl_analyzer" },
		filetypes = { "glsl", "vert", "tesc", "tese", "frag", "geom", "comp" },
		root_markers = { ".git", ".jj" },
	},

	clangd = {
		cmd = {
			"clangd",
			"--background-index",
			"--clang-tidy",
			"--header-insertion=iwyu",
			"--completion-style=detailed",
			"--function-arg-placeholders",
			"--fallback-style=llvm",
		},
		init_options = {
			usePlaceholders = true,
			completeUnimported = true,
			clangdFileStatus = true,
		},
	},


	pyright = {
		settings = {
			python = {
				analysis = {
					typeCheckingMode = "basic",
					autoSearchPaths = true,
					useLibraryCodeForTypes = true,
					diagnosticMode = "workspace",
				}
			}
		}
	},

	lua_ls = {
		settings = {
			Lua = {
				runtime = { version = "LuaJIT" },
				diagnostics = {
					globals = { "vim", "Mux" }
				},
				-- workspace = {
				-- 	library = vim.api.nvim_get_runtime_file("", true),
				-- 	checkThirdParty = false,
				-- },
				telemetry = { enable = false },
				hint = {
					enable = true,
					paramType = true,
					setType = false,
					paramName = "Disable",
					semicolon = "Disable",
					arrayIndex = "Disable",
				},
			}
		}
	},

	jsonls = {
		settings = {
			json = {
				schemas = function()
					return require("schemastore").json.schemas();
				end,
				validate = { enable = true },
			}
		}
	},

	yamlls = {
		settings = {
			yaml = {
				schemas = function()
					return require("schemastore").yaml.schemas();
				end,
				schemaStore = {
					enable = false,
					url = "",
				},
			}
		}
	},

	html = {
		filetypes = {
			"html",
			"htmx",
			"htmldjango",
			"php",
		}
	}
}
