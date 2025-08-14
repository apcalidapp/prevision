unit PRE205;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, CurrEdit, ExtCtrls;

type
  TFingdattabret = class(TForm)
    gbmeses: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    pnlenero: TPanel;
    // ceenero: TCurrencyEdit;
    pnlfebrero: TPanel;
    // cefebrero: TCurrencyEdit;
    pnlmarzo: TPanel;
    // cemarzo: TCurrencyEdit;
    pnlabril: TPanel;
    // ceabril: TCurrencyEdit;
    pnlmayo: TPanel;
    // cemayo: TCurrencyEdit;
    pnljunio: TPanel;
    // cejunio: TCurrencyEdit;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    pnljulio: TPanel;
    // cejulio: TCurrencyEdit;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    pnlagosto: TPanel;
    // ceagosto: TCurrencyEdit;
    pnlsetiembre: TPanel;
    // cesetiembre: TCurrencyEdit;
    pnloctubre: TPanel;
    // ceoctubre: TCurrencyEdit;
    pnlnoviembre: TPanel;
    // cenoviembre: TCurrencyEdit;
    pnldiciembre: TPanel;
    // cediciembre: TCurrencyEdit;
    gbprincipal: TGroupBox;
    Label1: TLabel;
    // ceanoces: TCurrencyEdit;
    Label2: TLabel;
    // cetieser: TCurrencyEdit;
    Label27: TLabel;
    Label28: TLabel;
    btneditar: TBitBtn;
    btncerrar: TBitBtn;
    btngrabar: TBitBtn;
    ceenero: TMaskEdit;
    cefebrero: TMaskEdit;
    cemarzo: TMaskEdit;
    ceabril: TMaskEdit;
    cemayo: TMaskEdit;
    cejunio: TMaskEdit;
    cejulio: TMaskEdit;
    ceagosto: TMaskEdit;
    cesetiembre: TMaskEdit;
    ceoctubre: TMaskEdit;
    cenoviembre: TMaskEdit;
    cediciembre: TMaskEdit;
    pnlanoces: TPanel;
    ceanoces: TMaskEdit;
    pnltieser: TPanel;
    cetieser: TMaskEdit;
    procedure FormActivate(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure btngrabarClick(Sender: TObject);
//    procedure btneditarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fingdattabret: TFingdattabret;

implementation

uses PREDM;

{$R *.dfm}


procedure TFingdattabret.FormActivate(Sender: TObject);
begin
  If DM1.xSgr = 'M' Then
  Begin
    Fingdattabret.Caption := 'Modificación de valores';
//    gbprincipal.Enabled := False;
//    gbmeses.Enabled     := False;
    ceanoces.Text       := DM1.cdsQry18.FieldByName('PVSRANO').AsString;
    cetieser.Text    := DM1.cdsQry18.FieldByName('PVSRSERV').AsString;
    ceenero.Text     := DM1.cdsQry18.FieldByName('PVSRMM01').AsString;
    cefebrero.Text   := DM1.cdsQry18.FieldByName('PVSRMM02').AsString;
    cemarzo.Text     := DM1.cdsQry18.FieldByName('PVSRMM03').AsString;
    ceabril.Text     := DM1.cdsQry18.FieldByName('PVSRMM04').AsString;
    cemayo.Text      := DM1.cdsQry18.FieldByName('PVSRMM05').AsString;
    cejunio.Text     := DM1.cdsQry18.FieldByName('PVSRMM06').AsString;
    cejulio.Text     := DM1.cdsQry18.FieldByName('PVSRMM07').AsString;
    ceagosto.Text    := DM1.cdsQry18.FieldByName('PVSRMM08').AsString;
    cesetiembre.Text := DM1.cdsQry18.FieldByName('PVSRMM09').AsString;
    ceoctubre.Text   := DM1.cdsQry18.FieldByName('PVSRMM10').AsString;
    cenoviembre.Text := DM1.cdsQry18.FieldByName('PVSRMM11').AsString;
    cediciembre.Text := DM1.cdsQry18.FieldByName('PVSRMM12').AsString;
  End;
end;

procedure TFingdattabret.btncerrarClick(Sender: TObject);
begin
  Fingdattabret.Close;
end;

procedure TFingdattabret.btngrabarClick(Sender: TObject);
Var xanomes, xtieser, xSql:String;
    xenero, xfebrero, xmarzo, xabril, xmayo, xjunio:Double;
    xjulio, xagosto, xsetiembre, xoctubre, xnoviembre, xdiciembre:Double;
begin
  xanomes := DM1.StrZero(ceanoces.Text,4);
  xtieser := DM1.StrZero(cetieser.Text,2);
  If DM1.xSgr = 'M' Then
  Begin
    If MessageDlg('¿ Seguro de actualizar ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
    Begin
      If Trim(ceenero.Text)     <> '' Then xenero     := StrToFloat(ceenero.Text) Else xenero     := 0.00;
      If Trim(cefebrero.Text)   <> '' Then xfebrero   := StrToFloat(cefebrero.Text)   Else xfebrero   := 0.00;
      If Trim(cemarzo.Text)     <> '' Then xmarzo     := StrToFloat(cemarzo.Text)     Else xmarzo     := 0.00;
      If Trim(ceabril.Text)     <> '' Then xabril     := StrToFloat(ceabril.Text)     Else xabril     := 0.00;
      If Trim(cemayo.Text)      <> '' Then xmayo      := StrToFloat(cemayo.Text)      Else xmayo      := 0.00;
      If Trim(cejunio.Text)     <> '' Then xjunio     := StrToFloat(cejunio.Text)     Else xjunio     := 0.00;
      If Trim(cejulio.Text)     <> '' Then xjulio     := StrToFloat(cejulio.Text)     Else xjulio     := 0.00;
      If Trim(ceagosto.Text)    <> '' Then xagosto    := StrToFloat(ceagosto.Text)    Else xagosto    := 0.00;
      If Trim(cesetiembre.Text) <> '' Then xsetiembre := StrToFloat(cesetiembre.Text) Else xsetiembre := 0.00;
      If Trim(ceoctubre.Text)   <> '' Then xoctubre   := StrToFloat(ceoctubre.Text)   Else xoctubre   := 0.00;
      If Trim(cenoviembre.Text) <> '' Then xnoviembre := StrToFloat(cenoviembre.Text) Else xnoviembre := 0.00;
      If Trim(cediciembre.Text) <> '' Then xdiciembre := StrToFloat(cediciembre.Text) Else xdiciembre := 0.00;
      xSql := 'INSERT INTO PVS104_LOG(PVSRANO, PVSRSERV, PVSRMM01, PVSRMM02, PVSRMM03, PVSRMM04, PVSRMM05, PVSRMM06, PVSRMM07, PVSRMM08, PVSRMM09, PVSRMM10, PVSRMM11, PVSRMM12, USUARIO, FECHAHORA, MOMENTO)'
      +' SELECT PVSRANO, PVSRSERV, PVSRMM01, PVSRMM02, PVSRMM03, PVSRMM04, PVSRMM05, PVSRMM06, PVSRMM07, PVSRMM08, PVSRMM09, PVSRMM10, PVSRMM11, PVSRMM12, '+QuotedStr(DM1.wUsuario)+', SYSDATE, ''0'''
      +' FROM PVS104 WHERE PVSRANO = '+QuotedStr(xanomes)+' AND PVSRSERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'UPDATE PVS104 SET '
      +' PVSRMM01 = '+FloatToStr(xenero)+',  PVSRMM02 = '+FloatToStr(xfebrero)+',  PVSRMM03 = '+FloatToStr(xmarzo)
      +',PVSRMM04 = '+FloatToStr(xabril)+',  PVSRMM05 = '+FloatToStr(xmayo)+',  PVSRMM06 = '+FloatToStr(xjunio)
      +',PVSRMM07 = '+FloatToStr(xjulio)+',  PVSRMM08 = '+FloatToStr(xagosto)+',  PVSRMM09 = '+FloatToStr(xsetiembre)
      +',PVSRMM10 = '+FloatToStr(xoctubre)+',PVSRMM11 = '+FloatToStr(xnoviembre)+',PVSRMM12 = '+FloatToStr(xdiciembre)
      +' WHERE PVSRANO = '+QuotedStr(xanomes)+' AND PVSRSERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'INSERT INTO PVS104_LOG(PVSRANO, PVSRSERV, PVSRMM01, PVSRMM02, PVSRMM03, PVSRMM04, PVSRMM05, PVSRMM06, PVSRMM07, PVSRMM08, PVSRMM09, PVSRMM10, PVSRMM11, PVSRMM12, USUARIO, FECHAHORA, MOMENTO)'
      +' SELECT PVSRANO, PVSRSERV, PVSRMM01, PVSRMM02, PVSRMM03, PVSRMM04, PVSRMM05, PVSRMM06, PVSRMM07, PVSRMM08, PVSRMM09, PVSRMM10, PVSRMM11, PVSRMM12, '+QuotedStr(DM1.wUsuario)+', SYSDATE, ''1'''
      +' FROM PVS104 WHERE PVSRANO = '+QuotedStr(xanomes)+' AND PVSRSERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Actualización Ok', mtCustom, [mbOk], 0);
    End;
  End;
  Fingdattabret.Close;
end;

{
procedure TFingdattabret.btneditarClick(Sender: TObject);
begin
  If DM1.xSgr = 'M' Then
  Begin
    gbmeses.Enabled := True;
    ceenero.SetFocus;
  End;
end;
}

procedure TFingdattabret.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  End;
end;



end.
