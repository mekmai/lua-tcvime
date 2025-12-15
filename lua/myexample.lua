-- https://zenn.dev/vim_jp/articles/dbafe015ce9a4e

local M = {}

M.config = {
    message = "hello world",
    first_name = "yamada",
    nickname = "taro",
}

M.hello_name = function()
    print(M.config.message .. M.config.first_name)
end

M.hello_nick = function()
    print(M.config.message .. M.config.nickname)
end

M.setup = function(args)
    M.config = vim.tbl_deep_extend("force", M.config, args or {})
    print(M.config.message)
    vim.api.nvim_create_user_command('HelloName', M.hello_name, {})
    vim.api.nvim_create_user_command('HelloNick', M.hello_nick, {})
end

return M
