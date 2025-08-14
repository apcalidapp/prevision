unit PRE333;
// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : Finsertaregistro
// Fecha de Creación : 01/12/2022
// Autor             : Sistemas
// Objetivo          : Inserción de nuevos benefiarios al lote.
// Actualizaciones
// ---------------
// HPC_202212_PRE : Creación.
// PRE_202302_HPC : Se modifica condición del Qry.

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, db, ExtCtrls, Mask;

type
  TFinsertaregistro = class(TForm)
    dbgdetallelote: TwwDBGrid;
    btncerrar: TBitBtn;
    rgbuscar: TRadioGroup;
    gbbusca: TGroupBox;
    edtbuscar: TEdit;
    pnlinserta: TPanel;
    gbregistro: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Panel1: TPanel;
    mednicob: TMaskEdit;
    Panel2: TPanel;
    meapenomcob: TMaskEdit;
    Panel3: TPanel;
    meforpagodes: TMaskEdit;
    Panel4: TPanel;
    mebancodes: TMaskEdit;
    Panel5: TPanel;
    memonto: TMaskEdit;
    btninserta: TBitBtn;
    bntncerrar: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure edtbuscarExit(Sender: TObject);
    procedure rgbuscarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btncerrarClick(Sender: TObject);
    procedure btninsertaClick(Sender: TObject);
    procedure dbgdetalleloteDblClick(Sender: TObject);
    procedure bntncerrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure actualizapendientes;
  public
    { Public declarations }
  end;

var
  Finsertaregistro: TFinsertaregistro;

implementation

uses PREDM;

{$R *.dfm}

{ TFinsertaregistro }

procedure TFinsertaregistro.actualizapendientes;
Var xSql:String;
begin
   // Inicio: PRE_202302_HPC - Se añade campo PVSLSEC
   xSql := 'SELECT * FROM (SELECT B.ROWID FILA, B.PVSLSEC, ROWNUM REG, '' '' XAPROBAR, NVL(B.FLAREP,''N'') FLAREP, A.FORSOLBEN, A.PVSLTIPBE, G.BENEFDES, A.ASOID, A.PVSLBENNR, B.PVSLNVOU, A.PVSEXPNRO,'
   // Fin: PRE_202302_HPC
   +' CASE WHEN B.APENOMCOB IS NOT NULL THEN B.APENOMCOB ELSE B.PVSNOMBRE END APENOMCOB,'
   +' B.DNICOB, B.FORPAGOID, E.TIPDESEDES, B.BANCOID, F.BANCONOM, B.PVSLMONTO, C.AGENBCODES, D.DPTODES'
   +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, CRE104 E, TGE105 F, TGE186 G'
   +' WHERE NVL(A.APROBADO,''X'') = ''S'''
   +' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'')'
   +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID IN (''FPG'', ''RET'')'
   +' AND B.NROLOTE IS NULL'
   +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'''
   +' AND NVL(B.PVSLMONTO,0) > 0 AND B.PVSLNOFC IS NULL AND B.NROCHEQUE IS NULL'
   +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+)'
   +' AND B.FORPAGOID = E.TIPDESEID'
   +' AND B.BANCOID = F.BANCOID AND A.PVSLTIPBE = G.TIPBENEF(+))';
   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;
   dbgdetallelote.Selected.Clear;
   dbgdetallelote.Selected.Add('PVSLBENNR'#9'11'#9'Número~liquidación'#9#9);
   dbgdetallelote.Selected.Add('BENEFDES'#9'15'#9'Tipo de~beneficio'#9#9);
   dbgdetallelote.Selected.Add('DNICOB'#9'8'#9'DNI~beneficiario'#9#9);
   dbgdetallelote.Selected.Add('APENOMCOB'#9'42'#9'Apellido y nombre~del beneficiario'#9#9);
   dbgdetallelote.Selected.Add('PVSLMONTO'#9'12'#9'Monto a~desembolsar'#9#9);
   dbgdetallelote.Selected.Add('TIPDESEDES'#9'25'#9'Tipo de~desembolso'#9#9);
   dbgdetallelote.Selected.Add('BANCONOM'#9'18'#9'Banco a~desembolsar'#9#9);
   dbgdetallelote.ApplySelected;
   TNumericField(DM1.cdsQry26.FieldByName('PVSLMONTO')).DisplayFormat := '#,###,##0.00';
end;

procedure TFinsertaregistro.FormActivate(Sender: TObject);
begin
   pnlinserta.Visible := False;
   actualizapendientes;
end;

procedure TFinsertaregistro.edtbuscarExit(Sender: TObject);
begin
   If Trim(edtbuscar.Text) = '' Then Exit; 
   If rgbuscar.ItemIndex = 0 Then
   Begin
      If Not DM1.cdsQry26.Locate('APENOMCOB',VarArrayof([edtbuscar.Text]),[loPartialKey]) Then
      Begin
         MessageDlg('el apellido y nombre buscado : '+Trim(edtbuscar.Text)+' no existe.', mtInformation,[mbOk],0);
         edtbuscar.Text := '';
         edtbuscar.SetFocus;
      End;
   End;
   If rgbuscar.ItemIndex = 1 Then
   Begin
      If Not DM1.cdsQry26.Locate('DNICOB',VarArrayof([edtbuscar.Text]),[loPartialKey]) Then
      Begin
         MessageDlg('el DNI buscado : '+Trim(edtbuscar.Text)+' no existe.', mtInformation,[mbOk],0);
         edtbuscar.Text := '';
         edtbuscar.SetFocus;
      End;
   End;
   If rgbuscar.ItemIndex = 2 Then
   Begin
      If Not DM1.cdsQry26.Locate('PVSLBENNR',VarArrayof([edtbuscar.Text]),[loPartialKey]) Then
      Begin
         MessageDlg('Número de liquidación : '+Trim(edtbuscar.Text)+' no existe.', mtInformation,[mbOk],0);
         edtbuscar.Text := '';
         edtbuscar.SetFocus;
      End;
   End;
end;

procedure TFinsertaregistro.rgbuscarClick(Sender: TObject);
begin
   edtbuscar.Text := '';
   If rgbuscar.ItemIndex = 0 Then
   Begin
      gbbusca.Caption := 'Por Apellido y nombre(s)';
      edtbuscar.MaxLength := 52;
      gbbusca.Width := 343;
      edtbuscar.Width :=  324;
   End;
   If rgbuscar.ItemIndex = 1 Then
   Begin
      gbbusca.Caption := 'Por DNI';
      edtbuscar.MaxLength := 8;
      gbbusca.Width := 79;
      edtbuscar.Width :=  60;
   End;
   If rgbuscar.ItemIndex = 2 Then
   Begin
      gbbusca.Caption := 'Por Num. de liquidación';
      edtbuscar.MaxLength := 11;
      gbbusca.Width := 111;
      edtbuscar.Width := 84;
   End;
end;

procedure TFinsertaregistro.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFinsertaregistro.btncerrarClick(Sender: TObject);
begin
   Close;   
end;

procedure TFinsertaregistro.btninsertaClick(Sender: TObject);
Var xSql:String;
begin
   If Trim(DM1.cdsQry22.FieldByName('USUGEN').AsString) <> '' Then
   Begin
      MessageDlg('Lote ya genero oficio. No se puede realizar modificaciones.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('¿Seguro que desea insertar registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      // Inicio: PRE_202302_HPC
      // Se modifica condición para actualizar campo
      // xSql := 'INSERT INTO DB2ADMIN.PVS_LOTES_DET (NROLOTE, ASOID, PVSLBENNR, DNICOB, APENOMCOB, MONTO, TIPDESEID, BANCOID, PVSLTIPBE) VALUES ('
      xSql := 'INSERT INTO DB2ADMIN.PVS_LOTES_DET (NROLOTE, ASOID, PVSLBENNR, DNICOB, APENOMCOB, MONTO, TIPDESEID, BANCOID, PVSLTIPBE, PVSLSEC, FILA) VALUES ('
      +QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)+','
      +QuotedStr(DM1.cdsQry26.FieldByName('ASOID').AsString)+','
      +QuotedStr(DM1.cdsQry26.FieldByName('PVSLBENNR').AsString)+','
      +QuotedStr(DM1.cdsQry26.FieldByName('DNICOB').AsString)+','
      +QuotedStr(DM1.cdsQry26.FieldByName('APENOMCOB').AsString)+','
      +FloatToStr(DM1.cdsQry26.FieldByName('PVSLMONTO').AsFloat)+','
      +QuotedStr(DM1.cdsQry26.FieldByName('FORPAGOID').AsString)+','
      +QuotedStr(DM1.cdsQry26.FieldByName('BANCOID').AsString)+','
      // +QuotedStr(DM1.cdsQry26.FieldByName('PVSLTIPBE').AsString)+')';      
      +QuotedStr(DM1.cdsQry26.FieldByName('PVSLTIPBE').AsString)+','
      +DM1.cdsQry26.FieldByName('PVSLSEC').AsString+','
      +QuotedStr(DM1.cdsQry26.FieldByName('FILA').AsString)+')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'UPDATE DB2ADMIN.PVS307 SET NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
      // +' WHERE ROWID = '+QuotedStr(DM1.cdsQry26.FieldByName('FILA').AsString);
      +' WHERE PVSLBENNR = '+QuotedStr(DM1.cdsQry26.FieldByName('PVSLBENNR').AsString)+' AND PVSLSEC = '+DM1.cdsQry26.FieldByName('PVSLSEC').AsString;
      // Fin: PRE_202302_HPC
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'SELECT COUNT(*) CANTIDAD, SUM(NVL(MONTO,0)) MONTO FROM PVS_LOTES_DET WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xSql := 'UPDATE DB2ADMIN.PVS_LOTES_CAB  SET CANREG = '+DM1.cdsQry.FieldByName('CANTIDAD').AsString
      +', MONTO = '+DM1.cdsQry.FieldByName('MONTO').AsString
      +' WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('El registro fue insertado satisfactoriamente.', mtInformation, [mbOk], 0);
   End;
   rgbuscar.Enabled := True;
   gbbusca.Enabled := True;
   dbgdetallelote.Enabled := True;
   pnlinserta.Visible := False;
   btncerrar.OnClick(btncerrar);
end;

procedure TFinsertaregistro.dbgdetalleloteDblClick(Sender: TObject);
begin
   rgbuscar.Enabled := False;
   gbbusca.Enabled := False;
   dbgdetallelote.Enabled := False;
   pnlinserta.Visible := True;
   mednicob.Text     := DM1.cdsQry26.FieldByName('DNICOB').AsString;
   meapenomcob.Text  := DM1.cdsQry26.FieldByName('APENOMCOB').AsString;
   meforpagodes.Text := DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', DM1.cdsQry26.FieldByName('FORPAGOID').AsString);
   mebancodes.Text   := DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsQry26.FieldByName('BANCOID').AsString);
   memonto.Text      := DM1.cdsQry26.FieldByName('PVSLMONTO').AsString;
end;

procedure TFinsertaregistro.bntncerrarClick(Sender: TObject);
begin
   rgbuscar.Enabled := True;
   gbbusca.Enabled := True;
   dbgdetallelote.Enabled := True;
   pnlinserta.Visible := False;

end;

end.
