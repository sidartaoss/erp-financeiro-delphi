object frmGestaoTitulos: TfrmGestaoTitulos
  BorderStyle = bsDialog
  Caption = 'Gest'#227'o de Contas a Pagar e a Receber'
  ClientHeight = 480
  ClientWidth = 960
  Color = $00FAF8F6
  Font.Color = $0047311B
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Position = poScreenCenter
  OnCreate = FormCreate
  object lblOperacao: TLabel
    Left = 20
    Top = 12
    Width = 200
    Height = 20
    Caption = 'Opera'#231#227'o'
  end
  object cbOperacao: TComboBox
    Left = 20
    Top = 34
    Width = 168
    Height = 25
    Style = csDropDownList
    TabOrder = 0
    Items.Strings = (
      'Todas'
      'A pagar'
      'A receber')
  end
  object lblSituacao: TLabel
    Left = 205
    Top = 12
    Width = 200
    Height = 20
    Caption = 'Situa'#231#227'o'
  end
  object cbSituacao: TComboBox
    Left = 205
    Top = 34
    Width = 168
    Height = 25
    Style = csDropDownList
    TabOrder = 1
    Items.Strings = (
      'Todas'
      'Em aberto'
      'Vencido'
      'Vence hoje'
      'A vencer'
      'Baixado'
      'Cancelado')
  end
  object lblInicio: TLabel
    Left = 390
    Top = 12
    Width = 200
    Height = 20
    Caption = 'Vencimento de'
  end
  object dtInicio: TDateTimePicker
    Left = 390
    Top = 34
    Width = 173
    Height = 25
    Format = 'dd/MM/yyyy'
    ShowCheckbox = True
    Checked = False
    TabOrder = 2
  end
  object lblFim: TLabel
    Left = 580
    Top = 12
    Width = 200
    Height = 20
    Caption = 'Vencimento at'#233
  end
  object dtFim: TDateTimePicker
    Left = 580
    Top = 34
    Width = 173
    Height = 25
    Format = 'dd/MM/yyyy'
    ShowCheckbox = True
    Checked = False
    TabOrder = 3
  end
  object btnBuscar: TButton
    Left = 780
    Top = 30
    Width = 160
    Height = 32
    Caption = '&Buscar'
    TabOrder = 4
    OnClick = btnBuscarClick
  end
  object gridTitulos: TDBGrid
    Left = 20
    Top = 78
    Width = 920
    Height = 264
    DataSource = dsLancamentos
    ReadOnly = True
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgTitleClick]
    TabOrder = 5
    TitleFont.Name = 'Segoe UI'
    TitleFont.Height = -13
    TitleFont.Style = [fsBold]
    OnDrawColumnCell = gridTitulosDrawColumnCell
    Columns = <
      item
        FieldName = 'NUMERO_DOCUMENTO'
        Title.Caption = 'Documento'
        Width = 110
      end
      item
        FieldName = 'TIPO'
        Title.Caption = 'Opera'#231#227'o'
        Width = 95
      end
      item
        FieldName = 'PESSOA'
        Title.Caption = 'Cliente / Fornecedor'
        Width = 310
      end
      item
        FieldName = 'DATA_VENCIMENTO'
        Title.Caption = 'Vencimento'
        Width = 110
      end
      item
        FieldName = 'VALOR_ORIGINAL'
        Title.Caption = 'Valor (R$)'
        Width = 126
        Alignment = taRightJustify
      end
      item
        FieldName = 'STATUS'
        Title.Caption = 'Situa'#231#227'o'
        Width = 125
      end>
  end
  object lblOriginal: TLabel
    Left = 22
    Top = 356
    Width = 200
    Height = 20
    Caption = 'Valor original'
  end
  object valorOriginal: TLabel
    Left = 22
    Top = 377
    Width = 200
    Height = 20
    Caption = '-'
    Font.Name = 'Segoe UI'
    Font.Height = -19
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblJuros: TLabel
    Left = 325
    Top = 356
    Width = 200
    Height = 20
    Caption = 'Juros'
  end
  object valorJuros: TLabel
    Left = 325
    Top = 377
    Width = 200
    Height = 20
    Caption = '-'
    Font.Name = 'Segoe UI'
    Font.Height = -19
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblTotal: TLabel
    Left = 628
    Top = 356
    Width = 200
    Height = 20
    Caption = 'Total atualizado'
  end
  object valorTotal: TLabel
    Left = 628
    Top = 377
    Width = 200
    Height = 20
    Caption = '-'
    Font.Name = 'Segoe UI'
    Font.Height = -19
    Font.Style = [fsBold]
    ParentFont = False
  end
  object btnBaixar: TButton
    Left = 20
    Top = 428
    Width = 160
    Height = 32
    Caption = 'Baixar &t'#237'tulo'
    TabOrder = 6
    OnClick = btnBaixarClick
  end
  object btnValidarBoleto: TButton
    Left = 192
    Top = 428
    Width = 160
    Height = 32
    Caption = 'Preparar b&oleto'
    TabOrder = 7
    OnClick = btnValidarBoletoClick
  end
  object btnFechar: TButton
    Left = 812
    Top = 428
    Width = 128
    Height = 32
    Caption = '&Fechar'
    TabOrder = 8
    Cancel = True
    ModalResult = 2
  end
  object qryLancamentos: TFDQuery
    Connection = DataModule2.FDConnection1
    SQL.Strings = (
      'SELECT'
      '  L.ID,'
      '  L.TIPO,'
      '  L.NUMERO_DOCUMENTO,'
      '  P.NOME_RAZAO AS PESSOA,'
      '  L.DATA_EMISSAO,'
      '  L.DATA_VENCIMENTO,'
      '  L.DATA_PAGAMENTO,'
      '  L.VALOR_ORIGINAL,'
      '  L.VALOR_JUROS,'
      '  L.VALOR_PAGO,'
      '  L.STATUS'
      'FROM LANCAMENTOS_FINANCEIROS L'
      'INNER JOIN PESSOAS P ON P.ID = L.ID_PESSOA')
    Left = 680
    Top = 246
  end
  object dsLancamentos: TDataSource
    DataSet = qryLancamentos
    OnDataChange = dsLancamentosDataChange
    Left = 784
    Top = 246
  end
  object ACBrValidador1: TACBrValidador
    IgnorarChar = './-'
    Left = 488
    Top = 246
  end
  object ACBrBoleto1: TACBrBoleto
    Banco.TamanhoMaximoNossoNum = 10
    Banco.TipoCobranca = cobNenhum
    Banco.LayoutVersaoArquivo = 0
    Banco.LayoutVersaoLote = 0
    Banco.CasasDecimaisMoraJuros = 2
    Cedente.TipoInscricao = pJuridica
    Cedente.PIX.TipoChavePIX = tchNenhuma
    Cedente.IntegradoraBoleto = tibNenhum
    NumeroArquivo = 0
    Configuracoes.Arquivos.LogNivel = logNenhum
    Configuracoes.WebService.SSLHttpLib = httpOpenSSL
    Configuracoes.WebService.StoreName = 'My'
    Configuracoes.WebService.Ambiente = tawsHomologacao
    Configuracoes.WebService.Operacao = tpInclui
    Configuracoes.WebService.VersaoDF = '1.2'
    Left = 592
    Top = 246
  end
end
