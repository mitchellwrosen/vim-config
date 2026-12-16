vim.loader.enable()
local _local_1_ = require("stdlib")
local file_exists = _local_1_["file-exists"]
vim.api.nvim_create_augroup("mitchellwrosen", {})
package.preload["options"] = package.preload["options"] or function(...)
  vim.o.autowriteall = true
  vim.o.expandtab = true
  vim.o.grepprg = "rg --vimgrep"
  vim.o.hidden = true
  vim.o.ignorecase = true
  vim.o.inccommand = "split"
  vim.o.joinspaces = false
  vim.o.lazyredraw = true
  vim.o.modeline = false
  vim.o.mouse = ""
  vim.o.report = 0
  vim.o.scrolloff = 15
  vim.o.shiftround = true
  vim.o.shiftwidth = 2
  vim.o.shortmess = "filnxtToOFIc"
  vim.o.showcmd = false
  vim.o.showmode = false
  vim.o.showtabline = 2
  vim.o.sidescrolloff = 16
  vim.o.smartcase = true
  vim.o.smartindent = true
  vim.o.softtabstop = 2
  vim.o.startofline = false
  vim.o.synmaxcol = 300
  vim.o.termguicolors = true
  vim.o.textwidth = 0
  vim.o.timeoutlen = 1000
  vim.o.title = true
  vim.o.undofile = true
  vim.o.updatetime = 300
  vim.o.wildmenu = true
  vim.o.wildmode = "full"
  vim.o.wrap = false
  if (vim.env.SSH_CONNECTION or vim.env.SSH_TTY or (not vim.env.DISPLAY and not vim.env.WAYLAND_DISPLAY and (0 == vim.fn.executable("pbcopy")))) then
    local osc52 = require("vim.ui.clipboard.osc52")
    local copied = {["+"] = {}, ["*"] = {}}
    local function copy(register)
      local osc52_copy = osc52.copy(register)
      local function _2_(lines, regtype)
        copied[register] = {lines, regtype}
        return osc52_copy(lines, regtype)
      end
      return _2_
    end
    local function paste(register)
      local function _3_()
        return copied[register]
      end
      return _3_
    end
    vim.g.clipboard = {name = "OSC 52", copy = {["+"] = copy("+"), ["*"] = copy("*")}, paste = {["+"] = paste("+"), ["*"] = paste("*")}}
  else
  end
  vim.opt.clipboard = {"unnamed", "unnamedplus"}
  vim.opt.completeopt = {"menuone", "noinsert", "noselect"}
  vim.opt.listchars = {nbsp = "+", tab = "> ", trail = "\194\183"}
  vim.wo.colorcolumn = "121"
  vim.wo.cursorline = true
  vim.wo.foldenable = false
  vim.wo.list = true
  vim.wo.number = true
  vim.wo.signcolumn = "yes"
  return vim.opt.shada:remove("!")
end
require("options")
package.preload["plugins"] = package.preload["plugins"] or function(...)
  vim.g.loaded_2html_plugin = true
  vim.g.loaded_man = true
  vim.g.loaded_tutor_mode_plugin = true
  vim.g.loaded_zipPlugin = true
  do
    local lazypath = (vim.fn.stdpath("data") .. "/lazy/lazy.nvim")
    if not vim.loop.fs_stat(lazypath) then
      vim.fn.system({"git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim", "--branch=v11.17.5", lazypath})
    else
    end
    vim.opt.rtp:prepend(lazypath)
  end
  local lazy = require("lazy")
  local function _6_()
    return nil
  end
  local function _7_()
    return nil
  end
  local function _9_()
    return nil
  end
  local function _10_()
    return nil
  end
  local function _16_()
    return nil
  end
  local function _17_()
    return nil
  end
  local function _19_()
    return nil
  end
  local function _47_()
    return nil
  end
  local function _48_()
    return nil
  end
  local function _50_()
    return nil
  end
  lazy.setup({{name = "fennel", commit = "30b9beabad2c4f09b9b284caf5cd5666b6b4dc89", config = _6_, ft = "fennel", url = "https://github.com/bakpakin/fennel.vim"}, {name = "haskell", commit = "f35d02204b4813d1dbe8b0e98cc39701a4b8e15e", config = _7_, ft = "haskell", url = "https://github.com/neovimhaskell/haskell-vim"}, {name = "lean", config = require("config-lean"), event = {"BufNewFile *.lean", "BufReadPre *.lean"}, tag = "v2026.4.1", url = "https://github.com/Julian/lean.nvim"}, {name = "nix", commit = "7d23e97d13c40fcc6d603b291fe9b6e5f92516ee", config = _9_, ft = "nix", url = "https://github.com/LnL7/vim-nix"}, {name = "zig", commit = "366ef4855d22fd1377b81c382542466475b73a01", config = _10_, ft = "zig", url = "https://codeberg.org/ziglang/zig.vim"}, {name = "bqf", commit = "c282a62bec6c0621a1ef5132aa3f4c9fc4dcc2c7", config = require("config-nvim-bqf"), ft = "qf", url = "https://github.com/kevinhwang91/nvim-bqf"}, {name = "characterize", commit = "885a00a3c21dd52ca8f2fd7d62850134934179d9", config = require("config-characterize"), keys = {{"ga"}}, url = "https://github.com/tpope/vim-characterize"}, {name = "blink.cmp", config = require("config-blink"), tag = "v1.10.1", url = "https://github.com/saghen/blink.cmp"}, {name = "commentary", commit = "627308e30639be3e2d5402808ce18690557e8292", config = _16_, event = "VeryLazy", url = "https://github.com/tpope/vim-commentary"}, {name = "cool", commit = "80536b9f2e23292708a64f2e7bcf5e596f9faf24", config = _17_, event = "VeryLazy", url = "https://github.com/romainl/vim-cool"}, {name = "deadcolumn", commit = "92c86f10bfba2717ca2280e2e759b047135d5288", config = require("config-deadcolumn"), event = "InsertEnter", url = "https://github.com/Bekaboo/deadcolumn.nvim"}, {name = "fugitive", cmd = "Git", config = _19_, tag = "v3.7", url = "https://github.com/tpope/vim-fugitive"}, {name = "gruvbox-material", commit = "834dbf21836862300ced7444db4262b796330ab7", priority = 1000, url = "https://github.com/sainnhe/gruvbox-material"}, {name = "fzf", commit = "v0.70.0", config = require("config-fzf"), event = "VeryLazy", url = "https://github.com/junegunn/fzf"}, {name = "fzf-vim", commit = "879db51d0965515cdaef9b7f6bdeb91c65d2829e", config = require("config-fzf-vim"), dependencies = {"fzf"}, event = "VeryLazy", url = "https://github.com/junegunn/fzf.vim"}, {name = "indent-blankline", main = "ibl", opts = {indent = {char = {"\226\148\130", "\226\148\138"}}}, tag = "v3.9.1", url = "https://github.com/lukas-reineke/indent-blankline.nvim"}, {name = "leap", commit = "774c452da3521d4434f912b6ca6dd97318aca4b0", config = require("config-leap"), url = "https://codeberg.org/andyg/leap.nvim"}, {name = "spooky", commit = "b02df5a81ab22c9ede5caecc227f8b6cbe67940f", config = require("config-spooky"), dependencies = {"leap"}, event = "VeryLazy", url = "https://github.com/ggandor/spooky.nvim"}, {name = "lsp-lines", commit = "a92c755f182b89ea91bd8a6a2227208026f27b4d", config = require("config-lsp-lines"), event = "LspAttach", url = "https://git.sr.ht/~whynothugo/lsp_lines.nvim"}, {name = "lualine", commit = "84ffb80e452d95e2c46fa29a98ea11a240f7843e", config = require("config-lualine"), url = "https://github.com/nvim-lualine/lualine.nvim"}, {name = "mini-surround", config = require("config-mini-surround"), event = "VeryLazy", tag = "v0.17.0", url = "https://github.com/echasnovski/mini.surround"}, {name = "notify", url = "https://github.com/rcarriga/nvim-notify", tag = "v3.15.0", config = require("config-notify")}, {name = "repeat", commit = "24afe922e6a05891756ecf331f39a1f6743d3d5a", config = _47_, event = "VeryLazy", url = "https://github.com/tpope/vim-repeat"}, {name = "startuptime", cmd = "StartupTime", config = _48_, tag = "v4.4.0", url = "https://github.com/dstein64/vim-startuptime"}, {name = "treesitter", url = "https://github.com/nvim-treesitter/nvim-treesitter", commit = "4916d6592ede8c07973490d9322f187e07dfefac", build = ":TSUpdate", config = require("config-treesitter")}, {name = "playground", url = "https://github.com/nvim-treesitter/playground", commit = "2b81a018a49f8e476341dfcb228b7b808baba68b", cmd = "TSPlaygroundToggle", config = _50_}, {name = "which-key", url = "https://github.com/folke/which-key.nvim", tag = "v1.4.0", event = "VeryLazy", config = require("config-which-key")}})
  vim.g.gruvbox_material_background = "soft"
  vim.g.gruvbox_material_better_performance = 1
  vim.g.gruvbox_material_enable_italic = 1
  vim.cmd("colorscheme gruvbox-material")
  vim.g.haskell_enable_backpack = 1
  vim.g.haskell_enable_pattern_synonyms = 1
  vim.g.haskell_enable_quantification = 1
  vim.g.haskell_enable_recursivedo = 1
  vim.g.haskell_enable_static_pointers = 1
  vim.g.haskell_enable_typeroles = 1
  vim.g.haskell_indent_disable = 1
  vim.g.git_messenger_always_into_popup = true
  vim.g.git_messenger_extra_blame_args = "-w"
  vim.g.git_messenger_no_default_mappings = true
  vim.keymap.set("n", "<Space>b", "<Plug>(git-messenger)")
  vim.keymap.set("n", "-", "m`<Plug>CommentaryLine``")
  vim.keymap.set("v", "-", "<Plug>Commentary")
  vim.g.surround_no_mappings = 1
  return nil
end
package.preload["config-lean"] = package.preload["config-lean"] or function(...)
  local function _8_()
    local lean = require("lean")
    return lean.setup({mappings = true})
  end
  return _8_
end
package.preload["config-nvim-bqf"] = package.preload["config-nvim-bqf"] or function(...)
  local function _11_()
    local bqf = require("bqf")
    return bqf.setup()
  end
  return _11_
end
package.preload["config-characterize"] = package.preload["config-characterize"] or function(...)
  local function _12_()
    return vim.keymap.set("n", "ga", "<Plug>(characterize)")
  end
  return _12_
end
package.preload["config-blink"] = package.preload["config-blink"] or function(...)
  local function _13_()
    local blink = require("blink.cmp")
    local function _14_(cmp)
      if cmp.snippet_active() then
        return cmp.accept()
      else
        return cmp.select_and_accept()
      end
    end
    return blink.setup({keymap = {["<Tab>"] = {_14_, "snippet_forward", "fallback"}}, sources = {default = {"lsp", "path", "buffer"}}})
  end
  return _13_
end
package.preload["config-deadcolumn"] = package.preload["config-deadcolumn"] or function(...)
  local function _18_()
    local deadcolumn = require("deadcolumn")
    return deadcolumn.setup({blending = {threshold = 100}, scope = "visible", warning = {alpha = 0.1, hlgroup = {"ErrorMsg", "background"}}})
  end
  return _18_
end
package.preload["config-fzf"] = package.preload["config-fzf"] or function(...)
  local function _20_()
    vim.g.fzf_layout = {window = {height = 0.95, width = 0.95}}
    return nil
  end
  return _20_
end
package.preload["config-fzf-vim"] = package.preload["config-fzf-vim"] or function(...)
  local function _21_()
    local fzf_vim_buffers = vim.fn["fzf#vim#buffers"]
    local fzf_vim_files = vim.fn["fzf#vim#files"]
    local fzf_vim_grep = vim.fn["fzf#vim#grep"]
    local fzf_vim_gitfiles = vim.fn["fzf#vim#gitfiles"]
    local fzf_vim_with_preview = vim.fn["fzf#vim#with_preview"]
    local opts1 = fzf_vim_with_preview({options = {"--info=inline", "--layout=reverse"}}, "down:60%")
    vim.g.fzf_buffers_jump = 1
    local ripgrep
    local function _22_(args)
      return fzf_vim_grep(("rg --column --line-number --no-heading --color=always -- " .. vim.fn.shellescape(table.concat(args, " "))), 1, opts1, 0)
    end
    ripgrep = _22_
    local function _23_(opts)
      return ripgrep(opts.fargs)
    end
    vim.api.nvim_create_user_command("Rg", _23_, {desc = "ripgrep", nargs = "*"})
    local function _24_()
      return ripgrep({vim.fn.expand("<cword>")})
    end
    vim.keymap.set("n", "<Space>f", _24_)
    local function _25_()
      return fzf_vim_buffers(opts1)
    end
    vim.keymap.set("n", "<Space>k", _25_)
    local function _28_()
      if (0 == os.execute("git rev-parse 2>/dev/null")) then
        local function _26_()
          return fzf_vim_gitfiles("", opts1)
        end
        return _26_
      else
        local function _27_()
          return fzf_vim_files(".", opts1)
        end
        return _27_
      end
    end
    return vim.keymap.set("n", "<Space>o", _28_())
  end
  return _21_
end
package.preload["config-leap"] = package.preload["config-leap"] or function(...)
  local function _29_()
    local leap = require("leap")
    leap.opts.equivalence_classes = {" \t\r\n", ".`~!@#$%^&*()-_=+[{]}\\|;:'\",<>/?"}
    leap.opts.labels = {"j", "f", "k", "d", "l", "s", ";", "a", "m", "c", "n", "v", "u", "r", "i", "e", "o", "w", "p", "q", "y", "t", ",", "x", ".", "z", "/"}
    leap.opts.safe_labels = {}
    local function _30_()
      return leap.leap({target_windows = {vim.api.nvim_get_current_win()}})
    end
    vim.keymap.set({"n"}, "s", _30_)
    local function _31_()
      return leap.leap({inclusive_op = true, target_windows = {vim.api.nvim_get_current_win()}})
    end
    vim.keymap.set({"x", "o"}, "s", _31_)
    local function _32_()
      vim.g["mitchell-leaping"] = true
      local lualine = require("lualine")
      lualine.refresh({place = {"statusline"}})
      return nil
    end
    vim.api.nvim_create_autocmd("User", {pattern = "LeapEnter", callback = _32_, group = "mitchellwrosen"})
    local function _33_()
      vim.g["mitchell-leaping"] = false
      local lualine = require("lualine")
      lualine.refresh({place = {"statusline"}})
      return nil
    end
    return vim.api.nvim_create_autocmd("User", {pattern = "LeapLeave", callback = _33_, group = "mitchellwrosen"})
  end
  return _29_
end
package.preload["config-spooky"] = package.preload["config-spooky"] or function(...)
  local function _34_()
    local spooky = require("spooky")
    spooky.setup({})
    local function _35_(event)
      local op = vim.v.operator
      event.data.restore_cursor()
      if ((op == "y") and (event.data.register == "+")) then
        return vim.cmd("normal! p")
      else
        return nil
      end
    end
    return vim.api.nvim_create_autocmd("User", {pattern = "SpookyOperationDone", callback = _35_, group = "mitchellwrosen"})
  end
  return _34_
end
package.preload["config-lsp-lines"] = package.preload["config-lsp-lines"] or function(...)
  local function _37_()
    local lsp_lines = require("lsp_lines")
    local function _38_()
      local value = vim.diagnostic.config().virtual_lines
      if (value == true) then
        vim.diagnostic.config({virtual_lines = {only_current_line = true}})
        return vim.notify("LSP diagnostics on (current line only)")
      else
        vim.diagnostic.config({virtual_lines = true})
        return vim.notify("LSP diagnostics on")
      end
    end
    vim.keymap.set("n", "<Space>lz", _38_, {desc = "Toggle diagnostics"})
    return lsp_lines.setup()
  end
  return _37_
end
package.preload["config-lualine"] = package.preload["config-lualine"] or function(...)
  local mode_code_to_name = {n = "normal", niI = "normal", niR = "normal", niV = "normal", nt = "normal", ntT = "normal", no = "operator", nv = "operator", noV = "operator", ["no\22"] = "operator", v = "visual", vs = "visual", V = "visual", Vs = "visual", ["\22"] = "visual", ["\22s"] = "visual", s = "select", S = "select", ["\19"] = "select", i = "insert", ic = "insert", ix = "insert", r = "replace", R = "replace", Rc = "replace", Rx = "replace", Rv = "replace", Rvc = "replace", Rvx = "replace", c = "command", cv = "ex", ce = "ex", rm = "more", ["r?"] = "confirm", ["!"] = "shell", t = "terminal"}
  local config
  local function _40_()
    if vim.g["mitchell-leaping"] then
      return "leap"
    else
      local mode_code = vim.api.nvim_get_mode().mode
      return (mode_code_to_name[mode_code] or mode_code)
    end
  end
  local function _42_(name, _buffer)
    if ("[No Name]" == name) then
      return ""
    else
      return name
    end
  end
  config = {component_separators = "", globalstatus = true, section_separators = "", sections = {lualine_a = {_40_}, lualine_b = {"branch"}, lualine_c = {{"filename", symbols = {unnamed = ""}}, "diagnostics", "searchcount"}, lualine_x = {"filetype"}, lualine_y = {"selectioncount"}, lualine_z = {"progress", "location"}}, refresh = {statusline = 30000, tabline = 30000, winbar = 30000}, tabline = {lualine_a = {{"buffers", filetype_names = {fzf = "fzf"}, fmt = _42_, show_filenames_only = true, symbols = {alternate_file = ""}, show_modified_status = false}}, lualine_b = {}, lualine_c = {}, lualine_x = {}, lualine_y = {}, lualine_z = {}}, icons_enabled = false}
  local function _44_()
    local lualine = require("lualine")
    return lualine.setup(config)
  end
  return _44_
end
package.preload["config-mini-surround"] = package.preload["config-mini-surround"] or function(...)
  local function _45_()
    local mini_surround = require("mini.surround")
    return mini_surround.setup({custom_surroundings = nil, highlight_duration = 300, mappings = {add = "z", delete = "zd", find = "", find_left = "", highlight = "", replace = "zr", update_n_lines = "", suffix_last = "", suffix_next = ""}, n_lines = 20, search_method = "cover_or_next"})
  end
  return _45_
end
package.preload["config-notify"] = package.preload["config-notify"] or function(...)
  local function _46_()
    local notify = require("notify")
    return notify.setup({stages = "static"})
  end
  return _46_
end
package.preload["config-treesitter"] = package.preload["config-treesitter"] or function(...)
  local function _49_()
    local treesitter = require("nvim-treesitter")
    return treesitter.setup({highlight = {enable = true}, incremental_selection = {enable = true, keymaps = {node_incremental = "<Enter>", node_decremental = "<BS>", init_selection = false, scope_incremental = false}}, playground = {enable = true}})
  end
  return _49_
end
package.preload["config-which-key"] = package.preload["config-which-key"] or function(...)
  local function _51_()
    local which_key = require("which-key")
    which_key.setup({icons = {separator = ""}, plugins = {marks = true, presets = {g = false, motions = false, nav = false, operators = false, text_objects = false, windows = false, z = false}, registers = true, spelling = {enabled = false}}, window = {border = "single", margin = {0, 0, 0, 0}, padding = {0, 0, 0, 0}}})
    which_key.register({mode = {"n", "v"}, ["<Space>l"] = {name = "+LSP"}})
    local function _52_()
      return which_key.show("`", {auto = true, mode = "n"})
    end
    return vim.keymap.set("n", "'", _52_)
  end
  return _51_
end
require("plugins")
package.preload["mappings"] = package.preload["mappings"] or function(...)
  vim.keymap.set({"n", "x"}, ";", ":")
  vim.keymap.set({"n", "x"}, ":", ";")
  vim.keymap.set("n", "/", "/\\v")
  vim.keymap.set("x", "/", "/\\v")
  local function _53_()
    vim.cmd("keepjumps normal! mz*`z")
    local lualine = require("lualine")
    return lualine.refresh()
  end
  vim.keymap.set("n", "*", _53_)
  vim.keymap.set("n", "<BS>", "<C-^>")
  vim.keymap.set("n", "j", "gj")
  vim.keymap.set("n", "k", "gk")
  vim.keymap.set({"n", "o", "x"}, "J", "6j", {remap = true})
  vim.keymap.set({"n", "o", "x"}, "K", "6k", {remap = true})
  vim.keymap.set({"n", "o", "x"}, "H", "^")
  vim.keymap.set({"n", "o"}, "L", "$")
  vim.keymap.set("x", "L", "g_")
  vim.keymap.set("x", "p", "P")
  local function _54_()
    local prev_region
    do
      local _local_55_ = vim.api.nvim_buf_get_mark(0, "[")
      local start_row_7_auto = _local_55_[1]
      local start_col_8_auto = _local_55_[2]
      local _local_56_ = vim.api.nvim_buf_get_mark(0, "]")
      local end_row_9_auto = _local_56_[1]
      local end_col_10_auto = _local_56_[2]
      prev_region = {["end"] = {col = end_col_10_auto, row = end_row_9_auto}, start = {col = start_col_8_auto, row = start_row_7_auto}}
    end
    if not ((prev_region.start.row == 0) and (prev_region.start.col == 0)) then
      local cur_region
      do
        local _local_57_ = vim.fn.getpos("v")
        local _bufnum_11_auto = _local_57_[1]
        local begin_row_12_auto = _local_57_[2]
        local begin_col_13_auto = _local_57_[3]
        local _off_14_auto = _local_57_[4]
        local begin_pos_15_auto = {col = (begin_col_13_auto - 1), row = begin_row_12_auto}
        local end_pos_16_auto
        do
          local _local_58_ = vim.api.nvim_win_get_cursor(0)
          local row_1_auto = _local_58_[1]
          local col_2_auto = _local_58_[2]
          end_pos_16_auto = {col = col_2_auto, row = row_1_auto}
        end
        if ((begin_pos_15_auto.row < end_pos_16_auto.row) or ((begin_pos_15_auto.row == end_pos_16_auto.row) and (begin_pos_15_auto.col <= end_pos_16_auto.col))) then
          cur_region = {["end"] = end_pos_16_auto, start = begin_pos_15_auto}
        else
          cur_region = {["end"] = begin_pos_15_auto, start = end_pos_16_auto}
        end
      end
      local prev_contents
      do
        local _local_60_ = prev_region["end"]
        local end_col_6_auto = _local_60_.col
        local end_row_5_auto = _local_60_.row
        local _local_61_ = prev_region.start
        local start_col_4_auto = _local_61_.col
        local start_row_3_auto = _local_61_.row
        prev_contents = vim.api.nvim_buf_get_text(0, (start_row_3_auto - 1), start_col_4_auto, (end_row_5_auto - 1), (end_col_6_auto + 1), {})
      end
      local cur_contents
      do
        local _local_62_ = cur_region["end"]
        local end_col_6_auto = _local_62_.col
        local end_row_5_auto = _local_62_.row
        local _local_63_ = cur_region.start
        local start_col_4_auto = _local_63_.col
        local start_row_3_auto = _local_63_.row
        cur_contents = vim.api.nvim_buf_get_text(0, (start_row_3_auto - 1), start_col_4_auto, (end_row_5_auto - 1), (end_col_6_auto + 1), {})
      end
      local function adjust_region(left_region, right_region)
        local right_region_len = (right_region["end"].col - right_region.start.col)
        local left_region_len = (left_region["end"].col - left_region.start.col)
        local delta = (right_region_len - left_region_len)
        return {start = {row = right_region.start.row, col = (right_region.start.col + delta)}, ["end"] = {row = right_region["end"].row, col = (right_region["end"].col + delta)}}
      end
      if ((prev_region.start.row == prev_region["end"].row) and (cur_region.start.row == cur_region["end"].row)) then
        if (prev_region.start.row ~= cur_region.start.row) then
          vim.api.nvim_feedkeys("\27", "xn", false)
          do
            local _local_64_ = prev_region["end"]
            local end_col_20_auto = _local_64_.col
            local end_row_19_auto = _local_64_.row
            local _local_65_ = prev_region.start
            local start_col_18_auto = _local_65_.col
            local start_row_17_auto = _local_65_.row
            vim.api.nvim_buf_set_text(0, (start_row_17_auto - 1), start_col_18_auto, (end_row_19_auto - 1), (end_col_20_auto + 1), cur_contents)
          end
          do
            local _local_66_ = cur_region["end"]
            local end_col_20_auto = _local_66_.col
            local end_row_19_auto = _local_66_.row
            local _local_67_ = cur_region.start
            local start_col_18_auto = _local_67_.col
            local start_row_17_auto = _local_67_.row
            vim.api.nvim_buf_set_text(0, (start_row_17_auto - 1), start_col_18_auto, (end_row_19_auto - 1), (end_col_20_auto + 1), prev_contents)
          end
          local col_22_auto = cur_region.start.col
          local row_21_auto = cur_region.start.row
          return vim.api.nvim_win_set_cursor(0, {row_21_auto, col_22_auto})
        elseif ((prev_region.start.col < cur_region.start.col) and (prev_region["end"].col < cur_region.start.col)) then
          vim.api.nvim_feedkeys("\27", "xn", false)
          do
            local _local_68_ = prev_region["end"]
            local end_col_20_auto = _local_68_.col
            local end_row_19_auto = _local_68_.row
            local _local_69_ = prev_region.start
            local start_col_18_auto = _local_69_.col
            local start_row_17_auto = _local_69_.row
            vim.api.nvim_buf_set_text(0, (start_row_17_auto - 1), start_col_18_auto, (end_row_19_auto - 1), (end_col_20_auto + 1), cur_contents)
          end
          local adjusted_cur_region = adjust_region(prev_region, cur_region)
          do
            local _local_70_ = adjusted_cur_region["end"]
            local end_col_20_auto = _local_70_.col
            local end_row_19_auto = _local_70_.row
            local _local_71_ = adjusted_cur_region.start
            local start_col_18_auto = _local_71_.col
            local start_row_17_auto = _local_71_.row
            vim.api.nvim_buf_set_text(0, (start_row_17_auto - 1), start_col_18_auto, (end_row_19_auto - 1), (end_col_20_auto + 1), prev_contents)
          end
          local col_22_auto = adjusted_cur_region.start.col
          local row_21_auto = adjusted_cur_region.start.row
          return vim.api.nvim_win_set_cursor(0, {row_21_auto, col_22_auto})
        elseif ((cur_region.start.col < prev_region.start.col) and (cur_region["end"].col < prev_region.start.col)) then
          vim.api.nvim_feedkeys("\27", "xn", false)
          do
            local _local_72_ = cur_region["end"]
            local end_col_20_auto = _local_72_.col
            local end_row_19_auto = _local_72_.row
            local _local_73_ = cur_region.start
            local start_col_18_auto = _local_73_.col
            local start_row_17_auto = _local_73_.row
            vim.api.nvim_buf_set_text(0, (start_row_17_auto - 1), start_col_18_auto, (end_row_19_auto - 1), (end_col_20_auto + 1), prev_contents)
          end
          local adjusted_prev_region = adjust_region(cur_region, prev_region)
          do
            local _local_74_ = adjusted_prev_region["end"]
            local end_col_20_auto = _local_74_.col
            local end_row_19_auto = _local_74_.row
            local _local_75_ = adjusted_prev_region.start
            local start_col_18_auto = _local_75_.col
            local start_row_17_auto = _local_75_.row
            vim.api.nvim_buf_set_text(0, (start_row_17_auto - 1), start_col_18_auto, (end_row_19_auto - 1), (end_col_20_auto + 1), cur_contents)
          end
          local col_22_auto = cur_region.start.col
          local row_21_auto = cur_region.start.row
          return vim.api.nvim_win_set_cursor(0, {row_21_auto, col_22_auto})
        else
          return nil
        end
      else
        return nil
      end
    else
      return nil
    end
  end
  vim.keymap.set("x", "x", _54_)
  vim.keymap.set("x", "Y", "y`>")
  vim.keymap.set("n", "U", "<C-r>")
  vim.keymap.set({"n", "x"}, "n", "nzz")
  vim.keymap.set({"n", "x"}, "N", "Nzz")
  local function _79_()
    local buffers = vim.fn.getbufinfo()
    local num_listed
    do
      local acc = 0
      for _, buffer in ipairs(buffers) do
        if (1 == buffer.listed) then
          acc = (acc + 1)
        else
          acc = acc
        end
      end
      num_listed = acc
    end
    if (num_listed <= 1) then
      return vim.cmd.q()
    else
      vim.bo.buflisted = false
      return vim.api.nvim_buf_delete(0, {unload = true})
    end
  end
  vim.keymap.set("n", "q", _79_)
  local function _82_()
    if (vim.fn.argc() > 0) then
      vim.cmd("%argdel")
    else
    end
    vim.cmd({cmd = "mksession", bang = true})
    return vim.cmd.qa()
  end
  vim.keymap.set("n", "Q", _82_)
  vim.keymap.set("n", ">", "<Plug>MyRightShift", {silent = true})
  vim.keymap.set("n", "<", "<Plug>MyLeftShift", {silent = true})
  vim.keymap.set("n", "<Plug>MyRightShift", ">>ll:call repeat#set(\"\\<Plug>MyRightShift\")<CR>", {silent = true})
  vim.keymap.set("n", "<Plug>MyLeftShift", "<<hh:call repeat#set(\"\\<Plug>MyLeftShift\")<CR>", {silent = true})
  vim.keymap.set("n", "M", "m`J``")
  vim.keymap.set("x", "al", "$o0", {silent = true})
  vim.keymap.set("o", "al", ":<C-u>normal val<CR>", {silent = true})
  vim.keymap.set("x", "il", "g_o^", {silent = true})
  vim.keymap.set("o", "il", ":<C-u>normal vil<CR>", {silent = true})
  vim.keymap.set("n", "<C-s>", ":%s/\\v//cg<Left><Left><Left><Left>")
  vim.keymap.set("x", "<C-s>", ":s/\\v//cg<Left><Left><Left><Left>")
  vim.keymap.set("n", "<C-j>", ":bn<CR>", {silent = true})
  vim.keymap.set("n", "<C-k>", ":bp<CR>", {silent = true})
  vim.keymap.set("n", "<C-h>", "<C-w><C-h>", {})
  vim.keymap.set("n", "<C-l>", "<C-w><C-l>", {})
  do
    local function list_buffers()
      local buffer_ids = vim.api.nvim_list_bufs()
      local tbl_26_ = {}
      local i_27_ = 0
      for __6_auto, buffer_id in ipairs(buffer_ids) do
        local val_28_
        if vim.api.nvim_buf_get_option(buffer_id, "buflisted") then
          val_28_ = buffer_id
        else
          val_28_ = nil
        end
        if (nil ~= val_28_) then
          i_27_ = (i_27_ + 1)
          tbl_26_[i_27_] = val_28_
        else
        end
      end
      return tbl_26_
    end
    local function go_to_buffer(i)
      local buffer_ids = list_buffers()
      local buffer_id = buffer_ids[i]
      if buffer_id then
        return vim.cmd.buffer(buffer_id)
      else
        return nil
      end
    end
    local function move_buffer_to_index(desired_buffer_index)
      if (desired_buffer_index >= 1) then
        local buffer_ids = list_buffers()
        local current_buffer_id = vim.api.nvim_get_current_buf()
        local current_buffer_index = nil
        for buffer_index, buffer_id in ipairs(buffer_ids) do
          if current_buffer_index then break end
          if (buffer_id == current_buffer_id) then
            current_buffer_index = buffer_index
          else
          end
        end
        if (desired_buffer_index < current_buffer_index) then
          local left_buffer_ids_to_delete
          do
            local tbl_26_ = {}
            local i_27_ = 0
            local function _88_()
              local tbl_26_0 = {}
              local i_27_0 = 0
              for i_1_auto, x_2_auto in ipairs(buffer_ids) do
                local val_28_
                if (i_1_auto <= (desired_buffer_index - 1)) then
                  val_28_ = nil
                else
                  val_28_ = x_2_auto
                end
                if (nil ~= val_28_) then
                  i_27_0 = (i_27_0 + 1)
                  tbl_26_0[i_27_0] = val_28_
                else
                end
              end
              return tbl_26_0
            end
            for i_3_auto, x_4_auto in ipairs(_88_()) do
              local val_28_
              if (i_3_auto <= (current_buffer_index - desired_buffer_index)) then
                val_28_ = x_4_auto
              else
                val_28_ = nil
              end
              if (nil ~= val_28_) then
                i_27_ = (i_27_ + 1)
                tbl_26_[i_27_] = val_28_
              else
              end
            end
            left_buffer_ids_to_delete = tbl_26_
          end
          local left_filenames_to_reopen
          do
            local tbl_26_ = {}
            local i_27_ = 0
            for __6_auto, buffer_id in ipairs(left_buffer_ids_to_delete) do
              local val_28_ = vim.api.nvim_buf_get_name(buffer_id)
              if (nil ~= val_28_) then
                i_27_ = (i_27_ + 1)
                tbl_26_[i_27_] = val_28_
              else
              end
            end
            left_filenames_to_reopen = tbl_26_
          end
          local right_buffer_ids_to_delete
          do
            local tbl_26_ = {}
            local i_27_ = 0
            for i_1_auto, x_2_auto in ipairs(buffer_ids) do
              local val_28_
              if (i_1_auto <= current_buffer_index) then
                val_28_ = nil
              else
                val_28_ = x_2_auto
              end
              if (nil ~= val_28_) then
                i_27_ = (i_27_ + 1)
                tbl_26_[i_27_] = val_28_
              else
              end
            end
            right_buffer_ids_to_delete = tbl_26_
          end
          local right_filenames_to_reopen
          do
            local tbl_26_ = {}
            local i_27_ = 0
            for __6_auto, buffer_id in ipairs(right_buffer_ids_to_delete) do
              local val_28_ = vim.api.nvim_buf_get_name(buffer_id)
              if (nil ~= val_28_) then
                i_27_ = (i_27_ + 1)
                tbl_26_[i_27_] = val_28_
              else
              end
            end
            right_filenames_to_reopen = tbl_26_
          end
          for _, buffer_id in ipairs(left_buffer_ids_to_delete) do
            vim.api.nvim_buf_delete(buffer_id, {force = true})
          end
          for _, buffer_id in ipairs(right_buffer_ids_to_delete) do
            vim.api.nvim_buf_delete(buffer_id, {force = true})
          end
          for _, filename in ipairs(left_filenames_to_reopen) do
            vim.cmd.badd(filename)
          end
          for _, filename in ipairs(right_filenames_to_reopen) do
            vim.cmd.badd(filename)
          end
          local lualine = require("lualine")
          return lualine.refresh()
        elseif (desired_buffer_index > current_buffer_index) then
          local buffer_ids_to_delete
          do
            local tbl_26_ = {}
            local i_27_ = 0
            for i_1_auto, x_2_auto in ipairs(buffer_ids) do
              local val_28_
              if (i_1_auto <= desired_buffer_index) then
                val_28_ = nil
              else
                val_28_ = x_2_auto
              end
              if (nil ~= val_28_) then
                i_27_ = (i_27_ + 1)
                tbl_26_[i_27_] = val_28_
              else
              end
            end
            buffer_ids_to_delete = tbl_26_
          end
          local filenames_to_reopen
          do
            local tbl_26_ = {}
            local i_27_ = 0
            for __6_auto, buffer_id in ipairs(buffer_ids_to_delete) do
              local val_28_ = vim.api.nvim_buf_get_name(buffer_id)
              if (nil ~= val_28_) then
                i_27_ = (i_27_ + 1)
                tbl_26_[i_27_] = val_28_
              else
              end
            end
            filenames_to_reopen = tbl_26_
          end
          local current_filename = vim.api.nvim_buf_get_name(0)
          vim.api.nvim_buf_delete(current_buffer_id, {force = true})
          for _, buffer_id in ipairs(buffer_ids_to_delete) do
            vim.api.nvim_buf_delete(buffer_id, {force = true})
          end
          vim.cmd.edit(current_filename)
          for _, filename in ipairs(filenames_to_reopen) do
            vim.cmd.badd(filename)
          end
          return nil
        else
          return nil
        end
      else
        return nil
      end
    end
    local function _102_()
      return go_to_buffer(1)
    end
    vim.keymap.set("n", "1", _102_)
    local function _103_()
      return go_to_buffer(2)
    end
    vim.keymap.set("n", "2", _103_)
    local function _104_()
      return go_to_buffer(3)
    end
    vim.keymap.set("n", "3", _104_)
    local function _105_()
      return go_to_buffer(4)
    end
    vim.keymap.set("n", "4", _105_)
    local function _106_()
      return go_to_buffer(5)
    end
    vim.keymap.set("n", "5", _106_)
    local function _107_()
      return move_buffer_to_index(1)
    end
    vim.keymap.set("n", "<Space>1", _107_)
    local function _108_()
      return move_buffer_to_index(2)
    end
    vim.keymap.set("n", "<Space>2", _108_)
    local function _109_()
      return move_buffer_to_index(3)
    end
    vim.keymap.set("n", "<Space>3", _109_)
    local function _110_()
      return move_buffer_to_index(4)
    end
    vim.keymap.set("n", "<Space>4", _110_)
    local function _111_()
      return move_buffer_to_index(5)
    end
    vim.keymap.set("n", "<Space>5", _111_)
  end
  vim.keymap.set("n", "<Space>s", "m`vip<Esc>:silent '<,'>w !repld-send --no-echo<CR>``", {silent = true})
  vim.keymap.set("n", "<Space>S", "m`:silent w !repld-send<CR>``", {silent = true})
  vim.keymap.set("x", "<Space>s", "m`<Esc>:silent '<,'>w !repld-send<CR>``", {silent = true})
  vim.keymap.set("i", "<C-v>", "<C-r>*")
  vim.keymap.set("i", "<C-h>", "<C-w>")
  vim.keymap.set("c", "<C-h>", "<Left>")
  vim.keymap.set("c", "<C-j>", "<Down>")
  vim.keymap.set("c", "<C-k>", "<Up>")
  vim.keymap.set("c", "<C-l>", "<Right>")
  do
    local number_regex = "0x\\x\\+\\|\\d\\+\\(\\.\\d\\+\\)\\?"
    local function _112_()
      local matched_line = vim.fn.search(number_regex, "ceW")
      if (matched_line ~= 0) then
        vim.cmd("normal! v")
        return vim.fn.search(number_regex, "bcW")
      else
        return nil
      end
    end
    vim.keymap.set("o", "n", _112_)
  end
  local function _114_()
    if (vim.o.background == "dark") then
      vim.o.background = "light"
    else
      vim.o.background = "dark"
    end
    return nil
  end
  vim.keymap.set("n", "<Space>tb", _114_, {desc = "Toggle background dark/light"})
  local function _116_()
    vim.keymap.del("i", "<C-u>")
    vim.keymap.set("i", "<C-u><<", "\194\171")
    vim.keymap.set("i", "<C-u>>>", "\194\187")
    vim.keymap.set("i", "<C-U><<<", "\226\139\152")
    vim.keymap.set("i", "<C-U>>>>", "\226\139\153")
    vim.keymap.set("i", "<C-u>not", "\194\172")
    vim.keymap.set("i", "<C-u>+-", "\194\177")
    vim.keymap.set("i", "<C-u>`", "\194\180")
    vim.keymap.set("i", "<C-u>micro", "\194\181")
    vim.keymap.set("i", "<C-u>mult", "\195\151")
    vim.keymap.set("i", "<C-u>div", "\195\183")
    vim.keymap.set("i", "<C-u>Gamma", "\206\147")
    vim.keymap.set("i", "<C-u>Delta", "\206\148")
    vim.keymap.set("i", "<C-u>Theta", "\206\152")
    vim.keymap.set("i", "<C-u>Lambda", "\206\155")
    vim.keymap.set("i", "<C-u>Xi", "\206\158")
    vim.keymap.set("i", "<C-u>Pi", "\206\160")
    vim.keymap.set("i", "<C-u>Sigma", "\206\163")
    vim.keymap.set("i", "<C-u>Upsilon", "\206\165")
    vim.keymap.set("i", "<C-u>Phi", "\206\166")
    vim.keymap.set("i", "<C-u>Psi", "\206\168")
    vim.keymap.set("i", "<C-u>Omega", "\206\169")
    vim.keymap.set("i", "<C-u>alpha", "\206\177")
    vim.keymap.set("i", "<C-u>beta", "\206\178")
    vim.keymap.set("i", "<C-u>gamma", "\206\179")
    vim.keymap.set("i", "<C-u>delta", "\206\180")
    vim.keymap.set("i", "<C-u>epsilon", "\206\181")
    vim.keymap.set("i", "<C-u>zeta", "\206\182")
    vim.keymap.set("i", "<C-u>eta", "\206\183")
    vim.keymap.set("i", "<C-u>theta", "\206\184")
    vim.keymap.set("i", "<C-u>iota", "\206\185")
    vim.keymap.set("i", "<C-u>kappa", "\206\186")
    vim.keymap.set("i", "<C-u>lambda", "\206\187")
    vim.keymap.set("i", "<C-u>mu", "\206\188")
    vim.keymap.set("i", "<C-u>nu", "\206\189")
    vim.keymap.set("i", "<C-u>xi", "\206\190")
    vim.keymap.set("i", "<C-u>pi", "\207\128")
    vim.keymap.set("i", "<C-u>rho", "\207\129")
    vim.keymap.set("i", "<C-u>sigma", "\207\131")
    vim.keymap.set("i", "<C-u>tau", "\207\132")
    vim.keymap.set("i", "<C-u>upsilon", "\207\133")
    vim.keymap.set("i", "<C-u>phi", "\207\134")
    vim.keymap.set("i", "<C-u>chi", "\207\135")
    vim.keymap.set("i", "<C-u>psi", "\207\136")
    vim.keymap.set("i", "<C-u>omega", "\207\137")
    vim.keymap.set("i", "<C-u>^0", "\226\129\176")
    vim.keymap.set("i", "<C-u>^1", "\194\185")
    vim.keymap.set("i", "<C-u>^2", "\194\178")
    vim.keymap.set("i", "<C-u>^3", "\194\179")
    vim.keymap.set("i", "<C-u>^4", "\226\129\180")
    vim.keymap.set("i", "<C-u>^5", "\226\129\181")
    vim.keymap.set("i", "<C-u>^6", "\226\129\182")
    vim.keymap.set("i", "<C-u>^7", "\226\129\183")
    vim.keymap.set("i", "<C-u>^8", "\226\129\184")
    vim.keymap.set("i", "<C-u>^9", "\226\129\185")
    vim.keymap.set("i", "<C-u>^a", "\225\181\131")
    vim.keymap.set("i", "<C-u>^b", "\225\181\135")
    vim.keymap.set("i", "<C-u>^d", "\225\181\136")
    vim.keymap.set("i", "<C-u>^e", "\225\181\137")
    vim.keymap.set("i", "<C-u>^g", "\225\181\141")
    vim.keymap.set("i", "<C-u>^i", "\226\129\177")
    vim.keymap.set("i", "<C-u>^k", "\225\181\143")
    vim.keymap.set("i", "<C-u>^m", "\225\181\144")
    vim.keymap.set("i", "<C-u>^n", "\226\129\191")
    vim.keymap.set("i", "<C-u>^o", "\225\181\146")
    vim.keymap.set("i", "<C-u>^p", "\225\181\150")
    vim.keymap.set("i", "<C-u>^t", "\225\181\151")
    vim.keymap.set("i", "<C-u>^u", "\225\181\152")
    vim.keymap.set("i", "<C-u>^v", "\225\181\155")
    vim.keymap.set("i", "<C-u>^A", "\225\180\172")
    vim.keymap.set("i", "<C-u>^B", "\225\180\174")
    vim.keymap.set("i", "<C-u>^D", "\225\180\176")
    vim.keymap.set("i", "<C-u>^E", "\225\180\177")
    vim.keymap.set("i", "<C-u>^G", "\225\180\179")
    vim.keymap.set("i", "<C-u>^H", "\225\180\180")
    vim.keymap.set("i", "<C-u>^I", "\225\180\181")
    vim.keymap.set("i", "<C-u>^J", "\225\180\182")
    vim.keymap.set("i", "<C-u>^K", "\225\180\183")
    vim.keymap.set("i", "<C-u>^L", "\225\180\184")
    vim.keymap.set("i", "<C-u>^M", "\225\180\185")
    vim.keymap.set("i", "<C-u>^N", "\225\180\186")
    vim.keymap.set("i", "<C-u>^O", "\225\180\188")
    vim.keymap.set("i", "<C-u>^P", "\225\180\190")
    vim.keymap.set("i", "<C-u>^R", "\225\180\191")
    vim.keymap.set("i", "<C-u>^T", "\225\181\128")
    vim.keymap.set("i", "<C-u>^U", "\225\181\129")
    vim.keymap.set("i", "<C-u>^W", "\225\181\130")
    vim.keymap.set("i", "<C-u>^alpha", "\225\181\133")
    vim.keymap.set("i", "<C-u>^beta", "\225\181\157")
    vim.keymap.set("i", "<C-u>^gamma", "\225\181\158")
    vim.keymap.set("i", "<C-u>^delta", "\225\181\159")
    vim.keymap.set("i", "<C-u>^phi", "\225\181\160")
    vim.keymap.set("i", "<C-u>^chi", "\225\181\161")
    vim.keymap.set("i", "<C-u>_a", "\226\130\144")
    vim.keymap.set("i", "<C-u>_e", "\226\130\145")
    vim.keymap.set("i", "<C-u>_h", "\226\130\149")
    vim.keymap.set("i", "<C-u>_i", "\225\181\162")
    vim.keymap.set("i", "<C-u>_k", "\226\130\150")
    vim.keymap.set("i", "<C-u>_l", "\226\130\151")
    vim.keymap.set("i", "<C-u>_m", "\226\130\152")
    vim.keymap.set("i", "<C-u>_n", "\226\130\153")
    vim.keymap.set("i", "<C-u>_o", "\226\130\146")
    vim.keymap.set("i", "<C-u>_p", "\226\130\154")
    vim.keymap.set("i", "<C-u>_r", "\225\181\163")
    vim.keymap.set("i", "<C-u>_s", "\226\130\155")
    vim.keymap.set("i", "<C-u>_t", "\226\130\156")
    vim.keymap.set("i", "<C-u>_u", "\225\181\164")
    vim.keymap.set("i", "<C-u>_v", "\225\181\165")
    vim.keymap.set("i", "<C-u>_x", "\226\130\147")
    vim.keymap.set("i", "<C-u>_beta", "\225\181\166")
    vim.keymap.set("i", "<C-u>_gamma", "\225\181\167")
    vim.keymap.set("i", "<C-u>_rho", "\225\181\168")
    vim.keymap.set("i", "<C-u>_phi", "\225\181\169")
    vim.keymap.set("i", "<C-u>_chi", "\225\181\170")
    vim.keymap.set("i", "<C-u>!!", "\226\128\188")
    vim.keymap.set("i", "<C-u>??", "\226\129\135")
    vim.keymap.set("i", "<C-u>?!", "\226\129\136")
    vim.keymap.set("i", "<C-u>!?", "\226\129\137")
    vim.keymap.set("i", "<C-u>_*", "\226\129\142")
    vim.keymap.set("i", "<C-u>^+", "\226\129\186")
    vim.keymap.set("i", "<C-u>^-", "\226\129\187")
    vim.keymap.set("i", "<C-u>^=", "\226\129\188")
    vim.keymap.set("i", "<C-u>^(", "\226\129\189")
    vim.keymap.set("i", "<C-u>^)", "\226\129\190")
    vim.keymap.set("i", "<C-u>_0", "\226\130\128")
    vim.keymap.set("i", "<C-u>_1", "\226\130\129")
    vim.keymap.set("i", "<C-u>_2", "\226\130\130")
    vim.keymap.set("i", "<C-u>_3", "\226\130\131")
    vim.keymap.set("i", "<C-u>_4", "\226\130\132")
    vim.keymap.set("i", "<C-u>_5", "\226\130\133")
    vim.keymap.set("i", "<C-u>_6", "\226\130\134")
    vim.keymap.set("i", "<C-u>_7", "\226\130\135")
    vim.keymap.set("i", "<C-u>_8", "\226\130\136")
    vim.keymap.set("i", "<C-u>_9", "\226\130\137")
    vim.keymap.set("i", "<C-u>_+", "\226\130\138")
    vim.keymap.set("i", "<C-u>_-", "\226\130\139")
    vim.keymap.set("i", "<C-u>_=", "\226\130\140")
    vim.keymap.set("i", "<C-u>_(", "\226\130\141")
    vim.keymap.set("i", "<C-u>_)", "\226\130\142")
    vim.keymap.set("i", "<C-U>tm", "\226\132\162")
    vim.keymap.set("i", "<C-U><-", "\226\134\144")
    vim.keymap.set("i", "<C-U>-^", "\226\134\145")
    vim.keymap.set("i", "<C-U>->", "\226\134\146")
    vim.keymap.set("i", "<C-U>-v", "\226\134\147")
    vim.keymap.set("i", "<C-U><~", "\226\134\156")
    vim.keymap.set("i", "<C-U>~>", "\226\134\157")
    vim.keymap.set("i", "<C-U><<-", "\226\134\158")
    vim.keymap.set("i", "<C-U>-^^", "\226\134\159")
    vim.keymap.set("i", "<C-U>->>", "\226\134\160")
    vim.keymap.set("i", "<C-U>-vv", "\226\134\161")
    vim.keymap.set("i", "<C-U><-(", "\226\134\162")
    vim.keymap.set("i", "<C-U>)->", "\226\134\163")
    vim.keymap.set("i", "<C-U><-<Bar>", "\226\134\164")
    vim.keymap.set("i", "<C-U><Bar>-^", "\226\134\165")
    vim.keymap.set("i", "<C-U><Bar>->", "\226\134\166")
    vim.keymap.set("i", "<C-U><Bar>-v", "\226\134\167")
    vim.keymap.set("i", "<C-U></", "\226\134\169")
    vim.keymap.set("i", "<C-U>\\>", "\226\134\170")
    vim.keymap.set("i", "<C-U><=", "\226\135\144")
    vim.keymap.set("i", "<C-U>=^", "\226\135\145")
    vim.keymap.set("i", "<C-U>=>", "\226\135\146")
    vim.keymap.set("i", "<C-U>=v", "\226\135\147")
    vim.keymap.set("i", "<C-U><=>", "\226\135\148")
    vim.keymap.set("i", "<C-U>^=v", "\226\135\149")
    vim.keymap.set("i", "<C-u>forall", "\226\136\128")
    vim.keymap.set("i", "<C-u>exists", "\226\136\131")
    vim.keymap.set("i", "<C-u>nexists", "\226\136\132")
    vim.keymap.set("i", "<C-u>empty", "\226\136\133")
    vim.keymap.set("i", "<C-u>incr", "\226\136\134")
    vim.keymap.set("i", "<C-u>nabla", "\226\136\135")
    vim.keymap.set("i", "<C-u>elem", "\226\136\136")
    vim.keymap.set("i", "<C-u>nelem", "\226\136\137")
    vim.keymap.set("i", "<C-u>selem", "\226\136\138")
    vim.keymap.set("i", "<C-u>contains", "\226\136\139")
    vim.keymap.set("i", "<C-u>ncontains", "\226\136\140")
    vim.keymap.set("i", "<C-u>scontains", "\226\136\141")
    vim.keymap.set("i", "<C-u>product", "\226\136\143")
    vim.keymap.set("i", "<C-u>coproduct", "\226\136\144")
    vim.keymap.set("i", "<C-u>sum", "\226\136\145")
    vim.keymap.set("i", "<C-u>bullet", "\226\136\153")
    vim.keymap.set("i", "<C-u>infinity", "\226\136\158")
    vim.keymap.set("i", "<C-u>and", "\226\136\167")
    vim.keymap.set("i", "<C-u>or", "\226\136\168")
    vim.keymap.set("i", "<C-u>intersection", "\226\136\169")
    vim.keymap.set("i", "<C-u>union", "\226\136\170")
    vim.keymap.set("i", "<C-U>/=", "\226\137\160")
    vim.keymap.set("i", "<C-U>=3", "\226\137\161")
    vim.keymap.set("i", "<C-U>/=3", "\226\137\162")
    vim.keymap.set("i", "<C-U>=<", "\226\137\164")
    vim.keymap.set("i", "<C-U>>=", "\226\137\165")
    vim.keymap.set("i", "<C-U>/<", "\226\137\174")
    vim.keymap.set("i", "<C-U>/>", "\226\137\175")
    vim.keymap.set("i", "<C-U>/=<", "\226\137\176")
    vim.keymap.set("i", "<C-U>/>=", "\226\137\177")
    vim.keymap.set("i", "<C-U>psubset", "\226\138\130")
    vim.keymap.set("i", "<C-U>psuperset", "\226\138\131")
    vim.keymap.set("i", "<C-U>/psubset", "\226\138\132")
    vim.keymap.set("i", "<C-U>/psuperset", "\226\138\133")
    vim.keymap.set("i", "<C-U>subset", "\226\138\134")
    vim.keymap.set("i", "<C-U>superset", "\226\138\135")
    vim.keymap.set("i", "<C-U>/subset", "\226\138\136")
    vim.keymap.set("i", "<C-U>/superset", "\226\138\137")
    vim.keymap.set("i", "<C-U>top", "\226\138\164")
    vim.keymap.set("i", "<C-U>bottom", "\226\138\165")
    vim.keymap.set("i", "<C-U>xor", "\226\138\187")
    vim.keymap.set("i", "<C-U>nand", "\226\138\188")
    vim.keymap.set("i", "<C-U>nor", "\226\138\189")
    vim.keymap.set("i", "<C-U>n-and", "\226\139\128")
    vim.keymap.set("i", "<C-U>n-or", "\226\139\129")
    vim.keymap.set("i", "<C-U>n-intersect", "\226\139\130")
    vim.keymap.set("i", "<C-U>n-union", "\226\139\131")
    vim.keymap.set("i", "<C-U>[[", "\226\159\166")
    vim.keymap.set("i", "<C-U>]]", "\226\159\167")
    vim.keymap.set("i", "<C-U>[<", "\226\159\168")
    vim.keymap.set("i", "<C-U>>]", "\226\159\169")
    vim.keymap.set("i", "<C-U>[<<", "\226\159\170")
    vim.keymap.set("i", "<C-U>>>]", "\226\159\171")
    vim.keymap.set("i", "<C-U>{{", "\226\166\131")
    vim.keymap.set("i", "<C-U>}}", "\226\166\132")
    vim.keymap.set("i", "<C-U>((", "\226\166\133")
    vim.keymap.set("i", "<C-U>))", "\226\166\134")
    vim.keymap.set("i", "<C-u>;", "\226\168\190")
    vim.keymap.set("i", "<C-U>bA", "\240\157\144\128")
    vim.keymap.set("i", "<C-U>bB", "\240\157\144\129")
    vim.keymap.set("i", "<C-U>bC", "\240\157\144\130")
    vim.keymap.set("i", "<C-U>bD", "\240\157\144\131")
    vim.keymap.set("i", "<C-U>bE", "\240\157\144\132")
    vim.keymap.set("i", "<C-U>bF", "\240\157\144\133")
    vim.keymap.set("i", "<C-U>bG", "\240\157\144\134")
    vim.keymap.set("i", "<C-U>bH", "\240\157\144\135")
    vim.keymap.set("i", "<C-U>bI", "\240\157\144\136")
    vim.keymap.set("i", "<C-U>bJ", "\240\157\144\137")
    vim.keymap.set("i", "<C-U>bK", "\240\157\144\138")
    vim.keymap.set("i", "<C-U>bL", "\240\157\144\139")
    vim.keymap.set("i", "<C-U>bM", "\240\157\144\140")
    vim.keymap.set("i", "<C-U>bN", "\240\157\144\141")
    vim.keymap.set("i", "<C-U>bO", "\240\157\144\142")
    vim.keymap.set("i", "<C-U>bP", "\240\157\144\143")
    vim.keymap.set("i", "<C-U>bQ", "\240\157\144\144")
    vim.keymap.set("i", "<C-U>bR", "\240\157\144\145")
    vim.keymap.set("i", "<C-U>bS", "\240\157\144\146")
    vim.keymap.set("i", "<C-U>bT", "\240\157\144\147")
    vim.keymap.set("i", "<C-U>bU", "\240\157\144\148")
    vim.keymap.set("i", "<C-U>bV", "\240\157\144\149")
    vim.keymap.set("i", "<C-U>bW", "\240\157\144\150")
    vim.keymap.set("i", "<C-U>bX", "\240\157\144\151")
    vim.keymap.set("i", "<C-U>bY", "\240\157\144\152")
    vim.keymap.set("i", "<C-U>bZ", "\240\157\144\153")
    vim.keymap.set("i", "<C-U>ba", "\240\157\144\154")
    vim.keymap.set("i", "<C-U>bb", "\240\157\144\155")
    vim.keymap.set("i", "<C-U>bc", "\240\157\144\156")
    vim.keymap.set("i", "<C-U>bd", "\240\157\144\157")
    vim.keymap.set("i", "<C-U>be", "\240\157\144\158")
    vim.keymap.set("i", "<C-U>bf", "\240\157\144\159")
    vim.keymap.set("i", "<C-U>bg", "\240\157\144\160")
    vim.keymap.set("i", "<C-U>bh", "\240\157\144\161")
    vim.keymap.set("i", "<C-U>bi", "\240\157\144\162")
    vim.keymap.set("i", "<C-U>bj", "\240\157\144\163")
    vim.keymap.set("i", "<C-U>bk", "\240\157\144\164")
    vim.keymap.set("i", "<C-U>bl", "\240\157\144\165")
    vim.keymap.set("i", "<C-U>bm", "\240\157\144\166")
    vim.keymap.set("i", "<C-U>bn", "\240\157\144\167")
    vim.keymap.set("i", "<C-U>bo", "\240\157\144\168")
    vim.keymap.set("i", "<C-U>bp", "\240\157\144\169")
    vim.keymap.set("i", "<C-U>bq", "\240\157\144\170")
    vim.keymap.set("i", "<C-U>br", "\240\157\144\171")
    vim.keymap.set("i", "<C-U>bs", "\240\157\144\172")
    vim.keymap.set("i", "<C-U>bt", "\240\157\144\173")
    vim.keymap.set("i", "<C-U>bu", "\240\157\144\174")
    vim.keymap.set("i", "<C-U>bv", "\240\157\144\175")
    vim.keymap.set("i", "<C-U>bw", "\240\157\144\176")
    vim.keymap.set("i", "<C-U>bx", "\240\157\144\177")
    vim.keymap.set("i", "<C-U>by", "\240\157\144\178")
    vim.keymap.set("i", "<C-U>bz", "\240\157\144\179")
    vim.keymap.set("i", "<C-U>iA", "\240\157\144\180")
    vim.keymap.set("i", "<C-U>iB", "\240\157\144\181")
    vim.keymap.set("i", "<C-U>iC", "\240\157\144\182")
    vim.keymap.set("i", "<C-U>iD", "\240\157\144\183")
    vim.keymap.set("i", "<C-U>iE", "\240\157\144\184")
    vim.keymap.set("i", "<C-U>iF", "\240\157\144\185")
    vim.keymap.set("i", "<C-U>iG", "\240\157\144\186")
    vim.keymap.set("i", "<C-U>iH", "\240\157\144\187")
    vim.keymap.set("i", "<C-U>iI", "\240\157\144\188")
    vim.keymap.set("i", "<C-U>iJ", "\240\157\144\189")
    vim.keymap.set("i", "<C-U>iK", "\240\157\144\190")
    vim.keymap.set("i", "<C-U>iL", "\240\157\144\191")
    vim.keymap.set("i", "<C-U>iM", "\240\157\145\128")
    vim.keymap.set("i", "<C-U>iN", "\240\157\145\129")
    vim.keymap.set("i", "<C-U>iO", "\240\157\145\130")
    vim.keymap.set("i", "<C-U>iP", "\240\157\145\131")
    vim.keymap.set("i", "<C-U>iQ", "\240\157\145\132")
    vim.keymap.set("i", "<C-U>iR", "\240\157\145\133")
    vim.keymap.set("i", "<C-U>iS", "\240\157\145\134")
    vim.keymap.set("i", "<C-U>iT", "\240\157\145\135")
    vim.keymap.set("i", "<C-U>iU", "\240\157\145\136")
    vim.keymap.set("i", "<C-U>iV", "\240\157\145\137")
    vim.keymap.set("i", "<C-U>iW", "\240\157\145\138")
    vim.keymap.set("i", "<C-U>iX", "\240\157\145\139")
    vim.keymap.set("i", "<C-U>iY", "\240\157\145\140")
    vim.keymap.set("i", "<C-U>iZ", "\240\157\145\141")
    vim.keymap.set("i", "<C-U>ia", "\240\157\145\142")
    vim.keymap.set("i", "<C-U>ib", "\240\157\145\143")
    vim.keymap.set("i", "<C-U>ic", "\240\157\145\144")
    vim.keymap.set("i", "<C-U>id", "\240\157\145\145")
    vim.keymap.set("i", "<C-U>ie", "\240\157\145\146")
    vim.keymap.set("i", "<C-U>if", "\240\157\145\147")
    vim.keymap.set("i", "<C-U>ig", "\240\157\145\148")
    vim.keymap.set("i", "<C-U>ih", "\226\132\142")
    vim.keymap.set("i", "<C-U>ii", "\240\157\145\150")
    vim.keymap.set("i", "<C-U>ij", "\240\157\145\151")
    vim.keymap.set("i", "<C-U>ik", "\240\157\145\152")
    vim.keymap.set("i", "<C-U>il", "\240\157\145\153")
    vim.keymap.set("i", "<C-U>im", "\240\157\145\154")
    vim.keymap.set("i", "<C-U>in", "\240\157\145\155")
    vim.keymap.set("i", "<C-U>io", "\240\157\145\156")
    vim.keymap.set("i", "<C-U>ip", "\240\157\145\157")
    vim.keymap.set("i", "<C-U>iq", "\240\157\145\158")
    vim.keymap.set("i", "<C-U>ir", "\240\157\145\159")
    vim.keymap.set("i", "<C-U>is", "\240\157\145\160")
    vim.keymap.set("i", "<C-U>it", "\240\157\145\161")
    vim.keymap.set("i", "<C-U>iu", "\240\157\145\162")
    vim.keymap.set("i", "<C-U>iv", "\240\157\145\163")
    vim.keymap.set("i", "<C-U>iw", "\240\157\145\164")
    vim.keymap.set("i", "<C-U>ix", "\240\157\145\165")
    vim.keymap.set("i", "<C-U>iy", "\240\157\145\166")
    vim.keymap.set("i", "<C-U>iz", "\240\157\145\167")
    vim.keymap.set("i", "<C-U>biA", "\240\157\145\168")
    vim.keymap.set("i", "<C-U>biB", "\240\157\145\169")
    vim.keymap.set("i", "<C-U>biC", "\240\157\145\170")
    vim.keymap.set("i", "<C-U>biD", "\240\157\145\171")
    vim.keymap.set("i", "<C-U>biE", "\240\157\145\172")
    vim.keymap.set("i", "<C-U>biF", "\240\157\145\173")
    vim.keymap.set("i", "<C-U>biG", "\240\157\145\174")
    vim.keymap.set("i", "<C-U>biH", "\240\157\145\175")
    vim.keymap.set("i", "<C-U>biI", "\240\157\145\176")
    vim.keymap.set("i", "<C-U>biJ", "\240\157\145\177")
    vim.keymap.set("i", "<C-U>biK", "\240\157\145\178")
    vim.keymap.set("i", "<C-U>biL", "\240\157\145\179")
    vim.keymap.set("i", "<C-U>biM", "\240\157\145\180")
    vim.keymap.set("i", "<C-U>biN", "\240\157\145\181")
    vim.keymap.set("i", "<C-U>biO", "\240\157\145\182")
    vim.keymap.set("i", "<C-U>biP", "\240\157\145\183")
    vim.keymap.set("i", "<C-U>biQ", "\240\157\145\184")
    vim.keymap.set("i", "<C-U>biR", "\240\157\145\185")
    vim.keymap.set("i", "<C-U>biS", "\240\157\145\186")
    vim.keymap.set("i", "<C-U>biT", "\240\157\145\187")
    vim.keymap.set("i", "<C-U>biU", "\240\157\145\188")
    vim.keymap.set("i", "<C-U>biV", "\240\157\145\189")
    vim.keymap.set("i", "<C-U>biW", "\240\157\145\190")
    vim.keymap.set("i", "<C-U>biX", "\240\157\145\191")
    vim.keymap.set("i", "<C-U>biY", "\240\157\146\128")
    vim.keymap.set("i", "<C-U>biZ", "\240\157\146\129")
    vim.keymap.set("i", "<C-U>bia", "\240\157\146\130")
    vim.keymap.set("i", "<C-U>bib", "\240\157\146\131")
    vim.keymap.set("i", "<C-U>bic", "\240\157\146\132")
    vim.keymap.set("i", "<C-U>bid", "\240\157\146\133")
    vim.keymap.set("i", "<C-U>bie", "\240\157\146\134")
    vim.keymap.set("i", "<C-U>bif", "\240\157\146\135")
    vim.keymap.set("i", "<C-U>big", "\240\157\146\136")
    vim.keymap.set("i", "<C-U>bih", "\240\157\146\137")
    vim.keymap.set("i", "<C-U>bii", "\240\157\146\138")
    vim.keymap.set("i", "<C-U>bij", "\240\157\146\139")
    vim.keymap.set("i", "<C-U>bik", "\240\157\146\140")
    vim.keymap.set("i", "<C-U>bil", "\240\157\146\141")
    vim.keymap.set("i", "<C-U>bim", "\240\157\146\142")
    vim.keymap.set("i", "<C-U>bin", "\240\157\146\143")
    vim.keymap.set("i", "<C-U>bio", "\240\157\146\144")
    vim.keymap.set("i", "<C-U>bip", "\240\157\146\145")
    vim.keymap.set("i", "<C-U>biq", "\240\157\146\146")
    vim.keymap.set("i", "<C-U>bir", "\240\157\146\147")
    vim.keymap.set("i", "<C-U>bis", "\240\157\146\148")
    vim.keymap.set("i", "<C-U>bit", "\240\157\146\149")
    vim.keymap.set("i", "<C-U>biu", "\240\157\146\150")
    vim.keymap.set("i", "<C-U>biv", "\240\157\146\151")
    vim.keymap.set("i", "<C-U>biw", "\240\157\146\152")
    vim.keymap.set("i", "<C-U>bix", "\240\157\146\153")
    vim.keymap.set("i", "<C-U>biy", "\240\157\146\154")
    vim.keymap.set("i", "<C-U>biz", "\240\157\146\155")
    vim.keymap.set("i", "<C-U>sA", "\240\157\146\156")
    vim.keymap.set("i", "<C-U>sB", "\226\132\172")
    vim.keymap.set("i", "<C-U>sC", "\240\157\146\158")
    vim.keymap.set("i", "<C-U>sD", "\240\157\146\159")
    vim.keymap.set("i", "<C-U>sE", "\226\132\176")
    vim.keymap.set("i", "<C-U>sF", "\226\132\177")
    vim.keymap.set("i", "<C-U>sG", "\240\157\146\162")
    vim.keymap.set("i", "<C-U>sH", "\226\132\139")
    vim.keymap.set("i", "<C-U>sI", "\226\132\144")
    vim.keymap.set("i", "<C-U>sJ", "\240\157\146\165")
    vim.keymap.set("i", "<C-U>sK", "\240\157\146\166")
    vim.keymap.set("i", "<C-U>sL", "\226\132\146")
    vim.keymap.set("i", "<C-U>sM", "\226\132\179")
    vim.keymap.set("i", "<C-U>sN", "\240\157\146\169")
    vim.keymap.set("i", "<C-U>sO", "\240\157\146\170")
    vim.keymap.set("i", "<C-U>sP", "\240\157\146\171")
    vim.keymap.set("i", "<C-U>sQ", "\240\157\146\172")
    vim.keymap.set("i", "<C-U>sR", "\226\132\155")
    vim.keymap.set("i", "<C-U>sS", "\240\157\146\174")
    vim.keymap.set("i", "<C-U>sT", "\240\157\146\175")
    vim.keymap.set("i", "<C-U>sU", "\240\157\146\176")
    vim.keymap.set("i", "<C-U>sV", "\240\157\146\177")
    vim.keymap.set("i", "<C-U>sW", "\240\157\146\178")
    vim.keymap.set("i", "<C-U>sX", "\240\157\146\179")
    vim.keymap.set("i", "<C-U>sY", "\240\157\146\180")
    vim.keymap.set("i", "<C-U>sZ", "\240\157\146\181")
    vim.keymap.set("i", "<C-U>sa", "\240\157\146\182")
    vim.keymap.set("i", "<C-U>sb", "\240\157\146\183")
    vim.keymap.set("i", "<C-U>sc", "\240\157\146\184")
    vim.keymap.set("i", "<C-U>sd", "\240\157\146\185")
    vim.keymap.set("i", "<C-U>se", "\226\132\175")
    vim.keymap.set("i", "<C-U>sf", "\240\157\146\187")
    vim.keymap.set("i", "<C-U>sg", "\226\132\138")
    vim.keymap.set("i", "<C-U>sh", "\240\157\146\189")
    vim.keymap.set("i", "<C-U>si", "\240\157\146\190")
    vim.keymap.set("i", "<C-U>sj", "\240\157\146\191")
    vim.keymap.set("i", "<C-U>sk", "\240\157\147\128")
    vim.keymap.set("i", "<C-U>sl", "\226\132\147")
    vim.keymap.set("i", "<C-U>sm", "\240\157\147\130")
    vim.keymap.set("i", "<C-U>sn", "\240\157\147\131")
    vim.keymap.set("i", "<C-U>so", "\226\132\180")
    vim.keymap.set("i", "<C-U>sp", "\240\157\147\133")
    vim.keymap.set("i", "<C-U>sq", "\240\157\147\134")
    vim.keymap.set("i", "<C-U>sr", "\240\157\147\135")
    vim.keymap.set("i", "<C-U>ss", "\240\157\147\136")
    vim.keymap.set("i", "<C-U>st", "\240\157\147\137")
    vim.keymap.set("i", "<C-U>su", "\240\157\147\138")
    vim.keymap.set("i", "<C-U>sv", "\240\157\147\139")
    vim.keymap.set("i", "<C-U>sw", "\240\157\147\140")
    vim.keymap.set("i", "<C-U>sx", "\240\157\147\141")
    vim.keymap.set("i", "<C-U>sy", "\240\157\147\142")
    vim.keymap.set("i", "<C-U>sz", "\240\157\147\143")
    vim.keymap.set("i", "<C-U>sbA", "\240\157\147\144")
    vim.keymap.set("i", "<C-U>sbB", "\240\157\147\145")
    vim.keymap.set("i", "<C-U>sbC", "\240\157\147\146")
    vim.keymap.set("i", "<C-U>sbD", "\240\157\147\147")
    vim.keymap.set("i", "<C-U>sbE", "\240\157\147\148")
    vim.keymap.set("i", "<C-U>sbF", "\240\157\147\149")
    vim.keymap.set("i", "<C-U>sbG", "\240\157\147\150")
    vim.keymap.set("i", "<C-U>sbH", "\240\157\147\151")
    vim.keymap.set("i", "<C-U>sbI", "\240\157\147\152")
    vim.keymap.set("i", "<C-U>sbJ", "\240\157\147\153")
    vim.keymap.set("i", "<C-U>sbK", "\240\157\147\154")
    vim.keymap.set("i", "<C-U>sbL", "\240\157\147\155")
    vim.keymap.set("i", "<C-U>sbM", "\240\157\147\156")
    vim.keymap.set("i", "<C-U>sbN", "\240\157\147\157")
    vim.keymap.set("i", "<C-U>sbO", "\240\157\147\158")
    vim.keymap.set("i", "<C-U>sbP", "\240\157\147\159")
    vim.keymap.set("i", "<C-U>sbQ", "\240\157\147\160")
    vim.keymap.set("i", "<C-U>sbR", "\240\157\147\161")
    vim.keymap.set("i", "<C-U>sbS", "\240\157\147\162")
    vim.keymap.set("i", "<C-U>sbT", "\240\157\147\163")
    vim.keymap.set("i", "<C-U>sbU", "\240\157\147\164")
    vim.keymap.set("i", "<C-U>sbV", "\240\157\147\165")
    vim.keymap.set("i", "<C-U>sbW", "\240\157\147\166")
    vim.keymap.set("i", "<C-U>sbX", "\240\157\147\167")
    vim.keymap.set("i", "<C-U>sbY", "\240\157\147\168")
    vim.keymap.set("i", "<C-U>sbZ", "\240\157\147\169")
    vim.keymap.set("i", "<C-U>sba", "\240\157\147\170")
    vim.keymap.set("i", "<C-U>sbb", "\240\157\147\171")
    vim.keymap.set("i", "<C-U>sbc", "\240\157\147\172")
    vim.keymap.set("i", "<C-U>sbd", "\240\157\147\173")
    vim.keymap.set("i", "<C-U>sbe", "\240\157\147\174")
    vim.keymap.set("i", "<C-U>sbf", "\240\157\147\175")
    vim.keymap.set("i", "<C-U>sbg", "\240\157\147\176")
    vim.keymap.set("i", "<C-U>sbh", "\240\157\147\177")
    vim.keymap.set("i", "<C-U>sbi", "\240\157\147\178")
    vim.keymap.set("i", "<C-U>sbj", "\240\157\147\179")
    vim.keymap.set("i", "<C-U>sbk", "\240\157\147\180")
    vim.keymap.set("i", "<C-U>sbl", "\240\157\147\181")
    vim.keymap.set("i", "<C-U>sbm", "\240\157\147\182")
    vim.keymap.set("i", "<C-U>sbn", "\240\157\147\183")
    vim.keymap.set("i", "<C-U>sbo", "\240\157\147\184")
    vim.keymap.set("i", "<C-U>sbp", "\240\157\147\185")
    vim.keymap.set("i", "<C-U>sbq", "\240\157\147\186")
    vim.keymap.set("i", "<C-U>sbr", "\240\157\147\187")
    vim.keymap.set("i", "<C-U>sbs", "\240\157\147\188")
    vim.keymap.set("i", "<C-U>sbt", "\240\157\147\189")
    vim.keymap.set("i", "<C-U>sbu", "\240\157\147\190")
    vim.keymap.set("i", "<C-U>sbv", "\240\157\147\191")
    vim.keymap.set("i", "<C-U>sbw", "\240\157\148\128")
    vim.keymap.set("i", "<C-U>sbx", "\240\157\148\129")
    vim.keymap.set("i", "<C-U>sby", "\240\157\148\130")
    vim.keymap.set("i", "<C-U>sbz", "\240\157\148\131")
    vim.keymap.set("i", "<C-U>bAlpha", "\240\157\154\168")
    vim.keymap.set("i", "<C-U>bBeta", "\240\157\154\169")
    vim.keymap.set("i", "<C-U>bGamma", "\240\157\154\170")
    vim.keymap.set("i", "<C-U>bDelta", "\240\157\154\171")
    vim.keymap.set("i", "<C-U>bEpsilon", "\240\157\154\172")
    vim.keymap.set("i", "<C-U>bZeta", "\240\157\154\173")
    vim.keymap.set("i", "<C-U>bEta", "\240\157\154\174")
    vim.keymap.set("i", "<C-U>bTheta", "\240\157\154\175")
    vim.keymap.set("i", "<C-U>bIota", "\240\157\154\176")
    vim.keymap.set("i", "<C-U>bKappa", "\240\157\154\177")
    vim.keymap.set("i", "<C-U>bLambda", "\240\157\154\178")
    vim.keymap.set("i", "<C-U>bMu", "\240\157\154\179")
    vim.keymap.set("i", "<C-U>bNu", "\240\157\154\180")
    vim.keymap.set("i", "<C-U>bXi", "\240\157\154\181")
    vim.keymap.set("i", "<C-U>bOmnicron", "\240\157\154\182")
    vim.keymap.set("i", "<C-U>bPi", "\240\157\154\183")
    vim.keymap.set("i", "<C-U>bRho", "\240\157\154\184")
    vim.keymap.set("i", "<C-U>bSigma", "\240\157\154\186")
    vim.keymap.set("i", "<C-U>bTau", "\240\157\154\187")
    vim.keymap.set("i", "<C-U>bUpsilon", "\240\157\154\188")
    vim.keymap.set("i", "<C-U>bPhi", "\240\157\154\189")
    vim.keymap.set("i", "<C-U>bChi", "\240\157\154\190")
    vim.keymap.set("i", "<C-U>bPsi", "\240\157\154\191")
    vim.keymap.set("i", "<C-U>bOmega", "\240\157\155\128")
    vim.keymap.set("i", "<C-U>bNabla", "\240\157\155\129")
    vim.keymap.set("i", "<C-U>balpha", "\240\157\155\130")
    vim.keymap.set("i", "<C-U>bbeta", "\240\157\155\131")
    vim.keymap.set("i", "<C-U>bgamma", "\240\157\155\132")
    vim.keymap.set("i", "<C-U>bdelta", "\240\157\155\133")
    vim.keymap.set("i", "<C-U>bepsilon", "\240\157\155\134")
    vim.keymap.set("i", "<C-U>bzeta", "\240\157\155\135")
    vim.keymap.set("i", "<C-U>btheta", "\240\157\155\137")
    vim.keymap.set("i", "<C-U>biota", "\240\157\155\138")
    vim.keymap.set("i", "<C-U>bkappa", "\240\157\155\139")
    vim.keymap.set("i", "<C-U>blambda", "\240\157\155\140")
    vim.keymap.set("i", "<C-U>bmu", "\240\157\155\141")
    vim.keymap.set("i", "<C-U>bnu", "\240\157\155\142")
    vim.keymap.set("i", "<C-U>bxi", "\240\157\155\143")
    vim.keymap.set("i", "<C-U>bomnicron", "\240\157\155\144")
    vim.keymap.set("i", "<C-U>bpi", "\240\157\155\145")
    vim.keymap.set("i", "<C-U>brho", "\240\157\155\146")
    vim.keymap.set("i", "<C-U>bfsigma", "\240\157\155\147")
    vim.keymap.set("i", "<C-U>bsigma", "\240\157\155\148")
    vim.keymap.set("i", "<C-U>btau", "\240\157\155\149")
    vim.keymap.set("i", "<C-U>bupsilon", "\240\157\155\150")
    vim.keymap.set("i", "<C-U>bphi", "\240\157\155\151")
    vim.keymap.set("i", "<C-U>bchi", "\240\157\155\152")
    vim.keymap.set("i", "<C-U>bpsi", "\240\157\155\153")
    vim.keymap.set("i", "<C-U>bomega", "\240\157\155\154")
    vim.keymap.set("i", "<C-U>bpdiff", "\240\157\155\155")
    vim.keymap.set("i", "<C-U>iAlpha", "\240\157\155\162")
    vim.keymap.set("i", "<C-U>iBeta", "\240\157\155\163")
    vim.keymap.set("i", "<C-U>iGamma", "\240\157\155\164")
    vim.keymap.set("i", "<C-U>iDelta", "\240\157\155\165")
    vim.keymap.set("i", "<C-U>iEpsilon", "\240\157\155\166")
    vim.keymap.set("i", "<C-U>iZeta", "\240\157\155\167")
    vim.keymap.set("i", "<C-U>iEta", "\240\157\155\168")
    vim.keymap.set("i", "<C-U>iTheta", "\240\157\155\169")
    vim.keymap.set("i", "<C-U>iIota", "\240\157\155\170")
    vim.keymap.set("i", "<C-U>iKappa", "\240\157\155\171")
    vim.keymap.set("i", "<C-U>iLambda", "\240\157\155\172")
    vim.keymap.set("i", "<C-U>iMu", "\240\157\155\173")
    vim.keymap.set("i", "<C-U>iNu", "\240\157\155\174")
    vim.keymap.set("i", "<C-U>iXi", "\240\157\155\175")
    vim.keymap.set("i", "<C-U>iOmnicron", "\240\157\155\176")
    vim.keymap.set("i", "<C-U>iPi", "\240\157\155\177")
    vim.keymap.set("i", "<C-U>iRho", "\240\157\155\178")
    vim.keymap.set("i", "<C-U>iSigma", "\240\157\155\180")
    vim.keymap.set("i", "<C-U>iTau", "\240\157\155\181")
    vim.keymap.set("i", "<C-U>iUpsilon", "\240\157\155\182")
    vim.keymap.set("i", "<C-U>iPhi", "\240\157\155\183")
    vim.keymap.set("i", "<C-U>iChi", "\240\157\155\184")
    vim.keymap.set("i", "<C-U>iPsi", "\240\157\155\185")
    vim.keymap.set("i", "<C-U>iOmega", "\240\157\155\186")
    vim.keymap.set("i", "<C-U>iNabla", "\240\157\155\187")
    vim.keymap.set("i", "<C-U>ialpha", "\240\157\155\188")
    vim.keymap.set("i", "<C-U>ibeta", "\240\157\155\189")
    vim.keymap.set("i", "<C-U>igamma", "\240\157\155\190")
    vim.keymap.set("i", "<C-U>idelta", "\240\157\155\191")
    vim.keymap.set("i", "<C-U>iepsilon", "\240\157\156\128")
    vim.keymap.set("i", "<C-U>izeta", "\240\157\156\129")
    vim.keymap.set("i", "<C-U>ieta", "\240\157\156\130")
    vim.keymap.set("i", "<C-U>itheta", "\240\157\156\131")
    vim.keymap.set("i", "<C-U>iiota", "\240\157\156\132")
    vim.keymap.set("i", "<C-U>ikappa", "\240\157\156\133")
    vim.keymap.set("i", "<C-U>ilambda", "\240\157\156\134")
    vim.keymap.set("i", "<C-U>imu", "\240\157\156\135")
    vim.keymap.set("i", "<C-U>inu", "\240\157\156\136")
    vim.keymap.set("i", "<C-U>ixi", "\240\157\156\137")
    vim.keymap.set("i", "<C-U>iomnicron", "\240\157\156\138")
    vim.keymap.set("i", "<C-U>ipi", "\240\157\156\139")
    vim.keymap.set("i", "<C-U>irho", "\240\157\156\140")
    vim.keymap.set("i", "<C-U>ifsigma", "\240\157\156\141")
    vim.keymap.set("i", "<C-U>isigma", "\240\157\156\142")
    vim.keymap.set("i", "<C-U>itau", "\240\157\156\143")
    vim.keymap.set("i", "<C-U>iupsilon", "\240\157\156\144")
    vim.keymap.set("i", "<C-U>iphi", "\240\157\156\145")
    vim.keymap.set("i", "<C-U>ichi", "\240\157\156\146")
    vim.keymap.set("i", "<C-U>ipsi", "\240\157\156\147")
    vim.keymap.set("i", "<C-U>iomega", "\240\157\156\148")
    vim.keymap.set("i", "<C-U>ipdiff", "\240\157\156\149")
    vim.keymap.set("i", "<C-U>biAlpha", "\240\157\156\156")
    vim.keymap.set("i", "<C-U>biBeta", "\240\157\156\157")
    vim.keymap.set("i", "<C-U>biGamma", "\240\157\156\158")
    vim.keymap.set("i", "<C-U>biDelta", "\240\157\156\159")
    vim.keymap.set("i", "<C-U>biEpsilon", "\240\157\156\160")
    vim.keymap.set("i", "<C-U>biZeta", "\240\157\156\161")
    vim.keymap.set("i", "<C-U>biEta", "\240\157\156\162")
    vim.keymap.set("i", "<C-U>biTheta", "\240\157\156\163")
    vim.keymap.set("i", "<C-U>biIota", "\240\157\156\164")
    vim.keymap.set("i", "<C-U>biKappa", "\240\157\156\165")
    vim.keymap.set("i", "<C-U>biLambda", "\240\157\156\166")
    vim.keymap.set("i", "<C-U>biMu", "\240\157\156\167")
    vim.keymap.set("i", "<C-U>biNu", "\240\157\156\168")
    vim.keymap.set("i", "<C-U>biXi", "\240\157\156\169")
    vim.keymap.set("i", "<C-U>biOmnicron", "\240\157\156\170")
    vim.keymap.set("i", "<C-U>biPi", "\240\157\156\171")
    vim.keymap.set("i", "<C-U>biRho", "\240\157\156\172")
    vim.keymap.set("i", "<C-U>biSigma", "\240\157\156\174")
    vim.keymap.set("i", "<C-U>biTau", "\240\157\156\175")
    vim.keymap.set("i", "<C-U>biUpsilon", "\240\157\156\176")
    vim.keymap.set("i", "<C-U>biPhi", "\240\157\156\177")
    vim.keymap.set("i", "<C-U>biChi", "\240\157\156\178")
    vim.keymap.set("i", "<C-U>biPsi", "\240\157\156\179")
    vim.keymap.set("i", "<C-U>biOmega", "\240\157\156\180")
    vim.keymap.set("i", "<C-U>biNabla", "\240\157\156\181")
    vim.keymap.set("i", "<C-U>bialpha", "\240\157\156\182")
    vim.keymap.set("i", "<C-U>bibeta", "\240\157\156\183")
    vim.keymap.set("i", "<C-U>bigamma", "\240\157\156\184")
    vim.keymap.set("i", "<C-U>bidelta", "\240\157\156\185")
    vim.keymap.set("i", "<C-U>biepsilon", "\240\157\156\186")
    vim.keymap.set("i", "<C-U>bizeta", "\240\157\156\187")
    vim.keymap.set("i", "<C-U>bieta", "\240\157\156\188")
    vim.keymap.set("i", "<C-U>bitheta", "\240\157\156\189")
    vim.keymap.set("i", "<C-U>biiota", "\240\157\156\190")
    vim.keymap.set("i", "<C-U>bikappa", "\240\157\156\191")
    vim.keymap.set("i", "<C-U>bilambda", "\240\157\157\128")
    vim.keymap.set("i", "<C-U>bimu", "\240\157\157\129")
    vim.keymap.set("i", "<C-U>binu", "\240\157\157\130")
    vim.keymap.set("i", "<C-U>bixi", "\240\157\157\131")
    vim.keymap.set("i", "<C-U>biomnicron", "\240\157\157\132")
    vim.keymap.set("i", "<C-U>bipi", "\240\157\157\133")
    vim.keymap.set("i", "<C-U>birho", "\240\157\157\134")
    vim.keymap.set("i", "<C-U>bifsigma", "\240\157\157\135")
    vim.keymap.set("i", "<C-U>bisigma", "\240\157\157\136")
    vim.keymap.set("i", "<C-U>bitau", "\240\157\157\137")
    vim.keymap.set("i", "<C-U>biupsilon", "\240\157\157\138")
    vim.keymap.set("i", "<C-U>biphi", "\240\157\157\139")
    vim.keymap.set("i", "<C-U>bichi", "\240\157\157\140")
    vim.keymap.set("i", "<C-U>bipsi", "\240\157\157\141")
    vim.keymap.set("i", "<C-U>biomega", "\240\157\157\142")
    vim.keymap.set("i", "<C-U>bipdiff", "\240\157\157\143")
    vim.keymap.set("i", "<C-U>b0", "\240\157\159\142")
    vim.keymap.set("i", "<C-U>b1", "\240\157\159\143")
    vim.keymap.set("i", "<C-U>b2", "\240\157\159\144")
    vim.keymap.set("i", "<C-U>b3", "\240\157\159\145")
    vim.keymap.set("i", "<C-U>b4", "\240\157\159\146")
    vim.keymap.set("i", "<C-U>b5", "\240\157\159\147")
    vim.keymap.set("i", "<C-U>b6", "\240\157\159\148")
    vim.keymap.set("i", "<C-U>b7", "\240\157\159\149")
    vim.keymap.set("i", "<C-U>b8", "\240\157\159\150")
    vim.keymap.set("i", "<C-U>b9", "\240\157\159\151")
    return vim.notify("Set Unicode mappings.")
  end
  return vim.keymap.set("i", "<C-u>", _116_)
end
require("mappings")
vim.cmd.sign("define", "DiagnosticSignError", "text=\226\156\151", "texthl=DiagnosticSignError", "linehl=", "numhl=")
vim.cmd.sign("define", "DiagnosticSignWarn", "text=\226\154\160", "texthl=DiagnosticSignWarn", "linehl=", "numhl=")
vim.cmd.sign("define", "DiagnosticSignInfo", "text=\226\132\185", "texthl=DiagnosticSignInfo", "linehl=", "numhl=")
vim.cmd.sign("define", "DiagnosticSignHint", "text=\226\158\164", "texthl=DiagnosticSignHint", "linehl=", "numhl=")
vim.diagnostic.config({float = {scope = "cursor", header = ""}, underline = {severity = vim.diagnostic.severity.ERROR}, virtual_lines = {only_current_line = true}, virtual_text = false})
local function _117_(opts)
  local function _118_()
    local last_known_pos = vim.api.nvim_buf_get_mark(opts.buf, "\"")
    local last_known_line = last_known_pos[1]
    if ((last_known_line > 1) and (last_known_line <= vim.api.nvim_buf_line_count(opts.buf))) then
      vim.api.nvim_feedkeys("g`\"", "nx", false)
    else
    end
    return nil
  end
  vim.api.nvim_create_autocmd("BufWinEnter", {buffer = opts.buf, once = true, callback = _118_, group = "mitchellwrosen"})
  return nil
end
vim.api.nvim_create_autocmd("BufRead", {callback = _117_, group = "mitchellwrosen"})
local function _120_()
  vim.bo.modifiable = not vim.bo.readonly
  return nil
end
vim.api.nvim_create_autocmd("BufReadPost", {callback = _120_, group = "mitchellwrosen"})
local function _121_()
  vim.highlight.on_yank({higroup = "IncSearch", timeout = 300})
  return nil
end
vim.api.nvim_create_autocmd("TextYankPost", {callback = _121_, group = "mitchellwrosen"})
local function _122_()
  if (vim.fn.getcmdwintype() == "") then
    vim.cmd.checktime()
  else
  end
  return nil
end
vim.api.nvim_create_autocmd({"CursorHold", "FocusGained"}, {callback = _122_, group = "mitchellwrosen"})
local function _124_()
  if ((vim.o.buftype == "") and (vim.api.nvim_buf_get_name(0) ~= "")) then
    local view = vim.fn.winsaveview()
    vim.cmd("keeppatterns silent! %s/\\s\\+$//e")
    vim.cmd("silent! update")
    vim.fn.winrestview(view)
  else
  end
  return nil
end
vim.api.nvim_create_autocmd({"InsertLeave", "TextChanged"}, {callback = _124_, group = "mitchellwrosen"})
local extract_haskell_typesig_from_markdown
local function _126_(str0)
  local str = str0
  local i = nil
  i = string.find(str, "```haskell\n")
  if i then
    str = string.sub(str, (i + 11))
    i = string.find(str, "\n```")
    if i then
      str = string.sub(str, 1, (i - 1))
      i = string.find(str, ":: ")
      if i then
        str = string.sub(str, (i + 3))
        i = string.find(str, "forall")
        if (i == 1) then
          i = string.find(str, "%.")
          if i then
            str = string.sub(str, (i + 2))
          else
          end
        else
        end
        str = string.gsub(str, "\n", " ")
        str = string.gsub(str, "%%1 %->", "->")
        return str
      else
        return nil
      end
    else
      return nil
    end
  else
    return nil
  end
end
extract_haskell_typesig_from_markdown = _126_
local hover_namespace = vim.api.nvim_create_namespace("hover")
local function _134_(_132_)
  local buf = _132_.buf
  local _arg_133_ = _132_.data
  local client_id = _arg_133_.client_id
  local client = vim.lsp.get_client_by_id(client_id)
  vim.cmd("highlight LspReference guifg=NONE guibg=#665c54 guisp=NONE gui=NONE cterm=NONE ctermfg=NONE ctermbg=59")
  vim.cmd("highlight! link LspReferenceText LspReference")
  vim.cmd("highlight! link LspReferenceRead LspReference")
  vim.cmd("highlight! link LspReferenceWrite LspReference")
  vim.cmd("highlight! link DiagnosticVirtualTextError DiagnosticSignError")
  vim.cmd("highlight! link DiagnosticVirtualTextInfo DiagnosticSignInfo")
  vim.cmd("highlight! link DiagnosticVirtualTextWarn DiagnosticSignWarn")
  local function next_reference_index(_135_, references)
    local cursor_row = _135_.row
    local cursor_col = _135_.col
    local ref_ix = nil
    for i, _136_ in ipairs(references) do
      local ref_row = _136_.row
      local ref_col = _136_.col
      if ref_ix then break end
      if ((ref_row > cursor_row) or ((ref_row == cursor_row) and (ref_col > cursor_col))) then
        ref_ix = i
      else
      end
    end
    if ref_ix then
      return ref_ix
    else
      return 1
    end
  end
  if client:supports_method("textDocument/documentHighlight", buf) then
    local function _139_()
      local references = (vim.b["document-highlights"] or {})
      if ((vim.v.hlsearch == 0) and not vim.tbl_isempty(references)) then
        if (#references > 1) then
          local next_ref_ix
          local _140_
          do
            local _local_141_ = vim.api.nvim_win_get_cursor(0)
            local row_1_auto = _local_141_[1]
            local col_2_auto = _local_141_[2]
            _140_ = {col = col_2_auto, row = row_1_auto}
          end
          next_ref_ix = next_reference_index(_140_, references)
          vim.api.nvim_feedkeys("m'", "nx", false)
          do
            local _local_142_ = references[next_ref_ix]
            local col_22_auto = _local_142_.col
            local row_21_auto = _local_142_.row
            vim.api.nvim_win_set_cursor(0, {row_21_auto, col_22_auto})
          end
          vim.cmd("silent! normal! zz")
          vim.b["moved-to-document-highlight"] = true
          return nil
        else
          return nil
        end
      else
        return vim.cmd("silent! normal! nzz")
      end
    end
    vim.keymap.set("n", "n", _139_)
    local function _145_()
      local references = (vim.b["document-highlights"] or {})
      if ((vim.v.hlsearch == 0) and not vim.tbl_isempty(references)) then
        local num_refs = #references
        if (num_refs > 1) then
          local next_ref_ix
          local _146_
          do
            local _local_147_ = vim.api.nvim_win_get_cursor(0)
            local row_1_auto = _local_147_[1]
            local col_2_auto = _local_147_[2]
            _146_ = {col = col_2_auto, row = row_1_auto}
          end
          next_ref_ix = next_reference_index(_146_, references)
          local prev_ref_ix
          if (next_ref_ix == 1) then
            prev_ref_ix = (num_refs - 1)
          elseif (next_ref_ix == 2) then
            prev_ref_ix = num_refs
          else
            local _ = next_ref_ix
            prev_ref_ix = (next_ref_ix - 2)
          end
          vim.api.nvim_feedkeys("m'", "nx", false)
          do
            local _local_149_ = references[prev_ref_ix]
            local col_22_auto = _local_149_.col
            local row_21_auto = _local_149_.row
            vim.api.nvim_win_set_cursor(0, {row_21_auto, col_22_auto})
          end
          vim.cmd("silent! normal! zz")
          vim.b["moved-to-document-highlight"] = true
          return nil
        else
          return nil
        end
      else
        return vim.cmd("silent! normal! Nzz")
      end
    end
    vim.keymap.set("n", "N", _145_)
  else
  end
  if client:supports_method("textDocument/codeAction", buf) then
    vim.keymap.set("n", "<Space>la", vim.lsp.buf.code_action, {buffer = buf, desc = "Apply code action", silent = true})
  else
  end
  if client:supports_method("textDocument/codeLens", buf) then
    vim.lsp.codelens.enable(true, {bufnr = buf})
    vim.keymap.set("n", "<Space>ll", vim.lsp.codelens.run, {buffer = buf, desc = "Run code lens", silent = true})
  else
  end
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, {buffer = buf, desc = "Go to definition", silent = true})
  vim.keymap.set("n", "<Space>ld", vim.lsp.buf.definition, {buffer = buf, desc = "Go to definition", silent = true})
  if client:supports_method("textDocument/formatting", buf) then
    vim.keymap.set("n", "<Space>d", vim.lsp.buf.format, {buffer = buf, desc = "Format code", silent = true})
    vim.keymap.set("n", "<Space>lf", vim.lsp.buf.format, {buffer = buf, desc = "Format code", silent = true})
  else
  end
  if client:supports_method("textDocument/hover", buf) then
    local function _156_()
      return vim.lsp.buf.hover({border = "rounded", silent = true})
    end
    vim.keymap.set("n", "<Enter>", _156_, {buffer = buf, silent = true})
  else
  end
  if client:supports_method("textDocument/prepareCallHierarchy") then
    vim.keymap.set("n", "<Space>li", vim.lsp.buf.incoming_calls, {buffer = buf, desc = "Incoming calls", silent = true})
    vim.keymap.set("n", "<Space>lo", vim.lsp.buf.outgoing_calls, {buffer = buf, desc = "Outgoing calls", silent = true})
  else
  end
  if client:supports_method("textDocument/references") then
    vim.keymap.set("n", "<Space>lr", vim.lsp.buf.references, {buffer = buf, desc = "References", silent = true})
  else
  end
  if client:supports_method("textDocument/rename") then
    vim.keymap.set("n", "<Space>ln", vim.lsp.buf.rename, {buffer = buf, desc = "Rename", silent = true})
  else
  end
  if client:supports_method("textDocument/typeDefinition") then
    vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, {buffer = buf, desc = "Go to type", silent = true})
    vim.keymap.set("n", "<Space>lt", vim.lsp.buf.type_definition, {buffer = buf, desc = "Go to type", silent = true})
  else
  end
  do
    local prev_diagnostic
    local function _162_()
      local num_errors = #vim.diagnostic.get(buf, {severity = vim.diagnostic.severity.ERROR})
      if (num_errors > 0) then
        return vim.diagnostic.jump({count = -1, severity = vim.diagnostic.severity.ERROR, float = false})
      else
        return vim.diagnostic.jump({count = -1, float = false})
      end
    end
    prev_diagnostic = _162_
    local next_diagnostic
    local function _164_()
      local num_errors = #vim.diagnostic.get(buf, {severity = vim.diagnostic.severity.ERROR})
      if (num_errors > 0) then
        return vim.diagnostic.jump({count = 1, severity = vim.diagnostic.severity.ERROR, float = false})
      else
        return vim.diagnostic.jump({count = 1, float = false})
      end
    end
    next_diagnostic = _164_
    vim.keymap.set("n", "<Up>", prev_diagnostic, {buffer = buf, silent = true})
    vim.keymap.set("n", "<Down>", next_diagnostic, {buffer = buf, silent = true})
    vim.keymap.set("n", "<S-Tab>", prev_diagnostic, {buffer = buf, silent = true})
    vim.keymap.set("n", "<Tab>", next_diagnostic, {buffer = buf, silent = true})
  end
  vim.keymap.set("n", "<Space>lq", vim.diagnostic.setqflist, {buffer = buf, desc = "Set QuickFix list", silent = true})
  local augroup_name = ("mitchellwrosenLsp" .. buf)
  vim.api.nvim_create_augroup(augroup_name, {})
  local latest_only_request
  local function _166_(method, handler)
    local generation = 0
    local request_id = nil
    local forget
    local function _167_()
      generation = (generation + 1)
      if (request_id and client.requests[request_id]) then
        client:cancel_request(request_id)
      else
      end
      request_id = nil
      return nil
    end
    forget = _167_
    local send
    local function _169_(params)
      forget()
      local this_generation = generation
      local _, this_request_id
      local function _170_(err, result, context, config)
        if ((this_generation == generation) and vim.api.nvim_buf_is_loaded(buf)) then
          return handler(err, result, context, config)
        else
          return nil
        end
      end
      _, this_request_id = client:request(method, params, _170_, buf)
      request_id = this_request_id
      return nil
    end
    send = _169_
    return {send = send, forget = forget}
  end
  latest_only_request = _166_
  local document_highlight_request = latest_only_request("textDocument/documentHighlight", vim.lsp.handlers["textDocument/documentHighlight"])
  local highlight_thing_under_cursor
  do
    local do_highlight
    local function _172_(position)
      vim.lsp.buf.clear_references()
      vim.b["document-highlights"] = {}
      document_highlight_request.send(position)
      return nil
    end
    do_highlight = _172_
    local case_173_ = client.name
    if ((case_173_ == "haskell") or (case_173_ == "smolang")) then
      highlight_thing_under_cursor = do_highlight
    else
      local _ = case_173_
      local function _174_()
        return nil
      end
      highlight_thing_under_cursor = _174_
    end
  end
  local unhighlight_thing_under_cursor
  do
    local do_unhighlight
    local function _176_()
      vim.lsp.buf.clear_references()
      vim.b["document-highlights"] = {}
      document_highlight_request.forget()
      return nil
    end
    do_unhighlight = _176_
    local case_177_ = client.name
    if ((case_177_ == "haskell") or (case_177_ == "smolang")) then
      unhighlight_thing_under_cursor = do_unhighlight
    else
      local _ = case_177_
      local function _178_()
        return nil
      end
      unhighlight_thing_under_cursor = _178_
    end
  end
  local hover_request
  local function _180_(err, result, context, _config)
    if not err then
      vim.api.nvim_buf_clear_namespace(buf, hover_namespace, 0, -1)
      local contents = (result and result.contents)
      if ((type(contents) == "table") and (type(contents.value) == "string")) then
        local line
        do
          local case_181_ = client.name
          if (case_181_ == "haskell") then
            line = ((contents.kind == "markdown") and extract_haskell_typesig_from_markdown(contents.value))
          elseif (case_181_ == "smolang") then
            line = string.gsub(vim.trim(contents.value), "[\r\n]+", " ")
          else
            line = nil
          end
        end
        if (line and (line ~= "")) then
          return vim.api.nvim_buf_set_extmark(buf, hover_namespace, context.params.position.line, 0, {virt_text = {{line, "Comment"}}, virt_text_pos = "eol"})
        else
          return nil
        end
      else
        return nil
      end
    else
      return nil
    end
  end
  hover_request = latest_only_request("textDocument/hover", _180_)
  local show_hover_somehow
  do
    local case_186_ = client.name
    if ((case_186_ == "haskell") or (case_186_ == "smolang")) then
      local function _187_(position)
        hover_request.send(position)
        return nil
      end
      show_hover_somehow = _187_
    else
      local _ = case_186_
      local function _188_()
        return nil
      end
      show_hover_somehow = _188_
    end
  end
  local unshow_hover_somehow
  do
    local case_190_ = client.name
    if ((case_190_ == "haskell") or (case_190_ == "smolang")) then
      local function _191_()
        hover_request.forget()
        return vim.api.nvim_buf_clear_namespace(buf, hover_namespace, 0, -1)
      end
      unshow_hover_somehow = _191_
    else
      local _ = case_190_
      local function _192_()
        return nil
      end
      unshow_hover_somehow = _192_
    end
  end
  local on_cursor_move
  local function _194_()
    local moved_to_document_highlight = vim.b["moved-to-document-highlight"]
    vim.b["moved-to-document-highlight"] = false
    if (vim.api.nvim_get_mode().mode == "n") then
      local function _195_()
        local _local_196_ = vim.api.nvim_win_get_cursor(0)
        local row_1_auto = _local_196_[1]
        local col_2_auto = _local_196_[2]
        return {col = col_2_auto, row = row_1_auto}
      end
      local _local_197_ = _195_()
      local row = _local_197_.row
      local col = _local_197_.col
      local current_line = vim.api.nvim_get_current_line()
      local current_character = string.sub(current_line, (1 + col), (1 + col))
      if ((current_character ~= "") and (current_character ~= " ")) then
        local position = vim.lsp.util.make_position_params(0, client.offset_encoding)
        if not moved_to_document_highlight then
          highlight_thing_under_cursor(position)
        else
        end
        return show_hover_somehow(position)
      else
        unhighlight_thing_under_cursor()
        return unshow_hover_somehow()
      end
    else
      return nil
    end
  end
  on_cursor_move = _194_
  vim.api.nvim_create_autocmd("CursorMoved", {buffer = buf, callback = on_cursor_move, group = augroup_name})
  local function _203_(_201_)
    local _arg_202_ = _201_.data
    local diagnostics = _arg_202_.diagnostics
    return vim.fn.setqflist(vim.diagnostic.toqflist(diagnostics), "r")
  end
  vim.api.nvim_create_autocmd("DiagnosticChanged", {buffer = buf, callback = _203_, group = augroup_name})
  vim.bo.omnifunc = "v:lua.vim.lsp.omnifunc"
  return nil
end
vim.api.nvim_create_autocmd("LspAttach", {callback = _134_, group = "mitchellwrosen"})
local function _204_()
  vim.keymap.set("n", "!", "qz")
  return nil
end
vim.api.nvim_create_autocmd({"RecordingLeave", "VimEnter"}, {callback = _204_, group = "mitchellwrosen"})
local function _205_()
  vim.keymap.set("n", "!", "q")
  return nil
end
vim.api.nvim_create_autocmd("RecordingEnter", {callback = _205_, group = "mitchellwrosen"})
vim.keymap.set("n", "9", "@z")
do
  local default_progress_handler = vim.lsp.handlers["$/progress"]
  local notifications = {}
  local function my_progress_handler(err, result, context, config)
    local client_id = context.client_id
    local client = vim.lsp.get_client_by_id(client_id)
    if client then
      local notify = require("notify")
      local token = result.token
      local value = result.value
      local start_ms = nil
      local case_206_ = value.kind
      if (case_206_ == "begin") then
        local should_notify = not ((client.name == "haskell") and (value.title == "Processing"))
        if should_notify then
          start_ms = vim.loop.now()
          if not notifications[client_id] then
            notifications[client_id] = {}
          else
          end
          local notification_id
          local _208_
          if value.title then
            _208_ = (" " .. value.title)
          else
            _208_ = ""
          end
          local _210_
          if value.message then
            _210_ = (" " .. value.message)
          else
            _210_ = ""
          end
          notification_id = notify.notify(("        | " .. client.name .. ":" .. _208_ .. _210_), vim.log.levels.INFO, {render = "minimal", timeout = false})
          notifications[client_id][token] = {id = notification_id, ["start-ms"] = start_ms, title = value.title}
        else
        end
      elseif (case_206_ == "report") then
        local notification
        do
          local t_213_ = notifications
          if (nil ~= t_213_) then
            t_213_ = t_213_[client_id]
          else
          end
          if (nil ~= t_213_) then
            t_213_ = t_213_[token]
          else
          end
          notification = t_213_
        end
        if notification then
          local old_notification_id = notification.id
          local title = notification.title
          local new_notification_id
          local _216_
          if title then
            _216_ = (" " .. title)
          else
            _216_ = ""
          end
          local _218_
          if value.message then
            _218_ = (" " .. value.message)
          else
            _218_ = ""
          end
          new_notification_id = notify.notify(("        | " .. client.name .. ":" .. _216_ .. _218_), vim.log.levels.INFO, {replace = old_notification_id})
          notifications[client_id][token]["id"] = new_notification_id
        else
        end
      elseif (case_206_ == "end") then
        local notification
        do
          local t_221_ = notifications
          if (nil ~= t_221_) then
            t_221_ = t_221_[client_id]
          else
          end
          if (nil ~= t_221_) then
            t_221_ = t_221_[token]
          else
          end
          notification = t_221_
        end
        if notification then
          local notification_id = notification.id
          local start_ms0 = notification["start-ms"]
          local title = notification.title
          local stop_ms = vim.loop.now()
          local _224_
          if title then
            _224_ = (" " .. title)
          else
            _224_ = ""
          end
          local _226_
          if value.message then
            _226_ = (" " .. value.message)
          else
            _226_ = ""
          end
          local _228_
          if ((stop_ms - start_ms0) < 100) then
            _228_ = 0
          else
            _228_ = 3000
          end
          notify.notify((string.format("%6.2fs", ((stop_ms - start_ms0) / 1000)) .. " | " .. client.name .. ":" .. _224_ .. _226_), vim.log.levels.INFO, {replace = notification_id, timeout = _228_})
          notifications[client_id][token] = nil
        else
        end
      else
      end
    else
      print("client died")
    end
    return default_progress_handler(err, result, context, config)
  end
  vim.lsp.handlers["$/progress"] = my_progress_handler
end
local function _233_(_, references, context, _0)
  if references then
    local client_id = context.client_id
    local client = vim.lsp.get_client_by_id(client_id)
    if client then
      local lsp_util = require("vim.lsp.util")
      local buf = context.bufnr
      local _234_
      do
        local tbl_26_ = {}
        local i_27_ = 0
        for _1, _235_ in ipairs(references) do
          local _each_236_ = _235_.range
          local _each_237_ = _each_236_.start
          local line = _each_237_.line
          local character = _each_237_.character
          local val_28_
          do
            local _local_238_ = vim.api.nvim_buf_get_lines(buf, line, (line + 1), false)
            local text = _local_238_[1]
            val_28_ = {row = (line + 1), col = vim.str_byteindex((text or ""), client.offset_encoding, character, false)}
          end
          if (nil ~= val_28_) then
            i_27_ = (i_27_ + 1)
            tbl_26_[i_27_] = val_28_
          else
          end
        end
        _234_ = tbl_26_
      end
      vim.b[buf]["document-highlights"] = _234_
      return lsp_util.buf_highlight_references(buf, references, client.offset_encoding)
    else
      return nil
    end
  else
    return nil
  end
end
vim.lsp.handlers["textDocument/documentHighlight"] = _233_
local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
local function _242_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _243_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "clojure" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _244_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "clojure" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _243_, capabilities = lsp_capabilities, cmd = {"clojure-lsp"}, name = "clojure", on_init = _244_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "clojure", callback = _242_, group = "mitchellwrosen"})
local function _245_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _246_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "clangd" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _247_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "clangd" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _246_, capabilities = lsp_capabilities, cmd = {"clangd"}, name = "clangd", on_init = _247_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "cpp", callback = _245_, group = "mitchellwrosen"})
local function _248_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _249_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "elm" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _250_(client, _buf)
    if client.config.flags then
      client.config.flags.allow_incremental_sync = true
      return nil
    else
      return nil
    end
  end
  local function _252_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "elm" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _249_, capabilities = lsp_capabilities, cmd = {"elm-language-server"}, init_options = {elmAnalyseTrigger = "change"}, name = "elm", on_attach = _250_, on_init = _252_, root_dir = vim.loop.cwd(), settings = {}})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "elm", callback = _248_, group = "mitchellwrosen"})
local function _253_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _254_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "fennel" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _255_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "fennel" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _254_, capabilities = lsp_capabilities, cmd = {"fennel-ls"}, name = "fennel", on_init = _255_, root_dir = vim.loop.cwd(), settings = {}})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "fennel", callback = _253_, group = "mitchellwrosen"})
local function _256_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _257_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "go" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _258_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "go" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _257_, capabilities = lsp_capabilities, cmd = {"gopls"}, name = "go", on_init = _258_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "go", callback = _256_, group = "mitchellwrosen"})
local function haskell_project_root()
  local buf_dir = vim.fn.expand("%:p:h")
  local git_root = vim.fs.root(buf_dir, ".git")
  local stop
  if git_root then
    stop = vim.fn.fnamemodify(git_root, ":h")
  else
    stop = nil
  end
  local found
  local function _260_(name, _)
    return ((name == "hie.yaml") or (name == "cabal.project") or (name == "stack.yaml") or (nil ~= string.match(name, "%.cabal$")))
  end
  found = vim.fs.find(_260_, {upward = true, path = buf_dir, limit = 1, stop = stop})
  if (#found > 0) then
    return vim.fs.dirname(found[1])
  else
    return nil
  end
end
local function _262_()
  local root = haskell_project_root()
  if root then
    local initialize_notification_id = nil
    local start_ms = nil
    local function _263_(_params_2_auto, _config_3_auto)
      start_ms = vim.loop.now()
      initialize_notification_id = require("notify").notify(("        | " .. "haskell" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
      return nil
    end
    local function _264_(_client_2_auto, _result_3_auto)
      local stop_ms_4_auto = vim.loop.now()
      return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "haskell" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
    end
    local _265_
    if (vim.fn.filereadable((root .. "/fourmolu.yaml")) == 1) then
      _265_ = "fourmolu"
    else
      _265_ = "ormolu"
    end
    vim.lsp.start({before_init = _263_, capabilities = lsp_capabilities, cmd = {"haskell-language-server-wrapper", "--lsp"}, cmd_cwd = root, name = "haskell", on_init = _264_, root_dir = root, settings = {haskell = {formattingProvider = _265_, plugin = {hlint = {globalOn = false}, retrie = {globalOn = false}, stan = {globalOn = false}}, checkProject = false}}})
  else
  end
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "haskell", callback = _262_, group = "mitchellwrosen"})
local function _268_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _269_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "javascript" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _270_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "javascript" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _269_, capabilities = lsp_capabilities, cmd = {"vtsls", "--stdio"}, name = "javascript", on_init = _270_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "javascript", callback = _268_, group = "mitchellwrosen"})
local function _271_()
  if (vim.fn.executable("pyls") == 1) then
    local initialize_notification_id = nil
    local start_ms = nil
    local function _272_(_params_2_auto, _config_3_auto)
      start_ms = vim.loop.now()
      initialize_notification_id = require("notify").notify(("        | " .. "python" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
      return nil
    end
    local function _273_(_client_2_auto, _result_3_auto)
      local stop_ms_4_auto = vim.loop.now()
      return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "python" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
    end
    vim.lsp.start({before_init = _272_, capabilities = lsp_capabilities, cmd = {"pyls"}, name = "python", on_init = _273_, root_dir = vim.loop.cwd(), settings = {}})
  else
  end
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "python", callback = _271_, group = "mitchellwrosen"})
local function _275_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _276_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "rust" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _277_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "rust" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _276_, capabilities = lsp_capabilities, cmd = {"rust-analyzer"}, name = "rust", on_init = _277_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "rust", callback = _275_, group = "mitchellwrosen"})
local function _278_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _279_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "smolang" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _280_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "smolang" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _279_, capabilities = lsp_capabilities, cmd = {"smolang", "lsp"}, name = "smolang", on_init = _280_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "smol", callback = _278_, group = "mitchellwrosen"})
local function _281_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _282_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "typescript" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _283_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "typescript" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _282_, capabilities = lsp_capabilities, cmd = {"vtsls", "--stdio"}, name = "typescript", on_init = _283_, root_dir = vim.loop.cwd()})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "typescript", callback = _281_, group = "mitchellwrosen"})
local function _284_()
  local initialize_notification_id = nil
  local start_ms = nil
  local function _285_(_params_2_auto, _config_3_auto)
    start_ms = vim.loop.now()
    initialize_notification_id = require("notify").notify(("        | " .. "zig" .. ": Initializing"), vim.log.levels.WARN, {render = "minimal", timeout = false})
    return nil
  end
  local function _286_(_client_2_auto, _result_3_auto)
    local stop_ms_4_auto = vim.loop.now()
    return require("notify").notify((string.format("%6.2fs", ((stop_ms_4_auto - start_ms) / 1000)) .. " | " .. "zig" .. ": Initialized"), vim.log.levels.INFO, {replace = initialize_notification_id, timeout = 3000})
  end
  vim.lsp.start({before_init = _285_, capabilities = lsp_capabilities, cmd = {"zls"}, name = "zig", on_init = _286_, root_dir = vim.loop.cwd(), settings = {}})
  return nil
end
vim.api.nvim_create_autocmd("FileType", {pattern = "zig", callback = _284_, group = "mitchellwrosen"})
local function _287_()
  vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {buffer = true})
  vim.keymap.set("n", "<C-c>", "i<C-c>", {buffer = true})
  vim.cmd.startinsert()
  return nil
end
vim.api.nvim_create_autocmd("TermOpen", {callback = _287_, group = "mitchellwrosen"})
local function _288_()
  if ((vim.fn.argc() == 0) and file_exists("Session.vim")) then
    vim.cmd({cmd = "source", args = {"Session.vim"}, mods = {silent = true}})
  else
  end
  return nil
end
return vim.api.nvim_create_autocmd("VimEnter", {nested = true, callback = _288_, group = "mitchellwrosen"})
