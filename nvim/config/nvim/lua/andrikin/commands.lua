-- CUSTOM COMMANDS

local command = vim.api.nvim_create_user_command

command('Projetos',
    function()
        vim.cmd.Dirvish(vim.fs.joinpath(
            vim.fs.dirname(vim.env.HOME),
            'projetos'
        ))
    end, {}
)

command('InicializacaoWindows',
    function()
        vim.cmd.Dirvish(vim.fs.joinpath(
            vim.env.APPDATA,
            '/Microsoft/Windows/Start Menu/Programs/Startup'
        ))
    end, {}
)

command('Desktop',
    function()
        vim.cmd.Dirvish(vim.fs.joinpath(
            vim.env.HOMEDRIVE .. vim.env.HOMEPATH,
            'Desktop'
        ))
    end, {}
)

command('Downloads',
    function()
        vim.cmd.Dirvish(vim.fs.joinpath(
            vim.env.HOMEDRIVE .. vim.env.HOMEPATH,
            'Downloads'
        ))
    end, {}
)

command('Documents',
    function()
        vim.cmd.Dirvish(vim.fs.joinpath(
            vim.env.HOMEDRIVE .. vim.env.HOMEPATH,
            'Documents'
        ))
    end, {}
)

command('RedeLocal',
    function()
        local andre = 'T:/12-Diretoria de Auditoria/Servidor - André Aguiar'
        if vim.fn.isdirectory(andre) == 1 then
            vim.cmd.Dirvish(andre)
        else
            vim.print('Dirvish: diretório não existe!')
        end
    end, {}
)

command('AuditoriaDiretorio',
    function()
        local auditoria = 'T:/12-Diretoria de Auditoria'
        if vim.fn.isdirectory(auditoria) == 1 then
            vim.cmd.Dirvish(auditoria)
        else
            vim.print('Dirvish: diretório não existe!')
        end
    end, {}
)

command('ComunicacaoInterna',
    function()
        local andre = 'T:/1-Comunicação Interna - C.I/' .. os.date('%Y')
        if vim.fn.isdirectory(andre) == 1 then
            vim.cmd.Dirvish(andre)
        else
            vim.print('Dirvish: diretório não existe!')
        end
    end, {}
)

command('SysinitEdit',
    function()
        vim.cmd.edit('$VIM/sysinit.vim')
    end, {}
)

-- https://help.libreoffice.org/latest/en-US/text/sbasic/python/python_locations.html?&DbPAR=BASIC&System=WIN
command('LibreOfficeScripts',
    function()
        vim.cmd.Dirvish('$APPDATA/LibreOffice/4/user/Scripts')
    end, {}
)

command('Config',
    function()
        vim.cmd.edit('$XDG_CONFIG_HOME')
    end, {}
)

command('Snippets',
    function()
        vim.cmd.edit(vim.fs.joinpath(
            ---@diagnostic disable-next-line: param-type-mismatch
            vim.fn.stdpath('config'),
            'snippets'
        ))
    end, {}
)

-- imprimir arquivos na impressora padrão
command('Imprimir',
    function(opts)
        local arquivo = opts.fargs[1]
        -- local printer = opts.fargs[2] or '\\\\printserver\\CI-OUVIDORIA'
        local printer = opts.fargs[2] or '\\\\printserver\\CI-CONTROLADORIA'
        if not arquivo then
            print('Não foi informado arquivo para impressão. Abortando')
            return
        end
        vim.fn.jobstart(
            ('print %s /D:%s'):format(vim.fn.shellescape(arquivo), printer),
        {detach = true})
    end,
    { nargs = "+", complete = 'file' }
)

-- Sort paths in dirvish buffer, from newest to oldest
command('SortingDirvish',
    function()
        local buf = vim.api.nvim_get_current_buf()
        local plist = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        if #plist == 1 and plist[1] == '' then
            return
        end
		-- diretórios; .diretórios
		vim.cmd('silent sort :/$:')
        -- lista de diretórios somente 
        vim.cmd('silent g/[^/]$/d _')
        local dlist = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
		if #dlist == 1 and dlist[1] == '' then
			dlist = {}
		end
        local fpaths = {}
        for _, p in ipairs(plist) do
            local m = vim.uv.fs_stat(p)
            local path = {
                path = p,
                mtime = m.mtime.sec or m.mtime,
            }
			if m.type ~= 'directory' then
				table.insert(fpaths, path)
			end
        end
		-- ordernar arquivos
        table.sort(fpaths, function (a, b)
            return a.mtime > b.mtime
        end)
		-- adicionar arquivos aos diretórios
        for _, path in ipairs(fpaths) do
			table.insert(dlist, path.path)
        end
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, dlist)
    end, {}
)

-- WARNING: utilizar definindo diretórios com '""'
command('Shortcut',
    function(opts)
        local args = vim.npcall(function()
            return vim.iter(opts.args:gmatch('".-"')):totable()
        end)
        if not args then
            vim.print('Shortcut: não foi possível interpretar os argumentos do comando.')
            return
        end
        if #args > 2 then
            vim.print('Shortcut: número de argumentos excedido. Abortando.')
            return
        end
        local executavel = args[1]
        local destino = args[2]
        local shortcut = {'Shortcut.exe', '/F:' .. destino, '/T:' .. executavel}
        vim.system(shortcut, {detach = true})
    end, {}
)

