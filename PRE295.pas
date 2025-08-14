unit PRE295;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, wwdbdatetimepicker;

type
  TFmodfechapago = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbdtpfechapago: TwwDBDateTimePicker;
    meano: TMaskEdit;
    meinicio: TMaskEdit;
    mefin: TMaskEdit;
    btngrabar: TBitBtn;
    btnsalir: TBitBtn;
    stultnumhojcargo: TStaticText;
    procedure btnsalirClick(Sender: TObject);
    procedure btngrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fmodfechapago: TFmodfechapago;

implementation

uses PREDM;

{$R *.dfm}

procedure TFmodfechapago.btnsalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFmodfechapago.btngrabarClick(Sender: TObject);
Var xSql, xnumcargo:String;
begin
   xnumcargo := dm1.StrZero(mefin.Text,8);
   xSql := 'SELECT * FROM PRE_CARGO_EXPEDIENTE_MOV WHERE  CODCAREXP = '+QuotedStr(DM1.cdsQry2.FieldByName('ANO').AsString+xnumcargo);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      MessageDlg(DM1.cdsQry2.FieldByName('ANO').AsString+xnumcargo, mtError, [mbCancel], 0);
      Exit;
   End;
end;

procedure TFmodfechapago.FormActivate(Sender: TObject);
Var xSql:String;
begin
   meano.Text := DM1.cdsQry2.FieldByName('ANO').AsString;
   meinicio.Text    := DM1.cdsQry2.FieldByName('HOJA_CARGO_INICIO').AsString;
   mefin.Text       :=  DM1.cdsQry2.FieldByName('HOJA_CARGO_FIN').AsString;
   dbdtpfechapago.Date :=  DM1.cdsQry2.FieldByName('FECHA_PAGO').AsDateTime;
   mefin.SetFocus;
   xSql := 'SELECT MAX(SUBSTR(CODCAREXP,5,8)) NUMCARGO FROM PRE_CARGO_EXPEDIENTE_MOV WHERE SUBSTR(CODCAREXP,1,4) = '+QuotedStr(DM1.cdsQry2.FieldByName('ANO').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
      stultnumhojcargo.Caption := 'Última hoja de cargo generada : '+DM1.cdsQry.FieldByName('NUMCARGO').AsString
   Else
      stultnumhojcargo.Caption := '';
end;

end.
