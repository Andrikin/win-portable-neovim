vim.g.mapleader = ' '
vim.g.maplocalleader = vim.g.mapleader

-- terminal toggler
vim.g.ttoggler = {}

-- set path to find files recursivelly
vim.opt.path:prepend('**')

-- Indicadores - números nas linhas
vim.o.rnu = true
vim.o.nu = true
vim.o.signcolumn = 'number'

-- Tamanho da indentação
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
-- ThePrimeagen way
vim.o.expandtab = true

-- Configurações para search
vim.o.incsearch = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true

-- Configurações gerais
-- set linebreak
-- set wrapmargin = 5
vim.opt.diffopt:append('algorithm:patience')
vim.o.wrap = false -- fast in one liner files
vim.o.shellpipe = '>%s 2>&1' -- vim default
vim.o.hidden = true
vim.o.mouse = ''
vim.o.swapfile = false
vim.o.textwidth = 0
vim.o.more = false
vim.o.splitbelow = true
vim.o.splitright = true
-- Problems that can occur in vim session can be avoid using this configuration
vim.opt.sessionoptions:remove('options')
-- https://jkrl.me/2025/09/02/nvim-fuzzy-find.html
-- https://aymenhafeez.github.io/posts/2026-02-27-cmdline-fuzzy-finding/
vim.o.wildmode = 'lastused,full'
vim.o.wildoptions = {'pum', 'fuzzy'}
-- usar <tab> para cmdline completion em macros
vim.o.wildcharm = vim.o.wildchar
vim.o.wildignore = '**/.git/**'
vim.o.findfunc = function (cmdargs, cmdcomplete)
    local files = {}
    local query = '%:h'
    if vim.o.filetype == 'dirvish' then
        query = '%'
    end
    local cwd = vim.fs.normalize(vim.fn.expand(query))
    query = cmdargs
    if cmdcomplete then
        local ftype = vim.uv.fs_stat(cmdargs)
        if ftype and ftype.type == 'directory' then
            cwd = cmdargs
            query = ''
        end
    end
    local cmd = {
        'fd.exe',
        '-uu',
        '-E', '.git',
        '-E', 'ctags',
        '-E', 'undotree',
        '-a', '-p', '-c', 'never',
        '--path-separator', '/',
        '--base-directory', cwd,
        query
    }
    if vim.fn.executable('fd.exe') == 1 then
        files = vim.split(
            vim.system(cmd):wait().stdout,
        '\n', {trimempty = true})
    else
        vim.print('findfunc: "fd.exe" executável não encontrado.')
    end
    -- fallback
    if vim.v.shell_error > 0 or vim.tbl_isempty(files) then
        vim.print('findfunc: glob fallback')
        local args = cmdargs .. '*'
        if not cmdargs:match(cwd) then
            query = vim.fs.joinpath(cwd, '**', args)
        end
        if cmdcomplete then
            query = args
        end
        files = vim.npcall(function ()
            return vim.fn.glob(query, false, true)
        end)
        if files and #files == 0 then
            files = vim.fn.glob(vim.fs.joinpath(cwd, '*'), false, true)
        end
    end
    if #files == 1 then
        return files
    end
    return vim.fn.matchfuzzy(files, cmdargs)
end
vim.opt.complete:remove('u')
vim.o.completeopt = 'menu,noinsert,noselect,popup,fuzzy'
if vim.fn.has('win32') then
	vim.g.shell = vim.env.COMSPEC
else
	vim.g.shell = vim.env.TERM
end
if vim.fn.has('persistent_undo') == 1 then
    local path = vim.fs.joinpath(
        vim.fn.stdpath('data'),
        'undotree'
    )
	if vim.fn.isdirectory(path) == 0 then
		vim.fn.mkdir(path, 'p', '0755')
	end
	vim.o.undodir = path
	vim.o.undofile = true
end
if vim.fn.executable('rg.exe') == 1 then
    vim.go.grepprg = "rg --vimgrep -uu --smart-case "
else
	vim.g.grepprg = "grep -rHn "
end

-- Statusline
vim.o.laststatus = 3
vim.o.showtabline = 1
vim.o.showmode = false

-- NeoVim configurations
vim.o.follow = true
vim.o.inccommand = 'split' -- empty string to use with traces.vim
vim.o.winborder = 'single'
-- vim.opt.guicursor = 'i-n-v-c:block' -- sem blink
vim.o.guicursor = "i-n-v-c:block,n-v-c:blinkwait700-blinkoff400-blinkon250"
vim.o.guifont = 'AtkynsonMono NFM:h11'

-- Dirvish
vim.defer_fn(function()
    if vim.fn.exists(':SortingDirvish') > 0 then
        vim.g.dirvish_mode = ':SortingDirvish'
    else
        -- diretórios primeiro, depois arquivos
        vim.g.dirvish_mode = ':%sort /.*\\\\\\|.*[^\\\\]/'
    end
end, 1000)
vim.g.dirvish_dbg = 1

-- Configurações Windows
vim.o.fileformat = 'dos'
vim.o.eol = false
vim.o.fixeol = false

-- Vim-Surround (Tim Pope)
-- Latex
vim.g['surround_' .. vim.fn.char2nr('\\')] = ''
vim.g['surround_' .. vim.fn.char2nr('l')] = ''
-- Html
vim.g['surround_' .. vim.fn.char2nr('t')] = ''

-- Matchit
-- TODO: Criar arquivos ftplugin para cada linguagem, definindo b:match_words
vim.opt.matchpairs:append('<:>')

-- spellfile.nvim -- Lua port of spellfile.vim
vim.o.spelllang = 'pt_br'
-- obter dicionário pt_br e como instalá-lo no neovim
-- https://vimbook.com.br/capitulo_10/dicionario_de_termos/#dicionario-portugues-segundo-o-acordo-ortografico

-- --- Emmet ---
vim.g.user_emmet_install_global = 0
-- vim.g.user_emmet_leader_key = '<m-space>'

-- --- Netrw ---
-- Disable Netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Andrikin/awesome-pairing
vim.g.awesome_pairing_chars = [[({['"]]

-- Removendo providers: Perl
vim.g.loaded_perl_provider = 0

-- disable dir plugin
vim.g.loaded_nvim_dir_plugin = 1

-- disable old-zip
-- vim.g.loaded_zipPlugin = 1

-- HIGHLIGHT configuration
vim.cmd.highlight('clear IncSearch')
vim.cmd.highlight('IncSearch guifg=black guibg=#ccff33')
vim.cmd.highlight('clear QuickFixLine')
vim.cmd.highlight('link QuickFixLine CursorLine')
vim.cmd.highlight('link MCursor Cursor')

-- TODO: learn and modify
-- https://github.com/justinmk/config/blob/master/.config/nvim/init.lua
-- copied with no fear
local function config_tabline()
    _G.andrikin_config = _G.andrikin_config or {}
    -- 'tabline'
    vim.cmd[[highlight TabLineSel guibg=bg guifg=fg ctermbg=white ctermfg=black]]
    _G.andrikin_config.tablabel = function(n)
        local buflist = vim.fn.tabpagebuflist(n)
        local winnr = vim.fn.tabpagewinnr(n)
        local tabdir = vim.fn.getcwd(-1, n)
        local has_tabdir = vim.fn.getcwd(-1, -1) ~= tabdir
        if has_tabdir then
            return ('CWD: %s/'):format(vim.fn.fnamemodify(tabdir, ':t'))
        end
        local bufname = vim.fn.bufname(buflist[winnr])
        local isdir = bufname:sub(#bufname) == '/'
        local name = vim.fn.fnamemodify(bufname, isdir and ':h:t' or ':t') .. (isdir and '/' or '')
        name = name:len() > 20 and name:sub(1, 20) .. '…' or name
        return name == '' and 'No Name' or ' ' .. name
    end
    _G.andrikin_config.tabline = function()
        local s = ''
        for i = 1, vim.fn.tabpagenr('$') do
            -- Highlight group.
            local hlgroup = (i == vim.fn.tabpagenr() and '%#TabLineSel#' or '%#TabLine#')
            -- %T: set the tabpage number (for mouse clicks).
            s = s .. ('%s%%%dT %%{v:lua.andrikin_config.tablabel(%d)} '):format(hlgroup, i, i)
        end
        -- After last tab: Fill with TabLineFill. Reset tabpage nr. Right-align the "close" (X) button.
        return s .. '%#TabLineFill#%T%=%#TabLine#%999XX'
    end
  vim.go.tabline='%!v:lua.andrikin_config.tabline()'
end
config_tabline()

