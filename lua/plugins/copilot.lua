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
	},
}
