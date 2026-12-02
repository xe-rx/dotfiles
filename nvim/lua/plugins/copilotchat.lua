return {
	"CopilotC-Nvim/CopilotChat.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	cmd = {
		"CopilotChat",
		"CopilotChatOpen",
		"CopilotChatToggle",
		"CopilotChatReset",
		"CopilotChatModels",
		"CopilotChatPrompts",
	},
	opts = function()
		local mappings = require("CopilotChat.config.mappings")

		-- change reset mapping
		mappings.reset = { normal = "<leader>cR", insert = "<C-r>" }

		-- OPTIONAL (recommended for "read-only"): disable/clear any "apply/accept diff" style mappings if present.
		-- The exact key names can vary by version, so we defensively nil out common ones.
		-- If any of these don't exist in your mappings table, nil'ing is harmless.
		mappings.accept_diff = nil
		mappings.apply_diff = nil
		mappings.apply = nil
		mappings.yank_diff = nil
		mappings.quickfix_answers = nil
		mappings.quickfix_diffs = nil

		return {
			model = "gpt-5.3-codex",
			temperature = 0.1,

			-- READ-ONLY MODE:
			-- - You can still reference context explicitly: #file:..., #buffer:active, #gitdiff:staged, #selection, etc.
			-- - No tool calling => no edits applied, no bash, etc.
			tools = nil,

			-- Keep default resource behavior (your config.lua default is 'selection').
			-- You can change to { "selection" } / { "buffer" } if you want a fixed default.
			resources = "selection",

			-- Make suggestions easier to review as plain patches (but not apply)
			diff = "unified",

			window = {
				layout = "vertical",
				width = 0.3,
				title = "🤖 Copilot Chat",
				zindex = 100,
				blend = 0,
			},

			headers = {
				user = "👤 You",
				assistant = "🤖 Copilot",
				tool = "🔧 Tool",
			},

			separator = "━━",
			show_help = true,
			show_folds = true,
			auto_fold = true,
			highlight_headers = true,

			mappings = mappings,
		}
	end,
}

