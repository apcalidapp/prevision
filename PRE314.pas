// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE314
// Formulario           : Fliqatendesemxdesem
// Fecha de Creación    : 13/11/2017
// Autor                : Isaac Revilla
// Objetivo             : Mostrar liquidaciones antiguas
// PRE_202304_HPC : Creación
unit PRE314;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, wwdbdatetimepicker, Grids, Wwdbigrd, Wwdbgrid, db,
  ExtCtrls;

type
  TFliqatendesemxdesem = class(TForm)
    btnsalir: TBitBtn;
    dbgreporte: TwwDBGrid;
    btnaExcel: TBitBtn;
    gbfechas: TGroupBox;
    dbdtpInicio: TwwDBDateTimePicker;
    dbdtpFin: TwwDBDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    rgtipoliq: TRadioGroup;
    btnprocesar: TBitBtn;
    procedure btnsalirClick(Sender: TObject);
    procedure btnaExcelClick(Sender: TObject);
    procedure rgtipofechaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
    procedure dbdtpInicioChange(Sender: TObject);
    procedure dbdtpFinChange(Sender: TObject);
    procedure rgtipoliqClick(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
  private
    procedure limpia;
    procedure reporte1;
    procedure reporte2;
    procedure reporte3;        
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fliqatendesemxdesem: TFliqatendesemxdesem;

implementation

uses PREDM;

{$R *.dfm}

procedure TFliqatendesemxdesem.btnsalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFliqatendesemxdesem.btnaExcelClick(Sender: TObject);
Var xarchivo:String;
begin
   Try
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
         Exit;
      End;
      If rgtipoliq.ItemIndex = 0 Then xarchivo := 'PRE_DET_LIQUIDACIONES';
      If rgtipoliq.ItemIndex = 1 Then xarchivo := 'PRE_RES_LIQUIDACIONES';
      If rgtipoliq.ItemIndex = 2 Then xarchivo := 'PRE_DESEMBOLSOS';
      DM1.ExportaGridExcel(dbgreporte, xarchivo);
   Except
      MessageDlg('Error al exportar a Excel.', mtError, [mbAbort], 0);
   End;
end;

procedure TFliqatendesemxdesem.rgtipofechaClick(Sender: TObject);
begin
   limpia;
end;

procedure TFliqatendesemxdesem.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   end;
end;

procedure TFliqatendesemxdesem.FormActivate(Sender: TObject);
begin
   limpia;
   rgtipoliq.SetFocus;
   rgtipoliq.ItemIndex := 0;
end;

procedure TFliqatendesemxdesem.limpia;
begin
   If DM1.cdsReporte.Active = True Then
      DM1.cdsReporte.Close;
   dbgreporte.TitleLines := 2;
end;

procedure TFliqatendesemxdesem.dbdtpInicioChange(Sender: TObject);
begin
   limpia;
end;

procedure TFliqatendesemxdesem.dbdtpFinChange(Sender: TObject);
begin
   limpia;
end;

procedure TFliqatendesemxdesem.rgtipoliqClick(Sender: TObject);
begin
  limpia;
  If (rgtipoliq.ItemIndex = 0) Or (rgtipoliq.ItemIndex = 1) Then
     gbfechas.Caption := ' Liquidación de beneficios ';
  If (rgtipoliq.ItemIndex = 2)  Then
     gbfechas.Caption := ' Desembolso de caja ';
  dbdtpInicio.SetFocus;
end;

procedure TFliqatendesemxdesem.reporte1;
Var xSql, xSql1: String;
begin
   Screen.Cursor := crHourGlass;
   xSql := 'SELECT A.ASOID, A.PVSEXPNRO,'
   +' CASE WHEN U.TIPOCANALDES IS NULL THEN ''PRESENCIAL'' ELSE U.TIPOCANALDES END TIPOCANALDES,'
   +' TRUNC(D.FECHA) FECHA_HOJ_CARGO, D.CODCAREXP NUMERO_HOJ_CARGO, D.USERID USUARIO_HOJ_CARGO, E.OFDESNOM OFICINA_HOJ_CARGO,'
   +' CASE WHEN B.FORSOLBEN = ''S'' THEN ''SOLICITUD'' ELSE ''OFICIO'' END TIPO_SOLICITUD, A.PVSLFECBE FECHA_LIQUIDACION, A.PVSLBENNR NUMERO_LIQUIDACION,'
   +' TRUNC(A.FEC_APRUE) FECHA_APROBACION,'
   +' CASE WHEN A.PVSESTLIQ = ''02'' THEN ''LIQUIDADO'' WHEN A.PVSESTLIQ = ''05'' THEN ''RELIQUIDADO'' WHEN A.PVSESTLIQ = ''06'' THEN ''REINGRESO'' END ESTADO_LIQUIDACION,'
   +' A.ASODNI DNI_ASOCIADO, A.ASOAPENOMDNI APE_NOM_ASOCIADO, A.ASOFRESNOM FECHA_NOMBRAMIENTO, A.ASOFRESCESE FECHA_CESE,'
   +' TRUNC((TO_NUMBER(TO_CHAR(A.PVSLFECBE,''YYYYMMDD'')) -  TO_NUMBER(TO_CHAR(B.ASOFECNAC,''YYYYMMDD'') ) ) / 10000) EDAD_ASOCIADO,'
   +' F.BENEFDES TIPO_BENEFICIO, G.DESCAUCES CAUSA_CESE, R.TIPO_PAGO, R.NUMERO_OFICIO_DESE, R.FECHA_GEN_OFICIO, R.FECHA_PAGO_CAJA, TO_CHAR(R.FECHA_PAGO_CAJA, ''MONTH'',''nls_date_language=spanish'') MES_PAGO_CAJA,'
   +' NVL(K.SALDO_CTA_INDI,0) SALDO_CTA_INDI, NVL(L.MONTO_DIFERENCIAL,0) MONTO_DIFERENCIAL, NVL(A.MONLIQBEN,0) MONTO_BENEFICIO, NVL(M.DEVO_APORTES,0) DEVO_APORTES,'
   +' NVL(N.DESC_CREDITO,0) DESC_CREDITO, NVL(O.NIVE_APORTE,0) NIVE_APORTE, NVL(P.MONTO_FSC,0) MONTO_FSC, NVL(N.DESC_CREDITO,0)+NVL(P.MONTO_FSC,0) MONTO_TOT_DEUDA,'
   +' NVL(Q.MONTO_CCI,0) MONTO_CCI, NVL(T.MON_COB_DESGRAV,0) MON_COB_DESGRAV, NVL(R.IMPORTE_PAGADO,0) IMPORTE_PAGADO, NVL(R.IMPORTE_X_PAGAR,0) IMPORTE_X_PAGAR,'
   +' NVL(V.BONPENXPAG,0) BONPENXPAG, NVL(W.BONPENPAG,0) BONPENPAG,'
   +' A.USUARIO USUARIO_LIQUIDA, A.AUTDESAPO AUT_DESC_APORTE, S.OFDESNOM OFI_ORI_EXPEDIENTE, ''123456789012345678901234567890123456789012345678901234567890123456789012345'
   +'6789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890'' OBSERVACION'
   +' FROM PVS306 A, PVS301 B, DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV C, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV D, APO110 E,'
   +' TGE186 F, PRE_CAUSA_CESE_CAB G,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) SALDO_CTA_INDI FROM PVS307 WHERE PVSLAGRID = ''DET'' AND TIPDES = ''TC'' GROUP BY PVSLBENNR) K,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) MONTO_DIFERENCIAL FROM PVS307 WHERE PVSLAGRID = ''DET'' AND TIPDES = ''MD'' GROUP BY PVSLBENNR) L,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) DEVO_APORTES FROM PVS307 WHERE PVSLAGRID = ''DEV'' AND (NVL(TIPDES,''X'') IN (''A'',''X'')) GROUP BY PVSLBENNR) M,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) DESC_CREDITO FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND NVL(TIPDES,''X'') = ''C'' GROUP BY PVSLBENNR) N,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) NIVE_APORTE FROM PVS307 WHERE PVSLAGRID = ''DSC''  AND NVL(TIPDES,''X'') = ''A'' GROUP BY PVSLBENNR) O,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) MONTO_FSC FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND NVL(TIPDES,''X'') = ''F'' GROUP BY PVSLBENNR) P,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) MONTO_CCI FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND NVL(TIPDES,''X'') = ''CI'' GROUP BY PVSLBENNR) Q,'
   +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) BONPENXPAG FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND TIPDES = ''BP'' AND NVL(PVSLMONTO,0) > 0 GROUP BY PVSLBENNR) V,'
   +' (SELECT PVSLBENNR, SUM(0)                BONPENPAG  FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND TIPDES = ''BP'' AND NVL(PVSLMONTO,0) > 0 GROUP BY PVSLBENNR) W,';
   xSql1 := ' (SELECT A.PVSLBENNR, MAX(C.TIPDESEDES) TIPO_PAGO, MAX(D.NOFID) NUMERO_OFICIO_DESE, MAX(D.FREG) FECHA_GEN_OFICIO, MAX(D.FECDESOFICAJ) FECHA_PAGO_CAJA,'
   +' MAX(NVL(A.MONLIQBEN,0)+NVL(A.MONDEV,0)-NVL(A.MONDES,0)-NVL(A.MONPAG,0)) IMPORTE_X_PAGAR, MAX(NVL(A.MONPAG,0)) IMPORTE_PAGADO'
   +' FROM PVS306 A, PVS307 B, CRE104 C, PVS203 D'
   +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpInicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpFin.Text)+' AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
   +' AND A.PVSLBENNR = B.PVSLBENNR(+) AND B.PVSLAGRID(+) = ''FPG'' AND B.FLGVOUCHER(+) = ''N'''
   +' AND B.FORPAGOID = C.TIPDESEID(+)'
   +' AND ((NVL(B.FLAEXT,''N'') = ''S'' AND B.OFIEXT = D.NOFID) OR (NVL(B.FLAEXT,''N'') = ''N'' AND B.PVSLNOFC = D.NOFID))'
   +' GROUP BY A.PVSLBENNR'
   +' ) R, APO110 S,'
   +' (SELECT A.ASOID, SUM(NVL(B.CREMTOCOB,0)) MON_COB_DESGRAV FROM PVS306 A, CRE310 B'
   +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpInicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpFin.Text)+' AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
   +' AND A.ASOID = B.ASOID AND B.CREESTID NOT IN (''04'',''13'',''99'') AND B.NUMDEV IS NULL'
   +' AND B.FORPAGID IN (''40'',''41'') AND A.PVSLFECBE >= B.FREG GROUP BY A.ASOID) T, CRE_TIPO_CANAL_MAE U'
   +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpInicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpFin.Text)+' AND A.PVSESTLIQ IN (''02'',''05'', ''06'')'
   +' AND A.ASOID = B.ASOID(+) AND A.PVSEXPNRO = B.PVSEXPNRO(+)'
   +' AND A.ASOID = C.ASOID(+) AND A.CODCAREXP = C.CODCAREXP(+) AND B.CODCAREXP = D.CODCAREXP(+) AND D.CODCAREXPEST(+) = ''PENDIENTE'''
   +' AND B.OFIORIEXP = E.OFDESID(+) AND A.PVSLTIPBE = F.TIPBENEF(+)'
   +' AND B.PVSTIPBEN = G.TIPBENEF(+) AND B.CODCAUCES = G.CODCAUCES(+)'
   +' AND A.PVSLBENNR = K.PVSLBENNR(+) AND A.PVSLBENNR = L.PVSLBENNR(+) AND A.PVSLBENNR = M.PVSLBENNR(+)'
   +' AND A.PVSLBENNR = N.PVSLBENNR(+) AND A.PVSLBENNR = O.PVSLBENNR(+) AND A.PVSLBENNR = P.PVSLBENNR(+)'
   +' AND A.PVSLBENNR = Q.PVSLBENNR(+)'
   +' AND A.PVSLBENNR = R.PVSLBENNR(+)'
   +' AND B.OFIORIEXP = S.OFDESID(+)'
   +' AND A.ASOID = T.ASOID(+)'
   +' AND B.TIPOCANALCOD = U.TIPOCANALCOD(+)'
   +' AND A.PVSLBENNR = V.PVSLBENNR(+)'
   +' AND A.PVSLBENNR = W.PVSLBENNR(+)'
   +' ORDER BY A.PVSLBENNR';

   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql+xSql1);
   DM1.cdsReporte.Open;
   If DM1.cdsReporte.RecordCount = 0  Then
   Begin
      Screen.Cursor := crDefault;
      MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
      dbdtpInicio.SetFocus;
      Exit;
   End;
   dbgreporte.Selected.Clear;
   dbgreporte.TitleLines := 2;
   dbgreporte.Selected.Add('TIPOCANALDES'#9'15'#9'Tipo~Canal'#9#9);
   dbgreporte.Selected.Add('FECHA_HOJ_CARGO'#9'11'#9'Fecha~hoja de cargo'#9#9);
   dbgreporte.Selected.Add('NUMERO_HOJ_CARGO'#9'13'#9'Número~hoja de cargo'#9#9);
   dbgreporte.Selected.Add('USUARIO_HOJ_CARGO'#9'15'#9'Usuario~hoja de cargo'#9#9);
   dbgreporte.Selected.Add('OFICINA_HOJ_CARGO'#9'25'#9'Oficina~hoja de cargo'#9#9);
   dbgreporte.Selected.Add('TIPO_SOLICITUD'#9'15'#9'Tipo~solicitud'#9#9);
   dbgreporte.Selected.Add('FECHA_LIQUIDACION'#9'10'#9'Fecha de~liquidación'#9#9);
   dbgreporte.Selected.Add('NUMERO_LIQUIDACION'#9'11'#9'Número de~liquidación'#9#9);
   dbgreporte.Selected.Add('ESTADO_LIQUIDACION'#9'15'#9'Estado~beneficio'#9#9);
   dbgreporte.Selected.Add('FECHA_APROBACION'#9'10'#9'Fecha de~aprobación'#9#9);
   dbgreporte.Selected.Add('DNI_ASOCIADO'#9'8'#9'DNI del~beneficiario'#9#9);
   dbgreporte.Selected.Add('APE_NOM_ASOCIADO'#9'42'#9'Apellidos y nombre(s)~del asociado'#9#9);
   dbgreporte.Selected.Add('FECHA_NOMBRAMIENTO'#9'11'#9'Fecha~nombramiento'#9#9);
   dbgreporte.Selected.Add('FECHA_CESE'#9'11'#9'Fecha~cese'#9#9);
   dbgreporte.Selected.Add('EDAD_ASOCIADO'#9'8'#9'Edad~asociado'#9#9);
   dbgreporte.Selected.Add('TIPO_BENEFICIO'#9'17'#9'Tipo~beneficio'#9#9);
   dbgreporte.Selected.Add('CAUSA_CESE'#9'35'#9'Causa de cese'#9#9);
   dbgreporte.Selected.Add('TIPO_PAGO'#9'15'#9'Tipo~de pago'#9#9);
   dbgreporte.Selected.Add('NUMERO_OFICIO_DESE'#9'12'#9'Número~oficio'#9#9);
   dbgreporte.Selected.Add('FECHA_GEN_OFICIO'#9'11'#9'Fecha~gen.oficio'#9#9);
   dbgreporte.Selected.Add('FECHA_PAGO_CAJA'#9'11'#9'Fecha~dese.caja'#9#9);
   dbgreporte.Selected.Add('MES_PAGO_CAJA'#9'15'#9'Mes dese.~caja'#9#9);
   dbgreporte.Selected.Add('SALDO_CTA_INDI'#9'15'#9'Saldo~cta.ind.'#9#9);
   dbgreporte.Selected.Add('MONTO_DIFERENCIAL'#9'15'#9'Monto~Diferencial'#9#9);
   dbgreporte.Selected.Add('MONTO_BENEFICIO'#9'15'#9'Monto~beneficio'#9#9);
   dbgreporte.Selected.Add('DEVO_APORTES'#9'15'#9'Devolución~aportes'#9#9);
   dbgreporte.Selected.Add('DESC_CREDITO'#9'15'#9'Descuento~crédito'#9#9);
   dbgreporte.Selected.Add('NIVE_APORTE'#9'15'#9'Nivelación~aportes'#9#9);
   dbgreporte.Selected.Add('BONPENXPAG'#9'15'#9'Bonus pend.~x pagar'#9#9);
   dbgreporte.Selected.Add('BONPENPAG'#9'15'#9'Bonus pend.~pagado'#9#9);
   dbgreporte.Selected.Add('MONTO_FSC'#9'15'#9'Monto~FSC'#9#9);
   dbgreporte.Selected.Add('MONTO_TOT_DEUDA'#9'15'#9'Monto~total deuda'#9#9);
   dbgreporte.Selected.Add('MONTO_CCI'#9'15'#9'Monto~CCI'#9#9);
   dbgreporte.Selected.Add('MON_COB_DESGRAV'#9'15'#9'Monto~FPD'#9#9);
   dbgreporte.Selected.Add('IMPORTE_PAGADO'#9'15'#9'Importe~pagado'#9#9);
   dbgreporte.Selected.Add('IMPORTE_X_PAGAR'#9'15'#9'Importe~x pagar'#9#9);
   dbgreporte.Selected.Add('USUARIO_LIQUIDA'#9'15'#9'Usuario~que liquida'#9#9);
   dbgreporte.Selected.Add('AUT_DESC_APORTE'#9'1'#9'Autorización~desc.aporte'#9#9);
   dbgreporte.Selected.Add('OFI_ORI_EXPEDIENTE'#9'25'#9'Oficina~origen expediente'#9#9);
   dbgreporte.Selected.Add('OBSERVACION'#9'251'#9'Observación'#9#9);
   dbgreporte.ApplySelected;
   TNumericField(DM1.cdsReporte.FieldByName('MONTO_BENEFICIO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('SALDO_CTA_INDI')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONTO_DIFERENCIAL')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('DEVO_APORTES')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('NIVE_APORTE')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('DESC_CREDITO')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONTO_FSC')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONTO_CCI')).DisplayFormat := '###,###,##0.00';
   DM1.cdsReporte.First;
   While Not DM1.cdsReporte.Eof Do
   Begin
      // xSql := 'SELECT TRIM(C.DESSITEXP)||''/''||TRIM(B.COMOBS) OBSERVACION FROM PVSSEGEXPCAB A, PVSSEGEXPDET B, PVSSEGSITREF C'
      // +' WHERE A.ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)+' AND A.NUMEXP = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSEXPNRO').AsString)
      // +' AND A.ASOID = B.ASOID AND A.NUMEXP = B.NUMEXP AND B.CODESTEXP = ''03'' AND B.CODSITEXP = ''01'''
      // +' AND B.COMOBS IS NOT NULL AND B.CODESTEXP = C.CODESTEXP AND B.CODSITEXP = C.CODSITEXP';

      xSql := 'SELECT TRIM(C.DESESTEXP)||''/''||TRIM(D.DESSITEXP)||''/''||TRIM(B.COMOBS) OBSERVACION FROM PVSSEGEXPCAB A, PVSSEGEXPDET B, PVSSEGESTREF C, PVSSEGSITREF D'
      +' WHERE A.ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)+' AND A.NUMEXP = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSEXPNRO').AsString)
      +' AND A.ASOID = B.ASOID AND A.NUMEXP = B.NUMEXP'
      +' AND ((B.CODESTEXP = ''03'' AND B.CODSITEXP = ''01'') OR (B.CODESTEXP IN (''05'', ''06''))) AND B.COMOBS IS NOT NULL'
      +' AND B.CODESTEXP = C.CODESTEXP'
      +' AND B.CODESTEXP = D.CODESTEXP AND B.CODSITEXP = D.CODSITEXP';

      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.cdsReporte.Edit;
      If Length(DM1.cdsQry.FieldByName('OBSERVACION').AsString) > 1 Then
         DM1.cdsReporte.FieldByName('OBSERVACION').AsString := DM1.cdsQry.FieldByName('OBSERVACION').AsString
      Else
         DM1.cdsReporte.FieldByName('OBSERVACION').AsString := '';
      DM1.cdsReporte.Post;
      DM1.cdsReporte.Next;
   End;
   DM1.cdsReporte.First;
   Screen.Cursor := crDefault;
end;

procedure TFliqatendesemxdesem.reporte2;
Var xSql:String;
    xcantliq, xmonliqben, xcantpenddesem, xmontpenddesem, xcantdese, xmontdese: Double;
begin
   Screen.Cursor := crHourGlass;
   xSql := 'SELECT ANOMES, ANO_MES, SUM(NVL(CANT_LIQ,0)) CANT_LIQ, SUM(NVL(MONLIQBEN,0)) MONLIQBEN, SUM(NVL(CANT_PEND_DESEM,0)) CANT_PEND_DESEM,'
   +' SUM(NVL(MONT_PEND_DESEM,0)) MONT_PEND_DESEM, SUM(NVL(CANT_DESE,0)) CANT_DESE, SUM(NVL(MONT_DESE,0)) MONT_DESE,'
   +' TO_CHAR(100-(SUM(NVL(CANT_PEND_DESEM,0))/SUM(NVL(CANT_DESE,0)))*100,''999.99'') AVANCE'
   +' FROM ('
   +' SELECT PVSLBENNR, ANOMES, ANO_MES, MAX(NVL(CANT_LIQ,0)) CANT_LIQ, MAX(NVL(MONLIQBEN,0)) MONLIQBEN,'
   +' MAX(NVL(CANT_PEND_DESEM,0)) CANT_PEND_DESEM, SUM(NVL(MONT_PEND_DESEM,0)) MONT_PEND_DESEM,'
   +' MAX(NVL(CANT_DESE,0))       CANT_DESE,       SUM(NVL(MONT_DESE,0))       MONT_DESE FROM'
   +' (SELECT A.PVSLBENNR, TO_CHAR(A.PVSLFECBE,''YYYYMM'') ANOMES, TO_CHAR(A.PVSLFECBE,''YYYY'')||''-''||TO_CHAR(A.PVSLFECBE,''MONTH'', ''nls_date_language=spanish'') ANO_MES,'
   +' 1 CANT_LIQ, A.MONLIQBEN, CASE WHEN C.FECDESOFICAJ IS NULL     AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_PEND_DESEM,'
   +' CASE WHEN C.FECDESOFICAJ IS NULL     AND NVL(B.PVSLMONTO,0) > 0 THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_PEND_DESEM, CASE WHEN C.FECDESOFICAJ IS NOT NULL AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_DESE,'
   +' CASE WHEN C.FECDESOFICAJ IS NOT NULL AND NVL(B.PVSLMONTO,0) > 0 THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_DESE'
   +' FROM PVS306 A, PVS307 B, PVS203 C'
   +' WHERE A.PVSLFECBE >= '+QuotedStr(dbdtpInicio.Text)+' AND A.PVSLFECBE <= '+QuotedStr(dbdtpFin.Text)+' AND A.PVSESTLIQ IN (''02'',''05'', ''06'')'
   +' AND A.PVSLBENNR = B.PVSLBENNR(+) AND B.PVSLAGRID(+) = ''FPG'' AND B.FLGVOUCHER(+) = ''N'' AND B.PVSLNOFC = C.NOFID(+)'
   +' ) GROUP BY PVSLBENNR, ANOMES, ANO_MES) GROUP BY ANOMES, ANO_MES ORDER BY ANOMES';

   xSql := 'SELECT ANOMES, ANO_MES, CANT_LIQ, MONLIQBEN, CANT_PEND_DESEM, MONT_PEND_DESEM, CANT_DESE, MONT_DESE,'
   +' TO_CHAR((CASE WHEN CANT_DESE != 0 THEN 1-(CANT_PEND_DESEM/(CANT_PEND_DESEM+CANT_DESE)) ELSE 0 END)*100,''999.99'') AVANCE'
   +' FROM (SELECT ANOMES, ANO_MES, SUM(CANT_LIQ) CANT_LIQ, SUM(MONLIQBEN) MONLIQBEN, SUM(CANT_PEND_DESEM) CANT_PEND_DESEM,'
   +' SUM(MONT_PEND_DESEM) MONT_PEND_DESEM, SUM(CANT_DESE) CANT_DESE, SUM(MONT_DESE) MONT_DESE FROM'
   +' ('
   +' SELECT ANOMES, ANO_MES, PVSLBENNR, MAX(NVL(CANT_LIQ,0)) CANT_LIQ, SUM(NVL(MONLIQBEN,0)) MONLIQBEN, SUM(NVL(CANT_PEND_DESEM,0)) CANT_PEND_DESEM,'
   +' SUM(NVL(MONT_PEND_DESEM,0)) MONT_PEND_DESEM, SUM(NVL(CANT_DESE,0)) CANT_DESE, SUM(NVL(MONT_DESE,0)) MONT_DESE'
   +' FROM (SELECT A.PVSLBENNR, TO_CHAR(A.PVSLFECBE,''YYYYMM'') ANOMES,'
   +' TO_CHAR(A.PVSLFECBE,''YYYY'')||''-''||TO_CHAR(A.PVSLFECBE,''MONTH'', ''nls_date_language=spanish'') ANO_MES, 1 CANT_LIQ, A.MONLIQBEN,'
   +' CASE WHEN C.FECDESOFICAJ IS NULL AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_PEND_DESEM,'
   +' CASE WHEN C.FECDESOFICAJ IS NULL AND NVL(B.PVSLMONTO,0) > 0 THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_PEND_DESEM,'
   +' CASE WHEN C.FECDESOFICAJ IS NOT NULL AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_DESE,'
   +' CASE WHEN C.FECDESOFICAJ IS NOT NULL AND NVL(B.PVSLMONTO,0) > 0 THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_DESE'
   +' FROM PVS306 A, PVS307 B, PVS203 C'
   +' WHERE A.PVSLFECBE >= '+QuotedStr(dbdtpInicio.Text)+' AND A.PVSLFECBE <= '+QuotedStr(dbdtpFin.Text)
   +' AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.PVSLBENNR = B.PVSLBENNR(+) AND B.PVSLAGRID(+) = ''FPG'' AND B.FLGVOUCHER(+) = ''N'' AND FECEXT IS NULL AND B.PVSLNOFC = C.NOFID(+))'
   +' GROUP BY ANOMES, ANO_MES, PVSLBENNR)'
   +' GROUP BY ANOMES, ANO_MES)'
   +' ORDER BY ANOMES';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      Screen.Cursor := crDefault;
      MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
      dbdtpInicio.SetFocus;
      Exit;
   End;
   xcantliq := 0;
   xmonliqben := 0;
   xcantpenddesem := 0;
   xmontpenddesem := 0;
   xcantdese := 0;
   xmontdese := 0;
   DM1.cdsReporte.First;
   While Not DM1.cdsReporte.Eof Do
   Begin
      xcantliq       := xcantliq       + DM1.cdsReporte.FieldByName('CANT_LIQ').AsFloat;
      xmonliqben     := xmonliqben     + DM1.cdsReporte.FieldByName('MONLIQBEN').AsFloat;
      xcantpenddesem := xcantpenddesem + DM1.cdsReporte.FieldByName('CANT_PEND_DESEM').AsFloat;
      xmontpenddesem := xmontpenddesem + DM1.cdsReporte.FieldByName('MONT_PEND_DESEM').AsFloat;
      xcantdese      := xcantdese      + DM1.cdsReporte.FieldByName('CANT_DESE').AsFloat;
      xmontdese      := xmontdese      + DM1.cdsReporte.FieldByName('MONT_DESE').AsFloat;
      DM1.cdsReporte.Next;
   End;
   dbgreporte.Selected.Clear;
   dbgreporte.TitleLines := 2;
   dbgreporte.Selected.Add('ANO_MES'#9'20'#9'Año y mes~de proceso'#9#9);
   dbgreporte.Selected.Add('CANT_LIQ'#9'15'#9'Cantidad~liquidaciones'#9#9);
   dbgreporte.Selected.Add('MONLIQBEN'#9'15'#9'Monto~liquidado'#9#9);
   dbgreporte.Selected.Add('CANT_PEND_DESEM'#9'15'#9'Cant.pend.~x desembolsar'#9#9);
   dbgreporte.Selected.Add('MONT_PEND_DESEM'#9'15'#9'Monto.pend.~x desembolsar'#9#9);
   dbgreporte.Selected.Add('CANT_DESE'#9'15'#9'Cantidad~desembolsada'#9#9);
   dbgreporte.Selected.Add('MONT_DESE'#9'15'#9'Monto~desembolsado'#9#9);
   dbgreporte.Selected.Add('AVANCE'#9'10'#9'Avance %'#9#9);   
   TNumericField(DM1.cdsReporte.FieldByName('CANT_LIQ')).DisplayFormat   := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONLIQBEN')).DisplayFormat  := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_PEND_DESEM')).DisplayFormat   := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_PEND_DESEM')).DisplayFormat  := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_DESE')).DisplayFormat   := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_DESE')).DisplayFormat  := '###,###,##0.00';
   dbgreporte.ColumnByName('ANO_MES').FooterValue := 'Totales:';
   dbgreporte.ApplySelected;
   dbgreporte.ColumnByName('CANT_LIQ').FooterValue := FloatToStrF(xcantliq, ffNumber, 15,0);
   dbgreporte.ColumnByName('MONLIQBEN').FooterValue := FloatToStrF(xmonliqben, ffNumber, 15, 2);
   dbgreporte.ColumnByName('CANT_PEND_DESEM').FooterValue := FloatToStrF(xcantpenddesem, ffNumber, 15, 0);
   dbgreporte.ColumnByName('MONT_PEND_DESEM').FooterValue := FloatToStrF(xmontpenddesem, ffNumber, 15, 2);
   dbgreporte.ColumnByName('CANT_DESE').FooterValue := FloatToStrF(xcantdese, ffNumber, 15, 0);
   dbgreporte.ColumnByName('MONT_DESE').FooterValue := FloatToStrF(xmontdese, ffNumber, 15, 2);
   Screen.Cursor := crDefault;
end;

procedure TFliqatendesemxdesem.reporte3;
Var xSql:String;
    xtotliqret, xtotbenret, xmontotliqret, xmontotdesret:Double;
    xtotliqfal, xtotbenfal, xmontotliqfal, xmontotdesfal:Double;
    xtotliqinv, xtotbeninv, xmontotliqinv, xmontotdesinv:Double;
    sBuscaFechas:String;
begin
   Screen.Cursor := crHourGlass;
   xSql := 'SELECT TRIM(TO_CHAR(FECDESOFICAJ,''MONTH'',''nls_date_language=spanish''))||''-''||TO_CHAR(FECDESOFICAJ,''YYYY'') DESC_MES,'
   +' SUM(NVL(CANT_LIQU_RET,0)) CANT_LIQU_RET, SUM(NVL(CANT_BENE_RET,0)) CANT_BENE_RET, SUM(NVL(MONT_BENE_RET,0)) MONT_BENE_RET, SUM(NVL(MONT_DESE_RET,0)) MONT_DESE_RET,'
   +' SUM(NVL(CANT_LIQU_FAL,0)) CANT_LIQU_FAL, SUM(NVL(CANT_BENE_FAL,0)) CANT_BENE_FAL, SUM(NVL(MONT_BENE_FAL,0)) MONT_BENE_FAL, SUM(NVL(MONT_DESE_FAL,0)) MONT_DESE_FAL,'
   +' SUM(NVL(CANT_LIQU_INV,0)) CANT_LIQU_INV, SUM(NVL(CANT_BENE_INV,0)) CANT_BENE_INV, SUM(NVL(MONT_BENE_INV,0)) MONT_BENE_INV, SUM(NVL(MONT_DESE_INV,0)) MONT_DESE_INV,'
   +' SUM(NVL(CANT_LIQU_RET,0)+NVL(CANT_LIQU_FAL,0)+NVL(CANT_LIQU_INV,0)) CANT_LIQU_TOT, SUM(NVL(CANT_BENE_RET,0)+NVL(CANT_BENE_FAL,0)+NVL(CANT_BENE_INV,0)) CANT_BENE_TOT,'
   +' SUM(NVL(MONT_BENE_RET,0)+NVL(MONT_BENE_FAL,0)+NVL(MONT_BENE_INV,0)) MONT_BENE_TOT, SUM(NVL(MONT_DESE_RET,0)+NVL(MONT_DESE_FAL,0)+NVL(MONT_DESE_INV,0)) MONT_DESE_TOT'
   +' FROM (SELECT PVSLBENNR, FECDESOFICAJ,'
   +' MAX(NVL(CANT_LIQU_RET,0)) CANT_LIQU_RET, SUM(NVL(CANT_BENE_RET,0)) CANT_BENE_RET, MAX(NVL(MONT_BENE_RET,0)) MONT_BENE_RET, SUM(NVL(MONT_DESE_RET,0)) MONT_DESE_RET,'
   +' MAX(NVL(CANT_LIQU_FAL,0)) CANT_LIQU_FAL, SUM(NVL(CANT_BENE_FAL,0)) CANT_BENE_FAL, MAX(NVL(MONT_BENE_FAL,0)) MONT_BENE_FAL, SUM(NVL(MONT_DESE_FAL,0)) MONT_DESE_FAL,'
   +' MAX(NVL(CANT_LIQU_INV,0)) CANT_LIQU_INV, SUM(NVL(CANT_BENE_INV,0)) CANT_BENE_INV, MAX(NVL(MONT_BENE_INV,0)) MONT_BENE_INV, SUM(NVL(MONT_DESE_INV,0)) MONT_DESE_INV'
   +' FROM( SELECT A.PVSLBENNR, C.FECDESOFICAJ,'
   +' CASE WHEN A.PVSLTIPBE = ''01'' THEN 1 ELSE 0 END CANT_LIQU_RET, CASE WHEN A.PVSLTIPBE = ''02'' THEN 1 ELSE 0 END CANT_LIQU_FAL, CASE WHEN A.PVSLTIPBE = ''03'' THEN 1 ELSE 0 END CANT_LIQU_INV,'
   +' CASE WHEN A.PVSLTIPBE = ''01'' AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_BENE_RET,'
   +' CASE WHEN A.PVSLTIPBE = ''02'' AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_BENE_FAL,'
   +' CASE WHEN A.PVSLTIPBE = ''03'' AND NVL(B.PVSLMONTO,0) > 0 THEN 1 ELSE 0 END CANT_BENE_INV,'
   +' CASE WHEN A.PVSLTIPBE = ''01'' THEN NVL(A.MONLIQBEN,0) ELSE 0 END MONT_BENE_RET, CASE WHEN A.PVSLTIPBE = ''02'' THEN NVL(A.MONLIQBEN,0) ELSE 0 END MONT_BENE_FAL, CASE WHEN A.PVSLTIPBE = ''03'' THEN NVL(A.MONLIQBEN,0) ELSE 0 END MONT_BENE_INV,'
   +' CASE WHEN A.PVSLTIPBE = ''01'' AND C.FECDESOFICAJ IS NOT NULL THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_DESE_RET,'
   +' CASE WHEN A.PVSLTIPBE = ''02'' AND C.FECDESOFICAJ IS NOT NULL THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_DESE_FAL,'
   +' CASE WHEN A.PVSLTIPBE = ''03'' AND C.FECDESOFICAJ IS NOT NULL THEN NVL(B.PVSLMONTO,0) ELSE 0 END MONT_DESE_INV'
   +' FROM PVS306 A, PVS307 B, PVS203 C'
   +' WHERE C.FECDESOFICAJ >= '+QuotedStr(dbdtpInicio.Text)+' AND C.FECDESOFICAJ <= '+QuotedStr(dbdtpFin.Text)
   +' AND C.NOFID = B.PVSLNOFC AND B.PVSLAGRID = ''FPG'' AND B.FLGVOUCHER = ''N'''
   +' AND B.PVSLBENNR = A.PVSLBENNR  AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
   +' ) GROUP BY PVSLBENNR, FECDESOFICAJ)'
   +' GROUP BY TO_CHAR(FECDESOFICAJ,''YYYYMM''), TRIM(TO_CHAR(FECDESOFICAJ,''MONTH'',''nls_date_language=spanish''))||''-''||TO_CHAR(FECDESOFICAJ,''YYYY'')'
   +' ORDER BY TO_CHAR(FECDESOFICAJ,''YYYYMM'')';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      Screen.Cursor := crDefault;
      MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
      dbdtpInicio.SetFocus;
      Exit;
   End;
   xtotliqret := 0; xtotbenret := 0; xmontotliqret := 0; xmontotdesret := 0;
   xtotliqfal := 0; xtotbenfal := 0; xmontotliqfal := 0; xmontotdesfal := 0;
   xtotliqinv := 0; xtotbeninv := 0; xmontotliqinv := 0; xmontotdesinv := 0;
   DM1.cdsReporte.First;
   While Not DM1.cdsReporte.Eof Do
   Begin
      xtotliqret    := xtotliqret    + DM1.cdsReporte.FieldByName('CANT_LIQU_RET').AsFloat;
      xtotbenret    := xtotbenret    + DM1.cdsReporte.FieldByName('CANT_BENE_RET').AsFloat;
      xmontotliqret := xmontotliqret + DM1.cdsReporte.FieldByName('MONT_BENE_RET').AsFloat;
      xmontotdesret := xmontotdesret + DM1.cdsReporte.FieldByName('MONT_DESE_RET').AsFloat;
      xtotliqfal    := xtotliqfal    + DM1.cdsReporte.FieldByName('CANT_LIQU_FAL').AsFloat;
      xtotbenfal    := xtotbenfal    + DM1.cdsReporte.FieldByName('CANT_BENE_FAL').AsFloat;
      xmontotliqfal := xmontotliqfal + DM1.cdsReporte.FieldByName('MONT_BENE_FAL').AsFloat;
      xmontotdesfal := xmontotdesfal + DM1.cdsReporte.FieldByName('MONT_DESE_FAL').AsFloat;
      xtotliqinv    := xtotliqinv    + DM1.cdsReporte.FieldByName('CANT_LIQU_INV').AsFloat;
      xtotbeninv    := xtotbeninv    + DM1.cdsReporte.FieldByName('CANT_BENE_INV').AsFloat;
      xmontotliqinv := xmontotliqinv + DM1.cdsReporte.FieldByName('MONT_BENE_INV').AsFloat;
      xmontotdesinv := xmontotdesinv + DM1.cdsReporte.FieldByName('MONT_DESE_INV').AsFloat;
      DM1.cdsReporte.Next;
   End;
   dbgreporte.Selected.Clear;
   dbgreporte.TitleLines := 2;
   dbgreporte.Selected.Add('DESC_MES'#9'20'#9'Año y mes~de proceso'#9#9);
   dbgreporte.Selected.Add('CANT_LIQU_RET'#9'12'#9'Cant.liquid.~Retiro'#9#9);
   dbgreporte.Selected.Add('CANT_BENE_RET'#9'12'#9'Cant.benefe.~Retiro'#9#9);
   dbgreporte.Selected.Add('MONT_BENE_RET'#9'12'#9'Mont.benefi.~Retiro'#9#9);
   dbgreporte.Selected.Add('MONT_DESE_RET'#9'12'#9'Mont.desemb.~Retiro'#9#9);
   dbgreporte.Selected.Add('CANT_LIQU_FAL'#9'12'#9'Cant.liquid.~Fallecimiento'#9#9);
   dbgreporte.Selected.Add('CANT_BENE_FAL'#9'12'#9'Cant.benefe.~Fallecimiento'#9#9);
   dbgreporte.Selected.Add('MONT_BENE_FAL'#9'12'#9'Mont.benefi.~Fallecimiento'#9#9);
   dbgreporte.Selected.Add('MONT_DESE_FAL'#9'12'#9'Mont.desemb.~Fallecimiento'#9#9);
   dbgreporte.Selected.Add('CANT_LIQU_INV'#9'12'#9'Cant.liquid.~Invalidez'#9#9);
   dbgreporte.Selected.Add('CANT_BENE_INV'#9'12'#9'Cant.benefe.~Invalidez'#9#9);
   dbgreporte.Selected.Add('MONT_BENE_INV'#9'12'#9'Mont.benefi.~Invalidez'#9#9);
   dbgreporte.Selected.Add('MONT_DESE_INV'#9'12'#9'Mont.desemb.~Invalidez'#9#9);
   dbgreporte.Selected.Add('CANT_LIQU_TOT'#9'12'#9'Cant.liquid.~Total'#9#9);
   dbgreporte.Selected.Add('CANT_BENE_TOT'#9'12'#9'Cant.benefe.~Total'#9#9);
   dbgreporte.Selected.Add('MONT_BENE_TOT'#9'12'#9'Mont.benefi.~Total'#9#9);
   dbgreporte.Selected.Add('MONT_DESE_TOT'#9'12'#9'Mont.desemb.~Total'#9#9);
   dbgreporte.ApplySelected;
   TNumericField(DM1.cdsReporte.FieldByName('CANT_LIQU_RET')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_BENE_RET')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_BENE_RET')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_DESE_RET')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_LIQU_FAL')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_BENE_FAL')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_BENE_FAL')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_DESE_FAL')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_LIQU_INV')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_BENE_INV')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_BENE_INV')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_DESE_INV')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_LIQU_TOT')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('CANT_BENE_TOT')).DisplayFormat := '###,###';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_BENE_TOT')).DisplayFormat := '###,###,##0.00';
   TNumericField(DM1.cdsReporte.FieldByName('MONT_DESE_TOT')).DisplayFormat := '###,###,##0.00';
   dbgreporte.ColumnByName('ANO_MES').FooterValue := 'Totales:';
   dbgreporte.ColumnByName('CANT_LIQU_RET').FooterValue := FloatToStrF(xtotliqret, ffNumber, 15,0);
   dbgreporte.ColumnByName('CANT_BENE_RET').FooterValue := FloatToStrF(xtotbenret, ffNumber, 15,0);
   dbgreporte.ColumnByName('MONT_BENE_RET').FooterValue := FloatToStrF(xmontotliqret, ffNumber, 15, 2);
   dbgreporte.ColumnByName('MONT_DESE_RET').FooterValue := FloatToStrF(xmontotdesret, ffNumber, 15, 2);
   dbgreporte.ColumnByName('CANT_LIQU_FAL').FooterValue := FloatToStrF(xtotliqfal, ffNumber, 15,0);
   dbgreporte.ColumnByName('CANT_BENE_FAL').FooterValue := FloatToStrF(xtotbenfal, ffNumber, 15,0);
   dbgreporte.ColumnByName('MONT_BENE_FAL').FooterValue := FloatToStrF(xmontotliqfal, ffNumber, 15, 2);
   dbgreporte.ColumnByName('MONT_DESE_FAL').FooterValue := FloatToStrF(xmontotdesfal, ffNumber, 15, 2);
   dbgreporte.ColumnByName('CANT_LIQU_INV').FooterValue := FloatToStrF(xtotliqinv, ffNumber, 15,0);
   dbgreporte.ColumnByName('CANT_BENE_INV').FooterValue := FloatToStrF(xtotbeninv, ffNumber, 15,0);
   dbgreporte.ColumnByName('MONT_BENE_INV').FooterValue := FloatToStrF(xmontotliqinv, ffNumber, 15, 2);
   dbgreporte.ColumnByName('MONT_DESE_INV').FooterValue := FloatToStrF(xmontotdesinv, ffNumber, 15, 2);
   dbgreporte.ColumnByName('CANT_LIQU_TOT').FooterValue := FloatToStrF(xtotliqret+xtotliqfal+xtotliqinv, ffNumber, 15,0);
   dbgreporte.ColumnByName('CANT_BENE_TOT').FooterValue := FloatToStrF(xtotbenret+xtotbenfal+xtotbeninv, ffNumber, 15,0);
   dbgreporte.ColumnByName('MONT_BENE_TOT').FooterValue := FloatToStrF(xmontotliqret+xmontotliqfal+xmontotliqinv, ffNumber, 15, 2);
   dbgreporte.ColumnByName('MONT_DESE_TOT').FooterValue := FloatToStrF(xmontotdesret+xmontotdesfal+xmontotdesinv, ffNumber, 15, 2);
   Screen.Cursor := crDefault;
end;

procedure TFliqatendesemxdesem.btnprocesarClick(Sender: TObject);
begin
   If Trim(dbdtpInicio.Text) = '' Then
   Begin
      MessageDlg('Debe ingresar fecha inicial del proceso', mtCustom, [mbOk], 0);
      dbdtpInicio.SetFocus;
      Exit;
   End;
   If Trim(dbdtpFin.Text) = '' Then
   Begin
      MessageDlg('Debe ingresar fecha final del proceso', mtCustom, [mbOk], 0);
      dbdtpFin.SetFocus;
      Exit;
   End;
   If dbdtpInicio.Date > dbdtpFin.Date Then
   Begin
      MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final', mtInformation, [mbOk], 0);
      dbdtpInicio.SetFocus;
      Exit;
   End;
   If dbdtpFin.Date > DM1.FechaSys Then
   Begin
      MessageDlg('La fecha final no puede ser mayor al día de hoy.', mtInformation, [mbOk], 0);
      dbdtpFin.Text := '';
      dbdtpFin.SetFocus;
      Exit;
   End;
   If rgtipoliq.ItemIndex = 0 Then reporte1;
   If rgtipoliq.ItemIndex = 1 Then reporte2;
   If rgtipoliq.ItemIndex = 2 Then reporte3;
end;

end.

