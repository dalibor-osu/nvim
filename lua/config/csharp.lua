local M = {}

local patterns = "*.cs,*.razor,*.cshtml,*.csproj,*.sln,*.slnx,Directory.*.props"

M.filetypes = { "cs", "razor" }
M.events = { "BufReadPre " .. patterns, "BufNewFile " .. patterns }

local function has_project(dir)
    for name, type in vim.fs.dir(dir) do
        if type ~= "directory" and (name:match("%.slnx?$") or name:match("%.csproj$")) then
            return true
        end
    end
    return false
end

local function load_for_project()
    if has_project(vim.fn.getcwd()) then
        require("lazy").load({ plugins = { "roslyn.nvim", "easy-dotnet.nvim" } })
    end
end

function M.setup()
    vim.filetype.add({
        filename = {
            ["secrets.json"] = "json5",
            ["launchSettings.json"] = "json5",
            ["appsettings.json"] = "json5",
        },
        pattern = {
            ["appsettings%.%a+%.json"] = "json5",
        },
        extension = {
            props = "xml",
        },
    })

    local group = vim.api.nvim_create_augroup("config.csharp", { clear = true })
    vim.api.nvim_create_autocmd("User", { group = group, pattern = "VeryLazy", once = true, callback = load_for_project })
    vim.api.nvim_create_autocmd("DirChanged", { group = group, callback = load_for_project })
end

return M
