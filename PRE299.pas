unit PRE299;
// Inicio Uso Estándares : 01/08/2011
// Unidad                : Previsión Social
// Formulario            : FFecCargo
// Fecha de Creación     : 20/09/2011
// Autor                 : Hugo Noriega
// Objetivo              : Mantenimiento de Hoja de Cargo
// Actualizaciones
// HPC_201607_PRE        : Creación del Formulario
// HPC_201810_PRE        : Se añade pregunta de grabación en la hoja de cargo y modificación del evento en la
//                         impresión de hoja de cargo
// PRE_202301_HPC        : Se añade mensaje que es tomado de un registro de la base de datos.
// PRE_202401_HPC        : Se añade tipo y tamaño de letra al reporte de hoja de cargo, se añade el procedimiento de impresión ok
//                         al momento de grabar nueva hoja de cargo. 

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, wwdbdatetimepicker, wwdblook,
  Wwdbdlg, ppBands, ppCtrls, jpeg, ppPrnabl, ppClass, ppCache, ppComm,
  ppRelatv, ppProd, ppReport, ppStrtch, ppRichTx, ppMemo, ppVar,
  ppParameter;

type
  TFFecCargo = class(TForm)
    btnCerrar: TBitBtn;
    btnGrabaHojaCargo: TBitBtn;
    Label4: TLabel;
    pprHojaCargoExp: TppReport;
    pnlCab: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dblcdUsuario: TwwDBLookupComboDlg;
    dtpFecha: TwwDBDateTimePicker;
    PanelAso: TPanel;
    meAsociado: TMaskEdit;
    Label5: TLabel;
    PanelOfi: TPanel;
    meOficina: TMaskEdit;
    PanelUsu: TPanel;
    meUsuario: TMaskEdit;
    btnAnulaHojaCargo: TBitBtn;
    Label6: TLabel;
    Panel1: TPanel;
    meCargo: TMaskEdit;
    lblFechaHora: TLabel;
    ppParameterList1: TppParameterList;
    ppHeaderBand4: TppHeaderBand;
    ppImage3: TppImage;
    ppLabel190: TppLabel;
    ppLblTitular: TppLabel;
    pplblDNI: TppLabel;
    pplblTelefonos: TppLabel;
    pplblCorreo: TppLabel;
    pplblUsuario: TppLabel;
    pplblOficina: TppLabel;
    ppLabel208: TppLabel;
    ppLabel167: TppLabel;
    ppLabel168: TppLabel;
    ppLabel184: TppLabel;
    ppLabel188: TppLabel;
    ppLabel189: TppLabel;
    ppLine14: TppLine;
    ppLabel195: TppLabel;
    ppLabel169: TppLabel;
    pplFCargo: TppLabel;
    ppLabel192: TppLabel;
    ppLabel202: TppLabel;
    ppLabel205: TppLabel;
    ppLabel207: TppLabel;
    ppLabel210: TppLabel;
    ppLabel211: TppLabel;
    // PRE_202301_HPC: Se retira componente memo enriquecido.
    // pprttexto: TppRichText;
    ppSystemVariable2: TppSystemVariable;
    pplusuario: TppLabel;
    ppLabel213: TppLabel;
    pptipobeneficio: TppLabel;
    ppLabel191: TppLabel;
    ppDetailBand6: TppDetailBand;
    ppFooterBand2: TppFooterBand;
    // PRE_202301_HPC: Se añade componente memo simple.    
    ppMemo1: TppMemo;
    procedure btnGrabaHojaCargoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnCerrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dblcdUsuarioChange(Sender: TObject);
    procedure btnAnulaHojaCargoClick(Sender: TObject);
 //Inicio HPC_201810_PRE
 //Se añade pregunta de grabación en la hoja de cargo y modificación del evento en laimpresión de hoja de cargo
 // procedure pprHojaCargoExpPreviewFormCreate(Sender: TObject);
    procedure pprHojaCargoExpPrintingComplete(Sender: TObject);
 //Final HPC_201810_PRE
  private
    { Private declarations }
    procedure fn_muestra_msj_hoja_cargo_exp(psAsoid : string);
  public
    { Public declarations }
    sExpedienteBen : String;
    Flag_Anular : String;
    dFechaExp : tDate ;
  end;

var
  FFecCargo: TFFecCargo;

implementation

uses PREDM, DB, PRE235;

{$R *.dfm}

procedure TFFecCargo.btnGrabaHojaCargoClick(Sender: TObject);
var
   xSql, xsSql: String;
   xsCODCAREXP: String;
   xtexto: String;
begin
   If dtpFecha.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha de recepción no puede ser mayor al día de hoy.', mtError, [mbOk], 0);
      dtpFecha.Text := '';
      dtpFecha.SetFocus;
      Exit;
   End;
   If Length((meUsuario.Text)) <= 0 Then
   Begin
      MessageDlg('Debe Registra el Usuario que registro la Hoja de Cargo', mtError, [mbOk], 0);
      dblcdUsuario.SetFocus;
      Exit;
   End;
   If Length((meOficina.Text)) <= 0 Then
   Begin
      MessageDlg('El Usuario no esta asignado a una Oficina', mtError, [mbOk], 0);
      dblcdUsuario.SetFocus;
      Exit;
   End;
   If dFechaExp > 0 Then
      If dFechaExp < dtpFecha.Date Then
      Begin
         MessageDlg('Fecha de recepción no puede ser menor a la fecha de la Hoja de Cargo ('
                 +dtpFecha.Text+').' , mtError, [mbOk], 0);
         Exit;
      End;
   // Inicio: HPC_201810_PRE
   // Se confirma la grabación de la hoja de cargo
   If MessageDlg('¿Confirmar grabación de hoja de Cargo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xsSql:='SELECT DB2ADMIN.PCK_PRE_CARGO_EXPEDIENTE.SF_PRE_OBTIENE_CODIGO_PENDIENT '
        + ' (' + QuotedStr(DM1.cdsQry27.FieldByName('OFDESID').AsString) + ', ' + QuotedStr(dblcdUsuario.Text) + ', '
        +        QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ', '
        +       'TO_DATE(' + QuotedStr(dtpFecha.Text) + ',''DD/MM/YYYY'') ) CODCAREXP '
        + '  FROM DUAL ';
      DM1.cdsQry5.Close;
      DM1.cdsQry5.DataRequest(xsSql);
      DM1.cdsQry5.Open;
      // Inicio: PRE_202401_HPC
      // Se añade el procedimiento para guardar que la hoja de cargo fue impresa al momento de grabar una hoja de cargo que viene de una anulación.
      If DM1.xanulahojacargo = DM1.cdsAsociado.FieldByName('ASOID').AsString Then
         pprHojaCargoExpPrintingComplete(Self);
      DM1.xanulahojacargo := '';
      // Fin: PRE_202401_HPC
      If DM1.cdsQry5.FieldByName('CODCAREXP').AsString = 'NULL' Then
      Begin
         MessageDlg('Solo se pueden crear Hojas de Cargo para asociado del tipo ''DO'' y ''CE'' ', mtError, [mbOk], 0);
         Exit;
      End;
      // Inicio: PRE_202401_HPC
      // Se añade datos del expediente a la hoja de cargo
      If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '01' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString = '0004' Then xtexto := 'Por limite de edad';
         If DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString <> '0004' Then xtexto := 'Otros retiros';
      End
      Else xtexto := '';
      xSql := 'UPDATE PRE_CARGO_EXPEDIENTE_MOV SET PVSTIPBEN = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString)+', USUREGTIPBE = '+QuotedStr(DM1.wUsuario)
      +', FECREGTIPBE = SYSDATE, TIPORETIRO = '+QuotedStr(xtexto)+' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND CODCAREXPEST = ''PENDIENTE''';
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Fin: PRE_202401_HPC
      If sExpedienteBen <> '' Then
      Begin
         xsCODCAREXP := DM1.cdsQry5.fieldbyname('CODCAREXP').AsString;
         xsSql:='UPDATE DB2ADMIN.PVS301 SET CODCAREXP='''+xsCODCAREXP+''' '
           + 'WHERE ASOID='''+DM1.cdsAsociado.FieldByName('ASOID').AsString+''' '
           +  ' and PVSEXPNRO='''+sExpedienteBen+'''';
         DM1.DCOM1.AppServer.EjecutaSQL(xsSql);
      End;
      xsSql := 'SELECT A.OFDESID, A.CODCAREXP, SUBSTR(A.CODCAREXP, 1, 4) ANHO, SUBSTR(A.CODCAREXP,5,8) CORRELATIVO, B.ASOAPENOM, B.ASODNI,'
      +' B.ASOTELF1||'' / ''||B.ASOTELF2 TELEFONOS, B.ASOEMAIL, TO_CHAR(A.FECREG,''DD/MM/YYYY HH24:MI:SS'') FECHA_HORA,'
      +' UPPER(NVL(D.USERNOM, A.USERID)) USUARIO, C.OFDESNOM, A.PVSTIPBEN, A.TIPORETIRO, F.BENEFDES FROM'
      +' PRE_CARGO_EXPEDIENTE_MOV A, APO201 B, APO110 C, TGE006 D, PVS301 E, TGE186 F'
      +' WHERE A.CODCAREXP = '+QuotedStr(DM1.cdsQry5.FieldByName('CODCAREXP').AsString)+' AND A.CODCAREXPEST = ''PENDIENTE'''
      +' AND A.ASOID = B.ASOID AND D.OFDESID = C.OFDESID AND A.USERID = D.USERID(+)'
      +' AND A.ASOID = E.ASOID AND E.PVSESTADO NOT IN (''04'',''13'') AND E.PVSTIPBEN = F.TIPBENEF';
      DM1.cdsQry4.Close;
      DM1.cdsQry4.DataRequest(xsSql);
      DM1.cdsQry4.Open;
      IF DM1.cdsQry4.RecordCount = 1 THEN
      BEGIN
         ppLabel190.Text     := 'CARGO DE RECEPCION DE EXPEDIENTE DE BENEFICIOS Nº '+DM1.cdsQry4.FieldByName('ANHO').AsString+'-'
         +DM1.cdsQry4.FieldByName('CORRELATIVO').AsString+'-PS';
         ppLblTitular.Text   := DM1.cdsQry4.FieldByName('ASOAPENOM').AsString;
         pplblDNI.Text       := DM1.cdsQry4.FieldByName('ASODNI').AsString;
         pplblTelefonos.Text := DM1.cdsQry4.FieldByName('TELEFONOS').AsString;
         pplblCorreo.Text    := DM1.cdsQry4.FieldByName('ASOEMAIL').AsString;

         If DM1.cdsQry4.FieldByName('PVSTIPBEN').AsString = '01' Then
            xSql := 'SELECT CODIGO, TITULO, MENSAJE, CORREO, WHATSAPP, TIPO_LETRA, TAMA_LETRA  FROM DB2ADMIN.PVS_EDICION_MENSAJE WHERE CODIGO = ''01'''
         Else
            xSql := 'SELECT CODIGO, TITULO, MENSAJE, CORREO, WHATSAPP, TIPO_LETRA, TAMA_LETRA  FROM DB2ADMIN.PVS_EDICION_MENSAJE WHERE CODIGO = ''02''';
         DM1.cdsQry1.Close;
         DM1.cdsQry1.DataRequest(xSql);
         DM1.cdsQry1.Open;
         ppMemo1.Text := DM1.cdsQry1.FieldByName('MENSAJE').AsString;
         ppMemo1.Font.Name := DM1.cdsQry1.FieldByName('TIPO_LETRA').AsString;
         ppMemo1.Font.size := DM1.cdsQry1.FieldByName('TAMA_LETRA').AsInteger;
         pplFCargo.Text      := dtpFecha.Text;
         pplblUsuario.Text   := DM1.cdsQry4.FieldByName('USUARIO').AsString;
         pplblOficina.Text   := DM1.cdsQry4.FieldByName('OFDESNOM').AsString;
         pptipobeneficio.Text := DM1.cdsQry4.FieldByName('BENEFDES').AsString;
         If Trim(DM1.cdsQry4.FieldByName('TIPORETIRO').AsString) <> '' Then
            pptipobeneficio.Text := pptipobeneficio.Text + ' - ' + DM1.cdsQry4.FieldByName('TIPORETIRO').AsString;
         pplusuario.Text :=  DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario);
         xsSql := 'SELECT FECHA, USERID FROM (SELECT B.FECHA, B.USERID ,DENSE_RANK() OVER(PARTITION BY A.CODCAREXP ORDER BY B.NUMIMP DESC) DNRK'
         +' FROM PRE_CARGO_EXPEDIENTE_MOV A, PRE_CARGO_EXPEDIENTE_IMP_MAE B'
         +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND A.CODCAREXPEST = ''PENDIENTE'' AND A.CODCAREXP = B.CODCAREXP)'
         +' WHERE DNRK = 1';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xsSql);
         DM1.cdsQry.Open;
         pprHojaCargoExp.Print;
      END
      ELSE
      BEGIN
         MessageDlg('No existe un registro de la hoja de cargo en la base de datos!', mtInformation, [mbOk], 0);
      END;
      fn_muestra_msj_hoja_cargo_exp(DM1.cdsAsociado.FieldByName('ASOID').AsString);
      meCargo.Text:= DM1.cdsQry5.FieldByName('CODCAREXP').AsString;
      btnGrabaHojaCargo.Enabled:=False;
      pnlCab.Enabled:=False;
   End;
   // Fin: HPC_201810_PRE
end;

// MUESTRA MENSAJE DE HOJA DE CARGO DE EXPEDIENTE
procedure TFFecCargo.fn_muestra_msj_hoja_cargo_exp(psAsoid : string);
var xsSql : string;
begin
   xsSql := 'SELECT A.FECHA FECHA_HORA, NVL(B.USERNOM, A.USERID) USUARIO FROM'
   +' (SELECT B.FECHA, B.USERID ,DENSE_RANK() OVER(PARTITION BY A.CODCAREXP ORDER BY B.NUMIMP DESC) DNRK'
   +' FROM PRE_CARGO_EXPEDIENTE_MOV A, PRE_CARGO_EXPEDIENTE_IMP_MAE B'
   +' WHERE A.ASOID = '+QuotedStr(psAsoid)+' AND A.CODCAREXPEST = ''PENDIENTE'' AND A.CODCAREXP = B.CODCAREXP) A, TGE006 B'
   +' WHERE A.USERID = B.USERID AND A.DNRK = 1';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xsSql);
   DM1.cdsQry.Open;
end;


procedure TFFecCargo.FormActivate(Sender: TObject);
var
  xSQL : String;
begin

  xSQL := 'SELECT * FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
  DM1.cdsAsociado.Close;
  DM1.cdsAsociado.DataRequest(xSQL);
  DM1.cdsAsociado.Open;

  meAsociado.Text := DM1.cdsAsociado.FieldByName('ASOAPENOM').AsString;
  xSQL:= 'SELECT distinct B.USERID, C.USERNOM, C.OFDESID, D.OFDESNOM '
       +  ' FROM TGE001 A, '
       +       ' TGE007 B, '
       +       ' TGE006 C, '
       +       ' APO110 D  '
       + ' WHERE A.MODULOID IN (''PRE'',''ASO'') AND A.TIPO=''0'' '
       +   ' AND A.GRUPOID=B.GRUPOID '
       +   ' AND B.USERID=C.USERID '
       +   ' AND C.OFDESID=D.OFDESID ';
  DM1.cdsQry27.Close;
  DM1.cdsQry27.DataRequest( xSQL );
  DM1.cdsQry27.Open;

  dblcdUsuario.LookupTable:=DM1.cdsQry27;
  dblcdUsuario.LookupField:='USERID';


  dblcdUsuario.Selected.Clear;
  dblcdUsuario.Selected.Add('USERID'#9'15'#9'Usuario'#9#9);
  dblcdUsuario.Selected.Add('USERNOM'#9'30'#9'Nombre de usuario'#9#9);
  dblcdUsuario.Selected.Add('OFDESID'#9'08'#9'Oficina'#9#9);
  dblcdUsuario.Selected.Add('OFDESNOM'#9'25'#9'Nombre de Oficina'#9#9);

  pnlCab.Enabled:=True;

  xSQL:='SELECT A.CODCAREXP, B.USERID, B.FECHA '
       + ' FROM PRE_CARGO_EXPEDIENTE_MOV A, PRE_CARGO_EXPEDIENTE_EST_MOV B '
       +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
       +  ' AND A.CODCAREXPEST = ''PENDIENTE'' '
       +  ' AND A.CODCAREXP=B.CODCAREXP(+) '
       + ' order by B.FECREG';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest( xSQL );
  DM1.cdsQry.Open;
  if DM1.cdsQry.RecordCount>0 then
  begin
     dtpFecha.Date :=  StrToDate(Copy(DM1.cdsQry.FieldByName('FECHA').AsString,1,10));
     if Length(trim(DM1.cdsQry.FieldByName('FECHA').AsString))>10 then
        lblFechaHora.Caption:=DM1.cdsQry.FieldByName('FECHA').AsString
     else
        lblFechaHora.Caption:='';
     DM1.cdsQry27.Locate('UserId',DM1.cdsQry.FieldByName('USERID').AsString,[]);
     dblcdUsuario.Text := DM1.cdsQry.FieldByName('USERID').AsString;
     meCargo.Text := DM1.cdsQry.FieldByName('CODCAREXP').AsString;
     btnGrabaHojaCargo.Visible:=False;
     if Flag_Anular='S'then
        btnAnulaHojaCargo.Visible:=True
     else
        btnAnulaHojaCargo.Visible:=False;
     pnlCab.Enabled:=False;
  end
  else
  begin
     pnlCab.Enabled:=True;
     lblFechaHora.Caption:='';
     btnGrabaHojaCargo.Visible:=True;
     btnAnulaHojaCargo.Visible:=False;
     dtpFecha.Date := Date;
  end;

   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnGrabaHojaCargo') <> 'OK' Then
   Begin
      pnlCab.Enabled := False;
      btnGrabaHojaCargo.Enabled := False;
   End;

   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnAnulaHojaCargo') <> 'OK' Then
   Begin
      pnlCab.Enabled := False;
      btnAnulaHojaCargo.Enabled := False;
   End;



end;

procedure TFFecCargo.btnCerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFFecCargo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM1.cdsQry27.Close;
end;

procedure TFFecCargo.dblcdUsuarioChange(Sender: TObject);
Var xSql:String;
begin
   xSql := 'select A.USERID, A.USERNOM, A.OFDESID, B.OFDESNOM from TGE006 A, APO110 B WHERE A.USERID = '+QuotedStr(dblcdUsuario.Text)
   +' AND A.OFDESID = B.OFDESID';
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSql);
   DM1.cdsQry1.Open;
   If DM1.cdsQry1.RecordCount > 0 Then
   Begin
      meUsuario.Text := DM1.cdsQry1.FieldByName('USERNOM').AsString;
      meOficina.Text := DM1.cdsQry1.FieldByName('OFDESNOM').AsString;
   End
   Else
   Begin
      meUsuario.Text := dblcdUsuario.Text;
      meOficina.Text := '';
   End;

end;

procedure TFFecCargo.btnAnulaHojaCargoClick(Sender: TObject);
var
  xSQL, sCODCAREXP : String;
begin
  If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnAnulaHojCargo') <> 'OK' Then
  Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
  End;
  If MessageDlg('¿ Seguro de Anular la Hoja de Cargo ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
  Begin
    sCODCAREXP := meCargo.Text;
    DM1.xanulahojacargo := DM1.cdsAsociado.FieldByName('ASOID').AsString;
    xSQL := 'UPDATE DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV SET CODCAREXPEST = ''ANULADA'' WHERE CODCAREXP = '+QuotedStr(sCODCAREXP);
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Execute;
    xSQL:='DELETE FROM DB2ADMIN.PRE_CARGO_EXPEDIENTE_IMP_MAE A WHERE CODCAREXP = '+QuotedStr(sCODCAREXP);
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Execute;
    xSQL:='UPDATE DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV SET CODCAREXPEST = ''ANULADA'' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Execute;
    MessageDlg('Fecha de Cargo Anulada', mtInformation, [mbOk], 0);
    Close;
  End;
end;

procedure TFFecCargo.pprHojaCargoExpPrintingComplete(Sender: TObject);
Var
   xsSql:String;
begin
   xsSql :=
      'BEGIN DB2ADMIN.PCK_PRE_CARGO_EXPEDIENTE.SP_PRE_GUARDA_IMPRESION(''S'', ' + QuotedStr(DM1.cdsQry5.FieldByName('CODCAREXP').AsString) + ', ' + QuotedStr(DM1.wUsuario) + '); END;';
   DM1.DCOM1.AppServer.EjecutaSql(xsSQL);
   xsSql := 'SELECT FECHA, USERID FROM (SELECT B.FECHA, B.USERID ,DENSE_RANK() OVER(PARTITION BY A.CODCAREXP ORDER BY B.NUMIMP DESC) DNRK'
   +' FROM PRE_CARGO_EXPEDIENTE_MOV A, PRE_CARGO_EXPEDIENTE_IMP_MAE B'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND A.CODCAREXPEST = ''PENDIENTE'' AND A.CODCAREXP = B.CODCAREXP)'
   +' WHERE DNRK = 1';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xsSql);
   DM1.cdsQry.Open;
end;
//Final HPC_201810_PRE
end.
