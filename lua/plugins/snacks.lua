return {
    {
        "folke/snacks.nvim",
        init = function()
            vim.g.snacks_animate = false
        end,
        opts = {
            animate = { enabled = false },
            scroll = { enabled = false },
            picker = {
                sources = {
                    files = {
                        hidden = true,
                        ignored = true,
                    },
                },
            },
        },
    },
}
