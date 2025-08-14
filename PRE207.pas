unit PRE207;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ToolEdit, CurrEdit, ExtCtrls;

type
  TFingdattabinv = class(TForm)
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
    Label27: TLabel;
    Label28: TLabel;
    btneditar: TBitBtn;
    btncerrar: TBitBtn;
    btngrabar: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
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
    ceanoces: TMaskEdit;
    cetieser: TMaskEdit;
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
  Fingdattabinv: TFingdattabinv;

implementation

uses PREDM;

{$R *.dfm}


procedure TFingdattabinv.FormActivate(Sender: TObject);
begin
  If DM1.xSgr = 'M' Then
  Begin
    Fingdattabinv.Caption := 'Modificación de valores';
    gbprincipal.Enabled := False;
    gbmeses.Enabled     := False;
    ceanoces.text    := DM1.cdsQry18.FieldByName('PVSIANO').AsString;
    cetieser.text    := DM1.cdsQry18.FieldByName('PVSISERV').AsString;
    ceenero.text     := DM1.cdsQry18.FieldByName('PVSIMM01').AsString;
    cefebrero.text   := DM1.cdsQry18.FieldByName('PVSIMM02').AsString;
    cemarzo.text     := DM1.cdsQry18.FieldByName('PVSIMM03').AsString;
    ceabril.text     := DM1.cdsQry18.FieldByName('PVSIMM04').AsString;
    cemayo.text      := DM1.cdsQry18.FieldByName('PVSIMM05').AsString;
    cejunio.text     := DM1.cdsQry18.FieldByName('PVSIMM06').AsString;
    cejulio.text     := DM1.cdsQry18.FieldByName('PVSIMM07').AsString;
    ceagosto.text    := DM1.cdsQry18.FieldByName('PVSIMM08').AsString;
    cesetiembre.text := DM1.cdsQry18.FieldByName('PVSIMM09').AsString;
    ceoctubre.text   := DM1.cdsQry18.FieldByName('PVSIMM10').AsString;
    cenoviembre.text := DM1.cdsQry18.FieldByName('PVSIMM11').AsString;
    cediciembre.text := DM1.cdsQry18.FieldByName('PVSIMM12').AsString;
  End;
end;

procedure TFingdattabinv.btncerrarClick(Sender: TObject);
begin
  Fingdattabinv.Close;
end;

procedure TFingdattabinv.btngrabarClick(Sender: TObject);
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
      xSql := 'INSERT INTO PVS105_LOG(PVSIANO,PVSISERV,PVSIMM01,PVSIMM02,PVSIMM03,PVSIMM04,PVSIMM05,PVSIMM06,PVSIMM07,PVSIMM08,PVSIMM09,PVSIMM10,PVSIMM11,PVSIMM12,USUARIO, FECHAHORA, MOMENTO)'
      +' SELECT PVSIANO,PVSISERV,PVSIMM01,PVSIMM02,PVSIMM03,PVSIMM04,PVSIMM05,PVSIMM06,PVSIMM07,PVSIMM08,PVSIMM09,PVSIMM10,PVSIMM11,PVSIMM12,'+QuotedStr(DM1.wUsuario)+', SYSDATE, ''0'''
      +' FROM PVS105 WHERE PVSIANO = '+QuotedStr(xanomes)+' AND PVSISERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'UPDATE PVS105 SET '
      +' PVSIMM01 = '+FloatToStr(xenero)+',  PVSIMM02 = '+FloatToStr(xfebrero)+',  PVSIMM03 = '+FloatToStr(xmarzo)
      +',PVSIMM04 = '+FloatToStr(xabril)+',  PVSIMM05 = '+FloatToStr(xmayo)+',  PVSIMM06 = '+FloatToStr(xjunio)
      +',PVSIMM07 = '+FloatToStr(xjulio)+',  PVSIMM08 = '+FloatToStr(xagosto)+',  PVSIMM09 = '+FloatToStr(xsetiembre)
      +',PVSIMM10 = '+FloatToStr(xoctubre)+',PVSIMM11 = '+FloatToStr(xnoviembre)+',PVSIMM12 = '+FloatToStr(xdiciembre)
      +' WHERE PVSIANO = '+QuotedStr(xanomes)+' AND PVSISERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);


      xSql := 'INSERT INTO PVS105_LOG(PVSIANO,PVSISERV,PVSIMM01,PVSIMM02,PVSIMM03,PVSIMM04,PVSIMM05,PVSIMM06,PVSIMM07,PVSIMM08,PVSIMM09,PVSIMM10,PVSIMM11,PVSIMM12, USUARIO, FECHAHORA, MOMENTO)'
      +' SELECT PVSIANO,PVSISERV,PVSIMM01,PVSIMM02,PVSIMM03,PVSIMM04,PVSIMM05,PVSIMM06,PVSIMM07,PVSIMM08,PVSIMM09,PVSIMM10,PVSIMM11,PVSIMM12,  '+QuotedStr(DM1.wUsuario)+', SYSDATE, ''1'''
      +' FROM PVS105 WHERE PVSIANO = '+QuotedStr(xanomes)+' AND PVSISERV = '+QuotedStr(xtieser);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Actualización Ok', mtCustom, [mbOk], 0);
    End;
  End;
  Fingdattabinv.Close;
end;

procedure TFingdattabinv.btneditarClick(Sender: TObject);
begin
  If DM1.xSgr = 'M' Then
  Begin
    gbmeses.Enabled := True;
    ceenero.SetFocus;
  End;
end;

procedure TFingdattabinv.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  End;
end;

end.
