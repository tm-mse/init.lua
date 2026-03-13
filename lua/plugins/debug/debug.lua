return {
	{
		'mfussenegger/nvim-dap',
		dependencies = {
			"leoluz/nvim-dap-go",
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"theHamsta/nvim-dap-virtual-text",
		},
		config = function()
			local dap = require('dap')
			local dapui = require('dapui')

			dapui.setup()
			--
			-- Configuration spécifique pour Go
			require('dap-go').setup({
				-- Delve configuration
				delve = {
					path = "dlv",
					initialize_timeout_sec = 20,
					port = "${port}",
					args = {},
					build_flags = "",
				},
				-- Tests
				tests = {
					verbose = false,
				},
			})

			-- IMPORTANT: Configuration manuelle pour débugger tout le package
			dap.configurations.go = {
				{
					type = "go",
					name = "Debug (No File)",
					request = "launch",
					program = "${fileDirname}", -- Debug tout le package, pas juste le fichier
				},
				{
					type = "go",
					name = "Debug",
					request = "launch",
					program = "${file}",
				},
				{
					type = "go",
					name = "Debug Package",
					request = "launch",
					program = "${workspaceFolder}",
				},
				{
					type = "go",
					name = "Attach (Pick Process)",
					mode = "local",
					request = "attach",
					processId = require('dap.utils').pick_process,
				},
				{
					type = "go",
					name = "Debug test (go.mod)",
					request = "launch",
					mode = "test",
					program = "./${relativeFileDirname}",
				},
			}

			-- Virtual text
			require("nvim-dap-virtual-text").setup()

			-- Breakpoint signs
			vim.fn.sign_define('DapBreakpoint', { text = '🔴', texthl = '', linehl = '', numhl = '' })
			vim.fn.sign_define('DapStopped', { text = '▶️', texthl = '', linehl = '', numhl = '' })
			vim.fn.sign_define('DapBreakpointCondition', { text = '🟡', texthl = '', linehl = '', numhl = '' })
			vim.fn.sign_define('DapBreakpointRejected', { text = '🚫', texthl = '', linehl = '', numhl = '' })

			-- Auto-open/close dapui
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
		end,
		keys = {
			-- Breakpoints
			{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
			{ "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end, desc = "Conditional Breakpoint" },

			-- Controls
			{ "<leader>dc", function() require("dap").continue() end, desc = "Continue" },
			{ "<leader>di", function() require("dap").step_into() end, desc = "Step Into" },
			{ "<leader>do", function() require("dap").step_over() end, desc = "Step Over" },
			{ "<leader>dO", function() require("dap").step_out() end, desc = "Step Out" },
			{ "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
			{ "<leader>dl", function() require("dap").run_last() end, desc = "Run Last" },
			{ "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },

			-- UI
			{ "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
			{ "<leader>de", function() require("dapui").eval() end, desc = "Eval", mode = { "n", "v" } },

			-- Go specific
			{ "<leader>gt", function() require("dap-go").debug_test() end, desc = "Debug Test" },
			{ "<leader>glt", function() require("dap-go").debug_last_test() end, desc = "Debug Last Test" },
		},
	},
}
