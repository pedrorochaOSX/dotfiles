return {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
        filesystem = {
            window = { position = "right" },
            filtered_items = {
                visible = true,
                hide_dotfiles = false,
                hide_gitignored = false,
            },
        },
        buffers = {
            window = { position = "right" },
        },
        git_status = {
            window = { position = "right" },
        },
    },
}
