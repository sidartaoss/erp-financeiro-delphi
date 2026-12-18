object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 525
  ClientWidth = 1035
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object DBGrid1: TDBGrid
    Left = 32
    Top = 56
    Width = 985
    Height = 409
    DataSource = dsLancamentos
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object btnBaixar: TButton
    Left = 32
    Top = 480
    Width = 344
    Height = 25
    Caption = 'Baixar T'#237'tulo Selecionado'
    TabOrder = 1
    OnClick = btnBaixarClick
  end
  object btnValidarBoleto: TButton
    Left = 673
    Top = 480
    Width = 344
    Height = 25
    Caption = 'Validar Documento / Gerar Boleto'
    TabOrder = 2
    OnClick = btnValidarBoletoClick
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
      'INNER JOIN PESSOAS P ON P.ID = L.ID_PESSOA'
      'ORDER BY L.DATA_VENCIMENTO')
    Left = 680
    Top = 8
  end
  object dsLancamentos: TDataSource
    DataSet = qryLancamentos
    Left = 784
    Top = 8
  end
  object ACBrValidador1: TACBrValidador
    IgnorarChar = './-'
    Left = 488
    Top = 8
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
    Top = 8
  end
end
