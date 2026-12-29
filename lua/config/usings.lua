local M = {}

local missing_codes = {
    CS0246 = true,
    CS0103 = true,
    CS1061 = true,
    CS1935 = true,
}

local function to_lsp_position(buf, row, col, encoding)
    local line = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ""
    return { line = row, character = vim.str_utfindex(line, encoding, math.min(col, #line), false) }
end

local function using_actions(actions)
    local found = {}
    for _, action in ipairs(actions or {}) do
        local namespace = type(action.title) == "string" and action.title:match("^using ([%w_%.]+);$")
        if namespace and not found[namespace] then
            found[namespace] = action
        end
    end
    return found
end

function M.import_missing(buf)
    buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
    local client = vim.lsp.get_clients({ bufnr = buf, name = "roslyn" })[1]
    if not client then
        vim.notify("Roslyn is not attached to this buffer", vim.log.levels.WARN)
        return
    end

    local ns = vim.api.nvim_create_namespace("config.usings")
    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

    local items = {}
    for _, d in ipairs(vim.diagnostic.get(buf)) do
        local lsp_diag = d.user_data and d.user_data.lsp
        if lsp_diag and missing_codes[d.code] then
            local mark = vim.api.nvim_buf_set_extmark(buf, ns, d.lnum, d.col, {
                end_row = d.end_lnum,
                end_col = d.end_col,
                right_gravity = false,
                end_right_gravity = true,
            })
            local name = vim.api.nvim_buf_get_text(buf, d.lnum, d.col, d.end_lnum, d.end_col, {})[1]
            table.insert(items, { mark = mark, diag = lsp_diag, name = name })
        end
    end

    if #items == 0 then
        vim.notify("No missing usings found", vim.log.levels.INFO)
        return
    end

    local added, ambiguous, seen = {}, {}, {}
    for _, item in ipairs(items) do
        local pos = vim.api.nvim_buf_get_extmark_by_id(buf, ns, item.mark, { details = true })
        local range = {
            start = to_lsp_position(buf, pos[1], pos[2], client.offset_encoding),
            ["end"] = to_lsp_position(buf, pos[3].end_row, pos[3].end_col, client.offset_encoding),
        }
        local diag = vim.tbl_extend("force", item.diag, { range = range })
        local response = client:request_sync("textDocument/codeAction", {
            textDocument = { uri = vim.uri_from_bufnr(buf) },
            range = range,
            context = { diagnostics = { diag }, only = { "quickfix" } },
        }, 10000, buf)

        local candidates = using_actions(response and response.result)
        local namespaces = vim.tbl_keys(candidates)

        if #namespaces == 1 then
            local namespace = namespaces[1]
            if not seen[namespace] then
                local action = candidates[namespace]
                if not action.edit then
                    local resolved = client:request_sync("codeAction/resolve", action, 10000, buf)
                    action = resolved and resolved.result or action
                end
                if action.edit then
                    vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
                    seen[namespace] = true
                    table.insert(added, namespace)
                end
            end
        elseif #namespaces > 1 and item.name and not seen["?" .. item.name] then
            seen["?" .. item.name] = true
            table.sort(namespaces)
            table.insert(ambiguous, item.name .. " (" .. table.concat(namespaces, ", ") .. ")")
        end
    end

    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

    local lines = {}
    if #added > 0 then
        table.insert(lines, "Added: " .. table.concat(vim.tbl_map(function(n) return "using " .. n .. ";" end, added), " "))
    end
    if #ambiguous > 0 then
        table.insert(lines, "Ambiguous, pick with gra: " .. table.concat(ambiguous, "; "))
    end
    if #lines == 0 then
        table.insert(lines, "No usings could be added")
    end
    vim.notify(table.concat(lines, "\n"), #ambiguous > 0 and vim.log.levels.WARN or vim.log.levels.INFO)
end

return M
