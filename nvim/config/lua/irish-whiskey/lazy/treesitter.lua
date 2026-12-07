return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({
            install_dir = vim.fn.stdpath("data") .. "/site",
        })

        -- No dedicated mdx parser: parse .mdx files as markdown
        vim.treesitter.language.register("markdown", "mdx")

        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })

        require("nvim-treesitter").install({
            "bash", "c", "cpp", "lua", "vim", "vimdoc", "query", "javascript", "typescript", "json", "python", "rust", "markdown", "markdown_inline"
        })
    end,
}
