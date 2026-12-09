---@diagnostic disable: need-check-nil

-- Fix ^\ (nvim-qt/windows 7)
-- vim.keymap.set('n', '<c-\\>', '<c-]>')

-- CTRL-BACKSPACE para apagar palavras
-- obter mesmo comportamento (firefox)
vim.keymap.set({'i', 'c'}, '<c-backspace>', '<c-w>')
-- COLAR: uso para CopyQ
vim.keymap.set({'i', 'c'}, '<c-v>', '<c-r>+')

-- Remover <space> dos modos: NORMAL e VISUAL (em conjunto com mapleader)
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

vim.keymap.set('n', '<backspace>', 'X')
vim.keymap.set('n', '<c-h>', 'X')
vim.keymap.set('n', "'", '`')
-- Yank to end of sreen line. Make default in Neovim 0.6.0
-- g$ cursor after last character, g_ cursor at last character
vim.api.nvim_del_keymap('n', 'Y') -- removing default mapping
vim.keymap.set('n', 'Y', 'yg_') -- better than 'y$'
-- Disable <c-z> (:stop)
vim.keymap.set('n', '<c-z>', '<nop>')
-- Join lines in a better way - From a video of ThePrimeagen
vim.keymap.set('n', 'J', 'mzJ`z')
-- Undo better - inserting breaking points, thanks to ThePrimeagen
vim.keymap.set('i', ',', ',<c-g>u')
vim.keymap.set('i', '.', '.<c-g>u')

-- Using gk and gj (screen cursor up/down)
local van_halen = function(acao)
    local contador = vim.v.count
    local marcador = ''
    if contador > 1 then
        marcador = 'm`' .. contador
    end
    if contador == 0 then
        return marcador .. 'g' .. acao
    end
    return marcador .. acao
end
vim.keymap.set( 'n', 'k',
    function () return van_halen('k') end,
	{ expr = true, silent = true }
)
vim.keymap.set( 'n', 'j',
    function () return van_halen('j') end,
	{ expr = true, silent = true }
)

-- move code around
-- <up/down>: melhor quando utilizado com mapeamento das teclas <a-j/k> em
-- nível de sistema
-- WARNING: não utilizar <cmd>!!!
vim.keymap.set('i', '<a-k>', "<c-o>:<c-u>m.-2<cr>", {silent = true})
vim.keymap.set('i', '<a-j>', "<c-o>:<c-u>m.+1<cr>", {silent = true})
vim.keymap.set('n', '<a-k>', ":<c-u>m.-2<cr>", {silent = true})
vim.keymap.set('n', '<a-j>', ":<c-u>m.+1<cr>", {silent = true})
vim.keymap.set('v', '<a-k>', ":<c-u>'<,'>m'<-2<cr>gv", {silent = true})
vim.keymap.set('v', '<a-j>', ":<c-u>'<,'>m'>+1<cr>gv", {silent = true})

-- CURSOR: Emacs like
vim.keymap.set('c', '<a-n>', '<right>')
vim.keymap.set('c', '<a-p>', '<left>')
vim.keymap.set('c', '<a-b>', '<s-left>')
vim.keymap.set('c', '<c-a-b>', '<s-left>')
vim.keymap.set('c', '<a-f>', '<s-right>')
vim.keymap.set('c', '<c-a-f>', '<s-right>')
vim.keymap.set('i', '<a-n>', '<right>')
vim.keymap.set('i', '<a-p>', '<left>')
vim.keymap.set('i', '<a-b>', '<s-left>')
vim.keymap.set('i', '<c-a-b>', '<s-left>')
vim.keymap.set('i', '<a-f>', '<s-right>')
vim.keymap.set('i', '<c-a-f>', '<s-right>')

-- Copy and paste from clipboard (* -> selection register/+ -> primary register)
vim.keymap.set('n', 'zP', '"+P')
vim.keymap.set('n', 'zp', '"+p')
vim.keymap.set({'n', 'v'}, 'zy', '"+y')
vim.keymap.set('n', 'zY', '"+Y')

-- Bracket maps
-- For arglist -- default in neovim 0.11, but better my way
vim.keymap.set('n', ']a', function()
    local ok, erro = pcall(vim.cmd.next)
    if not ok then
        if erro:match('Vim:E165:') then
            vim.cmd.previous({range = {vim.fn.argc() - 1 }})
        end
    end
end, {desc = 'Next arglist file'})
vim.keymap.set('n', '[a', function()
    local ok, erro = pcall(vim.cmd.previous)
    if not ok then
        if erro:match('Vim:E164:') then
            vim.cmd.next({range = {vim.fn.argc() - 1 }})
        end
    end
end, {desc = 'Previous arglist file'})

-- open local/quickfix window
vim.keymap.set('n', 'gL', function()
    vim.npcall(vim.cmd.lopen())
end)
vim.keymap.set('n', 'gl', function()
    vim.npcall(vim.cmd.copen())
end)

--- MAPLEADER COMMANDS ---

-- open $MYVIMRC
vim.keymap.set(
	'n',
	'<leader>r',
	function()
		if vim.g.loaded_dirvish == 1 then -- plugin ativo
			vim.cmd.Dirvish(
				vim.fn.fnamemodify(vim.env.MYVIMRC, ':h') .. '/lua/andrikin'
			)
		else
			vim.cmd.edit(
				vim.fn.fnamemodify(vim.env.MYVIMRC, ':h') .. '/lua/andrikin/init.lua'
			)
		end
	end
)

--- TERMINAL ---
local toggle_list = function()
	local ttoggler = vim.g.ttoggler
    local tnumber = vim.api.nvim_tabpage_get_number(0)
    if tnumber <= 0 then
        vim.print('toggle_terminal: erro encontrado')
        return
    end
    local binfo = vim.fn.getbufinfo(ttoggler[tnumber] or 0)[1]
    if ttoggler[tnumber] and binfo then
        if binfo.hidden == 0 then
            vim.api.nvim_buf_call(
                ttoggler[tnumber],
                vim.cmd.close
            )
        else
            vim.cmd.split("+b" .. ttoggler[tnumber])
        end
    else
		vim.cmd.split('+terminal')
		local w = vim.api.nvim_get_current_win()
		local winfo = vim.fn.getwininfo(w)[1]
		local t = winfo.terminal == 1
		if t then
			ttoggler[tnumber] = winfo.bufnr
		else
			for win in ipairs(vim.api.nvim_list_wins()) do
				if vim.api.nvim_win_get_tabpage(win) == tnumber then
					local wininfo = vim.fn.getwininfo(win)[1]
					local isterminal = wininfo.terminal == 1
					if isterminal then
						ttoggler[tnumber] = wininfo.bufnr
						break
					end
				end
			end
		end
    end
	vim.g.ttoggler = ttoggler
end
vim.keymap.set('n', '<leader>t', toggle_list)

-- Nvim-Undotree plugin
vim.keymap.set('n', '<leader>u', vim.cmd.Undotree)

-- Fugitive maps
vim.keymap.set('n', '<leader>g', vim.cmd.Git)

-- mini.pick
-- https://github.com/nvim-mini/mini.nvim/issues/2186
vim.keymap.set( -- custom list for buffers
	'n', '<leader><space>',
    function()
        local choose = function(item)
            MiniPick.default_choose(vim.fn.expand(item))
        end
        local buffers = function()
            -- how mini.pick list buffers
            local blist = vim.api.nvim_exec2('buffers!', {output = true})
            local items = {}
            for _, l in ipairs(vim.split(blist.output, '\n')) do
                local item = l:match('"(.*)"')
                table.insert(items, item)
            end
            items = vim.tbl_filter(function (e)
                return e:match('^[%a~][:/]')
            end, items)
            return items
        end
        local show = function(buf, items, query)
            local nsid = vim.api.nvim_get_namespaces()['MiniPickBasename'] or vim.api.nvim_create_namespace('MiniPickBasename')
            vim.api.nvim_buf_clear_namespace(buf, nsid, 0, -1)
            MiniPick.default_show(buf, items, query, { show_icons = false })
            local extmark_opts = { virt_text_pos = 'inline' }
            for i = 1, #items do
                local line = i - 1
                local file = items[i]
                local basename = vim.fs.basename(file)
                extmark_opts.virt_text = { { basename .. ' ', 'MiniPickNormal' } }
                vim.api.nvim_buf_set_extmark(buf, nsid, line, 0, extmark_opts)
                local opts = {
                    end_row = i,
                    end_col = 0,
                    hl_mode = 'blend',
                    hl_group = 'Comment',
                    priority = 199
                }
                vim.api.nvim_buf_set_extmark(buf, nsid, line, 0 , opts)
            end
        end
        local pick = { source = {
            show = show,
            name = 'Buffers',
            items = buffers,
            choose = choose,
        } }
        MiniPick.start(pick)
    end
)
vim.keymap.set(
	'n', '<leader>h',
	function()
		vim.cmd.Pick('help')
	end
)

