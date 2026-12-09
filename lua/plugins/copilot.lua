return {
	"zbirenbaum/copilot.lua",
	cmd = "Copilot",
	event = "InsertEnter",
	opts = {
		suggestion = {
			enabled = true,
			auto_trigger = true,
			keymap = {
				accept = "<Tab>",
				accept_word = "<C-Right>",
				accept_line = false,
				next = "<M-]>",
				prev = "<M-[>",
				dismiss = "<Esc>",
			},
		},
		panel = { enabled = false },
		filetypes = {
			markdown = true,
			gitcommit = true,
			yaml = true,
		},
		-- `.nocopilot` を置いたワークスペースでは無効化する
		should_attach = function(bufnr)
			if vim.fs.root(bufnr, ".nocopilot") then
				return false
			end
			return require("copilot.config.should_attach").default(bufnr)
		end,
	},
}
