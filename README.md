# ERP Financeiro em Delphi

Aplicação desktop para consultar contas a pagar e a receber e registrar a baixa de títulos. Desenvolvida em Delphi 13 com VCL, FireDAC, Firebird e ACBr.

## Como funciona a baixa

Na janela **Gestão de Contas a Pagar e a Receber**, filtre por operação, situação ou intervalo de vencimento e clique em **Buscar**. A grade exibe documento, operação, cliente ou fornecedor, vencimento, valor e situação. Selecione um título em aberto, confira os juros e o total no rodapé, clique em **Baixar título** e confirme. A aplicação usa a data atual, calcula juros simples de 0,33% por dia de atraso e grava a data, os juros, o valor pago e a situação do título em uma transação. Se a atualização falhar, a aplicação desfaz a transação. A interface bloqueia uma nova baixa de um título já baixado.

## Como executar no Windows

1. Instale o Delphi 13 com FireDAC, o servidor Firebird local e o cliente Firebird compatível com a arquitetura do executável. Disponibilize os componentes ACBrBoleto e ACBrValidador no Delphi.
2. Crie um banco Firebird vazio em `Data/ERP_FINANCEIRO.FDB` com charset UTF8. Execute [o script inicial](Data/01_ESTRUTURA_INICIAL.sql.txt) uma única vez e confirme a transação.
3. Crie `config.ini` na raiz do projeto, ao lado do README, em UTF-8. Preencha o modelo abaixo com as credenciais locais. O Git ignora arquivos INI. Mantenha o arquivo privado, pois a senha fica em texto simples. Sem as chaves de login, o programa usa `ERP_FB_USER` e `ERP_FB_PASSWORD`. A variável `ERP_FB_DATABASE` tem prioridade sobre a chave opcional `Database` (caminho absoluto).

   ```ini
   [Firebird]
   User_Name=seu_usuario
   Password=sua_senha
   ```
4. Abra [ERPFinanceiro.dproj](Source/ERPFinanceiro.dproj), selecione Win32 e execute com F9. O caminho padrão pressupõe o executável em `Source/Win32/Debug` ou `Source/Win32/Release`.

## Teste com os dados de exemplo

Se a baixa ocorrer no dia da criação dos dados, confira estes resultados esperados.

| Documento | Operação | Valor original | Juros | Total |
|---|---|---:|---:|---:|
| NF-1001 | Receber, 5 dias de atraso | R$ 1.500,00 | R$ 24,75 | R$ 1.524,75 |
| FAT-502 | Pagar, a vencer | R$ 850,50 | R$ 0,00 | R$ 850,50 |

## Limites da primeira versão

A opção **Preparar boleto** está disponível apenas para títulos a receber em aberto. O ACBrValidador verifica um CNPJ fixo de teste. O ACBrBoleto monta o título em memória com os dados do lançamento selecionado. A aplicação ainda não emite nem registra boletos no banco.
