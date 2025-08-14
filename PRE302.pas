// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE302
// Formulario           : Frephojcar
// Fecha de Creación    : 13/11/2017
// Autor                : Isaac Revilla
// Objetivo             : Reporte hojas de cargo
// HPC_201709_PRE : Creación
// HPC_201810_PRE : Se modifica el boton procesar. La busqueda de la fecha debe ser solo por fecha sin 
// incluir la hora. 
// PRE_202301_HPC : Se modifica reporte de detalle y resumen de hoja de cargo. Se añade busqueda por tipo de solicitud.  
//                  Se añaden columnas de tipo de solicitud, tipo de retiro, saldo cuenta individual,
//                  Saldo de crédito, monto promedio de la liquidació; total de los ultimas 3 columnas.
//                  etiqueta para mostrar la cantidad de registros del grid.
// PRE_202302_HPC : Se añaden columnas para el monto del fondo solidario
// PRE_202304_HPC : Se añaden columnas de monto liquidado y monto pagado
unit PRE302;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, Wwdbdlg, ExtCtrls,
  Mask, wwdblook, wwdbdatetimepicker, db, DBGrids;

type
  TFrephojcar = class(TForm)
    gbfecha: TGroupBox;
    lblfechainicial: TLabel;
    lblfechafinal: TLabel;
    dtpfecinicio: TwwDBDateTimePicker;
    dtpfecfinal: TwwDBDateTimePicker;
    gbdepofi: TGroupBox;
    lbldepartamento: TLabel;
    lbloficina: TLabel;
    dblcdptoid: TwwDBLookupCombo;
    dblcdofid: TwwDBLookupCombo;
    pnldesdpto: TPanel;
    medesdpto: TMaskEdit;
    pnldescoficina: TPanel;
    edtOficina: TMaskEdit;
    gbusuario: TGroupBox;
    lbldescmensusuario: TLabel;
    dblcdusuario: TwwDBLookupComboDlg;
    edtnomusu: TEdit;
    rgtipexp: TRadioGroup;
    btnprocesar: TBitBtn;
    dbghojcar: TwwDBGrid;
    btnimprimir: TBitBtn;
    btnaexcel: TBitBtn;
    btncerrar: TBitBtn;
    gbsolbeneficio: TGroupBox;
    lbldescmensolicitud: TLabel;
    dblcdtipbenef: TwwDBLookupComboDlg;
    edtdestiposolicitud: TEdit;
    gbcantidadregistros: TGroupBox;
    edtcantidad: TEdit;
    lblcantidadregistros: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure dblcdptoidExit(Sender: TObject);
    procedure dblcdofidExit(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnprocesarClick(Sender: TObject);
    procedure dblcdusuarioExit(Sender: TObject);
    procedure rgtipexpClick(Sender: TObject);
    procedure rgestexpClick(Sender: TObject);
    procedure rgforsolbenClick(Sender: TObject);
    procedure dblcdusuarioChange(Sender: TObject);
    procedure dtpfecfinalChange(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure dblcdtipbenefExit(Sender: TObject);
    procedure dblcdtipbenefChange(Sender: TObject);
    procedure dtpfecinicioChange(Sender: TObject);
    procedure dblcdptoidChange(Sender: TObject);
    procedure dblcdofidChange(Sender: TObject);
    procedure dbghojcarTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure limpia;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frephojcar: TFrephojcar;

implementation

uses PREDM;

{$R *.dfm}

procedure TFrephojcar.FormActivate(Sender: TObject);
Var xSql:String;
begin
   limpia;

   xSql := 'SELECT TIPBENEF, BENEFDES FROM TGE186 WHERE TIPBENEF IN (''01'',''02'',''03'')';
   DM1.cdsTipBenef.Close;
   DM1.cdsTipBenef.DataRequest(xSql);
   DM1.cdsTipBenef.Open;
   dblcdtipbenef.Selected.Clear;
   dblcdtipbenef.Selected.Add('TIPBENEF'#9'2'#9'Código'#9#9);
   dblcdtipbenef.Selected.Add('BENEFDES'#9'25'#9'Descripción beneficio'#9#9);

   xSql := 'SELECT DPTOID, DPTODES FROM APO158 WHERE DPTOID IS NOT NULL ORDER BY DPTOID';
   DM1.cdsDpto.Close;
   DM1.cdsDpto.DataRequest(xSql);
   DM1.cdsDpto.Open;
   dblcdptoid.Selected.Clear;
   dblcdptoid.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
   dblcdptoid.Selected.Add('DPTODES'#9'25'#9'Nombre del departamento'#9#9);

   xSql := 'SELECT USERID, USERNOM FROM USERTABLE';
   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;
   dblcdusuario.Selected.Clear;
   dblcdusuario.Selected.Add('USERID'#9'15'#9'Código'#9#9);
   dblcdusuario.Selected.Add('USERNOM'#9'25'#9'Nombre del Usuario'#9#9);

   btnaexcel.Enabled := False;
   btnimprimir.Enabled := False;
   dtpfecinicio.SetFocus;
end;

procedure TFrephojcar.dblcdptoidExit(Sender: TObject);
Var xSql:String;
begin
   If dblcdptoid.Text = '' Then
   Begin
      medesdpto.Text := '';
      dblcdofid.Text := '';
      edtOficina.Text := '';
   End;
   If Length(dblcdptoid.Text) = 2 then
   Begin
      If DM1.cdsDpto.Locate('DPTOID', dblcdptoid.Text, []) Then
      Begin
         medesdpto.Text := DM1.cdsDpto.FieldByName('DPTODES').AsString;
         dblcdofid.Text := '';
         edtOficina.Text := '';
      End
      Else
      Begin
         MessageDlg('Código de departamento no valido', mtInformation, [mbOk], 0);
         dblcdptoid.Text := '';
         medesdpto.Text := '';
         dblcdofid.Text := '';
         edtOficina.Text := '';
         dblcdptoid.SetFocus;
         Exit;
      End;
   End;
   xSql := 'SELECT OFDESID, OFDESNOM FROM APO110 WHERE DPTOID = '+QuotedStr(dblcdptoid.Text);
   DM1.cdsOfDes.Close;
   DM1.cdsOfDes.DataRequest(xSql);
   DM1.cdsOfDes.Open;
   dblcdofid.Selected.Clear;
   dblcdofid.Selected.Add('OFDESID'#9'2'#9'Código oficina');
   dblcdofid.Selected.Add('OFDESNOM'#9'20'#9'Descripción oficina');
end;

procedure TFrephojcar.dblcdofidExit(Sender: TObject);
begin
  If dblcdofid.Text = '' Then
     edtOficina.Text := '';
  If Length(dblcdofid.Text) = 2 Then
  Begin
     If DM1.cdsOfDes.Locate('OFDESID', dblcdofid.Text, []) Then
     Begin
        edtOficina.Text := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
     End
     Else
     Begin
      MessageDlg('Código de oficina no valido', mtInformation, [mbOk], 0);
      dblcdofid.Text := '';
      edtOficina.Text := '';
      dblcdofid.SetFocus;
     End;
  End;
end;

procedure TFrephojcar.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFrephojcar.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   end;
end;

procedure TFrephojcar.btnprocesarClick(Sender: TObject);
Var xSql, xmesact, xmesant:String;
    xsalcre, xsalctaind, xsalfsc: Double;
    xtsalcre, xtsalctaind, xtsalfsc: Double;
    xcantidad:Integer;
    xcanhojcaract, xcanhojcarsinexp, xcanhojcarconexpsliq, xcanhojcarconexpcliq, xcanhojcaranu:Double;
    xmontoliquidacion, xmontopagado :Double;
begin
   If Trim(dtpfecinicio.Text) = '' Then
   Begin
     MessageDlg('Ingrese la fecha inicial', mtInformation, [mbOk], 0);
     dtpfecinicio.SetFocus;
     Exit;
   End;
   If Trim(dtpfecfinal.Text) = '' Then
   Begin
     MessageDlg('Ingrese la fecha final', mtInformation, [mbOk], 0);
     dtpfecfinal.SetFocus;
     Exit;
   End;
   If dtpfecinicio.Date > dtpfecfinal.Date Then
   Begin
     MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final', mtInformation, [mbOk], 0);
     dtpfecinicio.SetFocus;
     Exit;
   End;
   If rgtipexp.ItemIndex = -1 Then
   Begin
     MessageDlg('Seleccione el tipo de reporte', mtInformation, [mbOk], 0);
     dtpfecinicio.SetFocus;
     Exit;
   End;
   If (Trim(dblcdptoid.Text) <> '') And (Trim(dblcdofid.Text) = '') Then
   Begin
      MessageDlg('Debe seleccionar la oficina de origen', mtInformation, [mbOk], 0);
      dblcdofid.SetFocus;
      Exit;
   End;
   Screen.Cursor := crHourGlass;
   If rgtipexp.ItemIndex = 0 Then
   Begin
      xSql := 'SELECT ROWNUM NUMERO_REGISTRO,'
      +'CASE WHEN J.TIPOCANALDES IS NULL THEN ''PRESENCIAL'' ELSE J.TIPOCANALDES END TIPOCANALDES,'
      +' B.ASOID, A.CODCAREXP NUMERO_CARGO_EXPED, TRUNC(A.FECHA) FECHA_CARGO_EXPED, A.USERID USUARIO_CARGO_EXPED,'
      +' E.OFDESNOM DESC_OFICINA_HOJA_CARGO, C.FECRECEXP FECHA_RECEP_EXPEDIENTE, D.BENEFDES DESC_BENEFICIO, H.PVSESTDES ESTADO_EXPEDIENTE,'
      +' CASE WHEN C.FORSOLBEN = ''S'' THEN ''SOLICITUD'' WHEN C.FORSOLBEN = ''O'' THEN ''OFICIO'' END ORIGEN_EXPEDIENTE,'
      +' C.USUARIO USUARIO_EXPEDIENTE, F.ASODNI DNI_ASOCIADO, F.ASOAPENOMDNI APELLIDOS_Y_NOMBRE_ASOCIADO,'
      +' C.PVSLBENNR NUMERO_BENEFICIO, G.PVSLFECBE FECHA_LIQUIDACION, G.MONLIQBEN MONTO_LIQUIDACION, G.MONPAG MONTO_PAGADO, G.USUARIO USUARIO_QUE_LIQUIDA, B.TIPORETIRO, I.BENEFDES,'
      +' 0.00 SALDO_CTAIND, 0.00 SALDO_CREDITO, 0.00 SALDO_FSC, 0.00 MON_PAG, '
      +' G.FEC_APRUE, K.FECDESOFICAJ'
      +' FROM'
      +' PRE_CARGO_EXPEDIENTE_EST_MOV A, PRE_CARGO_EXPEDIENTE_MOV B,'
      +' (SELECT ASOID, CODCAREXP, PVSLBENNR, PVSESTADO, PVSTIPBEN, USUARIO, FORSOLBEN, FECRECEXP, TIPOCANALCOD FROM PVS301 WHERE PVSESTADO NOT IN (''04'',''13'')) C,'
      +' TGE186 D, APO110 E, APO201 F,'
      +' (SELECT ASOID, PVSLBENNR, PVSLFECBE, USUARIO, MONLIQBEN, MONPAG, TRUNC(FEC_APRUE) FEC_APRUE FROM PVS306 WHERE PVSESTLIQ NOT IN (''04'',''13'')) G,'
      +' PVS102 H, TGE186 I, CRE_TIPO_CANAL_MAE J,'
      +' (SELECT A.PVSLBENNR, MAX(TRUNC(B.FECDESOFICAJ)) FECDESOFICAJ FROM PVS307 A, PVS203 B WHERE A.PVSLAGRID = ''FPG'' AND A.FLGVOUCHER = ''N'' AND A.PVSLNOFC = B.NOFID GROUP BY A.PVSLBENNR) K'
      +' WHERE TRUNC(A.FECREG) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECREG) <= '+QuotedStr(dtpfecfinal.Text);
      If dblcdusuario.Text <> '' Then
         xSql := xSql + ' AND A.USUREG = '+QuotedStr(dblcdusuario.Text);
      If Trim(dblcdofid.Text) <> '' Then
         xSql := xSql + ' AND B.OFDESID = '+QuotedStr(dblcdofid.Text);
      If Trim(dblcdtipbenef.Text) <> '' Then
         xSql := xSql + ' AND B.PVSTIPBEN = '+QuotedStr(dblcdtipbenef.Text);
      xSql := xSql + ' AND A.CODCAREXPEST <> ''ANULADA'''
      +' AND A.CODCAREXP = B.CODCAREXP AND B.CODCAREXPEST <> ''ANULADA'''
      +' AND B.ASOID = C.ASOID(+) AND B.CODCAREXP = C.CODCAREXP(+)'
      +' AND C.PVSTIPBEN = D.TIPBENEF(+)'
      +' AND B.OFDESID = E.OFDESID(+)'
      +' AND B.ASOID = F.ASOID(+)'
      +' AND C.ASOID = G.ASOID(+) AND C.PVSLBENNR = G.PVSLBENNR(+)'
      +' AND C.PVSESTADO = H.PVSESTDSG(+) AND H.PVSDOC(+) = ''E'''
      +' AND B.PVSTIPBEN = I.TIPBENEF(+)'
      +' AND C.TIPOCANALCOD = J.TIPOCANALCOD(+)'
      +' AND C.PVSLBENNR = K.PVSLBENNR(+)';
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         Screen.Cursor := crDefault;
         limpia;
         MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
         Exit;
      End;
      xtsalcre := 0;
      xtsalctaind := 0;
      xtsalfsc := 0;
      xcantidad := 0;
      xmontoliquidacion := 0;
      xmontopagado := 0;
      xSql := 'SELECT TO_CHAR(SYSDATE,''YYYYMM'') MES_ACT, TO_CHAR(ADD_MONTHS(SYSDATE,-1), ''YYYYMM'') MES_ANT FROM DUAL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xmesact := DM1.cdsQry.FieldByName('MES_ACT').AsString;
      xmesant := DM1.cdsQry.FieldByName('MES_ANT').AsString;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xmontoliquidacion := xmontoliquidacion + DM1.cdsReporte.FieldByName('MONTO_LIQUIDACION').AsFloat;
         xmontopagado := xmontopagado + DM1.cdsReporte.FieldByName('MONTO_PAGADO').AsFloat;
      xcantidad := xcantidad + 1;
         xsalcre := 0;
         xsalctaind := 0;
         xsalfsc := 0;
         xSql := 'BEGIN DB2ADMIN.SP_COB_POLITICA_AMORTIZACION('+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)+',NULL,''1'',''1'',0.00,'+QuotedStr(xmesact)+','+QuotedStr(xmesant)+',NULL); END;';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'SELECT SUM(NVL(SALDO,0)) SALDO FROM DB2ADMIN.COB_POLITICA_CUO_GTT WHERE ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xsalcre := DM1.cdsQry.FieldByName('SALDO').AsFloat;
         xSql := 'SELECT ACUMULADO FROM RES_TEC_1 WHERE ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)
         +' AND PERIODO IN (SELECT MAX(PERIODO) FROM RES_TEC_1 WHERE ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)+')';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xsalctaind := DM1.cdsQry.FieldByName('ACUMULADO').AsFloat;
         xSql := 'SELECT sum(nvl(A.IMP_SAL_FSC,0)) SAL_FSC FROM COB_FSC_DEUDA_FSC_CAB A,COB101 B, CRE113 C'
         +' WHERE A.ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)
         +' AND A.ID_EST_FSC IN (''02'',''27'') AND A.FORPAGID = B.FORPAGOID(+) AND A.ID_EST_FSC = C.ESTID(+)'
         +' AND A.ID_EST_FSC NOT IN (''04'',''13'') AND A.FORPAGID = B.FORPAGOID(+) AND A.ID_EST_FSC = C.ESTID(+)';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xsalfsc :=  DM1.cdsQry.FieldByName('SAL_FSC').AsFloat;
         DM1.cdsReporte.Edit;
         DM1.cdsReporte.FieldByName('SALDO_CREDITO').AsFloat := xsalcre;
         DM1.cdsReporte.FieldByName('SALDO_CTAIND').AsFloat := xsalctaind;
         DM1.cdsReporte.FieldByName('SALDO_FSC').AsFloat := xsalfsc;
         If (xsalcre+xsalfsc) > xsalctaind Then
            DM1.cdsReporte.FieldByName('MON_PAG').AsFloat := 0
         Else
            DM1.cdsReporte.FieldByName('MON_PAG').AsFloat := xsalctaind-xsalcre-xsalfsc;
         xtsalctaind := xtsalctaind + xsalctaind;
         xtsalcre    := xtsalcre    + xsalcre;
         xtsalfsc    := xtsalfsc    + xsalfsc;
         DM1.cdsReporte.Post;
         DM1.cdsReporte.Next;
      End;
      dbghojcar.Selected.Clear;
      dbghojcar.Selected.Add('NUMERO_REGISTRO'#9'6'#9'Número'#9#9);
      dbghojcar.Selected.Add('TIPOCANALDES'#9'13'#9'Canal'#9#9);
      dbghojcar.Selected.Add('NUMERO_CARGO_EXPED'#9'13'#9'Número~hoja de cargo'#9#9);
      dbghojcar.Selected.Add('FECHA_CARGO_EXPED'#9'10'#9'Fecha~hoja de cargo'#9#9);
      dbghojcar.Selected.Add('USUARIO_CARGO_EXPED'#9'10'#9'Usuario~hoja de cargo'#9#9);
      dbghojcar.Selected.Add('DESC_OFICINA_HOJA_CARGO'#9'15'#9'Oficina~hoja de cargo'#9#9);
      dbghojcar.Selected.Add('DNI_ASOCIADO'#9'10'#9'DNI~asociado'#9#9);
      dbghojcar.Selected.Add('APELLIDOS_Y_NOMBRE_ASOCIADO'#9'48'#9'Apellidos y nombre(s) del asociado'#9#9);
      dbghojcar.Selected.Add('FECHA_RECEP_EXPEDIENTE'#9'10'#9'Fecha rececepción~expediente'#9#9);
      dbghojcar.Selected.Add('DESC_BENEFICIO'#9'20'#9'Tipo~expediente'#9#9);
      dbghojcar.Selected.Add('ESTADO_EXPEDIENTE'#9'15'#9'Estado~expediente'#9#9);
      dbghojcar.Selected.Add('ORIGEN_EXPEDIENTE'#9'15'#9'Origen~expediente'#9#9);
      dbghojcar.Selected.Add('USUARIO_EXPEDIENTE'#9'15'#9'Usuario~expediente'#9#9);
      dbghojcar.Selected.Add('NUMERO_BENEFICIO'#9'14'#9'Número~liquidación'#9#9);
      dbghojcar.Selected.Add('FECHA_LIQUIDACION'#9'12'#9'Fecha~liquidación'#9#9);
      dbghojcar.Selected.Add('FEC_APRUE'#9'12'#9'Fecha~aprobación'#9#9);
      dbghojcar.Selected.Add('FECDESOFICAJ'#9'12'#9'Fecha~desembolso'#9#9);
      dbghojcar.Selected.Add('MONTO_LIQUIDACION'#9'12'#9'Monto~liquidación'#9#9);
      dbghojcar.Selected.Add('MONTO_PAGADO'#9'12'#9'Monto~pagado'#9#9);
      dbghojcar.Selected.Add('USUARIO_QUE_LIQUIDA'#9'20'#9'Usuario~liquidación'#9#9);
      dbghojcar.Selected.Add('BENEFDES'#9'20'#9'Tipo~solicitud'#9#9);
      dbghojcar.Selected.Add('TIPORETIRO'#9'25'#9'Tipo~retiro'#9#9);
      dbghojcar.Selected.Add('SALDO_CTAIND'#9'15'#9'Saldo~Cta.Ind.'#9#9);
      dbghojcar.Selected.Add('SALDO_CREDITO'#9'15'#9'Saldo~crédito'#9#9);
      dbghojcar.Selected.Add('SALDO_FSC'#9'15'#9'Saldo~FSC'#9#9);
      dbghojcar.Selected.Add('MON_PAG'#9'15'#9'Pago~aproximado'#9#9);
      dbghojcar.ApplySelected;
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_LIQUIDACION')).DisplayFormat :=  '#,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_PAGADO')).DisplayFormat := '#,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('SALDO_CTAIND')).DisplayFormat :=  '#,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('SALDO_CREDITO')).DisplayFormat := '#,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('SALDO_FSC')).DisplayFormat := '#,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MON_PAG')).DisplayFormat := '#,###,##0.00';
      dbghojcar.ColumnByName('MONTO_LIQUIDACION').FooterValue :=  FormatFloat('###,###.#0',xmontoliquidacion);
      dbghojcar.ColumnByName('MONTO_PAGADO').FooterValue := FormatFloat('###,###.#0',xmontopagado);
      dbghojcar.ColumnByName('SALDO_CTAIND').FooterValue :=  FormatFloat('###,###.#0',xtsalctaind);
      dbghojcar.ColumnByName('SALDO_CREDITO').FooterValue := FormatFloat('###,###.#0',xtsalcre);
      dbghojcar.ColumnByName('SALDO_FSC').FooterValue := FormatFloat('###,###.#0',xtsalfsc);
      dbghojcar.ColumnByName('MON_PAG').FooterValue := FormatFloat('###,###.#0',xtsalctaind-xtsalcre-xtsalfsc);

      edtcantidad.Text :=  IntToStr(xcantidad);
   End;
   If rgtipexp.ItemIndex = 1 Then
   Begin
      xSql := 'SELECT DPTODES DESC_DEPART_ORIGEN , OFDESNOM  DESC_OFICINA_ORIGEN,'
      +' SUM(NVL(CANT_HOJ_CAR_ACT,0)) CANT_HOJ_CAR_ACT, SUM(NVL(CANT_HOJ_CAR_SIN_EXP,0)) CANT_HOJ_CAR_SIN_EXP,'
      +' SUM(NVL(CANT_HOJCAR_C_EXPSLIQ,0)) CANT_HOJCAR_C_EXPSLIQ, SUM(NVL(CANT_HOJCAR_C_EXPCLIQ,0)) CANT_HOJCAR_C_EXPCLIQ,'
      +' SUM(NVL(CANT_HOJ_CAR_ANU,0)) CANT_HOJ_CAR_ANU FROM (SELECT H.DPTOID, H.DPTODES, E.OFDESID, E.OFDESNOM,'
      +' CASE WHEN A.CODCAREXPEST = ''PENDIENTE'' THEN 1 ELSE 0 END CANT_HOJ_CAR_ACT,'
      +' CASE WHEN A.CODCAREXPEST = ''PENDIENTE'' AND C.PVSEXPNRO IS NULL THEN 1 ELSE 0 END CANT_HOJ_CAR_SIN_EXP,'
      +' CASE WHEN A.CODCAREXPEST = ''PENDIENTE'' AND C.PVSEXPNRO IS NOT NULL AND C.PVSLBENNR IS NULL THEN 1 ELSE 0 END CANT_HOJCAR_C_EXPSLIQ,'
      +' CASE WHEN A.CODCAREXPEST = ''PENDIENTE'' AND C.PVSEXPNRO IS NOT NULL AND C.PVSLBENNR IS NOT NULL THEN 1 ELSE 0 END CANT_HOJCAR_C_EXPCLIQ,'
      +' CASE WHEN A.CODCAREXPEST = ''ANULADA'' THEN 1 ELSE 0 END CANT_HOJ_CAR_ANU'
      +' FROM PRE_CARGO_EXPEDIENTE_MOV A, PRE_CARGO_EXPEDIENTE_EST_MOV B, PVS301 C, TGE186 D, APO110 E, APO201 F,'
      +' (SELECT ASOID, PVSLBENNR, PVSLFECBE, USUARIO FROM PVS306 WHERE PVSESTLIQ NOT IN (''04'',''13'')) G, APO158 H, PVS102 I'
      +' WHERE TRUNC(B.FECREG) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(B.FECREG) <= '+QuotedStr(dtpfecfinal.Text);
      If dblcdusuario.Text <> '' Then
         xSql := xSql + ' AND A.USUREG = '+QuotedStr(dblcdusuario.Text);
      If Trim(dblcdofid.Text) <> '' Then
         xSql := xSql + ' AND A.OFDESID = '+QuotedStr(dblcdofid.Text);
      If Trim(dblcdtipbenef.Text) <> '' Then
         xSql := xSql + ' AND A.PVSTIPBEN = '+QuotedStr(dblcdtipbenef.Text);
      xSql := xSql + 'AND A.CODCAREXP = B.CODCAREXP'
      // +' AND B.CODCAREXPEST <> ''ANULADA''
      +' AND B.CODCAREXP = C.CODCAREXP(+) AND C.PVSTIPBEN = D.TIPBENEF(+)'
      +' AND A.OFDESID = E.OFDESID(+) AND A.ASOID = F.ASOID(+)'
      +' AND C.ASOID = G.ASOID(+)'
      +' AND C.PVSLBENNR = G.PVSLBENNR(+) AND E.DPTOID = H.DPTOID(+)'
      +' AND C.PVSESTADO = I.PVSESTDSG(+) AND I.PVSDOC(+) = ''E'')'
      +' GROUP BY DPTODES, OFDESNOM ORDER BY DPTODES, OFDESNOM';
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         Screen.Cursor := crDefault;
         limpia;
         MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
         Exit;
      End;
      xcantidad := 0;
      xcanhojcaract := 0;
      xcanhojcarsinexp := 0;
      xcanhojcarconexpsliq := 0;
      xcanhojcarconexpcliq := 0;
      xcanhojcaranu := 0;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xcantidad := xcantidad  + 1;
         xcanhojcaract := xcanhojcaract + DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_ACT').AsFloat;
         xcanhojcarsinexp := xcanhojcarsinexp + DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_SIN_EXP').AsFloat;
         xcanhojcarconexpsliq := xcanhojcarconexpsliq + DM1.cdsReporte.FieldByName('CANT_HOJCAR_C_EXPSLIQ').AsFloat;
         xcanhojcarconexpcliq := xcanhojcarconexpcliq + DM1.cdsReporte.FieldByName('CANT_HOJCAR_C_EXPCLIQ').AsFloat;
         xcanhojcaranu := xcanhojcaranu + DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_ANU').AsFloat;
         DM1.cdsReporte.Next;
      End;
      dbghojcar.Selected.Clear;
      dbghojcar.Selected.Add('DESC_DEPART_ORIGEN'#9'10'#9'Departamento~origen'#9#9);
      dbghojcar.Selected.Add('DESC_OFICINA_ORIGEN'#9'15'#9'Oficina~origen'#9#9);
      dbghojcar.Selected.Add('CANT_HOJ_CAR_ACT'#9'10'#9'Cantidad hojas~cargo activas'#9#9);
      dbghojcar.Selected.Add('CANT_HOJ_CAR_SIN_EXP'#9'10'#9'Cantidad hojas cargo~sin expediente'#9#9);
      dbghojcar.Selected.Add('CANT_HOJCAR_C_EXPSLIQ'#9'10'#9'Cantidad hojas cargo~con expediente'#9#9);
      dbghojcar.Selected.Add('CANT_HOJCAR_C_EXPCLIQ'#9'10'#9'Cantidad hojas cargo~con liquidación'#9#9);
      dbghojcar.Selected.Add('CANT_HOJ_CAR_ANU'#9'10'#9'Cantidad hojas~cargo anuladas'#9#9);
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_ACT')).DisplayFormat := '##,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_SIN_EXP')).DisplayFormat := '##,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJCAR_C_EXPSLIQ')).DisplayFormat := '##,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJCAR_C_EXPCLIQ')).DisplayFormat := '##,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_ANU')).DisplayFormat := '##,##0';
      dbghojcar.ApplySelected;
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_ACT')).DisplayFormat :=  '###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_SIN_EXP')).DisplayFormat :=  '###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJCAR_C_EXPSLIQ')).DisplayFormat :=  '###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJCAR_C_EXPCLIQ')).DisplayFormat :=  '###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CANT_HOJ_CAR_ANU')).DisplayFormat :=  '###,##0';
      dbghojcar.ColumnByName('CANT_HOJ_CAR_ACT').FooterValue := FormatFloat('###,##0',xcanhojcaract);
      dbghojcar.ColumnByName('CANT_HOJ_CAR_SIN_EXP').FooterValue := FormatFloat('###,##0',xcanhojcarsinexp);
      dbghojcar.ColumnByName('CANT_HOJCAR_C_EXPSLIQ').FooterValue := FormatFloat('###,##0',xcanhojcarconexpsliq);
      dbghojcar.ColumnByName('CANT_HOJCAR_C_EXPCLIQ').FooterValue := FormatFloat('###,##0',xcanhojcarconexpcliq);
      dbghojcar.ColumnByName('CANT_HOJ_CAR_ANU').FooterValue := FormatFloat('###,##0',xcanhojcaranu);
      edtcantidad.Text :=  IntToStr(xcantidad);
   End;
   Screen.Cursor := crDefault;
   If DM1.cdsReporte.RecordCount > 0 Then
   Begin
      btnaexcel.Enabled := True;
      If rgtipexp.ItemIndex = 1 Then btnimprimir.Enabled := True;
   End
   Else
   Begin
      btnaexcel.Enabled := True;
      btnimprimir.Enabled :=  True;
   End;
end;

procedure TFrephojcar.limpia;
begin
   btnimprimir.Enabled := False;
   btnaexcel.Enabled := False;
   DM1.cdsReporte.Close;
   edtcantidad.Text := '';
end;

procedure TFrephojcar.dblcdusuarioExit(Sender: TObject);
begin
  If dblcdusuario.Text = '' Then
  Begin
     edtnomusu.Text := '';
     Exit;
  End;
  If DM1.cdsQry26.Locate('USERID', dblcdusuario.Text, []) Then
     edtnomusu.Text := DM1.cdsQry26.FieldByName('USERNOM').AsString
  Else
  Begin
     MessageDlg('Usuario no valido', mtInformation, [mbOk], 0);
     dblcdusuario.Text := '';
     edtnomusu.Text := '';
  End;
end;

procedure TFrephojcar.rgtipexpClick(Sender: TObject);
begin
  limpia;
end;

procedure TFrephojcar.rgestexpClick(Sender: TObject);
begin
   limpia;
end;

procedure TFrephojcar.rgforsolbenClick(Sender: TObject);
begin
   limpia;
end;

procedure TFrephojcar.dblcdusuarioChange(Sender: TObject);
begin
   limpia;
end;



procedure TFrephojcar.dtpfecfinalChange(Sender: TObject);
begin
   limpia;
end;



procedure TFrephojcar.btnaexcelClick(Sender: TObject);
begin
   If rgtipexp.ItemIndex = 0 Then
      DM1.ExportaGridExcel(dbghojcar, 'PRE_DET_REPHOJCARGO')
   Else
      DM1.ExportaGridExcel(dbghojcar, 'PRE_RES_REPHOJCARGO');
end;

procedure TFrephojcar.dblcdtipbenefExit(Sender: TObject);
begin
  If dblcdtipbenef.Text = '' Then
  Begin
     edtdestiposolicitud.Text := '';
     Exit;
  End;
  If DM1.cdsTipBenef.Locate('TIPBENEF', dblcdtipbenef.Text, []) Then
     edtdestiposolicitud.Text := DM1.cdsTipBenef.FieldByName('BENEFDES').AsString
  Else
  Begin
     MessageDlg('Usuario no valido', mtInformation, [mbOk], 0);
     dblcdtipbenef.Text := '';
     edtdestiposolicitud.Text := '';
  End;
end;

procedure TFrephojcar.dblcdtipbenefChange(Sender: TObject);
begin
   limpia;
end;

procedure TFrephojcar.dtpfecinicioChange(Sender: TObject);
begin
   limpia;
end;

procedure TFrephojcar.dblcdptoidChange(Sender: TObject);
begin
   limpia;
   dblcdofid.Text := '';
   edtOficina.Text := '';
end;

procedure TFrephojcar.dblcdofidChange(Sender: TObject);
begin
limpia;
end;




procedure TFrephojcar.dbghojcarTitleButtonClick(Sender: TObject;
  AFieldName: String);
begin
   DM1.cdsReporte.IndexFieldNames := AFieldName;
end;

procedure TFrephojcar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.cdsReporte.Filter   := '';
   DM1.cdsReporte.Filtered := False;
   DM1.cdsReporte.IndexFieldNames := '';
   DM1.cdsReporte.Close;
end;

end.

