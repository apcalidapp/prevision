unit PRE224;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, Wwdbigrd, Grids, Wwdbgrid, StdCtrls, ExtCtrls;

type
  TFmanfechapago = class(TForm)
    btncerrar: TBitBtn;
    dbgfechapago: TwwDBGrid;
    dbgfechapagoIButton: TwwIButton;
    btnborrar: TBitBtn;
    pnlregborrar: TPanel;
    GroupBox1: TGroupBox;
    btborrareg: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtano: TEdit;
    edtinicio: TEdit;
    edtfin: TEdit;
    edtfecpago: TEdit;
    btnsalirreg: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    procedure dbgfechapagoIButtonClick(Sender: TObject);
    procedure dbgfechapagoDblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnborrarClick(Sender: TObject);
    procedure btborraregClick(Sender: TObject);
    procedure btnsalirregClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure actualizagridprinc;
    { Public declarations }
  end;

var
  Fmanfechapago: TFmanfechapago;

implementation

uses PREDM, PRE272, PRE295;

{$R *.dfm}

procedure TFmanfechapago.dbgfechapagoIButtonClick(Sender: TObject);
begin
   Try
      Finsfechapago := TFinsfechapago.Create(self);
      Finsfechapago.Showmodal;
   Finally
      Finsfechapago.Free;
   End;
   actualizagridprinc;
end;

procedure TFmanfechapago.dbgfechapagoDblClick(Sender: TObject);
begin
   Try
      Fmodfechapago := TFmodfechapago.Create(self);
      Fmodfechapago.Showmodal;
   Finally
      Fmodfechapago.Free;
   End;
   actualizagridprinc;
end;

procedure TFmanfechapago.FormActivate(Sender: TObject);
begin
   pnlregborrar.Visible := False;
   actualizagridprinc;
end;

procedure TFmanfechapago.actualizagridprinc;
Var xSql:String;
begin
   xSql := 'SELECT ANO, HOJA_CARGO_INICIO, HOJA_CARGO_FIN, FECHA_PAGO, USUCREA, FECCREA, USUMOD, FECMOD FROM DB2ADMIN.PRE_CARGO_PAR_PAGO'
   +' ORDER BY ANO, HOJA_CARGO_INICIO';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   dbgfechapago.Selected.Clear;
   dbgfechapago.Selected.Add('ANO'#9'4'#9'Año~hoja de cargo'#9#9);
   dbgfechapago.Selected.Add('HOJA_CARGO_INICIO'#9'10'#9'# inicio~hoja de cargo'#9#9);
   dbgfechapago.Selected.Add('HOJA_CARGO_FIN'#9'10'#9'# fin~hoja de cargo'#9#9);
   dbgfechapago.Selected.Add('FECHA_PAGO'#9'11'#9'Fecha~de pago'#9#9);
   dbgfechapago.Selected.Add('USUCREA'#9'25'#9'Usuario~crea'#9#9);
   dbgfechapago.Selected.Add('FECCREA'#9'10'#9'Fecha~creación'#9#9);
   dbgfechapago.Selected.Add('USUMOD'#9'25'#9'Usuario que~modifica'#9#9);
   dbgfechapago.Selected.Add('FECMOD'#9'23'#9'Fecha de~modificación'#9#9);
   dbgfechapago.ApplySelected;
end;

procedure TFmanfechapago.btnborrarClick(Sender: TObject);
Var xSql:String;
begin
   pnlregborrar.Visible := True;
   dbgfechapago.Enabled := False;
   btnborrar.Enabled := False;
   btncerrar.Enabled := False;
   xSql := 'SELECT ANO, HOJA_CARGO_INICIO, HOJA_CARGO_FIN, FECHA_PAGO, USUCREA, FECCREA, USUMOD, FECMOD'
   +' FROM DB2ADMIN.PRE_CARGO_PAR_PAGO WHERE ANO = '+QuotedStr(DM1.cdsQry2.FieldByName('ANO').AsString)
   +' AND HOJA_CARGO_FIN IN (SELECT MAX(HOJA_CARGO_FIN) FROM DB2ADMIN.PRE_CARGO_PAR_PAGO WHERE ANO = '+QuotedStr(DM1.cdsQry2.FieldByName('ANO').AsString)+')';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   edtano.Text     := DM1.cdsQry.FieldByName('ANO').AsString;
   edtinicio.Text  := DM1.cdsQry.FieldByName('HOJA_CARGO_INICIO').AsString;
   edtfin.Text     := DM1.cdsQry.FieldByName('HOJA_CARGO_FIN').AsString;
   edtfecpago.Text := DM1.cdsQry.FieldByName('FECHA_PAGO').AsString;

   xSql := 'SELECT CODCAREXP FROM DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV WHERE CODCAREXP = '+QuotedStr(DM1.cdsQry.FieldByName('ANO').AsString+DM1.cdsQry.FieldByName('HOJA_CARGO_INICIO').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      MessageDlg('Este registro ya cuenta con hojas de cargo generadas. No podra ser borrada.', mtError, [mbCancel], 0);
      pnlregborrar.Visible := False;
      dbgfechapago.Enabled := True;
      btnborrar.Enabled := True;
      btncerrar.Enabled := True;
      Exit;
   End;
end;

procedure TFmanfechapago.btborraregClick(Sender: TObject);
Var xSql:String;
begin
   MessageDlg('Se procederá a borrar el último registro generado.', mtConfirmation, [mbOK], 0);
   If MessageDlg('¿Seguro que desea borrar el último registro generado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'DELETE FROM DB2ADMIN.PRE_CARGO_PAR_PAGO WHERE ANO = '+QuotedStr(Trim(edtano.Text))
      +' AND HOJA_CARGO_FIN = '+QuotedStr(Trim(edtfin.Text));
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      actualizagridprinc;
   End;
   pnlregborrar.Visible := False;
   dbgfechapago.Enabled := True;
   btnborrar.Enabled := True;
   btncerrar.Enabled := True;
end;

procedure TFmanfechapago.btnsalirregClick(Sender: TObject);
begin
   pnlregborrar.Visible := False;
   dbgfechapago.Enabled := True;
   btnborrar.Enabled := True;
   btncerrar.Enabled := True;
end;

procedure TFmanfechapago.btncerrarClick(Sender: TObject);
begin
   Close;
end;

end.
