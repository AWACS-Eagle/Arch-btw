return {
	'neovim/nvim-lspconfig',
	dependencies = {
		'williamboman/mason.nvim',
		'williamboman/mason-lspconfig.nvim',
		-- Autocompletion
		'hrsh7th/nvim-cmp',
		'hrsh7th/cmp-buffer',
		'hrsh7th/cmp-path',
		'saadparwaiz1/cmp_luasnip',
		'hrsh7th/cmp-nvim-lsp',
		'hrsh7th/cmp-nvim-lua',
		'L3MON4D3/LuaSnip',
		'rafamadriz/friendly-snippets',
	},
	config = function()
		local autoformat_filetypes = {
			"lua",
		}
		-- create a keamap for vim.lsp.buf.implementation
		vim.api.nvim_create_autocmd('LspAttach', {
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				if not client then return end
				if vim.tbl_contains(autoformat_filetypes, vim.bo.filetype) then
					vim.api.nvim_create_autocmd("BufWritePre", {
						buffer = args.buf,
						callback = function()
							vim.lsp.buf.format({
								formatting_otpions = { tabSize = 4, insertSpaces = true },
								bufnr = args.buf,
								id = client.id
							})
						end
					})
				end
			end
		})

		-- Add borders to floating windows
		vim.lsp.buf.hover({ border = 'rounded' })
		vim.lsp.buf.signature_help({ border = 'rounded' })

		-- Configure error/warnings interface
		vim.diagnostic.config({
			virtual_text = true,
			severity_sort = true,
			float = {
				style = 'minimal',
				border = 'rounded',
				header = '',
				prefix = '',
			},
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = '󰬅',
					[vim.diagnostic.severity.WARN] = '',
					[vim.diagnostic.severity.HINT] = '',
					[vim.diagnostic.severity.INFO] = '󰋼',
				},
			},
		})

		-- Add cmp_nvim_lsp capabilities settings to lspconfig
		-- This should be executed before you configure any language server
		vim.lsp.config('*', {
			capabilties = require('cmp_nvim_lsp').default_capabilities()
		})

		vim.lsp.enable({ 'lua_ls' })

		-- This is where you enable features that only work
		-- if there is a language server active in the file
		vim.api.nvim_create_autocmd('LspAttach', {
			callback = function(event)
				local client = vim.lsp.get_client_by_id(event.data.client_id)
				local opts = { buffer = event.buf }

				vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
				vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
				vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
				vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
				vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
				vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
				vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
				vim.keymap.set('n', 'gl', '<cmd>lua vim.diagnostic.open_float()<cr>', opts)
				vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
				vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
				vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
			end,
		})

		require('mason').setup({})
		require('mason-lspconfig').setup({
			ensure_installed = { "lua_ls", "intelephense", "ts_ls", "eslint", },
			automatic_enable = true,
			handlers = {
				-- This first function is the "default handler"
				-- it applies to every language server without a custom handler
				function(server_name)
					vim.lsp.enable(server_name)
				end,

				-- this is the "custom handler" for "lua_ls"
				lua_ls = function()
					vim.lsp.enable('lua_ls')
					vim.lsp.config('lua_ls', {
						settings = {
							Lua = {
								runtime = {
									version = 'LuaJIT',
								},
								diagnostics = {
									globals = { 'vim' },
								},
							},
						},
					})
				end,
			},
		})

		local cmp = require('cmp')

		config = function()
				require('luasnip.loaders.from_vscode').lazy_load()
				vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'noselect', }
			end,

			cmp.setup({
				preselect = 'item',
				completion = {
					completeopt = 'menu,menuone,noselect,noinsert'
				},
				window = {
					documentation = cmp.config.window.bordered(),
				},
				sources = {
					{ name = 'path' },
					{ name = 'nvim_lsp' },
					{ name = 'buffer',  keyword_length = 3 },
					{ name = 'luasnip', keyword_length = 2 },
				},
				snippet = {
					expand = function(args)
						require('luasnip').lsp_expand(args.body)
					end,
				},
				formatting = {
					fields = { 'abbr', 'menu', 'kind' },
					format = function(entry, item)
						local n = entry.source.name
						if n == 'nvim_lsp' then
							item.menu = '[LSP]'
						else
							item.menu = string.format('[%s]', n)
						end
						return item
					end,
				},
			})
	end,
}
