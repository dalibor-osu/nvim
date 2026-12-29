local config = function()
    vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
            pcall(vim.treesitter.start, args.buf)
            local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
            local ok, query = pcall(vim.treesitter.query.get, lang, "indents")
            if lang and ok and query then
                vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
        end,
    })

    local ts = require("nvim-treesitter")

    local ensure_installed = {
        "vimdoc",
        "luadoc",
        "vim",
        "lua",
        "markdown",
        "c_sharp",
        "razor",
        "xml",
        "json",
        "sql",
    }

    local already_installed = ts.get_installed()

    local to_install = vim
        .iter(ensure_installed)
        :filter(function(parser) return not vim.tbl_contains(already_installed, parser) end)
        :totable()

    if #to_install > 0 then ts.install(to_install) end
end
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = config
}
