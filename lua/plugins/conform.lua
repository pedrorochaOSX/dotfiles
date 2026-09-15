return {
    {
        "stevearc/conform.nvim",
        opts = function(_, opts)
            opts.formatters = opts.formatters or {}
            opts.formatters_by_ft = opts.formatters_by_ft or {}
            opts.formatters["shfmt"] = nil
            opts.formatters_by_ft.sh = {}
            opts.formatters.xmllint = {
                command = "xmllint",
                args = { "--format", "-" },
            }
            opts.formatters_by_ft.xml = { "xmllint" }
        end,
        keys = {
            {
                "<leader>cx",
                function()
                    require("conform").format({ formatters = { "xmllint" }, timeout_ms = 2000 })
                end,
                desc = "Format XML (xmllint)",
            },
        },
    },
}
