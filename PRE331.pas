unit PRE331;
// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : Fpreviolote
// Fecha de Creación : 01/12/2022
// Autor             : Sistemas
// Objetivo          : Generación de los nuevos lotes.
// Actualizaciones
// ---------------
// HPC_202212_PRE : Creación.
// PRE_202302_HPC : Se añade botón exportar a Excel, Se añaden columna  
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, ExtCtrls, Mask,
  wwdbedit, DB, DBClient, fcCombo, fcCalcEdit, ImgList;

type
  TFpreviolote = class(TForm)
    btncerrar: TBitBtn;
    gbresforpago: TGroupBox;
    gbrestipben: TGroupBox;
    dbgresforpag: TwwDBGrid;
    dbgrestipben: TwwDBGrid;
    gbdespendientes: TGroupBox;
    dbgprevio: TwwDBGrid;
    gblotprevio: TGroupBox;
    dbgloteprevio: TwwDBGrid;
    btngenerar: TBitBtn;
    gbseleccionar: TGroupBox;
    rgseleccionmaxima: TRadioGroup;
    gbcantidad: TGroupBox;
    edtCantidad: TwwDBEdit;
    btnanade: TBitBtn;
    cdslote: TClientDataSet;
    dslote: TDataSource;
    cdsformapago: TClientDataSet;
    dsformapago: TDataSource;
    cdsbeneficio: TClientDataSet;
    dsbeneficio: TDataSource;
    rgbuscar: TRadioGroup;
    gbbusca: TGroupBox;
    edtbuscar: TEdit;
    pnlregistro: TPanel;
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
    btnaceptar: TBitBtn;
    bntncerrar: TBitBtn;
    GroupBox1: TGroupBox;
    dbgresumenpendiente: TwwDBGrid;
    cdsrespen: TClientDataSet;
    dsrespen: TDataSource;
    Panel6: TPanel;
    edtliqpendientes: TEdit;
    btnAExcel: TBitBtn;
    procedure btncerrarClick(Sender: TObject);
    procedure rgseleccionmaximaClick(Sender: TObject);
    procedure btnanadeClick(Sender: TObject);
    procedure btngenerarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure rgbuscarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtbuscarExit(Sender: TObject);
    procedure bntncerrarClick(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure dbgprevioDblClick(Sender: TObject);
    procedure dbgloteprevioDblClick(Sender: TObject);
    procedure btnAExcelClick(Sender: TObject);
  private
    { Private declarations }
    xcantidad, xmonto: Double;
    xsupera:String;
    xmodo:String;
    procedure actualizapendientes;
    procedure inserta;
    procedure resumen;
    procedure anadeprevio;
    procedure resumenpendientes;
    procedure limpialotetemporal;
  public
    { Public declarations }
  end;

var
  Fpreviolote: TFpreviolote;

implementation

uses PREDM;

{$R *.dfm}


procedure TFpreviolote.btncerrarClick(Sender: TObject);
begin
   Fpreviolote.Close;
end;

procedure TFpreviolote.rgseleccionmaximaClick(Sender: TObject);
begin
   edtCantidad.Text := '';
   edtCantidad.SetFocus;
   If rgseleccionmaxima.ItemIndex = 0 Then
   Begin
      gbcantidad.Caption := ' Cant. max.reg./proc. ';
   End;
   If rgseleccionmaxima.ItemIndex = 1 Then
   Begin
      gbcantidad.Caption := ' Mto. max./proc. ';
   End;
end;

procedure TFpreviolote.btnanadeClick(Sender: TObject);
Var xSql:String;
begin
   If rgseleccionmaxima.ItemIndex = -1 Then
   Begin
      MessageDlg('Debe seleccionar por monto / cantidad.', mtError, [mbOk], 0);
      rgseleccionmaxima.SetFocus;
      Exit;
   End;
   If Trim(edtCantidad.Text) = '' Then
      If rgseleccionmaxima.ItemIndex = 0 Then
         MessageDlg('Debe registrar la cantidad máxima de registros.', mtError, [mbOk], 0)
      Else
         MessageDlg('Debe registrar el monto maximo a procesar.', mtError, [mbOk], 0);
   limpialotetemporal;
   resumenpendientes;
   actualizapendientes;
   cdslote.EmptyDataSet;
   anadeprevio;
   resumenpendientes;
   actualizapendientes;
   resumen;
end;

procedure TFpreviolote.inserta;
Var xSql: String;
begin
   If rgseleccionmaxima.ItemIndex = 0 Then
      If xcantidad = StrToInt(edtCantidad.Text) Then
      Begin
         xsupera := 'S';
         Exit;
      End;
   If rgseleccionmaxima.ItemIndex = 1 Then
      If (xmonto + DM1.cdsQry26.FieldByName('PVSLMONTO').AsFloat) > StrToFloat(edtCantidad.Text) Then
      Begin
         xsupera := 'S';
         Exit;
      End;
   cdslote.Append;
   cdslote.FieldByName('ASOID').AsString     := DM1.cdsQry26.FieldByName('ASOID').AsString;
   cdslote.FieldByName('PVSLBENNR').AsString := DM1.cdsQry26.FieldByName('PVSLBENNR').AsString;
   cdslote.FieldByName('BENEFDES').AsString := DM1.cdsQry26.FieldByName('BENEFDES').AsString;
   cdslote.FieldByName('TIPBENEF').AsString := DM1.cdsQry26.FieldByName('PVSLTIPBE').AsString;
   cdslote.FieldByName('PVSLNVOU').AsString  := DM1.cdsQry26.FieldByName('PVSLNVOU').AsString;
   cdslote.FieldByName('DNICOB').AsString := DM1.cdsQry26.FieldByName('DNICOB').AsString;
   cdslote.FieldByName('APENOMCOB').AsString := DM1.cdsQry26.FieldByName('APENOMCOB').AsString;
   cdslote.FieldByName('FORPAGOID').AsString := DM1.cdsQry26.FieldByName('FORPAGOID').AsString;
   cdslote.FieldByName('TIPDESEDES').AsString := DM1.cdsQry26.FieldByName('TIPDESEDES').AsString;
   cdslote.FieldByName('BANCOID').AsString := DM1.cdsQry26.FieldByName('BANCOID').AsString;
   cdslote.FieldByName('BANCONOM').AsString := DM1.cdsQry26.FieldByName('BANCONOM').AsString;
   cdslote.FieldByName('PVSLMONTO').AsFloat := DM1.cdsQry26.FieldByName('PVSLMONTO').AsFloat;
   cdslote.FieldByName('FILA').AsString := DM1.cdsQry26.FieldByName('FILA').AsString;
   cdslote.FieldByName('PVSLSEC').AsString := DM1.cdsQry26.FieldByName('PVSLSEC').AsString;
   cdslote.FieldByName('FLAREP').AsString := DM1.cdsQry26.FieldByName('FLAREP').AsString;
   cdslote.FieldByName('ORI_SOL').AsString := DM1.cdsQry26.FieldByName('ORI_SOL').AsString;
   cdslote.FieldByName('NUMERO_CARGO_EXPED').AsString := DM1.cdsQry26.FieldByName('NUMERO_CARGO_EXPED').AsString;
   cdslote.FieldByName('FECHA_CARGO_EXPED').AsString := DM1.cdsQry26.FieldByName('FECHA_CARGO_EXPED').AsString;
   xSql := 'UPDATE PVS307 SET NROLOTE = '+QuotedStr(Copy(DM1.wUsuario,1,6))+' WHERE PVSLBENNR = '+QuotedStr(DM1.cdsQry26.FieldByName('PVSLBENNR').AsString)
   +' AND PVSLSEC = '+DM1.cdsQry26.FieldByName('PVSLSEC').AsString;
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   xcantidad := xcantidad + 1;
   xmonto := xmonto + DM1.cdsQry26.FieldByName('PVSLMONTO').AsFloat;
   resumen;
end;

procedure TFpreviolote.resumen;
Var xSql :String;
    xcanres, xmonres: Double;
begin
   // Forma de pago
   xSql := 'SELECT TIPDESEID, TIPDESEDES, 0.00 MONTO, 0 CANTIDAD FROM CRE104';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   cdslote.First;
   xcanres := 0;
   xmonres := 0;
   While Not cdslote.Eof Do
   Begin
      If DM1.cdsQry.Locate('TIPDESEID', cdslote.FieldByName('FORPAGOID').AsString, []) Then
      Begin
         DM1.cdsQry.Edit;
         DM1.cdsQry.FieldByName('CANTIDAD').AsInteger := DM1.cdsQry.FieldByName('CANTIDAD').AsInteger + 1;
         DM1.cdsQry.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('MONTO').AsFloat + cdslote.FieldByName('PVSLMONTO').AsFloat;
         xcanres := xcanres + 1;
         xmonres := xmonres + cdslote.FieldByName('PVSLMONTO').AsFloat;
         DM1.cdsQry.Post;
      End;
      cdslote.Next;
   End;
   cdsformapago.EmptyDataSet;
   DM1.cdsQry.First;
   While Not DM1.cdsQry.Eof Do
   Begin
      If DM1.cdsQry.FieldByName('MONTO').AsFloat > 0 Then
      Begin
         cdsformapago.Append;
         cdsformapago.FieldByName('TIPDESEID').AsString := DM1.cdsQry.FieldByName('TIPDESEID').AsString;
         cdsformapago.FieldByName('TIPDESEDES').AsString := DM1.cdsQry.FieldByName('TIPDESEDES').AsString;
         cdsformapago.FieldByName('MONTO').AsString :=  DM1.cdsQry.FieldByName('MONTO').AsString;
         cdsformapago.FieldByName('CANTIDAD').AsString := DM1.cdsQry.FieldByName('CANTIDAD').AsString;
         cdsformapago.Post;
      End;
      DM1.cdsQry.Next;
   End;
   TNumericField(cdsformapago.FieldByName('CANTIDAD')).DisplayFormat := '#,##0';
   TNumericField(cdsformapago.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgresforpag.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0',xmonres);
   dbgresforpag.ColumnByName('CANTIDAD').FooterValue := FormatFloat('###0',xcanres);
   // Tipo de beneficio
   xSql := 'SELECT TIPBENEF, BENEFDES, 0.00 MONTO, 0 CANTIDAD FROM TGE186 WHERE SUBSTR(TB,1,1) = ''B''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   cdslote.First;
   While Not cdslote.Eof Do
   Begin
      If DM1.cdsQry.Locate('TIPBENEF', cdslote.FieldByName('TIPBENEF').AsString, []) Then
      Begin
         DM1.cdsQry.Edit;
         DM1.cdsQry.FieldByName('CANTIDAD').AsInteger := DM1.cdsQry.FieldByName('CANTIDAD').AsInteger + 1;
         DM1.cdsQry.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('MONTO').AsFloat + cdslote.FieldByName('PVSLMONTO').AsFloat;
         DM1.cdsQry.Post;
      End;
      cdslote.Next;
   End;
   cdsbeneficio.EmptyDataSet;
   DM1.cdsQry.First;
   While Not DM1.cdsQry.Eof Do
   Begin
      If DM1.cdsQry.FieldByName('MONTO').AsFloat > 0 Then
      Begin
         cdsbeneficio.Append;
         cdsbeneficio.FieldByName('TIPBENEF').AsString := DM1.cdsQry.FieldByName('TIPBENEF').AsString;
         cdsbeneficio.FieldByName('BENEFDES').AsString := DM1.cdsQry.FieldByName('BENEFDES').AsString;
         cdsbeneficio.FieldByName('MONTO').AsString :=  DM1.cdsQry.FieldByName('MONTO').AsString;
         cdsbeneficio.FieldByName('CANTIDAD').AsString := DM1.cdsQry.FieldByName('CANTIDAD').AsString;
         cdsbeneficio.Post;
      End;
      DM1.cdsQry.Next;
   End;
   TNumericField(cdsbeneficio.FieldByName('CANTIDAD')).DisplayFormat := '#,##0';
   TNumericField(cdsbeneficio.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgrestipben.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0',xmonres);
   dbgrestipben.ColumnByName('CANTIDAD').FooterValue := FormatFloat('###0',xcanres);
end;

procedure TFpreviolote.btngenerarClick(Sender: TObject);
Var xSql, xnrolote:String;
    xcantidad, xmonto: Double;
begin
   If cdslote.RecordCount = 0 Then
   Begin
      MessageDlg('No existe información para la generación de los lotes.', mtConfirmation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('¿Seguro de crear un nuevo lotes para su posterior generación de oficio?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      cdslote.First;
      xSql := 'SELECT LPAD(NVL(MAX(NROLOTE),0)+1,6,''0'') NROLOTE FROM PVS_LOTES_CAB';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xnrolote := DM1.cdsQry.FieldByName('NROLOTE').AsString;
      xcantidad := 0;
      xmonto := 0;
      While Not cdslote.Eof Do
      Begin
         xSql := 'INSERT INTO DB2ADMIN.PVS_LOTES_DET (NROLOTE, ASOID, PVSLBENNR, DNICOB, APENOMCOB, MONTO, TIPDESEID, BANCOID, PVSLTIPBE, PVSLSEC,  FILA) VALUES ('+QuotedStr(xnrolote)+','
         +QuotedStr(cdslote.FieldByName('ASOID').AsString)+','+QuotedStr(cdslote.FieldByName('PVSLBENNR').AsString)+','
         +QuotedStr(cdslote.FieldByName('DNICOB').AsString)+','+QuotedStr(cdslote.FieldByName('APENOMCOB').AsString)+','
         + FloatToStr(cdslote.FieldByName('PVSLMONTO').AsFloat)+','
         +QuotedStr(cdslote.FieldByName('FORPAGOID').AsString)+','+QuotedStr(cdslote.FieldByName('BANCOID').AsString)+','
         +QuotedStr(cdslote.FieldByName('TIPBENEF').AsString)+','
         +cdslote.FieldByName('PVSLSEC').AsString+','
         +QuotedStr(cdslote.FieldByName('FILA').AsString)+')';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE DB2ADMIN.PVS307 SET NROLOTE = '+QuotedStr(xnrolote)+' WHERE PVSLBENNR = '+QuotedStr(cdslote.FieldByName('PVSLBENNR').AsString)
         +' AND PVSLSEC = '+cdslote.FieldByName('PVSLSEC').AsString;
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xcantidad := xcantidad + 1;
         xmonto := xmonto + cdslote.FieldByName('PVSLMONTO').AsFloat;
         cdslote.Next;
      End;
      xSql := 'INSERT INTO DB2ADMIN.PVS_LOTES_CAB (NROLOTE, CANREG, MONTO, USUCRE, FECCRE) VALUES ('+QuotedStr(xnrolote)
      +','+FloatToStr(xcantidad)+','+FloatToStr(xmonto)+','+QuotedStr(DM1.wUsuario)+', SYSDATE )';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Generación de lote Ok.', mtConfirmation, [mbOk], 0);
      btncerrar.OnClick(btncerrar);
   End;
end;

procedure TFpreviolote.actualizapendientes;
Var xSql:String;
begin
   // Inicio: PRE_202302_HPC
   // Se modifica Qry.
   // xSql := 'SELECT * FROM (SELECT B.ROWID FILA, ROWNUM REG, '' '' XAPROBAR, NVL(B.FLAREP,''N'') FLAREP, A.FORSOLBEN,'
   // +' A.PVSLTIPBE, G.BENEFDES, A.ASOID, A.PVSLBENNR, TRUNC(A.FREG) FREG, B.PVSLNVOU, A.PVSEXPNRO,'
   // +' CASE WHEN B.APENOMCOB IS NOT NULL THEN B.APENOMCOB ELSE B.PVSNOMBRE END APENOMCOB,'
   // +' B.DNICOB, B.FORPAGOID, E.TIPDESEDES, B.BANCOID, F.BANCONOM, B.PVSLMONTO, C.AGENBCODES, D.DPTODES,'
   // +' CASE WHEN (A.FORSOLBEN = ''S'' OR A.FORSOLBEN IS NULL) THEN ''A SOLICITUD'' WHEN A.FORSOLBEN = ''O'' THEN ''DE OFICIO'' END ORI_SOL'
   // +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, CRE104 E, TGE105 F, TGE186 G'
   // +' WHERE NVL(A.APROBADO,''X'') = ''S'''
   // +' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'')'
   // +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID IN (''FPG'', ''RET'')'
   // +' AND B.NROLOTE IS NULL AND B.FORPAGOID NOT IN (''01'')'
   // +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'''
   // +' AND NVL(B.PVSLMONTO,0) > 0 AND B.PVSLNOFC IS NULL AND B.NROCHEQUE IS NULL'
   // +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+)'
   // +' AND B.FORPAGOID = E.TIPDESEID'
   // +' AND B.BANCOID = F.BANCOID AND A.PVSLTIPBE = G.TIPBENEF(+)'
   // +')'
   // +' ORDER BY FREG, PVSLBENNR';
   xSql := 'SELECT * FROM (SELECT B.ROWID FILA, B.PVSLSEC, ROWNUM REG, I.CODCAREXP NUMERO_CARGO_EXPED, TRUNC(I.FECHA) FECHA_CARGO_EXPED, '' '' XAPROBAR,'
   +' NVL(B.FLAREP,''N'') FLAREP, A.FORSOLBEN, A.PVSLTIPBE, G.BENEFDES, A.ASOID, A.PVSLBENNR, TRUNC(A.FREG) FREG, B.PVSLNVOU, A.PVSEXPNRO,'
   +' CASE WHEN B.APENOMCOB IS NOT NULL THEN B.APENOMCOB ELSE B.PVSNOMBRE END APENOMCOB, B.DNICOB, B.FORPAGOID, E.TIPDESEDES, B.BANCOID, F.BANCONOM,'
   +' B.PVSLMONTO, C.AGENBCODES, D.DPTODES, CASE WHEN (A.FORSOLBEN = ''S'' OR A.FORSOLBEN IS NULL) THEN ''A SOLICITUD'' WHEN A.FORSOLBEN = ''O'' THEN ''DE OFICIO'' END ORI_SOL'
   +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, CRE104 E, TGE105 F, TGE186 G, PRE_CARGO_EXPEDIENTE_MOV H, PRE_CARGO_EXPEDIENTE_EST_MOV I'
   +' WHERE NVL(A.APROBADO,''X'') = ''S'' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') AND A.PVSLBENNR = B.PVSLBENNR'
   +' AND B.PVSLAGRID IN (''FPG'', ''RET'') AND B.NROLOTE IS NULL AND B.FORPAGOID NOT IN (''01'')'
   +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'' AND NVL(B.PVSLMONTO,0) > 0 AND B.PVSLNOFC IS NULL AND B.NROCHEQUE IS NULL'
   +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND B.FORPAGOID = E.TIPDESEID'
   +' AND B.BANCOID = F.BANCOID AND A.PVSLTIPBE = G.TIPBENEF(+)'
   +' AND A.ASOID = H.ASOID(+) AND H.CODCAREXPEST(+) <> ''ANULADA'''
   +' AND H.CODCAREXP = I.CODCAREXP(+) AND I.CODCAREXPEST(+) <> ''ANULADA'''
   +' ) ORDER BY FECHA_CARGO_EXPED, NUMERO_CARGO_EXPED';
   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;
   // Fin: PRE_202302_HPC
   
   xcantidad := 0;
   xmonto := 0;
   xsupera := 'N';
   dbgprevio.Selected.Clear;
   dbgprevio.Selected.Add('PVSLBENNR'#9'11'#9'Número~liquidación'#9#9);
   dbgprevio.Selected.Add('FREG'#9'10'#9'Fecha~liquidación'#9#9);
   // Inicio: PRE_202302_HPC
   // Se añade columna de hoja de cargo
   dbgprevio.Selected.Add('FECHA_CARGO_EXPED'#9'10'#9'Fecha~car.exp.'#9#9);
   dbgprevio.Selected.Add('NUMERO_CARGO_EXPED'#9'12'#9'Número~car.exp.'#9#9);
   // Fin: PRE_202302_HPC   
   dbgprevio.Selected.Add('ORI_SOL'#9'12'#9'Origen~solicitud'#9#9);
   dbgprevio.Selected.Add('FLAREP'#9'12'#9'Reprogramado'#9#9);
   dbgprevio.Selected.Add('BENEFDES'#9'15'#9'Tipo de~beneficio'#9#9);
   dbgprevio.Selected.Add('DNICOB'#9'8'#9'DNI~beneficiario'#9#9);
   dbgprevio.Selected.Add('APENOMCOB'#9'42'#9'Apellido y nombre~del beneficiario'#9#9);
   dbgprevio.Selected.Add('PVSLMONTO'#9'12'#9'Monto a~desembolsar'#9#9);
   dbgprevio.Selected.Add('TIPDESEDES'#9'25'#9'Tipo de~desembolso'#9#9);
   dbgprevio.Selected.Add('BANCONOM'#9'18'#9'Banco a~desembolsar'#9#9);
   dbgprevio.ApplySelected;
   TNumericField(DM1.cdsQry26.FieldByName('PVSLMONTO')).DisplayFormat := '#,###,##0.00';
end;

procedure TFpreviolote.FormActivate(Sender: TObject);
Var xSql:String;
begin
   limpialotetemporal;
   TNumericField(cdslote.FieldByName('PVSLMONTO')).DisplayFormat := '#,###,##0.00';
   pnlregistro.Visible:= False;
   rgbuscar.Enabled := True;
   gbbusca.Enabled := True;
   gbdespendientes.Enabled := True;
   gbseleccionar.Enabled := True;
   gblotprevio.Enabled := True;
   gbresforpago.Enabled := True;
   gbrestipben.Enabled := True;
   btngenerar.Enabled := True;
   btncerrar.Enabled := True;
   rgbuscar.ItemIndex := 0;
   gbbusca.Caption := 'Por Apellido y nombre(s)';
   resumenpendientes;
   actualizapendientes;
   If DM1.cdsQry26.RecordCount = 0 Then
   Begin
      gbseleccionar.Visible := False;
      btngenerar.Enabled := False;
      MessageDlg('No existe pagos pendientes por procesar.', mtInformation,[mbOk],0);
      btncerrar.OnClick(btncerrar);
   End
   Else
   Begin
     gbseleccionar.Visible := True;
     btngenerar.Enabled := True;
   End;
end;

procedure TFpreviolote.anadeprevio;
begin
   // 1. Insertando liquidaciones de oficio
   // 2. Reprogramaciones de pago por desembolso extornado
   // 3. Liquidaciones por fallecimiento
   // 4. Liquidaciones por invalidez
   // 5. Liquidaciones por retiro
   // Insertando liquidaciones de oficio
   DM1.cdsQry26.First;
   While Not DM1.cdsQry26.Eof Do
   Begin
      If DM1.cdsQry26.FieldByName('FORSOLBEN').AsString = 'O' Then inserta;
      If xsupera = 'S' Then Exit;
      DM1.cdsQry26.Next;
   End;
   // Reprogramaciones de pago por desembolso extornado
   DM1.cdsQry26.First;
   While Not DM1.cdsQry26.Eof Do
   Begin
      If (DM1.cdsQry26.FieldByName('FLAREP').AsString = 'S') And (DM1.cdsQry26.FieldByName('FORSOLBEN').AsString = 'S')  Then inserta;
      If xsupera = 'S' Then Exit;
      DM1.cdsQry26.Next;
   End;
   // Liquidaciones por fallecimiento
   DM1.cdsQry26.First;
   While Not DM1.cdsQry26.Eof Do
   Begin
      If (DM1.cdsQry26.FieldByName('PVSLTIPBE').AsString = '02') And (DM1.cdsQry26.FieldByName('FORSOLBEN').AsString = 'S')
         And (DM1.cdsQry26.FieldByName('FLAREP').AsString = 'N') Then inserta;
      If xsupera = 'S' Then Exit;
      DM1.cdsQry26.Next;
   End;
   // Liquidaciones por invalidez
   DM1.cdsQry26.First;
   While Not DM1.cdsQry26.Eof Do
   Begin
      If (DM1.cdsQry26.FieldByName('PVSLTIPBE').AsString = '03') And (DM1.cdsQry26.FieldByName('FORSOLBEN').AsString = 'S')
         And (DM1.cdsQry26.FieldByName('FLAREP').AsString = 'N') Then inserta;
      If xsupera = 'S' Then Exit;
      DM1.cdsQry26.Next;
   End;
   // Liquidaciones por retiro
   DM1.cdsQry26.First;
   While Not DM1.cdsQry26.Eof Do
   Begin
      If (DM1.cdsQry26.FieldByName('PVSLTIPBE').AsString = '01') And (DM1.cdsQry26.FieldByName('FORSOLBEN').AsString = 'S')
         And (DM1.cdsQry26.FieldByName('FLAREP').AsString = 'N') Then inserta;
      If xsupera = 'S' Then Exit;
      DM1.cdsQry26.Next;
   End;
end;

procedure TFpreviolote.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   limpialotetemporal;
end;

procedure TFpreviolote.rgbuscarClick(Sender: TObject);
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

procedure TFpreviolote.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFpreviolote.edtbuscarExit(Sender: TObject);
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

procedure TFpreviolote.bntncerrarClick(Sender: TObject);
begin
   pnlregistro.Visible     := False;
   rgbuscar.Enabled        := True;
   gbbusca.Enabled         := True;
   gbdespendientes.Enabled := True;
   gbseleccionar.Enabled   := True;
   gblotprevio.Enabled     := True;
   gbresforpago.Enabled    := True;
   gbrestipben.Enabled     := True;
   btngenerar.Enabled      := True;
   btncerrar.Enabled       := True;
end;

procedure TFpreviolote.btnaceptarClick(Sender: TObject);
Var xSql:String;
begin
   If xmodo = 'I' Then
   Begin
      If MessageDlg('¿Seguro de insertar este registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         inserta;
         resumenpendientes;
         actualizapendientes;
         resumen;
      End;
   End;
   If xmodo = 'B' Then
   Begin
      If MessageDlg('¿Seguro de retirar registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         // Inicio: PRE_202302_HPC
         // Se modifica condición de actualización
         // xSql := 'UPDATE DB2ADMIN.PVS307 SET NROLOTE = NULL WHERE ROWID = '+QuotedStr(cdslote.FieldByName('FILA').AsString);
         xSql := 'UPDATE DB2ADMIN.PVS307 SET NROLOTE = NULL WHERE PVSLBENNR = '+QuotedStr(cdslote.FieldByName('PVSLBENNR').AsString)
         +' AND PVSLSEC = '+cdslote.FieldByName('PVSLSEC').AsString;
         // Fin: PRE_202302_HPC
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         cdslote.Delete;
         resumenpendientes;
         actualizapendientes;
         resumen;
      End;
   End;
   pnlregistro.Visible     := False;
   rgbuscar.Enabled        := True;
   gbbusca.Enabled         := True;
   gbdespendientes.Enabled := True;
   gbseleccionar.Enabled   := True;
   gblotprevio.Enabled     := True;
   gbresforpago.Enabled    := True;
   gbrestipben.Enabled     := True;
   btngenerar.Enabled      := True;
   btncerrar.Enabled       := True;
end;

procedure TFpreviolote.dbgprevioDblClick(Sender: TObject);
begin
   gbregistro.Caption := ' Insertando nuevo registro ';
   xmodo := 'I';
   btnaceptar.Caption := 'Insertar';
   pnlregistro.Visible     := True;
   rgbuscar.Enabled        := False;
   gbbusca.Enabled         := False;
   gbdespendientes.Enabled := False;
   gbseleccionar.Enabled   := False;
   gblotprevio.Enabled     := False;
   gbresforpago.Enabled    := False;
   gbrestipben.Enabled     := False;
   btngenerar.Enabled      := False;
   btncerrar.Enabled       := False;
   mednicob.Text     := DM1.cdsQry26.FieldByName('DNICOB').AsString;
   meapenomcob.Text  := DM1.cdsQry26.FieldByName('APENOMCOB').AsString;
   meforpagodes.Text := DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', DM1.cdsQry26.FieldByName('FORPAGOID').AsString);
   mebancodes.Text   := DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsQry26.FieldByName('BANCOID').AsString);
   memonto.Text      := FloatToStrF(DM1.cdsQry26.FieldByName('PVSLMONTO').AsFloat,ffNumber,12,0);
end;

procedure TFpreviolote.dbgloteprevioDblClick(Sender: TObject);
begin
   gbregistro.Caption := ' Retirando registro de lote previo ';
   xmodo := 'B';
   btnaceptar.Caption := 'Retirar';
   pnlregistro.Visible     := True;
   rgbuscar.Enabled        := False;
   gbbusca.Enabled         := False;
   gbdespendientes.Enabled := False;
   gbseleccionar.Enabled   := False;
   gblotprevio.Enabled     := False;
   gbresforpago.Enabled    := False;
   gbrestipben.Enabled     := False;
   btngenerar.Enabled      := False;
   btncerrar.Enabled       := False;
   mednicob.Text     := cdslote.FieldByName('DNICOB').AsString;
   meapenomcob.Text  := cdslote.FieldByName('APENOMCOB').AsString;
   meforpagodes.Text := DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', cdslote.FieldByName('FORPAGOID').AsString);
   mebancodes.Text   := DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', cdslote.FieldByName('BANCOID').AsString);
   memonto.Text      := FloatToStrF(cdslote.FieldByName('PVSLMONTO').AsFloat,ffNumber,12,2);
end;

procedure TFpreviolote.resumenpendientes;
Var xSql:String;
    xcanrespen, xmonrespen: Double;
begin
   xSql := 'SELECT B.FORPAGOID, E.TIPDESEABR, B.BANCOID, F.BANCONOM, COUNT(*) CANTIDAD, SUM(NVL(B.PVSLMONTO,0)) PVSLMONTO'
   +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, CRE104 E, TGE105 F, TGE186 G'
   +' WHERE A.PVSESTLIQ IN (''02'', ''05'', ''06'')'
   +' AND NVL(A.APROBADO,''X'') = ''S'''
   +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID IN (''FPG'', ''RET'')'
   +' AND B.NROLOTE IS NULL AND NVL(B.FLGVOUCHER, ''X'') = ''N'' AND NVL(B.PVSLMONTO,0) > 0'
   +' AND B.FORPAGOID NOT IN (''01'')'
   +' AND B.PVSLNOFC IS NULL AND B.NROCHEQUE IS NULL AND B.AGENBCOID = C.AGENBCOID(+)'
   +' AND C.DPTOID = D.DPTOID(+) AND B.FORPAGOID = E.TIPDESEID AND B.BANCOID = F.BANCOID AND A.PVSLTIPBE = G.TIPBENEF(+)'
   +' AND B.FORPAGOID NOT IN (''01'')'
   +' GROUP BY B.FORPAGOID, E.TIPDESEABR, B.BANCOID, F.BANCONOM'
   +' ORDER BY B.FORPAGOID, B.BANCOID';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xcanrespen := 0;
   xmonrespen := 0;
   cdsrespen.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      xcanrespen := xcanrespen + DM1.cdsQry.FieldByName('CANTIDAD').AsInteger;
      xmonrespen := xmonrespen + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      cdsrespen.Append;
      cdsrespen.FieldByName('TIPDESEABR').AsString  := DM1.cdsQry.FieldByName('TIPDESEABR').AsString;
      cdsrespen.FieldByName('BANCONOM').AsString  := DM1.cdsQry.FieldByName('BANCONOM').AsString;
      cdsrespen.FieldByName('CANTIDAD').AsInteger := DM1.cdsQry.FieldByName('CANTIDAD').AsInteger;
      cdsrespen.FieldByName('PVSLMONTO').AsFloat   := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      cdsrespen.Post;
      DM1.cdsQry.Next;
   End;
   TNumericField(cdsrespen.FieldByName('CANTIDAD')).DisplayFormat := '##,##0';
   TNumericField(cdsrespen.FieldByName('PVSLMONTO')).DisplayFormat := '#,###,##0.00';
   dbgresumenpendiente.ColumnByName('CANTIDAD').FooterValue := FormatFloat('##,##0',xcanrespen);
   dbgresumenpendiente.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###.#0',xmonrespen);
   xSql := 'SELECT COUNT(*) NUMLIQPEN FROM (SELECT A.PVSLBENNR FROM PVS306 A, PVS307 B'
   +' WHERE A.PVSESTLIQ IN (''02'', ''05'', ''06'')'
   +' AND NVL(A.APROBADO,''X'') = ''S'''
   +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID IN (''FPG'', ''RET'')'
   +' AND B.NROLOTE IS NULL AND NVL(B.FLGVOUCHER, ''X'') = ''N'' AND NVL(B.PVSLMONTO,0) > 0'
   +' AND B.FORPAGOID NOT IN (''01'')'
   +' AND B.PVSLNOFC IS NULL AND B.NROCHEQUE IS NULL AND NROLOTE IS NULL GROUP BY A.PVSLBENNR)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   edtliqpendientes.Text := '# LIQUIDACIONES PENDIENTES : '+ FloatToStrF(DM1.cdsQry.FieldByName('NUMLIQPEN').AsInteger,ffNumber,15,0);
end;

procedure TFpreviolote.limpialotetemporal;
Var xSql:String;
begin
   xSql := 'UPDATE PVS307 SET NROLOTE = NULL WHERE NROLOTE = '+QuotedStr(Copy(DM1.wUsuario,1,6));
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   DM1.cdsQry26.IndexFieldNames := '';
   DM1.cdsQry26.Filter := '';
   DM1.cdsQry26.Filtered := False;
   DM1.cdsQry26.Close;
end;


// Inicio: PRE_202302_HPC
// Se añade procedimiento para exportar a Excel
procedure TFpreviolote.btnAExcelClick(Sender: TObject);
begin
   DM1.ExportaGridExcel(dbgloteprevio, 'PRE_PREVIO_HOJCARGO');
end;
// Fin: PRE_202302_HPC

end.
