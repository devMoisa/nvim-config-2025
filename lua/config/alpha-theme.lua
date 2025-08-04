-- Configuração de cores personalizadas para o dashboard
-- Você pode ajustar estas cores para combinar com seu tema

vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#7aa2f7", bold = true })
vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#9ece6a" })
vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#bb9af7", italic = true })

-- Cores alternativas que você pode experimentar:
-- vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#ff9e64", bold = true })  -- Laranja
-- vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#e0af68", bold = true })  -- Amarelo
-- vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#f7768e", bold = true })  -- Rosa
-- vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#73daca", bold = true })  -- Turquesa