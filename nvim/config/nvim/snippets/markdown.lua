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
    s({trig = 'solicitacao.CMG-DA'},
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
]], {i(1), i(2), i(3), i(4), i(5), i(6, vim.fn.strftime('%Y')), i(7), i(8), i(9), i(10), i(11)})
    ),
    s({trig = 'comunicacao.CGM-DA'},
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
]], {i(1), i(2), i(3), i(4), i(5)})
    ),
    s({trig = 'analise.IN17'},
        fmta(
[[
Com relação à liquidação da despesa (Art. 63 da Lei Federal n. 4.320/64), os
documentos juntados ao processo de auditoria demonstram que todas as notas
fiscais foram pagas pelo Órgão em sua totalidade descontadas as retenções,
conforme evidências:

* Planilha orçamentária (SIPE XXXXXXXXXXX, evento XX);
* Planilha checklist (SIPE XXXXXXXXXXX, evento XX) e;
* Processos de pagamento relacionado aos exercícios de 202X à 202X (SIPE
XXXXXXXXXXX, eventos XX e XX).

Outrossim, com relação a juntada de documentos e relatórios a fim de
encaminhar o documento fiscal para realizar a liquidação da despesa, foi
possível verificar a ausência de documentos (SIPE XXXXXXXXXXX, eventos XX e
XX), relacionados a seguir:

**Nota Fiscal nº XXXXX - período apurado referente ao mês de competência
01/XXXX**

1. Comprovante de pagamento bancário;
2. Ordem de pagamento assinada pelo ordenador da despesa - Lei 4.320/64, art. 64;
3. Nota fiscal de prestação de serviços assinada pelo fiscal e pelo ordenador da despesa - IN n. 17/CMA/2010 art. 117, VI, e;
4. Documento de autenticidade da nota fiscal - IN n. 17/CMA/2010 art. 117, VI, c;
5. Documento de recebimento de documento fiscal;
6. Documento de aviso de movimento - subempenho;
7. Relatório de fiscalização emitido pelo fiscal - IN n. 17/CMA/2010 art. 117, IV e X;
8. Boletim físico financeiro de acompanhamento do Contrato assinado pelo fiscal;
9. Documento relatório de operação fornecido pela Contratada;
10. CND Municipal válida (onde o serviço foi prestado) - IN n. 17/CMA/2010 art. 71;
11. CND Municipal válida (local da sede da empresa) - IN n. 17/CMA/2010 art. 71;
12. CND Estadual válida - IN n. 17/CMA/2010 art. 71;
13. CND Federal válida - IN n. 17/CMA/2010 art. 71;
14. CND Trabalhista válida - IN n. 17/CMA/2010 art. 71;
15. Certificado de regularidade do FGTS - IN n. 17/CMA/2010 art. 71.

]], {})
    ),
    s({trig = 'esqueleto.NOTAS'},
        fmta(
[[
# CONTRATO <>/<> - <> - SIPE <>/<>

### OBSERVAÇÕES:

## CRITÉRIOS, CONSTATAÇÕES E DILIGÊNCIAS

## ANÁLISE DA AUDITORIA

### RELAÇÃO DE ACHADOS DA AUDITORIA

]], {i(1), i(2, vim.fn.strftime('%Y')), i(3), i(4), i(5, vim.fn.strftime('%Y')) })
    ),
    s({trig = 'analise.IN68'},
        fmta(
[[
Com relação à liquidação da despesa (Art. 63 da Lei Federal n. 4.320/64), os
documentos juntados ao processo de auditoria demonstram que todas as notas
fiscais foram pagas pelo Órgão em sua totalidade descontadas as retenções,
conforme evidências:

* Planilha orçamentária (SIPE XXXXXXXXXXX, evento XX);
* Planilha checklist (SIPE XXXXXXXXXXX, evento XX) e;
* Processos de pagamento relacionado aos exercícios de 202X à 202X (SIPE
XXXXXXXXXXX, eventos XX e XX).

Outrossim, com relação a juntada de documentos e relatórios a fim de
encaminhar o documento fiscal para realizar a liquidação da despesa, foi
possível verificar a ausência de documentos (SIPE XXXXXXXXXXX, eventos XX e
XX), relacionados a seguir:

**Nota Fiscal nº XXXXX - período apurado referente ao mês de competência
01/XXXX**

1.	Comprovante de pagamento bancário;
2.	Ordem de pagamento assinada pelo ordenador da despesa - Lei 4.320/64, art. 64 c/c  - IN n. 68/CGM/SEGOV/2023 art. 173, V, f;
3.	Nota fiscal de prestação de serviços assinada pelo fiscal e pelo ordenador da despesa - IN n. 68/CGM/SEGOV/2023 art. 173, V, e;
4.	Documento de autenticidade da nota fiscal - IN n. 68/CGM/SEGOV/2023 art. 173, V, c;
5.	Relatório de fiscalização emitido pelo fiscal - IN n. 68/CGM/SEGOV/2023 art. 173, III, h;
6.	Boletim físico financeiro (medição) de acompanhamento do Contrato assinado pelo fiscal – Ofício Circular n. 001/2021/CGM, item 14, a;
7.	Comprovante de pagamento da guia GPS em relação ao INSS (boleto e comprovante) - IN n. 68/CGM/SEGOV/2023 art. 173, III, d;
8.	Comprovante de pagamento da guia GFIP em relação ao FGTS (boleto e comprovante) - IN n. 68/CGM/SEGOV/2023 art. 173, III, d;
9.	Relação de profissionais terceirizados e as funções executadas - IN n. 68/CGM/SEGOV/2023 art. 173, III, a;
10.	Comprovação de pagamento dos salários dos funcionários (holerites) vinculados a execução do Contrato - IN n. 68/CGM/SEGOV/2023 art. 173, III, b;
11.	Comprovação do repasse ou da renúncia em relação ao  Vale Alimentação - IN n. 68/CGM/SEGOV/2023 art. 173, III, c;
12.	Comprovação do repasse ou da renúncia em relação ao Vale Transporte - IN n. 68/CGM/SEGOV/2023 art. 173, III, c;
13.	Controle de frequência dos funcionários vinculados a execução do Contrato - IN n. 68/CGM/SEGOV/2023 art. 173, III, g;
14.	CND Municipal válida (onde o serviço foi prestado) - IN n. 68/CGM/SEGOV/2023 art. 173, II, a;
15.	CND Municipal válida (local da sede da empresa) - IN n. 68/CGM/SEGOV/2023 art. 173, II, a;
16.	CND Estadual válida - IN n. 68/CGM/SEGOV/2023 art. 173, II, b;
17.	CND Federal válida - IN n. 68/CGM/SEGOV/2023 art. 173, II, c;
18.	CND Trabalhista válida - IN n. 68/CGM/SEGOV/2023 art. 173, II, d;
19.	Certificado de regularidade do FGTS - IN n. 68/CGM/SEGOV/2023 art. 173, II, e.

]], {})
    ),
}
