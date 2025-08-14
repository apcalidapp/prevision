// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        :  
// Fecha de Creación : 03/05/2016
// Autor             : Sistemas
// Objetivo          : Expediente con saldo de créditos
//
// Actualizaciones
// PRE_202207_HPC : Se añade condición al Qry para busqueda de registros antes de la fecha de liquidación 
// PRE_202211_HPC : Se añade las liquidaciones de tipo reingresante al reporte.
// HPC_202501_PRE : Se añaden nuevas columnas relacionados a la contabilización. 

unit PRE306;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, wwdbdatetimepicker,
  ppDB, ppDBPipe, ppDBBDE, ppParameter, ppBands, ppClass, ppCtrls, ppVar,
  jpeg, ppPrnabl, ppCache, ppRelatv, ppProd, ppReport, ppComm, ppEndUsr,
  ppModule, daDataModule, ExtCtrls, db, DBClient;

type
  TFexpsalcre = class(TForm)
    gbfechas: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dtpfecinicio: TwwDBDateTimePicker;
    dtpfecfinal: TwwDBDateTimePicker;
    btnprocesar: TBitBtn;
    btnimprimir: TBitBtn;
    btnaexcel: TBitBtn;
    btncerrar: TBitBtn;
    dbgreporte: TwwDBGrid;
    pprsalcre: TppReport;
    ppParameterList1: TppParameterList;
    bdesalcre: TppBDEPipeline;
    ppHeaderBand2: TppHeaderBand;
    ppShape13: TppShape;
    ppLabel13: TppLabel;
    ppImage1: TppImage;
    ppLabel16: TppLabel;
    ppltituloExtorno: TppLabel;
    pplfechas: TppLabel;
    ppLabel19: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppShape5: TppShape;
    ppLabel6: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppDetailBand2: TppDetailBand;
    ppDBText3: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    pplimpresopor: TppLabel;
    daDataModule1: TdaDataModule;
    rgtiporeporte: TRadioGroup;
    ppLabel5: TppLabel;
    ppLabel7: TppLabel;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppShape2: TppShape;
    ppLabel4: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppShape3: TppShape;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppShape4: TppShape;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppShape6: TppShape;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppShape7: TppShape;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppLine1: TppLine;
    ppDBCalc1: TppDBCalc;
    ppLine2: TppLine;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    procedure btncerrarClick(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dtpfecinicioChange(Sender: TObject);
    procedure dtpfecfinalChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rgtiporeporteClick(Sender: TObject);
//    procedure rgtiporeporteClick(Sender: TObject);
  private
    procedure limpia;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fexpsalcre: TFexpsalcre;

implementation

uses PREDM;

{$R *.dfm}

procedure TFexpsalcre.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFexpsalcre.btnprocesarClick(Sender: TObject);
Var xFecha, xSql, xSql1, xSql2:String;
    xconvig, xfsc, xmondesgrav, xmongasadm, xmondoc, xmontot:Double;
    xcancre:Integer;
begin

   Limpia;

   If rgtiporeporte.ItemIndex = -1 Then
   Begin
      MessageDlg('Debe seleccionar el tipo de reporte.', mtInformation, [mbOk], 0);
      rgtiporeporte.SetFocus;
      Exit;
   End;

   If dtpfecinicio.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha inicial no puede ser mayor a la fechas de hoy.', mtInformation, [mbOk], 0);
      dtpfecinicio.SetFocus;
      Exit;
   End;
   If dtpfecfinal.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha final no puede ser mayor a la fechas de hoy.', mtInformation, [mbOk], 0);
      dtpfecfinal.SetFocus;
      Exit;
   End;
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

   Screen.Cursor := crHourGlass;

   If rgtiporeporte.ItemIndex = 0 Then
      xSql := 'SELECT BENEFDES, SUM(CONSUMO_VIGENTE) CONSUMO_VIGENTE, SUM(MONTO_FSC) MONTO_FSC, SUM(MONTO_DESGRAV) MONTO_DESGRAV, SUM(MONTO_FLAT) MONTO_FLAT,'
      +' SUM(MONTO_INTERES) MONTO_INTERES, COUNT(*) CANTIDAD_CREDITOS, SUM(CONSUMO_VIGENTE+MONTO_FSC+MONTO_DESGRAV+MONTO_FLAT+MONTO_INTERES) MONTO_TOTAL'
      +' FROM('
      +' SELECT A.ASOID, A.PVSLBENNR, D.BENEFDES, B.CREDID, SUM(NVL(C.CREAMORT,0)) CONSUMO_VIGENTE, SUM(0) MONTO_FSC, SUM(NVL(C.MONCOBDESGRAV,0)) MONTO_DESGRAV, SUM(NVL(C.CREFLAT,0)) MONTO_FLAT,'
      +' SUM(NVL(C.CREINTERES,0)) MONTO_INTERES FROM PVS306 A, PVS307 B, CRE310 C, TGE186 D'
      +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)+' AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
      +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID = ''DSC'' AND B.TIPDES = ''C'''
      +' AND A.ASOID = C.ASOID AND B.CREDID = C.CREDID AND A.PVSLBENNR = C.NROOPE AND C.CREESTID NOT IN (''04'',''13'',''99'') AND C.NUMDEV IS NULL'
      +' AND A.PVSLTIPBE = D.TIPBENEF GROUP BY A.ASOID, A.PVSLBENNR, D.BENEFDES, B.CREDID'
      +' UNION ALL'
      +' SELECT A.ASOID, A.PVSLBENNR, D.BENEFDES, B.CREDID, SUM(0) CONSUMO_VIGENTE, SUM(NVL(B.PVSLMONTO,0)) MONTO_FSC, SUM(0) MONTO_DESGRAV, SUM(0) MONTO_FLAT, SUM(0) MONTO_INTERES'
      +' FROM PVS306 A, PVS307 B, COB_FSC_DEUDA_FSC_CAB C, TGE186 D'
      +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)
      +' AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
      +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID = ''DSC'' AND B.TIPDES = ''F'''
      +' AND A.ASOID = C.ASOID AND B.CREDID = C.NUM_DEU'
      +' AND A.PVSLTIPBE = D.TIPBENEF'
      +' GROUP BY A.ASOID, A.PVSLBENNR, D.BENEFDES, B.CREDID'
      +' ) GROUP BY BENEFDES';
   If rgtiporeporte.ItemIndex = 1 Then
   Begin
      xSql1 := 'SELECT A.ASOID, A.PVSLFECBE, A.PVSLBENNR, A.ASODNI, A.ASOCODMOD, A.ASOAPENOMDNI, D.BENEFDES, A.ASOFRESCESE,  F.OFDESNOM, H.REGPENDES, I.CREDID, I.CREFOTORG, I.TIPCREDES,'
      +' NULL NUM_FSC, NULL FEC_APL_FSC, NULL COM_FSC,'
      +' MAX(A.MONLIQBEN) MONLIQBEN, MAX(B.PVSLMONTO) MONTO_APL_CRE,  MAX(0) MON_APL_FSC, MAX(B.SALCREANTLIQ) SALCREANTLIQ, MAX(B.SALCREANTLIQ-B.PVSLMONTO) SALCREDESLIQ,'
      +' MAX(J.MONCOBDESGRAV ) MON_COB_DESGRAV, MAX(K.APLFPD) APLFPD, SUM(NVL(C.CREAMORT,0)) CONSUMO_VIGENTE, SUM(0) MONTO_FSC, SUM(NVL(C.MONCOBDESGRAV,0)) MONTO_DESGRAV,'
      +' SUM(NVL(C.CREFLAT,0)) MONTO_FLAT, SUM(NVL(C.CREINTERES,0)) MONTO_INTERES'
      +' FROM PVS306 A, PVS307 B, CRE310 C, TGE186 D, PVS301 E, APO110 F, APO201 G, APO105 H, CRE301 I,'
      +' (SELECT A.ASOID, SUM(NVL(B.CREMTOCOB,0)) MONCOBDESGRAV FROM PVS306 A, CRE310 B WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)
      +' AND A.PVSESTLIQ IN (''02'',''05'',''06'') AND A.ASOID = B.ASOID AND B.CREESTID NOT IN (''04'',''13'',''99'') AND B.NUMDEV IS NULL AND B.FORPAGID IN (''40'',''41'')'
      +' AND A.PVSLFECBE >= B.FREG GROUP BY A.ASOID'
      +' ) J,'
      +' (SELECT B.PVSLBENNR, MAX(CASE WHEN ((B.PVSLCONCE LIKE ''%SI APLICA%'') OR (B.PVSLCONCE LIKE ''%SE APLICÓ%'')) THEN ''SI'' ELSE ''NO'' END) APLFPD FROM PVS306 A, PVS307 B'
      +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)+' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLCONCE LIKE ''%PROTECCION DESGRAVAMEN%'''
      +' GROUP BY B.PVSLBENNR'
      +' ) K'
      +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)+' AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
      +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID = ''DSC'' AND B.TIPDES = ''C'' AND A.ASOID = C.ASOID AND B.CREDID = C.CREDID AND A.PVSLBENNR = C.NROOPE'
      +' AND C.CREESTID NOT IN (''04'',''13'',''99'') AND C.NUMDEV IS NULL AND A.PVSLTIPBE = D.TIPBENEF AND A.ASOID = E.ASOID AND A.PVSLBENNR = E.PVSLBENNR'
      +' AND E.OFDESIDORI = F.OFDESID AND A.ASOID = G.ASOID AND G.REGPENID = H.REGPENID AND A.ASOID = I.ASOID AND B.CREDID = I.CREDID AND A.PVSLBENNR = K.PVSLBENNR(+) AND A.ASOID = J.ASOID(+)'
      +' GROUP BY A.ASOID, A.PVSLFECBE, A.PVSLBENNR, A.ASODNI, A.ASOCODMOD, A.ASOAPENOMDNI, D.BENEFDES, A.ASOFRESCESE, F.OFDESNOM, H.REGPENDES, I.CREDID, I.CREFOTORG, I.TIPCREDES';
      xSql2 := 'SELECT A.ASOID, A.PVSLFECBE, A.PVSLBENNR, A.ASODNI, A.ASOCODMOD, A.ASOAPENOMDNI, D.BENEFDES, A.ASOFRESCESE,  F.OFDESNOM, H.REGPENDES, NULL CREDID, NULL CREFOTORG, NULL TIPCREDES,'
      +' C.NUM_DEU, C.FEC_APL_FSC, C.OBS_FSC,'
      +' MAX(A.MONLIQBEN) MONLIQBEN, MAX(0) MONTO_APL_CRE, MAX(B.PVSLMONTO) MONTO_APL_FSC, MAX(B.SALCREANTLIQ) SALCREANTLIQ, MAX(B.SALCREANTLIQ-B.PVSLMONTO) SALCREDESLIQ,'
      +' MAX(0) MONCOBDESGRAV, MAX(K.APLFPD) APLFPD, SUM(NVL(0,0)) CONSUMO_VIGENTE, SUM(NVL(B.PVSLMONTO,0)) MONTO_FSC, SUM(NVL(0,0)) MON_COB_DESGRAV,'
      +' SUM(NVL(0,0)) MONTO_FLAT, SUM(NVL(0,0)) MONTO_INTERES'
      +' FROM PVS306 A, PVS307 B, COB_FSC_DEUDA_FSC_CAB C, TGE186 D, PVS301 E, APO110 F, APO201 G, APO105 H,'
      +' (SELECT B.PVSLBENNR, MAX(CASE WHEN ((B.PVSLCONCE LIKE ''%SI APLICA%'') OR (B.PVSLCONCE LIKE ''%SE APLICÓ%'')) THEN ''SI'' ELSE ''NO'' END) APLFPD'
      +' FROM PVS306 A, PVS307 B WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)+' AND A.PVSLBENNR = B.PVSLBENNR'
      +' AND B.PVSLCONCE LIKE ''%PROTECCION DESGRAVAMEN%'' GROUP BY B.PVSLBENNR'
      +' ) K'
      +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dtpfecfinal.Text)+' AND A.PVSESTLIQ IN (''02'',''05'',''06'')'
      +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID = ''DSC'' AND B.TIPDES = ''F'' AND B.CREDID = C.NUM_DEU(+) AND A.PVSLTIPBE = D.TIPBENEF(+)'
      +' AND A.ASOID = E.ASOID(+) AND A.PVSLBENNR = E.PVSLBENNR(+) AND E.OFDESIDORI = F.OFDESID(+) AND A.ASOID = G.ASOID'
      +' AND G.REGPENID = H.REGPENID AND A.PVSLBENNR = K.PVSLBENNR(+)'
      +' GROUP BY A.ASOID, A.PVSLFECBE, A.PVSLBENNR, A.ASODNI, A.ASOCODMOD, A.ASOAPENOMDNI, D.BENEFDES, A.ASOFRESCESE, F.OFDESNOM, H.REGPENDES,C.NUM_DEU, C.FEC_APL_FSC, C.OBS_FSC';
      xSql := 'SELECT ASOID, PVSLFECBE, PVSLBENNR, ASODNI, ASOCODMOD, ASOAPENOMDNI, BENEFDES, ASOFRESCESE, OFDESNOM, REGPENDES, CREDID NUMERO_CREDITO, MAX(CREFOTORG) FECHA_CREDITO, MAX(TIPCREDES) TIPO_CREDITO,'
      +' MAX(NUM_FSC) NUMERO_FSC, MAX(FEC_APL_FSC) FECHA_APL_FSC, MAX(COM_FSC) MOTIVO_FSC, MAX(MONLIQBEN),'
      +' SUM(NVL(MONTO_APL_CRE,0)) MONTO_APL_CRE, SUM(NVL(MON_APL_FSC,0)) MON_APL_FSC,  SUM(NVL(MONTO_APL_CRE,0)+NVL(MON_APL_FSC,0)) MONTO_TOT_DESC_APL_LIQ, SUM(NVL(SALCREANTLIQ,0)) SALCREANTLIQ, SUM(NVL(SALCREDESLIQ,0)) SALCREDESLIQ,'
      +' SUM(NVL(MON_COB_DESGRAV,0)) MON_COB_DESGRAV, MAX(APLFPD) APLFPD,'
      +' SUM(NVL(CONSUMO_VIGENTE,0)) CONSUMO_VIGENTE, SUM(NVL(MONTO_FSC,0)) MONTO_FSC, SUM(NVL(MONTO_DESGRAV,0)) MONTO_DESGRAV, SUM(NVL(MONTO_FLAT,0)) MONTO_FLAT, SUM(NVL(MONTO_INTERES,0)) MONTO_INTERES'
      +' FROM'
      +' ('
      +xSql1
      +' UNION ALL '
      +xSql2
      +' ) GROUP BY ASOID, PVSLFECBE, PVSLBENNR, ASODNI, ASOCODMOD, ASOAPENOMDNI, BENEFDES, ASOFRESCESE, OFDESNOM, REGPENDES, CREDID'
      +' ORDER BY PVSLBENNR';
   End;

   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;

   Screen.Cursor := CrDefault;

   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      limpia;
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
      Exit;
   End;

   If rgtiporeporte.ItemIndex = 0 Then
   Begin
      xconvig     := 0;
      xfsc        := 0;
      xmondesgrav := 0;
      xmongasadm  := 0;
      xmondoc     := 0;
      xmontot     := 0;
      xcancre     := 0;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xconvig     := xconvig     + DM1.cdsReporte.FieldByName('CONSUMO_VIGENTE').AsFloat;
         xfsc        := xfsc        + DM1.cdsReporte.FieldByName('MONTO_FSC').AsFloat;
         xmondesgrav := xmondesgrav + DM1.cdsReporte.FieldByName('MONTO_DESGRAV').AsFloat;
         xmongasadm  := xmongasadm  + DM1.cdsReporte.FieldByName('MONTO_FLAT').AsFloat;
         xmondoc     := xmondoc     + DM1.cdsReporte.FieldByName('MONTO_INTERES').AsFloat;
         xcancre     := xcancre     + DM1.cdsReporte.FieldByName('CANTIDAD_CREDITOS').AsInteger;
         xmontot     := xmontot     + DM1.cdsReporte.FieldByName('MONTO_TOTAL').AsFloat;
         DM1.cdsReporte.Next;
      End;
      dbgreporte.Selected.Clear;
      dbgreporte.Selected.Add('BENEFDES'#9'20'#9'TIPO DE~LIQUIDACIÓN'#9#9);
      dbgreporte.Selected.Add('CONSUMO_VIGENTE'#9'15'#9'CTA.CTB 1710103~MONTO CREDITO~CONSUMO VIGENTE'#9#9);
      dbgreporte.Selected.Add('MONTO_FSC'#9'15'#9'CTA.CTB 4850001~MONTO FONDO CONTINGENCIA~ACTIVO (FSC)'#9#9);
      dbgreporte.Selected.Add('MONTO_DESGRAV'#9'15'#9'CTA.CTB 4860001~MONTO F.DESGRAVAMEN~ACTIVO'#9#9);
      dbgreporte.Selected.Add('MONTO_FLAT'#9'15'#9'CTA.CTB 75601~MONTO EN GASTOS~ADM.PRESTAMOS'#9#9);
      dbgreporte.Selected.Add('MONTO_INTERES'#9'15'#9'CTA.CTB 7710102~MONTO A DOCENTES'#9#9);
      dbgreporte.Selected.Add('CANTIDAD_CREDITOS'#9'15'#9'Nº DE CRÉDITOS~DESCONTADOS'#9#9);
      dbgreporte.Selected.Add('MONTO_TOTAL'#9'20'#9'MONTO TOTAL~S/'#9#9);
      TNumericField(DM1.cdsReporte.FieldByName('CONSUMO_VIGENTE')).DisplayFormat   := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_FSC')).DisplayFormat         := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_DESGRAV')).DisplayFormat     := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_FLAT')).DisplayFormat        := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_INTERES')).DisplayFormat     := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('CANTIDAD_CREDITOS')).DisplayFormat := '##,##0';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_TOTAL')).DisplayFormat       := '###,###,##0.00';
      dbgreporte.ApplySelected;
      dbgreporte.ColumnByName('BENEFDES').FooterValue :=   'TOTALES';
      dbgreporte.ColumnByName('CONSUMO_VIGENTE').FooterValue   := FormatFloat('#,###,##0.00',xconvig);
      dbgreporte.ColumnByName('MONTO_FSC').FooterValue         := FormatFloat('#,###,##0.00',xfsc);
      dbgreporte.ColumnByName('MONTO_DESGRAV').FooterValue     := FormatFloat('#,###,##0.00',xmondesgrav);
      dbgreporte.ColumnByName('MONTO_FLAT').FooterValue        := FormatFloat('#,###,##0.00',xmongasadm);
      dbgreporte.ColumnByName('MONTO_INTERES').FooterValue     := FormatFloat('#,###,##0.00',xmondoc);
      dbgreporte.ColumnByName('CANTIDAD_CREDITOS').FooterValue := FormatFloat('##,##0',xcancre);
      dbgreporte.ColumnByName('MONTO_TOTAL').FooterValue       := FormatFloat('#,###,##0.00',xmontot);
   End;

   If rgtiporeporte.ItemIndex = 1 Then
   Begin
      xconvig     := 0;
      xfsc        := 0;
      xmondesgrav := 0;
      xmongasadm  := 0;
      xmondoc     := 0;
      xmontot     := 0;
      xcancre     := 0;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xconvig     := xconvig     + DM1.cdsReporte.FieldByName('CONSUMO_VIGENTE').AsFloat;
         xfsc        := xfsc        + DM1.cdsReporte.FieldByName('MONTO_FSC').AsFloat;
         xmondesgrav := xmondesgrav + DM1.cdsReporte.FieldByName('MONTO_DESGRAV').AsFloat;
         xmongasadm  := xmongasadm  + DM1.cdsReporte.FieldByName('MONTO_FLAT').AsFloat;
         xmondoc     := xmondoc     + DM1.cdsReporte.FieldByName('MONTO_INTERES').AsFloat;
         DM1.cdsReporte.Next;
      End;



      dbgreporte.Selected.Clear;
      dbgreporte.Selected.Add('PVSLFECBE'#9'12'#9'Fecha~liquidación'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'10'#9'DNI~asociado'#9#9);
      dbgreporte.Selected.Add('ASOCODMOD'#9'12'#9'Código~modular'#9#9);
      dbgreporte.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellidos y~nombre(s) del asociado'#9#9);
      dbgreporte.Selected.Add('PVSLBENNR'#9'13'#9'Número~liquidación'#9#9);
      dbgreporte.Selected.Add('BENEFDES'#9'17'#9'Descripción~beneficio'#9#9);
      dbgreporte.Selected.Add('ASOFRESCESE'#9'12'#9'Fecha de~cese'#9#9);
      dbgreporte.Selected.Add('MONLIQBEN'#9'15'#9'Monto~liquidación'#9#9);
      dbgreporte.Selected.Add('OFDESNOM'#9'17'#9'Oficina~origen'#9#9);
      dbgreporte.Selected.Add('REGPENDES'#9'12'#9'Regimen~de pensión'#9#9);
      dbgreporte.Selected.Add('NUMERO_CREDITO'#9'17'#9'Número~crédito'#9#9);
      dbgreporte.Selected.Add('FECHA_CREDITO'#9'12'#9'Fecha~crédito'#9#9);
      dbgreporte.Selected.Add('TIPO_CREDITO'#9'30'#9'Tipo~crédito'#9#9);
      dbgreporte.Selected.Add('NUMERO_FSC'#9'17'#9'Número~FSC.'#9#9);
      dbgreporte.Selected.Add('FECHA_APL_FSC'#9'12'#9'Fecha~FSC.'#9#9);
      dbgreporte.Selected.Add('MOTIVO_FSC'#9'32'#9'Motivo~FSC.'#9#9);
      dbgreporte.Selected.Add('MONTO_APL_CRE'#9'15'#9'Monto aplicado~crédito'#9#9);
      dbgreporte.Selected.Add('MON_APL_FSC'#9'15'#9'Monto aplicado~FSC.'#9#9);
      dbgreporte.Selected.Add('MONTO_TOT_DESC_APL_LIQ'#9'15'#9'Monto tot.~aplicado liquidación'#9#9);
      dbgreporte.Selected.Add('SALCREANTLIQ'#9'15'#9'Saldo~antes liq.'#9#9);
      dbgreporte.Selected.Add('SALCREDESLIQ'#9'15'#9'Saldo~desp.liq.'#9#9);
      dbgreporte.Selected.Add('CONSUMO_VIGENTE'#9'15'#9'CTA.CTB 1710103~MONTO CREDITO~CONSUMO VIGENTE'#9#9);
      dbgreporte.Selected.Add('MONTO_FSC'#9'15'#9'CTA.CTB 4850001~MONTO FONDO CONTINGENCIA~ACTIVO (FSC)'#9#9);
      dbgreporte.Selected.Add('MONTO_DESGRAV'#9'15'#9'CTA.CTB 4860001~MONTO F.DESGRAVAMEN~ACTIVO'#9#9);
      dbgreporte.Selected.Add('MONTO_FLAT'#9'15'#9'CTA.CTB 75601~MONTO EN GASTOS~ADM.PRESTAMOS'#9#9);
      dbgreporte.Selected.Add('MONTO_INTERES'#9'15'#9'CTA.CTB 7710102~MONTO A DOCENTES'#9#9);
      dbgreporte.Selected.Add('MON_COB_DESGRAV'#9'15'#9'Monto apli.~Desgravamen'#9#9);
      dbgreporte.Selected.Add('APLFPD'#9'7'#9'Aplicó~FPD.'#9#9);
      TNumericField(DM1.cdsReporte.FieldByName('CONSUMO_VIGENTE')).DisplayFormat   := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_FSC')).DisplayFormat         := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_DESGRAV')).DisplayFormat     := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_FLAT')).DisplayFormat        := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTO_INTERES')).DisplayFormat     := '###,###,##0.00';
      dbgreporte.ApplySelected;
      dbgreporte.ColumnByName('TIPCREDES').FooterValue :=   'TOTALES';
      dbgreporte.ColumnByName('CONSUMO_VIGENTE').FooterValue   := FormatFloat('#,###,##0.00',xconvig);
      dbgreporte.ColumnByName('MONTO_FSC').FooterValue         := FormatFloat('#,###,##0.00',xfsc);
      dbgreporte.ColumnByName('MONTO_DESGRAV').FooterValue     := FormatFloat('#,###,##0.00',xmondesgrav);
      dbgreporte.ColumnByName('MONTO_FLAT').FooterValue        := FormatFloat('#,###,##0.00',xmongasadm);
      dbgreporte.ColumnByName('MONTO_INTERES').FooterValue     := FormatFloat('#,###,##0.00',xmondoc);
   End;

end;

procedure TFexpsalcre.btnaexcelClick(Sender: TObject);
begin
   Try
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         limpia;
         MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
         Exit;
      End;
      If rgtiporeporte.ItemIndex = 0 Then
         DM1.ExportaGridExcel(dbgreporte, 'PRE_LIQAUTONP_RES')
      Else
         DM1.ExportaGridExcel(dbgreporte, 'PRE_LIQAUTONP_DET');
   Except
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
   End;
end;

procedure TFexpsalcre.btnimprimirClick(Sender: TObject);
begin
   Try
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         limpia;
         MessageDlg('No existe información para mostrar.', mtCustom, [mbOk], 0);
         Exit;
      End;
      If rgtiporeporte.ItemIndex = 0 Then
      Begin
         pplfechas.Caption := ' FECHA DEL '+dtpfecinicio.Text+' AL '+dtpfecfinal.Text;
         pplimpresopor.Caption:='Impreso por   : '+DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','USERNOM');
         pprsalcre.Print;
         pprsalcre.Stop;
      End
      Else
      Begin
         MessageDlg('Reporte no disponible.', mtInformation, [mbOk], 0);
         Exit;
      End;

   Except
      MessageDlg('No existe información para mostrar.', mtCustom, [mbOk], 0);
   End;
End;

procedure TFexpsalcre.limpia;
begin
   If DM1.cdsReporte.Active Then DM1.cdsReporte.Close;
end;

procedure TFexpsalcre.FormKeyPress(Sender: TObject; var Key: Char);
begin
 If Key = #13 Then
   begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   end;
end;

procedure TFexpsalcre.dtpfecinicioChange(Sender: TObject);
begin
   Limpia;
end;

procedure TFexpsalcre.dtpfecfinalChange(Sender: TObject);
begin
   Limpia;
end;

procedure TFexpsalcre.FormActivate(Sender: TObject);
begin
   If DM1.cdsReporte.Active = True Then
      DM1.cdsReporte.Close;
end;


procedure TFexpsalcre.rgtiporeporteClick(Sender: TObject);
begin
   limpia;
end;

end.
