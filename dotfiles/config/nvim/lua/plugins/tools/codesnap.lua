return {
  {
    "mistricky/codesnap.nvim",
    tag = "v2.0.5",
    lazy = true,

    cmd = {
      "CodeSnap",
      "CodeSnapSave",
      "CodeSnapASCII",
      "CodeSnapHighlight",
      "CodeSnapSaveHighlight",
    },

    opts = {
      show_line_number = true,
      show_workspace = true,
      highlight_color = "#ffffff20",

      snapshot_config = {
        theme = "vercel@https://raw.githubusercontent.com/Railly/one-hunter-vscode/refs/heads/main/themes/OneHunter-Vercel-color-theme.json",

        window = {
          mac_window_bar = true,

          shadow = {
            radius = 20,
            color = "#00000040",
          },

          -- Reduce outer spacing
          margin = {
            x = 12,
            y = 12,
          },

          border = {
            width = 1,
            color = "#ffffff30",
          },
        },

        code_config = {
          font_family = "FiraCode Nerd Font",

          -- Hide file path
          breadcrumbs = {
            enable = true,
            separator = " > ",
            -- font_family = "FiraCode Nerd Font",
            font_family = "CaskaydiaCove Nerd Font",
            color = "#80848b",
          },
        },

        -- Remove watermark
        watermark = {
          content = "",
        },

        background = {
          start = {
            x = 0,
            y = 0,
          },

          ["end"] = {
            x = "max",
            y = "max",
          },

          stops = {
            {
              position = 0,
              color = "#504945",
            },
            {
              position = 1,
              color = "#282828",
            },
          },
        },
      },
    },

    -- keys = {
    --   {
    --     "<leader>cs",
    --     "<cmd>CodeSnap<cr>",
    --     mode = "x",
    --     desc = "Copy code screenshot",
    --   },
    --   {
    --     "<leader>cS",
    --     "<cmd>CodeSnapASCII<cr>",
    --     mode = "x",
    --     desc = "Copy ASCII code snapshot",
    --   },
    -- },
  },
}
