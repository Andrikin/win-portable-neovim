local ls = require("luasnip")
local s = ls.snippet
-- local sn = ls.snippet_node
-- local t = ls.text_node
local i = ls.insert_node
-- local c = ls.choice_node
-- local r = ls.restore_node
--local rep = require("luasnip.extras").rep
local fmta = require("luasnip.extras.fmt").fmta

-- Modelos CGM-AUDITORIA
return {
    s({trig = 'Solicitacao'},
        fmta(
[[
---
de: Controladoria Geral do Município - CGM/Diretoria de Auditoria
para: |-
    <>


    <>
assunto: Solicitação de Auditoria <>.
solicitacao: <>
---

Prezado senhor,

Com nossas cordiais saudações, com fundamento no art. 26, II da LCM 56/05, bem
como, em cumprimento a determinação do **Despacho nº <>/CGM-GABINETE/<>**
(evento <>) que autoriza execução de auditoria interna em relação ao **Contrato
nº <>**, proveniente do **<> nº <>**, solicitamos o que segue, a fim de
instruir o processo de auditoria interna.

1. Cópia integral dos processos de liquidação da despesa em relação aos
   seguintes empenhos orçamentários listados:

    * <>

Nos colocamos a disposição para eventuais esclarecimentos,
]], {i(1), i(2), i(3), i(4), i(5), i(6, vim.fn.strftime('%Y')), i(7), i(8), i(9), i(10), i(11)}
        )
    ),
    s({trig = 'Comunicacao'},
        fmta(
[[
---
de: Controladoria Geral do Município - CGM/Diretoria de Auditoria
para: |-
    <>


    <>
assunto: Solicitação de Auditoria <>.
ci: <>
---

Prezado senhor,

    <>

Nos colocamos a disposição para eventuais esclarecimentos,
]], {i(1), i(2), i(3), i(4), i(5)}
        )
    ),
}

