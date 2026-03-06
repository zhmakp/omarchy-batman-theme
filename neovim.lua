return {
    {
        "bjarneo/aether.nvim",
        branch = "v2",
        name = "aether",
        priority = 1000,
        opts = {
            transparent = false,
            colors = {
                -- Background colors
                bg = "#1b1d1e",
                bg_dark = "#1b1d1e",
                bg_highlight = "#505354",

                -- Foreground colors
                -- fg: Object properties, builtin types, builtin variables, member access, default text
                fg = "#c6c5bf",
                -- fg_dark: Inactive elements, statusline, secondary text
                fg_dark = "#6f6f6f",
                -- comment: Line highlight, gutter elements, disabled states
                comment = "#505354",

                -- Accent colors
                -- red: Errors, diagnostics, tags, deletions, breakpoints
                red = "#e6dc44",
                -- orange: Constants, numbers, current line number, git modifications
                orange = "#f4fd22",
                -- yellow: Types, classes, constructors, warnings, numbers, booleans
                yellow = "#feed6c",
                -- green: Comments, strings, success states, git additions
                green = "#c8be46",
                -- cyan: Parameters, regex, preprocessor, hints, properties
                cyan = "#a3a3a6",
                -- blue: Functions, keywords, directories, links, info diagnostics
                blue = "#fcef0c",
                -- purple: Storage keywords, special keywords, identifiers, namespaces
                purple = "#9a9a9d",
                -- magenta: Function declarations, exception handling, tags
                magenta = "#747271",
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            local yellow = opts.colors.blue
            vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { fg = yellow, bold = true })
            vim.api.nvim_set_hl(0, "NeoTreeDirectoryIcon", { fg = yellow, bold = true })
            vim.api.nvim_set_hl(0, "NeoTreeRootName", { fg = opts.colors.yellow, bold = true })
            vim.api.nvim_set_hl(0, "NvimTreeFolderName", { fg = yellow, bold = true })
            vim.api.nvim_set_hl(0, "NvimTreeFolderIcon", { fg = yellow, bold = true })

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
