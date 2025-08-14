// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE272
// Formulario           : Fprocueind
// Fecha de Creación    : 16/07/2014
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Contabilización
//
// Actualizaciones
// HPC_201504_PRE : Visualizar Cuenta Individual de CE sin Liq de Beneficios
// HPC_201703_PRE : Llama a nueva forma que calcula la cuenta individual
// HPC_201704_PRE : Se modifica los Qrys con nuevos campos que necesita el nuevo
//                  reporte de cuenta individual  
unit PRE272;
interface
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, wwdbdatetimepicker;

type
  TFinsfechapago = class(TForm)
    btnsalir: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    btngrabar: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbdtpfechapago: TwwDBDateTimePicker;
    meano: TMaskEdit;
    meinicio: TMaskEdit;
    mefin: TMaskEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    procedure btnsalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btngrabarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Finsfechapago: TFinsfechapago;

implementation

uses PREDM;

{$R *.dfm}

procedure TFinsfechapago.btnsalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFinsfechapago.FormActivate(Sender: TObject);
Var xSql: String;
begin
   xSql := 'SELECT TO_CHAR(SYSDATE,''YYYY'') ANO FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   meano.Text := DM1.cdsQry.FieldByName('ANO').AsString;
   xSql := 'SELECT MAX(ANO) ANO, LPAD(NVL(MAX(HOJA_CARGO_FIN),0)+1,8,''0'') NUMERO_INICIO FROM DB2ADMIN.PRE_CARGO_PAR_PAGO WHERE ANO = '+QuotedStr(meano.Text);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   meinicio.Text := DM1.cdsQry.FieldByName('NUMERO_INICIO').AsString;
   mefin.SetFocus;
end;

procedure TFinsfechapago.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFinsfechapago.btngrabarClick(Sender: TObject);
Var xSql, xfin:String;
begin
   If StrToInt(meinicio.Text) >= StrToInt(mefin.Text) Then
   Begin
      MessageDlg('Número fin no puede ser igual o menor a fecha inicio.', mtError, [mbRetry], 0);
      mefin.SetFocus;
      Exit;
   End;
   If dbdtpfechapago.Date < DM1.FechaSys Then
   Begin
      MessageDlg('Fecha de pago no puede ser menor al dia de hoy.', mtError, [mbRetry], 0);
      dbdtpfechapago.SetFocus;
      Exit;
   End;
   If MessageDlg('¿Seguro que desea registrar una nueva fecha de pago?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xfin := DM1.StrZero(mefin.Text,8);
      xSql := 'INSERT INTO DB2ADMIN.PRE_CARGO_PAR_PAGO (ANO, HOJA_CARGO_INICIO, HOJA_CARGO_FIN, FECHA_PAGO, USUCREA, FECCREA)'
      +' VALUES ('+QuotedStr(meano.Text)+','+QuotedStr(meinicio.Text)+','+QuotedStr(xfin)+','+QuotedStr(dbdtpfechapago.Text)
      +', '+QuotedStr(DM1.wUsuario)+', SYSDATE )';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Se ha registrado nueva fecha de pago.', mtConfirmation, [mbOK], 0);
      btnsalir.OnClick(btnsalir);      
   End;
end;

end.
