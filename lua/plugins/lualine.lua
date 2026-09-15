return {
    {
        "nvim-lualine/lualine.nvim",
        opts = function(_, opts)
            opts.sections.lualine_c[4] = {
                "filename",
                path = 2,
            }
        end,
    },
}
