return {
    {
        'nvim-tree/nvim-web-devicons',
        name = "icons",
        main = "nvim-web-devicons",
        opts = {
            override_by_extension = {
                c3 = { icon = "󰲥", color = "#599EFF", name = "C3" },
                c3i = { icon = "󰲥", color = "#A074C4", name = "C3Interface" },
            },
        },
    }
}
