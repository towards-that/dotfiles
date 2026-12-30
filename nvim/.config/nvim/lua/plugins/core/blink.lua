local function toggleCompletion()
    if vim.g.completion == true then
        vim.g.completion = false
        vim.notify("Completion disabled", vim.log.levels.INFO, { title = "Completion" })
    else
        vim.g.completion = true
        vim.notify("Completion enabled", vim.log.levels.INFO, { title = "Completion" })
    end
end

return {
    "saghen/blink.cmp",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
        "rafamadriz/friendly-snippets",
    },
    version = "1.*",
    init = function()
        if vim.g.completion == nil then
            vim.g.completion = true
        end
    end,
    keys = {
        {
            "<leader>tl",
            toggleCompletion,
            desc = "Toggle completion",
        },
    },
    opts = {
        enabled = function()
            if vim.g.completion == false or vim.b.completion == false then
                return false
            end
            return true
        end,
        keymap = {
            preset = "default",
            ["<C-u>"] = {
                "scroll_signature_up",
                "fallback",
            },
            ["<C-d>"] = {
                "scroll_signature_down",
                "fallback",
            },
            ["<C-b>"] = {
                "scroll_documentation_up",
                "fallback",
            },
            ["<C-f>"] = {
                "scroll_documentation_down",
                "fallback",
            },
        },
        appearance = {
            nerd_font_variant = "mono",
        },
        completion = {
            documentation = {
                auto_show = false,
                window = {
                  border = "single"
                }
            },
        },
        signature = {
            enabled = true,
            -- trigger = {
            --     show_on_trigger_character = false,
            --     show_on_insert = false,
            --     show_on_insert_on_trigger_character = false,
            -- },
            window = {
                border = "single",
                show_documentation = false,
            },
        },
        sources = {
            default = {
                "lsp",
                "path",
                "snippets",
                "buffer",
            },
        },
        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
    },
    opts_extend = {
        "sources.default",
    },
}
