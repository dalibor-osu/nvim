local hidden_text = "Very busy figuring out how to exit this app"

local function normalize(path)
    return vim.fs.normalize(path):lower()
end

local function is_inside_any(path, dirs)
    for _, dir in ipairs(dirs or {}) do
        dir = normalize(dir)
        if path == dir or vim.startswith(path, dir .. "/") then
            return true
        end
    end
    return false
end

local function is_hidden_path(path)
    path = normalize(path)
    return is_inside_any(path, vim.g.cord_hidden_dirs) and not is_inside_any(path, vim.g.cord_visible_dirs)
end

local function is_hidden(opts)
    if opts.workspace_dir and is_hidden_path(opts.workspace_dir) then
        return true
    end

    local name = vim.api.nvim_buf_get_name(0)
    if vim.bo.buftype == "" and name ~= "" then
        return is_hidden_path(name)
    end
    return is_hidden_path(vim.fn.getcwd())
end

local function hide_work(opts, activity)
    local ok, hidden = pcall(is_hidden, opts)
    if ok and not hidden then
        return
    end

    activity.details = hidden_text
    activity.state = nil
    activity.buttons = nil
    activity.assets = {
        large_image = require("cord.api.config").editor.icon,
        large_text = "Neovim",
    }
end

return {
    {
        'vyfor/cord.nvim',
        name = "cord",
        opts = {
            hooks = {
                post_activity = hide_work,
            },
        },
    }
}
