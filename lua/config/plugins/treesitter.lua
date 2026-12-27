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
end
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = config
}
