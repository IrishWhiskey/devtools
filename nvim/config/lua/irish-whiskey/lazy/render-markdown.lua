return {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ft = { "markdown", "mdx" },
    opts = {
        file_types = { "markdown", "mdx" },
    },
    config = function(_, opts)
        require("render-markdown").setup(opts)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "markdown", "mdx" },
            callback = function()
                vim.opt_local.wrap = true
                vim.opt_local.linebreak = true
                vim.opt_local.breakindent = true
                vim.opt_local.showbreak = "↪ "
            end,
        })
    end,
}
