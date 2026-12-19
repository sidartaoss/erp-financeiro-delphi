# ERP Gestão Empresarial em Delphi

Aplicação desktop em Delphi 13 com VCL, FireDAC, Firebird e ACBr. O módulo financeiro permite consultar e baixar títulos. Cadastros, Comercial e Fiscal estão em planejamento.

## Menu principal

![Menu principal com os atalhos financeiros e a indicação de conexão ao Firebird](docs/imagens/menu-principal.png)

Use os botões ou o menu **Financeiro** para abrir a gestão de títulos. Cada atalho define os filtros iniciais. Para retornar ao menu, clique em **Fechar** ou pressione **Esc**.

| Atalho | Ação | Títulos exibidos |
|---|---|---|
| F2 | Gestão de títulos | Todos |
| F3 | Contas a pagar | Pagamentos |
| F4 | Contas a receber | Recebimentos |
| F5 | Baixa de títulos | Pagamentos e recebimentos em aberto |
| F6 | Preparar boleto | Recebimentos em aberto |

F5 e F6 apenas selecionam os títulos disponíveis. Escolha o documento e use o botão correspondente na janela de gestão para executar a operação.

## Gestão de contas a pagar e a receber

### 1. Consultar os títulos

Selecione uma linha para conferir o valor original, os juros e o total atualizado no rodapé. Para limitar a consulta por vencimento, marque a caixa de cada data que deseja usar e clique em **Buscar**.

![Consulta geral com a NF-1001 vencida e a FAT-502 a vencer](docs/imagens/abertos.png)

### 2. Planejar pagamentos

Selecione **A pagar** e **A vencer** e clique em **Buscar**. A fatura FAT-502 vence em 28/12/2026. Como ainda está no prazo, o total permanece em R$ 850,50.

![Filtro de contas a pagar com a fatura do fornecedor e juros de R$ 0,00](docs/imagens/pagar.png)

### 3. Conferir recebimentos em atraso

Combine **A receber** e **Vencido**. Na NF-1001, cinco dias de atraso a 0,33% de juros simples por dia acrescentam R$ 24,75 aos R$ 1.500,00 originais. O total atualizado é **R$ 1.524,75**.

![Conta a receber vencida com juros e total atualizado no rodapé](docs/imagens/receber.png)

### 4. Preparar um boleto

Com um título a receber em aberto, clique em **Preparar boleto**. O ACBrValidador verifica um CNPJ fixo de teste. O aviso de CNPJ inválido permite continuar após clicar em **OK**.

![Aviso do ACBrValidador sobre o CNPJ de teste](docs/imagens/boleto.png)

O ACBrBoleto carrega o título em memória pelo **valor original** de R$ 1.500,00. Essa etapa ainda não emite nem registra o boleto no banco.

![Confirmação do carregamento da NF-1001 no ACBrBoleto pelo valor original](docs/imagens/titulo.png)

### 5. Confirmar ou cancelar a baixa

Clique em **Baixar título** e confira o documento, a pessoa e o total. Escolha **No** para cancelar ou **Yes** para gravar a data atual, os juros, o valor pago e a situação em uma única transação. Se a atualização falhar, a aplicação desfaz a transação.

![Confirmação da baixa da NF-1001 por R$ 1.524,75](docs/imagens/baixa.png)

### 6. Consultar um título baixado

Na linha com situação **Baixado**, o rodapé mostra o **Valor pago** registrado. Os botões de baixa e de preparo de boleto ficam desabilitados. Para localizar apenas títulos liquidados, escolha **Baixado** no filtro de situação e clique em **Buscar**.

![Exemplo de título baixado com o valor pago e as ações desabilitadas](docs/imagens/consulta.png)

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
