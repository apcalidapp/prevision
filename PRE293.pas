// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE294
// Formulario           : FexpSMSEMAIL
// Fecha de Creación    : 13/02/2017
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Información para envío SMS y email
// Actualizaciones
// HPC_201703_PRE : Creación
// HPC_201708_PRE : MODIFICAR REPORTE DE ACTIVOS POR EDAD Y SEXO AL CIERRE DE CADA MES
// PRE_201901_PRE : Se crea opción "Envio SMS"
// PRE_202101_PRE : Cambio de mensaje por forma de desembolso
// PRE_202102_HPC    : Cambio de metodo de envio de SMS
// PRE_202302_HPC : Se añade mensaje SMS para forma de pago 22. 
// PRE_202401_HPC : Se modifica la lectura del movil del asociado se busca por funcion SF_SIO_CONTACTO_CELULAR
unit PRE293;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, ExtCtrls, DBGrids, db,
  Mask;

type
  TFexpSMSEMAIL = class(TForm)
    rgtipo: TRadioGroup;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtnumoficio: TEdit;
    edtrangofecha: TEdit;
    edttipodesembolso: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    rgvalido: TRadioGroup;
    pnlHistMSM: TPanel;
    Shape1: TShape;
    dbgHistMSM: TwwDBGrid;
    Label15: TLabel;
    Button1: TButton;
    grbdetalle: TGroupBox;
    dbgExporta: TwwDBGrid;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edtemailvalido: TEdit;
    edtemailinconsistente: TEdit;
    edtsmsvalido: TEdit;
    edtsmsinconsistente: TEdit;
    edttotaloficio: TEdit;
    btnEnvSMS: TBitBtn;
    btninconsistencia: TBitBtn;
    btnexpEMAIL: TBitBtn;
    chkHist: TCheckBox;
    btncerrar: TBitBtn;
    btnexpSMS: TBitBtn;
    dbgExcel: TDBGrid;
    BitBtn1: TBitBtn;
    pnltextoaenviar: TPanel;
    StaticText1: TStaticText;
    gbTextoSMS: TGroupBox;
    Label16: TLabel;
    Label17: TLabel;
    btnmuetextocerrar: TBitBtn;
    pnlmovil: TPanel;
    edtmovil: TEdit;
    Panel1: TPanel;
    edtnombre: TEdit;
    metexto: TMemo;
    pnlcartexto: TPanel;
    Label18: TLabel;
    edtcartexto: TEdit;
    pnleditaSMS: TPanel;
    btneditaSMSsalir: TBitBtn;
    StaticText2: TStaticText;
    pnlME1: TPanel;
    ME1: TMaskEdit;
    Label19: TLabel;
    Panel2: TPanel;
    Label20: TLabel;
    ME2: TMaskEdit;
    Panel3: TPanel;
    Label21: TLabel;
    ME3: TMaskEdit;
    Panel4: TPanel;
    Label22: TLabel;
    ME4: TMaskEdit;
    btneditaSMSModificar: TBitBtn;
    ST1: TStaticText;
    ST2: TStaticText;
    ST3: TStaticText;
    ST4: TStaticText;
    STTOTAL: TStaticText;
    procedure FormActivate(Sender: TObject);
    procedure rgtipoClick(Sender: TObject);
    procedure rgvalidoClick(Sender: TObject);
    procedure btnexpEMAILClick(Sender: TObject);
    procedure btnexpSMSClick(Sender: TObject);
    procedure btninconsistenciaClick(Sender: TObject);
    procedure btnEnvSMSClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnmuetextocerrarClick(Sender: TObject);
    procedure dbgExportaDblClick(Sender: TObject);
    procedure dbgExportaCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure BitBtn1Click(Sender: TObject);
    procedure btneditaSMSsalirClick(Sender: TObject);
    procedure btneditaSMSModificarClick(Sender: TObject);
    procedure ME1Change(Sender: TObject);

  private
    { Private declarations }
  public
   procedure cargagrid;
   procedure habaccesos;
   procedure cargatitulooficio;
   procedure EnviaTodos;
   procedure actcaracter;
    { Public declarations }
  end;
var
  FexpSMSEMAIL: TFexpSMSEMAIL;
   xtotaloficio, xcanemailvalido, xcanemailinconsistente, xcansmsvalido, xcansmsinconsistente:Integer;
implementation
uses PREDM, Math, PRE223;
{$R *.dfm}

procedure TFexpSMSEMAIL.cargagrid;
Var sBuscaFechas, xdia, xSql, xSql1 :String;
begin
   sBuscaFechas:='(( TO_DATE(A.PVSLFECBE) >= '+QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString)+' AND TO_DATE(A.PVSLFECBE) <= '+QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)
   +' AND NVL(DIFERIDO, ''N'') = ''N'') OR ( TO_DATE(A.FECDIFLIQ) >= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString) + ' AND  TO_DATE(A.FECDIFLIQ) <= ' +QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)+ ' AND NVL(DIFERIDO, ''N'') = ''S'' ))';
   If rgvalido.ItemIndex = 0 Then
      If rgtipo.ItemIndex = 0 Then
      Begin

         xSql := 'SELECT nvl(CELULAR_1, CELULAR_2 ) CELULAR, ASODNI, NVL(NOMBRE_1, NOMBRE) NOMBRE, TEXTO FROM(SELECT'
         +' TRIM(CASE WHEN NVL(F.PVSCOBASO,''X'') = ''S'' THEN DB2ADMIN.SF_SIO_CONTACTO_CELULAR(A.ASOID) ELSE B.TELMOVCOB END) CELULAR_ANT,'
         +'  ( select CELULAR from SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB where asodni=E.ASODNI '
         +'       and FECREG=(Select max(FECREG) from SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB where asodni=E.ASODNI) ) CELULAR_2, '

         +'  ( select FAMTELMOV from DB2ADMIN.APO203 '
         +'     where ASOID=A.ASOID AND PVSLBENNR=A.PVSLBENNR '
         +'       AND HREG = (SELECT MAX(HREG) from DB2ADMIN.APO203 where ASOID = A.ASOID  AND PVSLBENNR = A.PVSLBENNR) ) CELULAR_1, '

         +'  ( select nvl(NOMTUT,FAMNOMBRE) NOMBRE from DB2ADMIN.APO203 '
         +'     where ASOID=A.ASOID AND PVSLBENNR=A.PVSLBENNR '
         +'       AND HREG = (SELECT MAX(HREG) from DB2ADMIN.APO203 where ASOID = A.ASOID  AND PVSLBENNR = A.PVSLBENNR) ) NOMBRE_1, '

         +' E.ASODNI,'
         +' DB2ADMIN.F_SEPARA_NOMBRES(CASE WHEN NVL(F.PVSCOBASO,''X'') = ''S'' THEN A.ASOAPENOMDNI ELSE F.APENOMSOL END, ''NOMBRE1'') NOMBRE,'
         +' CASE WHEN NVL(F.PVSCOBASO,''X'') = ''S'' THEN (SELECT ME1||ME2||ME3||ME4 FROM PRE_CODIGO_SMS) ELSE (SELECT ME1||ME2||ME4 FROM PRE_CODIGO_SMS) END TEXTO'
         +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E, PVS301 F '
         +' WHERE '+sBuscaFechas
         +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'', ''04'' ) AND A.PVSLBENNR = B.PVSLBENNR'
         +' AND B.BANCOID = '+QuotedStr(DM1.cdsOficio.FieldByName('BANCOID').AsString)
         +' AND B.FORPAGOID = '+QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)
         +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'''
         +' AND TO_CHAR(B.FREG, ''YYYY'') = '+QuotedStr(Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4))
         +' AND B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID'
         +' AND A.ASOID = F.ASOID AND A.PVSEXPNRO = F.PVSEXPNRO)'
         +' WHERE nvl(CELULAR_1, CELULAR_2 ) IS NOT NULL';

         dbgExporta.Selected.Clear;
         dbgExporta.Selected.Add('CELULAR'#9'9'#9'CELULAR'#9#9);
         dbgExporta.Selected.Add('ASODNI'#9'10'#9'DNI'#9#9);
         dbgExporta.Selected.Add('NOMBRE'#9'15'#9'NOMBRE'#9#9);
         dbgExporta.Selected.Add('TEXTO'#9'160'#9'TEXTO'#9#9);
         dbgExporta.ApplySelected;
         
         xSql1 := 'SELECT CELULAR, NOMCOB,TRIM(SUBSTR(NOMCOB,1,instr(NOMCOB||'' '','' '',1,1))) NOMCOB2, APEPATCOB, APEMATCOB, APECASCOB, PVSLNOFC, PVSLDNIBEN, ASOID, PVSLBENNR'
         +' FROM (SELECT A.PVSLTIPBE, CASE WHEN A.PVSCOBASO = ''S'' THEN DB2ADMIN.SF_SIO_CONTACTO_CELULAR(A.ASOID) ELSE B.TELMOVCOB END CELULAR_XX, '
         +'  (select CELULAR from SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB where asodni=C.ASODNI '
         +'      and FECREG=(Select max(FECREG) from SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB where asodni=C.ASODNI) ) CELULAR, '
         +' B.NOMCOB, B.APEPATCOB, B.APEMATCOB, B.APECASCOB, B.PVSLNOFC, B.PVSLDNIBEN, A.ASOID, A. PVSLBENNR'
         +' FROM PVS306 A, PVS307 B, APO201 C WHERE B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +' AND B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID)'
         +' WHERE CELULAR IS NOT NULL';
         DM1.cdsReporte1.Close;
         DM1.cdsReporte1.DataRequest(xSql1);
         DM1.cdsReporte1.Open;

      End
      Else
         xSql := 'SELECT EMAILS, VAR1, VAR2, VAR3, VAR4, VAR5, VAR6, VAR7, VAR8, VAR9, VAR10, CORREO_REMITENTE, NOMBRE_REMITENTE, ASUNTO_REMITENTE'
         +' FROM (SELECT TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN E.ASOEMAIL ELSE B.EMAILCOB END) EMAILS, B.NOMCOB VAR1, B.APEPATCOB VAR2,'
         +' ''     '' VAR3, ''     '' VAR4, ''     '' VAR5, ''     '' VAR6, ''     '' VAR7, ''     '' VAR8, ''     '' VAR9, ''     '' VAR10,'
         +' F.CORREO_REMITENTE, F.NOMBRE_REMITENTE, F.ASUNTO_REMITENTE'
         +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E, PRE_PAR_GENERALES F'
         +' WHERE '+sBuscaFechas
         +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'', ''04'' ) AND A.PVSLBENNR = B.PVSLBENNR AND B.BANCOID = '+QuotedStr(DM1.cdsOficio.FieldByName('BANCOID').AsString)
         +' AND B.FORPAGOID = '+QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)
         +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'' AND TO_CHAR(B.FREG, ''YYYY'') = '+QuotedStr(Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4))
         +' AND B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID) WHERE SF_ASO_VALIDA_DIR_CORREO(EMAILS) = 0'

   Else
      If rgtipo.ItemIndex = 0 Then
         xSql := 'SELECT ASODNI, ASOCODMOD, ASOAPENOMDNI, CELULAR FROM (SELECT'
         +' A.ASODNI, A.ASOCODMOD, SUBSTR(A.ASOAPENOMDNI,1,50) ASOAPENOMDNI, TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN DB2ADMIN.SF_SIO_CONTACTO_CELULAR(A.ASOID) ELSE B.TELMOVCOB END) CELULAR'
         +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E'
         +' WHERE '+sBuscaFechas
         +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'', ''04'' ) AND A.PVSLBENNR = B.PVSLBENNR'
         +' AND B.BANCOID = '+QuotedStr(DM1.cdsOficio.FieldByName('BANCOID').AsString)
         +' AND B.FORPAGOID = '+QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)
         +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'''
         +' AND TO_CHAR(B.FREG, ''YYYY'') = '+QuotedStr(Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4))
         +' AND B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID)'
         +' WHERE CELULAR IS NULL'
      Else
         xSql := 'SELECT ASODNI, ASOCODMOD, ASOAPENOMDNI, EMAILS'
         +' FROM (SELECT A.ASODNI, A.ASOCODMOD, SUBSTR(A.ASOAPENOMDNI,1,50) ASOAPENOMDNI, SUBSTR(TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN E.ASOEMAIL ELSE B.EMAILCOB END),1,60) EMAILS'
         +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E'
         +' WHERE '+sBuscaFechas
         +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'', ''04'' ) AND A.PVSLBENNR = B.PVSLBENNR AND B.BANCOID = '+QuotedStr(DM1.cdsOficio.FieldByName('BANCOID').AsString)
         +' AND B.FORPAGOID = '+QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)
         +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'' AND TO_CHAR(B.FREG, ''YYYY'') = '+QuotedStr(Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4))
         +' AND B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID) WHERE SF_ASO_VALIDA_DIR_CORREO(EMAILS) <> 0';

   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;


   If rgtipo.ItemIndex = 0 Then
   Begin
      xdia := Copy(DateToStr(Now),1,5);
      While Not DM1.cdsReporte.Eof Do
      Begin
         DM1.cdsReporte.Edit;
         DM1.cdsReporte.FieldByName('TEXTO').AsString := StringReplace(DM1.cdsReporte.FieldByName('TEXTO').AsString, '[NOMBRE]', DM1.cdsReporte.FieldByName('NOMBRE').AsString, [rfReplaceAll]);
         DM1.cdsReporte.FieldByName('TEXTO').AsString := StringReplace(DM1.cdsReporte.FieldByName('TEXTO').AsString, '[FECHA]', xdia, [rfReplaceAll]);
         DM1.cdsReporte.Post;
         DM1.cdsReporte.Next;
      End;
      DM1.cdsReporte.First;
   End;

end;

procedure TFexpSMSEMAIL.FormActivate(Sender: TObject);
begin
   cargatitulooficio;
   cargagrid;
   habaccesos;
   DM1.xFlg := 'N';
end;

procedure TFexpSMSEMAIL.rgtipoClick(Sender: TObject);
begin
   cargagrid;
   habaccesos;   
end;

procedure TFexpSMSEMAIL.habaccesos;
begin
   If rgvalido.ItemIndex = 0 Then
   Begin
      
      If rgtipo.ItemIndex = 0 Then
      Begin
         btnEnvSMS.Visible := True;
         btnexpSMS.Visible := True;
         btnexpSMS.Top  := 271;
         btnexpSMS.Left := 457;
         btnexpEMAIL.Visible := False;
         chkHist.Visible := True;
      End
      Else
      Begin
         btnEnvSMS.Visible := False;
         btnexpSMS.Visible := False;
         btnexpEMAIL.Visible := True;
         btnexpEMAIL.Top  := 271;
         btnexpEMAIL.Left := 457;
         chkHist.Visible  := False;
      End;
      btninconsistencia.Visible := False;
   End
   Else
   Begin
      btnEnvSMS.Visible := False;
      btnexpSMS.Visible := False;
      btnexpEMAIL.Visible := False;
      btninconsistencia.Visible := True;
      btninconsistencia.Top  := 271;
      btninconsistencia.Left := 457;
      chkHist.Visible  := False;
   End;
end;
// Fin: PRE_201901_HPC

procedure TFexpSMSEMAIL.cargatitulooficio;
Var xSql:String;
begin
   edtnumoficio.Text := Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4)+'-'+Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,5,7);
   edtrangofecha.Text := 'Del : '+DM1.cdsOficio.FieldByName('FECINIC').AsString+ ' Al : '+DM1.cdsOficio.FieldByName('FECFIN').AsString;
   edttipodesembolso.Text := 'Banco : '+DM1.cdsOficio.FieldByName('BANCOABR').AsString+' Forma de desembolso : '+DM1.cdsOficio.FieldByName('TIPDESEDES').AsString;
   DM1.cdsDocPago.First;
   xtotaloficio := 0;
   xcanemailvalido := 0;
   xcanemailinconsistente := 0;
   xcansmsvalido := 0;
   xcansmsinconsistente := 0;
   While Not DM1.cdsDocPago.Eof Do
   Begin
      xSql := 'SELECT SF_ASO_VALIDA_DIR_CORREO('+QuotedStr(DM1.cdsDocPago.FieldByName('EMAILCOB').AsString)+') VALOR FROM DUAL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.FieldByName('VALOR').AsInteger = 0 Then
         xcanemailvalido := xcanemailvalido  + 1
      Else
         xcanemailinconsistente := xcanemailinconsistente + 1;
     xSql := 'SELECT COUNT(1) CANTIDAD FROM DUAL WHERE  '+QuotedStr(DM1.cdsDocPago.FieldByName('MOVILCOB').AsString)
     +' IS NOT NULL AND LENGTH(TRIM('+QuotedStr(DM1.cdsDocPago.FieldByName('MOVILCOB').AsString)+')) = 9'
     +' AND SUBSTR('+QuotedStr(DM1.cdsDocPago.FieldByName('MOVILCOB').AsString)+',1,1) = ''9'' AND TRANSLATE('+QuotedStr(DM1.cdsDocPago.FieldByName('MOVILCOB').AsString)+',''T 0123456789'',''T'') IS NULL';
     DM1.cdsQry.Close;
     DM1.cdsQry.DataRequest(xSql);
     DM1.cdsQry.Open;
     If DM1.cdsQry.FieldByName('CANTIDAD').AsInteger = 1 Then
        xcansmsvalido := xcansmsvalido  + 1
     Else
        xcansmsinconsistente := xcansmsinconsistente + 1;
     xtotaloficio := xtotaloficio + 1;
     DM1.cdsDocPago.Next;
   End;
   edtemailvalido.Text := IntToStr(xcanemailvalido);
   edtemailinconsistente.Text := IntToStr(xcanemailinconsistente);
   edtsmsvalido.Text :=  IntToStr(xcansmsvalido);
   edtsmsinconsistente.Text := IntToStr(xcansmsinconsistente);
   edttotaloficio.Text := IntToStr(DM1.cdsDocPago.RecordCount);
end;

procedure TFexpSMSEMAIL.rgvalidoClick(Sender: TObject);
begin
   cargagrid;
   habaccesos;
end;

procedure TFexpSMSEMAIL.btnexpEMAILClick(Sender: TObject);
Var sBuscaFechas, xSql:String;
begin
   sBuscaFechas:='(( TO_DATE(A.PVSLFECBE) >= '+QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString)+' AND TO_DATE(A.PVSLFECBE) <= '+QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)
   +' AND NVL(DIFERIDO, ''N'') = ''N'') OR ( TO_DATE(A.FECDIFLIQ) >= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString) + ' AND  TO_DATE(A.FECDIFLIQ) <= ' +QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)+ ' AND NVL(DIFERIDO, ''N'') = ''S'' ))';
   xSql := 'SELECT PVSLBENNR, PVSLSEC, EMAILS, APEPATCOB, NOMCOB FROM (SELECT B.PVSLBENNR, B.PVSLSEC, TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN E.ASOEMAIL ELSE B.EMAILCOB END) EMAILS,'
   +' B.NOMCOB, B.APEPATCOB FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E, PRE_PAR_GENERALES F'
   +' WHERE '+sBuscaFechas
   +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'', ''04'' ) AND A.PVSLBENNR = B.PVSLBENNR AND B.BANCOID = '+QuotedStr(DM1.cdsOficio.FieldByName('BANCOID').AsString)
   +' AND B.FORPAGOID = '+QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)+' AND NVL(B.FLGVOUCHER, ''X'') = ''N'''
   +' AND TO_CHAR(B.FREG, ''YYYY'') = '+QuotedStr(Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4))
   +' AND B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
   +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID) WHERE SF_ASO_VALIDA_DIR_CORREO(EMAILS) = 0';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   While Not DM1.cdsQry.Eof Do
   Begin
      xSql := 'UPDATE PVS307 SET FECHOREMAIL = SYSDATE WHERE '
      +' PVSLBENNR = '+QuotedStr(DM1.cdsQry.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLSEC = '+QuotedStr(DM1.cdsQry.FieldByName('PVSLSEC').AsString)
      +' AND APEPATCOB = '+QuotedStr(DM1.cdsQry.FieldByName('APEPATCOB').AsString)
      +' AND NOMCOB = '+QuotedStr(DM1.cdsQry.FieldByName('NOMCOB').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      DM1.cdsQry.Next;
   End;
   DM1.HojaExcel('REPORTE_SMS', DM1.dsReporte, dbgExcel);
   DM1.xFlg := 'S';   
end;

procedure TFexpSMSEMAIL.btnexpSMSClick(Sender: TObject);
Var sBuscaFechas, xSql:String;
begin
   sBuscaFechas:='(( TO_DATE(A.PVSLFECBE) >= '+QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString)+' AND TO_DATE(A.PVSLFECBE) <= '+QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)
   +' AND NVL(DIFERIDO, ''N'') = ''N'') OR ( TO_DATE(A.FECDIFLIQ) >= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString) + ' AND  TO_DATE(A.FECDIFLIQ) <= ' +QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)+ ' AND NVL(DIFERIDO, ''N'') = ''S'' ))';
   xSql := 'SELECT PVSLBENNR, PVSLSEC, CELULAR, APEPATCOB, NOMCOB FROM'
   +' (SELECT B.PVSLBENNR, B.PVSLSEC, TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN E.ASOTELF1 ELSE B.TELMOVCOB END) CELULAR,'
   +' B.APEPATCOB, B.NOMCOB FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E'
   +' WHERE '+sBuscaFechas
   +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'', ''04'' ) AND A.PVSLBENNR = B.PVSLBENNR AND B.BANCOID = '+QuotedStr(DM1.cdsOficio.FieldByName('BANCOID').AsString)
   +' AND B.FORPAGOID = '+QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)
   +' AND NVL(B.FLGVOUCHER, ''X'') = ''N'' AND TO_CHAR(B.FREG, ''YYYY'') = '+QuotedStr(Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4))
   + ' AND B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
   +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID)'
   +' WHERE CELULAR IS NOT NULL AND LENGTH(TRIM(CELULAR)) = 9 AND SUBSTR(CELULAR,1,1) = ''9'' AND TRANSLATE(CELULAR,''T 0123456789'',''T'') IS NULL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   While Not DM1.cdsQry.Eof Do
   Begin
      xSql := 'UPDATE PVS307 SET FECHORMOVIL = SYSDATE WHERE '
      +' PVSLBENNR = '+QuotedStr(DM1.cdsQry.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLSEC = '+QuotedStr(DM1.cdsQry.FieldByName('PVSLSEC').AsString)
      +' AND APEPATCOB = '+QuotedStr(DM1.cdsQry.FieldByName('APEPATCOB').AsString)
      +' AND NOMCOB = '+QuotedStr(DM1.cdsQry.FieldByName('NOMCOB').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      DM1.cdsQry.Next;
   End;
   DM1.HojaExcel('REPORTE_SMS', DM1.dsReporte, dbgExcel);
   DM1.xFlg := 'S';
end;

procedure TFexpSMSEMAIL.btninconsistenciaClick(Sender: TObject);
begin
   DM1.HojaExcel('REPORTE_INCONSISTENCIAS', DM1.dsReporte, dbgExcel);
end;

procedure TFexpSMSEMAIL.btnEnvSMSClick(Sender: TObject);
Var xSql, xTitulo, xMensaje: String;
    xExiste, xTelMod, xflgEnvio: Integer;
begin
   If chkHist.Checked Then
   Begin
      grbdetalle.Enabled := False;
      xsql:='SELECT NOFID,FECOFI,ASOID,ASOCODMOD,ASOAPENOM,OFIGENEXP,OFDESNOM,TITULO,MENSAJE,NUMTEL,USUGENSMS,FECGENSMS,HORGENSMS,FECINSSMS,HORINSSMS,'
        +' CASE WHEN NVL(FLGENVIO,''0'')=''1'' THEN ''Si'' Else ''No'' END ENVIADO,FECHORENVSMS,DNICOB,NOMCOB,APEPATCOB,APEMATCOB,APECASCOB '
        +'From PRE_REG_SMS_HIS A,APO110 B '
        +'WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+ ' AND A.OFIGENEXP=B.OFDESID ';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      dbgHistMSM.Selected.Clear;
      dbgHistMSM.Selected.Add('NOFID'#9'11'#9'N°~Oficio'#9#9);
      dbgHistMSM.Selected.Add('FECOFI'#9'10'#9'Fec.Oficio'#9#9);
      dbgHistMSM.Selected.Add('ASOCODMOD'#9'10'#9'Cod.Asoc.'#9#9);
      dbgHistMSM.Selected.Add('ASOAPENOM'#9'15'#9'Apellidos y Nombres'#9#9);
      dbgHistMSM.Selected.Add('NOMCOB'#9'15'#9'Nombre'#9'F'#9'Feneficiario');
      dbgHistMSM.Selected.Add('APEPATCOB'#9'12'#9'Apellido'#9'F'#9'Feneficiario');
      dbgHistMSM.Selected.Add('OFDESNOM'#9'15'#9'Origen Expediente'#9#9);
      dbgHistMSM.Selected.Add('NUMTEL'#9'10'#9'Teléfono'#9#9);
      dbgHistMSM.Selected.Add('ENVIADO'#9'7'#9'Enviado'#9#9);
      dbgHistMSM.Selected.Add('FECHORENVSMS'#9'17'#9'Fecha/Hora~Env.Docent.'#9#9);
      dbgHistMSM.Selected.Add('USUGENSMS'#9'15'#9'Usuario'#9#9);
      dbgHistMSM.Selected.Add('HORGENSMS'#9'17'#9'Fecha/Hora~Genera'#9#9);
      dbgHistMSM.Selected.Add('HORINSSMS'#9'17'#9'Fecha/Hora~Env.Prov '#9#9);
      dbgHistMSM.ApplySelected;
      If DM1.cdsQry.RecordCount=0 Then
      Begin
         ShowMessage('No existe data histórica para mostrar');
         grbdetalle.Enabled := True;
         exit;
      End;
      dbgHistMSM.DataSource := DM1.dsQry;
      pnlHistMSM.Top  := 247;
      pnlHistMSM.Left := 40;
      pnlHistMSM.Visible := True;
   End
   Else
   Begin
      xExiste := 0;
      xTelMod   := 0;
      xflgEnvio := 0;
      DM1.cdsReporte1.First;
      If DM1.cdsReporte1.RecordCount= 0 then
      Begin
        ShowMessage('No existe información para procesar');
        exit;
      End;
      While Not DM1.cdsReporte1.Eof Do
      Begin
         xSql := 'SELECT NUMTEL, FLGENVIO  FROM PRE_REG_SMS_HIS WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +' AND APEPATCOB = '+QuotedStr(DM1.cdsReporte1.FieldByName('APEPATCOB').AsString)
         +' AND APEMATCOB = '+QuotedStr(DM1.cdsReporte1.FieldByName('APEMATCOB').AsString)
         +' AND NOMCOB    = '+QuotedStr(DM1.cdsReporte1.FieldByName('NOMCOB').AsString);
         If Trim(DM1.cdsReporte1.FieldByName('APECASCOB').AsString) <> '' Then
            xSql := xSql + ' AND APECASCOB = '+QuotedStr(DM1.cdsReporte1.FieldByName('APECASCOB').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If DM1.cdsQry.RecordCount > 0 Then
            xExiste := xExiste + 1
         Else
         Begin
            If DM1.cdsReporte1.FieldByName('CELULAR').AsString <> DM1.cdsQry.FieldByName('NUMTEL').AsString Then
               xTelMod := xTelMod + 1;
            If (Trim(DM1.cdsQry.FieldByName('FLGENVIO').AsString) = '') Or (Trim(DM1.cdsQry.FieldByName('FLGENVIO').AsString) = '0') Then
               xflgEnvio := xflgEnvio + 1;
         End;
         DM1.cdsReporte1.Next;
      End;
      // Si no existe ninguno, se inserta todo
      If xExiste = 0 Then
      Begin
         If MessageDlg('¿Seguro de registrar envios SMS?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
         Begin
            EnviaTodos;
            MessageDlg('Se ha registrado los envios SMS',mtConfirmation, [mbOk], 0);
         End;
      End
      // Si existe registros pregunta que desea hacer
      Else
      Begin
         Try
            FTipoEnvio := TFTipoEnvio.create(Self);
            FTipoEnvio.ShowModal;
         Finally
            FTipoEnvio.Free;
         End;
      End;
   End;
end;

procedure TFexpSMSEMAIL.EnviaTodos;
Var xSql, xTitulo, xMensaje,xSql2: String;
begin
   xTitulo  := 'Notificación de solicitud de beneficios';
   DM1.cdsReporte.First;
   While Not DM1.cdsReporte.Eof Do
   Begin
      xSql := 'SELECT a.ASOID, a.OFIORIEXP, a.ASOCODMOD, a.ASOAPENOMDNI,b.ASOAPEPATDNI,TRIM(SUBSTR(b.ASONOMDNI,1,instr(b.ASONOMDNI||'' '','' '',1,1))) ASONOMDNI '
      +'        FROM PVS301 a,APO201 b WHERE a.ASOID = '+QuotedStr(DM1.cdsReporte1.FieldByName('ASOID').AsString)
      +'            AND PVSLBENNR = '+QuotedStr(DM1.cdsReporte1.FieldByName('PVSLBENNR').AsString)+' AND  a.ASOID=b.ASOID ';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xSql := 'INSERT INTO PRE_REG_SMS_HIS (NOFID, FECOFI, ASOID, ASOCODMOD, ASOAPENOM, OFIGENEXP, TITULO, MENSAJE, NUMTEL, USUGENSMS,'
      +' FECGENSMS, HORGENSMS, DNICOB, NOMCOB, APEPATCOB, APEMATCOB, APECASCOB)'
      +' VALUES ('+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+','+QuotedStr(DM1.cdsOficio.FieldByName('FREG').AsString)
      +','+QuotedStr(DM1.cdsQry.FieldByName('ASOID').AsString)+','+QuotedStr(DM1.cdsQry.FieldByName('ASOCODMOD').AsString)
      +','+QuotedStr(DM1.cdsQry.FieldByName('ASOAPEPATDNI').AsString+' '+DM1.cdsQry.FieldByName('ASONOMDNI').AsString )+','+QuotedStr(DM1.cdsQry.FieldByName('OFIORIEXP').AsString)
      +','+QuotedStr(xTitulo)+','+QuotedStr(Copy(DM1.cdsReporte.FieldByName('TEXTO').AsString,1,160))+','+QuotedStr(DM1.cdsReporte.FieldByName('CELULAR').AsString)
      +','+QuotedStr(DM1.wUsuario)+', TRUNC(SYSDATE), SYSDATE,'+QuotedStr(DM1.cdsReporte.FieldByName('ASODNI').AsString)
      +','+QuotedStr(DM1.cdsReporte1.FieldByName('NOMCOB').AsString)
      +','+QuotedStr(DM1.cdsReporte1.FieldByName('APEPATCOB').AsString)
      +','+QuotedStr(DM1.cdsReporte1.FieldByName('APEMATCOB').AsString)+','+QuotedStr(DM1.cdsReporte1.FieldByName('APECASCOB').AsString)+')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      DM1.EnviarSMS(DM1.cdsReporte.FieldByName('CELULAR').AsString, xMensaje);
      xsql:='UPDATE DB2ADMIN.PRE_REG_SMS_HIS SET  FLGENVIO = ''1'', FECHORENVSMS=SYSDATE'
      +' WHERE NUMTEL = '''+Trim(DM1.cdsReporte1.FieldByName('CELULAR').AsString)+''' AND NVL(FLGENVIO,''0'')=''0'' ';
      DM1.DCOM1.AppServer.EjecutaSQL(xsql);
      DM1.cdsReporte.Next;
   End;

end;

procedure TFexpSMSEMAIL.btncerrarClick(Sender: TObject);
begin
   Close;
end;


procedure TFexpSMSEMAIL.Button1Click(Sender: TObject);
begin
   DM1.cdsQry.Close;
   pnlHistMSM.Visible := False;
   grbdetalle.Enabled := True;
end;

procedure TFexpSMSEMAIL.btnmuetextocerrarClick(Sender: TObject);
begin
   pnltextoaenviar.Visible := False;
end;

procedure TFexpSMSEMAIL.dbgExportaDblClick(Sender: TObject);
Var xlongitud :Integer;
begin
   edtmovil.Text := DM1.cdsReporte.FieldByName('CELULAR').AsString;
   edtnombre.Text := DM1.cdsReporte.FieldByName('NOMBRE').AsString;
   metexto.Text  := DM1.cdsReporte.FieldByName('TEXTO').AsString;
   xlongitud := Length(Trim(DM1.cdsReporte.FieldByName('TEXTO').AsString));
   edtcartexto.Text := IntToStr(xlongitud);
   pnltextoaenviar.Visible := True;

   pnltextoaenviar.Top := 104;
   pnltextoaenviar.Left := 176;

end;




procedure TFexpSMSEMAIL.dbgExportaCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if rgtipo.ItemIndex=0 then
  begin
     If Length(Trim(DM1.cdsReporte.FieldByName('TEXTO').AsString)) >  160 Then
        AFont.Color :=  clRed;
  end;      
end;

procedure TFexpSMSEMAIL.BitBtn1Click(Sender: TObject);
Var xSql:String;
begin
   xSql := 'SELECT ME1, ME2, ME3, ME4 FROM PRE_CODIGO_SMS';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   ME1.Text := DM1.cdsQry.FieldByName('ME1').AsString;
   ME2.Text := DM1.cdsQry.FieldByName('ME2').AsString;
   ME3.Text := DM1.cdsQry.FieldByName('ME3').AsString;
   ME4.Text := DM1.cdsQry.FieldByName('ME4').AsString;
   pnleditaSMS.Visible := True;
   grbdetalle.Enabled := False;
   rgtipo.Enabled := False;
   rgvalido.Enabled := False;

   pnleditaSMS.Top := 176;
   pnleditaSMS.Left := 32;
   actcaracter;

end;

procedure TFexpSMSEMAIL.btneditaSMSsalirClick(Sender: TObject);
begin
   pnleditaSMS.Visible := False;
   grbdetalle.Enabled := True;
   rgtipo.Enabled := True;
   rgvalido.Enabled := True;
end;

procedure TFexpSMSEMAIL.btneditaSMSModificarClick(Sender: TObject);
Var xSql:String;
begin
   If MessageDlg('¿Seguro de actualizar el mensaje de envio SMS?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE DB2ADMIN.PRE_CODIGO_SMS SET'
      +' ME1 = '+QuotedStr(ME1.Text)+', ME2 = '+QuotedStr(ME2.Text)+', ME3 = '+QuotedStr(ME3.Text)+', ME4 = '+QuotedStr(ME4.Text);
      DM1.DCOM1.AppServer.EjecutaSQL(xsql);
      MessageDlg('El mensaje SMS ha sido actualizado.',mtConfirmation, [mbOk], 0);
   End;
end;

procedure TFexpSMSEMAIL.actcaracter;
begin
   ST1.Caption := IntToStr(length(Trim(ME1.Text)));
   ST2.Caption := IntToStr(length(Trim(ME2.Text)));
   ST3.Caption := IntToStr(length(Trim(ME3.Text)));
   ST4.Caption := IntToStr(length(Trim(ME4.Text)));
   STTOTAL.Caption :=   IntToStr(length(Trim(ME1.Text))+length(Trim(ME2.Text))+length(Trim(ME3.Text))+length(Trim(ME4.Text)));

end;

procedure TFexpSMSEMAIL.ME1Change(Sender: TObject);
begin
   actcaracter;
end;

End.
