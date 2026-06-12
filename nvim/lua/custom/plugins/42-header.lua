-- ************************************************************************** --
--                                                                            --
--                                                        :::      ::::::::   --
--   42-header.lua                                      :+:      :+:    :+:   --
--                                                    +:+ +:+         +:+     --
--   By: jleal <jleal@student.42lisboa.com>         +#+  +:+       +#+        --
--                                                +#+#+#+#+#+   +#+           --
--   Created: 2025/05/09 09:47:01 by jleal             #+#    #+#             --
--   Updated: 2025/05/09 11:51:18 by jleal            ###   ########.fr       --
--                                                                            --
-- ************************************************************************** --

return {
  "Diogo-ss/42-header.nvim",
  cmd = { "Stdheader" },
  keys = { "<F1>" },
  opts = {
    default_map = true, -- Default mapping <F1> in normal mode.
    auto_update = true, -- Update header when saving.
    user = "jleal", -- Your user.
    mail = "jleal@student.42lisboa.com", -- Your mail.
    -- add other options.
  },
  config = function(_, opts)
    require("42header").setup(opts)
  end,
}
