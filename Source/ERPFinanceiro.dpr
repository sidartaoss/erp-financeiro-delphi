program ERPFinanceiro;

uses
  System.SysUtils,
  FireDAC.VCLUI.Login,
  Vcl.Forms,
  uFrmPrincipal in 'uFrmPrincipal.pas' {Form1},
  uDMConexao in 'uDMConexao.pas' {DataModule2: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDataModule2, DataModule2);
  with DataModule2.FDConnection1 do
  begin
    Params.Database := GetEnvironmentVariable('ERP_FB_DATABASE');
    if Params.Database = '' then
      Params.Database := ExpandFileName(ExtractFilePath(ParamStr(0)) +
        '..\..\..\Data\ERP_FINANCEIRO.FDB');
    Params.UserName := GetEnvironmentVariable('ERP_FB_USER');
    Params.Password := GetEnvironmentVariable('ERP_FB_PASSWORD');
    LoginPrompt := (Params.UserName = '') or (Params.Password = '');
    Open;
  end;
  Application.CreateForm(TForm1, Form1);
  Form1.qryLancamentos.Open;
  Application.Run;
end.
