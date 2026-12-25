return {
	"folke/persistence.nvim",
	lazy = false,
	config = function()
		require("persistence").setup()
		vim.opt.sessionoptions:append("tabpages")

		vim.api.nvim_create_autocmd("VimEnter", {
			callback = function()
				local args = vim.fn.argv()
				if #args == 1 and vim.fn.isdirectory(args[1]) == 1 then
					vim.cmd.cd(args[1])
				elseif #args > 0 then
					return
				end

				require("persistence").load()
			end,
		})
	end,
}
