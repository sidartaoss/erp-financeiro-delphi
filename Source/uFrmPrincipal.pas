unit uFrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, ACBrBoleto, ACBrBase, ACBrValidador;

type
  TForm1 = class(TForm)
    qryLancamentos: TFDQuery;
    dsLancamentos: TDataSource;
    DBGrid1: TDBGrid;
    btnBaixar: TButton;
    ACBrValidador1: TACBrValidador;
    ACBrBoleto1: TACBrBoleto;
    btnValidarBoleto: TButton;
    procedure btnBaixarClick(Sender: TObject);
    procedure btnValidarBoletoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses uDMConexao;

procedure TForm1.btnBaixarClick(Sender: TObject);
var
  DiasAtraso: Integer;
  ValorOriginal, ValorJuros, ValorTotal: Currency;
  qryExec: TFDQuery;
begin
  if qryLancamentos.IsEmpty then
    Exit;

  if qryLancamentos.FieldByName('STATUS').AsString = 'BAIXADO' then
  begin
    ShowMessage('Este título já está baixado!');
    Exit;
  end;

  ValorOriginal := qryLancamentos.FieldByName('VALOR_ORIGINAL').AsCurrency;
  ValorJuros := 0;

  if Date > qryLancamentos.FieldByName('DATA_VENCIMENTO').AsDateTime then
  begin
    DiasAtraso := Trunc(Date - qryLancamentos.FieldByName('DATA_VENCIMENTO').AsDateTime);
    ValorJuros := ValorOriginal * (0.0033 * DiasAtraso);
  end;

  ValorTotal := ValorOriginal + ValorJuros;

  qryExec := TFDQuery.Create(nil);
  try
    qryExec.Connection := DataModule2.FDConnection1;
    DataModule2.FDConnection1.StartTransaction;
    try
      qryExec.SQL.Text :=
        'UPDATE LANCAMENTOS_FINANCEIROS ' +
        'SET DATA_PAGAMENTO = :DATA_PGTO, ' +
        '    VALOR_JUROS = :JUROS, ' +
        '    VALOR_PAGO = :PAGO, ' +
        '    STATUS = ''BAIXADO'' ' +
        'WHERE ID = :ID';

      qryExec.ParamByName('DATA_PGTO').AsDate := Date;
      qryExec.ParamByName('JUROS').AsCurrency := ValorJuros;
      qryExec.ParamByName('PAGO').AsCurrency := ValorTotal;
      qryExec.ParamByName('ID').AsInteger := qryLancamentos.FieldByName('ID').AsInteger;
      qryExec.ExecSQL;

      DataModule2.FDConnection1.Commit;
      ShowMessage(Format('Título baixado! Juros: R$ %.2f | Total: R$ %.2f', [ValorJuros, ValorTotal]));

      qryLancamentos.Close;
      qryLancamentos.Open;
    except
      on E: Exception do
      begin
        DataModule2.FDConnection1.Rollback;
        ShowMessage('Erro na transação: ' + E.Message);
      end;
    end;
  finally
    qryExec.Free;
  end;
end;

procedure TForm1.btnValidarBoletoClick(Sender: TObject);
var
  Titulo: TACBrTitulo;
begin
  if qryLancamentos.IsEmpty then
    Exit;

  // 1. Validação de CNPJ/CPF com TACBrValidador
  ACBrValidador1.TipoDocto := docCNPJ;
  ACBrValidador1.Documento := '12.345.678/0001-99';
  if not ACBrValidador1.Validar then
    ShowMessage('Aviso ACBrValidador: ' + ACBrValidador1.MsgErro);

  // 2. Montagem do título financeiro com TACBrBoleto
  ACBrBoleto1.ListadeBoletos.Clear;
  Titulo := ACBrBoleto1.CriarTituloNaLista;
  Titulo.Vencimento := qryLancamentos.FieldByName('DATA_VENCIMENTO').AsDateTime;
  Titulo.DataDocumento := qryLancamentos.FieldByName('DATA_EMISSAO').AsDateTime;
  Titulo.NumeroDocumento := qryLancamentos.FieldByName('NUMERO_DOCUMENTO').AsString;
  Titulo.ValorDocumento := qryLancamentos.FieldByName('VALOR_ORIGINAL').AsCurrency;
  Titulo.Sacado.NomeSacado := qryLancamentos.FieldByName('PESSOA').AsString;

  ShowMessage(Format('Título %s carregado no ACBrBoleto para %s (Valor: R$ %.2f)',
    [Titulo.NumeroDocumento, Titulo.Sacado.NomeSacado, Titulo.ValorDocumento]));
end;


end.
