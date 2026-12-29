local ok, err = pcall(require, "config.local")
if not ok and not tostring(err):find("module 'config.local' not found", 1, true) then
    vim.notify("Failed to load config.local:\n" .. tostring(err), vim.log.levels.ERROR)
end

require("config.auto_cmd")
require("config.lazy")
require("config.csharp").setup()
require("config.set")
require("config.remap")
require("config.lsp")
require("config.commands")
