unit PRE212;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, CurrEdit, ExtCtrls;

type
  TFingdattabsep = class(TForm)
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
//    ceenero: TCurrencyEdit;
    pnlfebrero: TPanel;
//    cefebrero: TCurrencyEdit;
    pnlmarzo: TPanel;
//    cemarzo: TCurrencyEdit;
    pnlabril: TPanel;
//    ceabril: TCurrencyEdit;
    pnlmayo: TPanel;
//    cemayo: TCurrencyEdit;
    pnljunio: TPanel;
//    cejunio: TCurrencyEdit;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    pnljulio: TPanel;
//    cejulio: TCurrencyEdit;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    pnlagosto: TPanel;
//    ceagosto: TCurrencyEdit;
    pnlsetiembre: TPanel;
//    cesetiembre: TCurrencyEdit;
    pnloctubre: TPanel;
//    ceoctubre: TCurrencyEdit;
    pnlnoviembre: TPanel;
//    cenoviembre: TCurrencyEdit;
    pnldiciembre: TPanel;
//    cediciembre: TCurrencyEdit;
    gbprincipal: TGroupBox;
    Label1: TLabel;
//    ceanoces: TCurrencyEdit;
    Label2: TLabel;
//    cetieser: TCurrencyEdit;
    Label27: TLabel;
    Label28: TLabel;
    btneditar: TBitBtn;
    btncerrar: TBitBtn;
    btngrabar: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    ceanoces: TMaskEdit;
    cetieser: TMaskEdit;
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
    procedure FormActivate(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure btngrabarClick(Sender: TObject);
    procedure btneditarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fingdattabsep: TFingdattabsep;

implementation

uses PREDM;

{$R *.dfm}


procedure TFingdattabsep.FormActivate(Sender: TObject);
begin
  If DM1.xSgr = 'M' Then
  Begin
    Fingdattabsep.Caption := 'Modificación de valores';
    gbprincipal.Enabled := False;
    gbmeses.Enabled     := False;
    ceanoces.text    := DM1.cdsQry18.FieldByName('PVSSANO').AsString;
    cetieser.text    := DM1.cdsQry18.FieldByName('PVSSSERV').AsString;
    ceenero.text     := DM1.cdsQry18.FieldByName('PVSSMM01').AsString;
    cefebrero.text   := DM1.cdsQry18.FieldByName('PVSSMM02').AsString;
    cemarzo.text     := DM1.cdsQry18.FieldByName('PVSSMM03').AsString;
    ceabril.text     := DM1.cdsQry18.FieldByName('PVSSMM04').AsString;
    cemayo.text      := DM1.cdsQry18.FieldByName('PVSSMM05').AsString;
    cejunio.text     := DM1.cdsQry18.FieldByName('PVSSMM06').AsString;
    cejulio.text     := DM1.cdsQry18.FieldByName('PVSSMM07').AsString;
    ceagosto.text    := DM1.cdsQry18.FieldByName('PVSSMM08').AsString;
    cesetiembre.text := DM1.cdsQry18.FieldByName('PVSSMM09').AsString;
    ceoctubre.text   := DM1.cdsQry18.FieldByName('PVSSMM10').AsString;
    cenoviembre.text := DM1.cdsQry18.FieldByName('PVSSMM11').AsString;
    cediciembre.text := DM1.cdsQry18.FieldByName('PVSSMM12').AsString;
  End;
end;

procedure TFingdattabsep.btncerrarClick(Sender: TObject);
begin
  Fingdattabsep.Close;
end;

procedure TFingdattabsep.btngrabarClick(Sender: TObject);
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
      If Trim(ceenero.Text)     <> '' Then xenero     := StrToFloat(ceenero.Text)     Else xenero     := 0.00;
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
      xSql := 'INSERT INTO PVS106_LOG(PVSSANO, PVSSSERV, PVSSMM01, PVSSMM02, PVSSMM03, PVSSMM04, PVSSMM05, PVSSMM06, PVSSMM07, PVSSMM08, PVSSMM09, PVSSMM10, PVSSMM11, PVSSMM12, USUARIO, FECHAHORA, MOMENTO)'
      +' SELECT PVSSANO, PVSSSERV, PVSSMM01, PVSSMM02, PVSSMM03, PVSSMM04, PVSSMM05, PVSSMM06, PVSSMM07, PVSSMM08, PVSSMM09, PVSSMM10, PVSSMM11, PVSSMM12, '+QuotedStr(DM1.wUsuario)+', SYSDATE, ''0'''
      +' FROM PVS106 WHERE PVSSANO = '+QuotedStr(xanomes)+' AND PVSSSERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'UPDATE PVS106 SET '
      +' PVSSMM01 = '+FloatToStr(xenero)+',  PVSSMM02 = '+FloatToStr(xfebrero)+',  PVSSMM03 = '+FloatToStr(xmarzo)
      +',PVSSMM04 = '+FloatToStr(xabril)+',  PVSSMM05 = '+FloatToStr(xmayo)+',  PVSSMM06 = '+FloatToStr(xjunio)
      +',PVSSMM07 = '+FloatToStr(xjulio)+',  PVSSMM08 = '+FloatToStr(xagosto)+',  PVSSMM09 = '+FloatToStr(xsetiembre)
      +',PVSSMM10 = '+FloatToStr(xoctubre)+',PVSSMM11 = '+FloatToStr(xnoviembre)+',PVSSMM12 = '+FloatToStr(xdiciembre)
      +' WHERE PVSSANO = '+QuotedStr(xanomes)+' AND PVSSSERV = '+QuotedStr(xtieser);

      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'INSERT INTO PVS106_LOG(PVSSANO, PVSSSERV, PVSSMM01, PVSSMM02, PVSSMM03, PVSSMM04, PVSSMM05, PVSSMM06, PVSSMM07, PVSSMM08, PVSSMM09, PVSSMM10, PVSSMM11, PVSSMM12, USUARIO, FECHAHORA, MOMENTO)'
      +' SELECT PVSSANO, PVSSSERV, PVSSMM01, PVSSMM02, PVSSMM03, PVSSMM04, PVSSMM05, PVSSMM06, PVSSMM07, PVSSMM08, PVSSMM09, PVSSMM10, PVSSMM11, PVSSMM12, '+QuotedStr(DM1.wUsuario)+', SYSDATE, ''1'''
      +' FROM PVS106 WHERE PVSSANO = '+QuotedStr(xanomes)+' AND PVSSSERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Actualización Ok', mtCustom, [mbOk], 0);
    End;
  End;
  Fingdattabsep.Close;
end;

procedure TFingdattabsep.btneditarClick(Sender: TObject);
begin
  If DM1.xSgr = 'M' Then
  Begin
    gbmeses.Enabled := True;
    ceenero.SetFocus;
  End;
end;

procedure TFingdattabsep.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  End;
end;

end.
