// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE296
// Formulario           : Fdespagypenpag
// Fecha de Creación    : 26/06/2017
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Reportes de Desembolsos pagados, pendientes de pago y extornados no reprogramados
// Actualizaciones
// HPC_201705_PRE : Creación
// PRE_202207_HPC : Se corrige inconsistencia en el Qry de busqueda. 
// PRE_202401_HPC : Se añade grid de resumen al reporte
unit PRE296;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, db,
  Dialogs, StdCtrls, wwdbdatetimepicker, ExtCtrls, Buttons, Grids,
  Wwdbigrd, Wwdbgrid, ppBands, ppCache, ppClass, ppProd, ppReport, ppComm,
  ppRelatv, ppDB, ppDBPipe, ppDBBDE, ppCtrls, ppPrnabl, ppVar, jpeg;

type
  TFdespagypenpag = class(TForm)
    gbfiltro: TGroupBox;
    btnimprimir: TBitBtn;
    btnaexcel: TBitBtn;
    btncerrar: TBitBtn;
    btnprocesar: TBitBtn;
    rgtiprep: TRadioGroup;
    gbfechas: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dtpfecinicio: TwwDBDateTimePicker;
    dtpfecfinal: TwwDBDateTimePicker;
    dbgreporte: TwwDBGrid;
    ppBDEReporte: TppBDEPipeline;
    pprOficio: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppShape2: TppShape;
    ppLabel2: TppLabel;
    ppShape3: TppShape;
    ppLabel3: TppLabel;
    ppShape4: TppShape;
    ppLabel4: TppLabel;
    ppShape5: TppShape;
    ppLabel5: TppLabel;
    ppShape6: TppShape;
    ppLabel6: TppLabel;
    ppShape7: TppShape;
    ppLabel7: TppLabel;
    ppImage3: TppImage;
    ppLabel114: TppLabel;
    ppltittod01: TppLabel;
    ppltittod02: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppLabel115: TppLabel;
    ppLabel116: TppLabel;
    ppLabel117: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppLabel8: TppLabel;
    ppShape8: TppShape;
    ppLine1: TppLine;
    ppLine2: TppLine;
    pplimpresopordesembolsado: TppLabel;
    pprExtorno: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape9: TppShape;
    ppLabel9: TppLabel;
    ppShape10: TppShape;
    ppLabel10: TppLabel;
    ppShape11: TppShape;
    ppLabel11: TppLabel;
    ppShape12: TppShape;
    ppLabel12: TppLabel;
    ppShape13: TppShape;
    ppLabel13: TppLabel;
    ppImage1: TppImage;
    ppLabel16: TppLabel;
    ppltituloExtorno: TppLabel;
    pplfechaextorno: TppLabel;
    ppLabel19: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable6: TppSystemVariable;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppShape16: TppShape;
    ppDBCalc2: TppDBCalc;
    ppLabel28: TppLabel;
    ppLine3: TppLine;
    ppLine4: TppLine;
    pplimpresoporextorno: TppLabel;
    ppSummaryBand1: TppSummaryBand;
    ppSummaryBand2: TppSummaryBand;
    pnlapenom: TPanel;
    Label3: TLabel;
    pnlasoapenomdni: TPanel;
    edtBuscarDet: TEdit;
    ppShape14: TppShape;
    ppLabel14: TppLabel;
    ppShape15: TppShape;
    ppLabel31: TppLabel;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    pplcanregext: TppLabel;
    ppShape17: TppShape;
    ppShape18: TppShape;
    ppLabel17: TppLabel;
    ppDBText15: TppDBText;
    ppLine5: TppLine;
    pplcandesconoficio: TppLabel;
    ppShape19: TppShape;
    ppShape20: TppShape;
    ppLabel15: TppLabel;
    ppDBText16: TppDBText;
    stnumben: TStaticText;
    stnumliq: TStaticText;
    dbgresumen: TwwDBGrid;
    rgaexcel: TRadioGroup;
    procedure rgtiprepClick(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
    procedure edtBuscarDetKeyPress(Sender: TObject; var Key: Char);
    procedure edtBuscarDetChange(Sender: TObject);
    procedure dtpfecinicioChange(Sender: TObject);
    procedure dtpfecfinalChange(Sender: TObject);
    procedure rgaexcelClick(Sender: TObject);
  private
    procedure limpia; 
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fdespagypenpag: TFdespagypenpag;

implementation

uses PREDM;

{$R *.dfm}

procedure TFdespagypenpag.rgtiprepClick(Sender: TObject);
begin
   limpia;
   If rgtiprep.ItemIndex = 0 Then gbfechas.Caption := 'Fechas Gen./oficio';
   If rgtiprep.ItemIndex = 1 Then gbfechas.Caption := 'Fechas Desem./caja';
   If rgtiprep.ItemIndex = 2 Then gbfechas.Caption := 'Fechas Extorno/pago';
   If rgtiprep.ItemIndex = 3 Then gbfechas.Caption := 'Fechas Extorno/pago';
   dtpfecinicio.Text := '';
   dtpfecfinal.Text := '';
   dtpfecinicio.SetFocus;
end;

procedure TFdespagypenpag.btnprocesarClick(Sender: TObject);
Var xpvslbennr, xSql, xSql1:String;
    xdetmontodes, xdetmoncueind: Double;
    xcanliq, xcanreg: Integer;
    xrescanliq, xressalctaind, xresmondesccred, xresmondesem: Double;
    xdetmontoext, xresmontoext, xrescanext: Double;
begin
   If (rgtiprep.ItemIndex = 0) Or ((rgtiprep.ItemIndex = 1) And ((dtpfecinicio.Text <> '') Or (dtpfecfinal.Text <> ''))) Then
   Begin
      If Trim(dtpfecinicio.Text) = '' Then
      Begin
         MessageDlg('Debe ingresar fecha inicial del proceso', mtCustom, [mbOk], 0);
         dtpfecinicio.SetFocus;
         Exit;
      End;
      If Trim(dtpfecfinal.Text) = '' Then
      Begin
         MessageDlg('Debe ingresar fecha final del proceso', mtCustom, [mbOk], 0);
         dtpfecfinal.SetFocus;
         Exit;
      End;
      If dtpfecinicio.Date > dtpfecfinal.Date Then
      Begin
         MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final', mtInformation, [mbOk], 0);
         dtpfecinicio.SetFocus;
         Exit;
      End;
      If dtpfecfinal.Date > DM1.FechaSys Then
      Begin
         MessageDlg('La fecha final no puede ser mayor al día de hoy.', mtInformation, [mbOk], 0);
         dtpfecfinal.Text := '';
         dtpfecfinal.SetFocus;
         Exit;
      End;
   End;
   If rgtiprep.ItemIndex = 0 Then
   Begin
      xSql := 'SELECT B.PVSLBENNR, F.BENEFDES, TO_DATE(E.PVSLFECBE) PVSLFECBE, E.ASODNI, B.PVSLNOFC NUMOFI, A.OFIESTADO ESTOFI, A.FREG FECOFI,'
      +' C.BANCONOM, D.TIPDESEDES, B.APENOMCOB, B.PVSLMONTO, B.FECEXT, B.FECREP, A.FECDESOFICAJ, NVL(G.PVSLMONTO,0) SALDO_CTAIND, I.FECHA FEC_HOJA_CARGO'
      +' FROM PVS203 A, PVS307 B, TGE105 C, CRE104 D, PVS306 E, TGE186 F,'
      +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) PVSLMONTO FROM PVS307  WHERE PVSLAGRID = ''DET'' AND TIPDES IN (''FA'',''FB'',''FI'') GROUP BY PVSLBENNR) G,'
      +' PVS301 H, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV I'
      +' WHERE TRUNC(A.FREG) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FREG) <= '+QuotedStr(dtpfecfinal.Text)
      +' AND A.OFIESTADO NOT IN (''EXTORNADO'', ''ANULADO'')'
      +' AND A.NOFID = B.PVSLNOFC AND B.BANCOID = C.BANCOID AND B.FORPAGOID = D.TIPDESEID AND B.PVSLBENNR = E.PVSLBENNR'
      +' AND E.PVSLTIPBE = F.TIPBENEF AND B.PVSLBENNR = G.PVSLBENNR(+) AND E.ASOID = H.ASOID AND E.PVSLBENNR = H.PVSLBENNR'
      +' AND H.CODCAREXP = I.CODCAREXP(+) AND I.CODCAREXPEST(+) = ''PENDIENTE'' ORDER BY B.PVSLBENNR';
      xSql1 := 'SELECT BENEFABR, COUNT(*) CANT_LIQUIDACIONES, SUM(NVL(SALDO_CTAIND,0)) SALDO_CTAIND, SUM(NVL(MONTO_DESC_CREDITO,0)) MONTO_DESC_CREDITO, SUM(NVL(MONTO_DESE,0)) MONTO_DESE'
      +' FROM (SELECT B.PVSLBENNR, F.BENEFABR, MAX(NVL(G.SALDO_CTAIND,0)) SALDO_CTAIND, MAX(NVL(K.MONTO_DESC_CREDITO,0)) MONTO_DESC_CREDITO, SUM(NVL(B.PVSLMONTO,0)) MONTO_DESE'
      +' FROM PVS203 A, PVS307 B, PVS306 E, TGE186 F, (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) SALDO_CTAIND FROM PVS307 WHERE PVSLAGRID = ''DET'' AND TIPDES IN (''FA'',''FB'',''FI'') GROUP BY PVSLBENNR) G,'
      +' PVS301 H, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV I,'
      +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) MONTO_DESC_CREDITO FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND TIPDES IN (''F'',''C'') GROUP BY PVSLBENNR) K'
      +' WHERE TRUNC(A.FREG) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FREG) <= '+QuotedStr(dtpfecfinal.Text)
      +' AND A.OFIESTADO NOT IN (''EXTORNADO'', ''ANULADO'') AND A.NOFID = B.PVSLNOFC AND B.PVSLAGRID = ''FPG'' AND B.FLGVOUCHER = ''N'''
      +' AND B.PVSLBENNR = E.PVSLBENNR AND B.PVSLBENNR = K.PVSLBENNR(+)'
      +' AND E.PVSLTIPBE = F.TIPBENEF AND B.PVSLBENNR = G.PVSLBENNR(+) AND E.ASOID = H.ASOID'
      +' AND E.PVSLBENNR = H.PVSLBENNR AND H.CODCAREXP = I.CODCAREXP(+) AND I.CODCAREXPEST(+) = ''PENDIENTE'''
      +' GROUP BY B.PVSLBENNR, F.BENEFABR ) GROUP BY BENEFABR';
      Screen.Cursor := crHourGlass;
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         Screen.Cursor := crDefault;
         MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
         rgtiprep.SetFocus;
         btnimprimir.Enabled := False;
         btnaexcel.Enabled := False;
         Exit;
      End;
      btnimprimir.Enabled := True;
      btnaexcel.Enabled := True;
      DM1.cdsReporte1.Close;
      DM1.cdsReporte1.DataRequest(xSql1);
      DM1.cdsReporte1.Open;
      // Limpiado saldo cuenta individual para liquidaciones con mas de un pago
      DM1.cdsReporte.First;
      xcanreg := 1;
      xcanliq := 1;
      xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
      DM1.cdsReporte.Next;
      While Not DM1.cdsReporte.Eof Do
      Begin
         If xpvslbennr = DM1.cdsReporte.FieldByName('PVSLBENNR').AsString Then
         Begin
            DM1.cdsReporte.Edit;
            DM1.cdsReporte.FieldByName('SALDO_CTAIND').AsFloat := 0;
            DM1.cdsReporte.Post;
         End
         Else xcanliq := xcanliq + 1;
         xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
         xcanreg := xcanreg + 1;
         DM1.cdsReporte.Next;
      End;
      // Totales de detalle
      xdetmontodes :=  0;
      xdetmoncueind :=  0;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xdetmontodes  := xdetmontodes   + DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat;
         xdetmoncueind := xdetmoncueind  + DM1.cdsReporte.FieldByName('SALDO_CTAIND').AsFloat;
         DM1.cdsReporte.Next;
      End;
      // Totales del resumen
      xrescanliq      := 0;
      xressalctaind   := 0;
      xresmondesccred := 0;
      xresmondesem    := 0;
      DM1.cdsReporte1.First;
      While Not DM1.cdsReporte1.Eof Do
      Begin
         xrescanliq      := xrescanliq      + DM1.cdsReporte1.FieldByName('CANT_LIQUIDACIONES').AsFloat;
         xressalctaind   := xressalctaind   + DM1.cdsReporte1.FieldByName('SALDO_CTAIND').AsFloat;
         xresmondesccred := xresmondesccred + DM1.cdsReporte1.FieldByName('MONTO_DESC_CREDITO').AsFloat;
         xresmondesem    := xresmondesem    + DM1.cdsReporte1.FieldByName('MONTO_DESE').AsFloat;
         DM1.cdsReporte1.Next;
      End;
      dbgreporte.Selected.Clear;
      dbgreporte.Selected.Add('PVSLBENNR'#9'11'#9'Número de~liquidación'#9#9);
      dbgreporte.Selected.Add('BENEFDES'#9'15'#9'Tipo~beneficio'#9#9);
      dbgreporte.Selected.Add('PVSLFECBE'#9'11'#9'Fecha de~liquidación'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
      dbgreporte.Selected.Add('NUMOFI'#9'11'#9'Número de~oficio'#9#9);
      dbgreporte.Selected.Add('FECOFI'#9'10'#9'Fecha del~oficio'#9#9);
      dbgreporte.Selected.Add('ESTOFI'#9'11'#9'Estado~oficio'#9#9);
      dbgreporte.Selected.Add('APENOMCOB'#9'52'#9'Apellido y nombre~del beneficiario'#9#9);
      dbgreporte.Selected.Add('TIPDESEDES'#9'40'#9'Forma de~desembolso'#9#9);
      dbgreporte.Selected.Add('BANCONOM'#9'23'#9'Banco de~desembolso'#9#9);
      dbgreporte.Selected.Add('SALDO_CTAIND'#9'12'#9'Saldo~Cta.Ind'#9#9);
      dbgreporte.Selected.Add('PVSLMONTO'#9'13'#9'Monto~desembolsado'#9#9);
      dbgreporte.Selected.Add('FECDESOFICAJ'#9'10'#9'Fecha de~desemb. caja'#9#9);
      dbgreporte.Selected.Add('FEC_HOJA_CARGO'#9'18'#9'Fecha~hoja de cargo'#9#9);
      dbgreporte.ApplySelected;
      dbgresumen.Selected.Clear;
      dbgresumen.Selected.Add('BENEFABR'#9'18'#9'Tipo de~liquidación'#9#9);
      dbgresumen.Selected.Add('CANT_LIQUIDACIONES'#9'15'#9'Cantidad~liquidaciones'#9#9);
      dbgresumen.Selected.Add('SALDO_CTAIND'#9'15'#9'Saldo~cta. individual'#9#9);
      dbgresumen.Selected.Add('MONTO_DESC_CREDITO'#9'15'#9'Monto~desc.crédito'#9#9);
      dbgresumen.Selected.Add('MONTO_DESE'#9'15'#9'Monto~desembolsado'#9#9);
      dbgresumen.ApplySelected;
      // Totales del detalle
      TNumericField(DM1.cdsReporte.FieldByName('PVSLMONTO')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('SALDO_CTAIND')).DisplayFormat := '###,###,##0.00';
      dbgreporte.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###,##0.00', xdetmontodes);
      dbgreporte.ColumnByName('SALDO_CTAIND').FooterValue := FormatFloat('###,###,##0.00', xdetmoncueind);
      // Totales del resumen
      TNumericField(DM1.cdsReporte1.FieldByName('CANT_LIQUIDACIONES')).DisplayFormat := '###,##0';
      TNumericField(DM1.cdsReporte1.FieldByName('SALDO_CTAIND')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte1.FieldByName('MONTO_DESC_CREDITO')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte1.FieldByName('MONTO_DESE')).DisplayFormat := '###,###,##0.00';
      dbgresumen.ColumnByName('CANT_LIQUIDACIONES').FooterValue := FormatFloat('###,##0', xrescanliq);
      dbgresumen.ColumnByName('SALDO_CTAIND').FooterValue := FormatFloat('###,###,##0.00', xressalctaind);
      dbgresumen.ColumnByName('MONTO_DESC_CREDITO').FooterValue := FormatFloat('###,###,##0.00', xresmondesccred);
      dbgresumen.ColumnByName('MONTO_DESE').FooterValue := FormatFloat('###,###,##0.00', xresmondesem);
      stnumben.Caption := 'Cantidad desembolsos   : '+  FloatToStrF(xcanreg,ffNumber,8,0);
      stnumliq.Caption := 'Cantidad liquidaciones : '+  FloatToStrF(xcanliq,ffNumber,8,0);
      Screen.Cursor := crDefault;
   End;
   If rgtiprep.ItemIndex = 1 Then
   Begin
      xSql := 'SELECT CASE WHEN NVL(B.FLAEXT,''N'') = ''N'' THEN ''DESEMBOLSADO'' ELSE ''EXTORNADO'' END ESTADO, B.PVSLBENNR, F.BENEFDES, TRUNC(E.PVSLFECBE) PVSLFECBE, E.ASODNI,'
      +' CASE WHEN NVL(B.FLAEXT,''N'') = ''S'' THEN B.OFIEXT ELSE B.PVSLNOFC END NUMOFI, A.OFIESTADO ESTOFI, A.FREG FECOFI, C.BANCONOM, D.TIPDESEDES, B.APENOMCOB, B.PVSLMONTO,'
      +' B.FECEXT, B.FECREP, TRUNC(A.FECDESOFICAJ) FECDESOFICAJ, NVL(G.PVSLMONTO,0) SALDO_CTAIND, TRUNC(I.FECHA) FEC_HOJA_CARGO'
      +' FROM PVS203 A, PVS307 B, TGE105 C, CRE104 D, PVS306 E, TGE186 F,'
      +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) PVSLMONTO FROM PVS307 WHERE PVSLAGRID = ''DET'' AND TIPDES IN (''FA'',''FB'',''FI'') GROUP BY PVSLBENNR) G,'
      +' PVS301 H, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV I'
      +' WHERE TRUNC(A.FECDESOFICAJ) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECDESOFICAJ) <= '+QuotedStr(dtpfecfinal.Text)
      +' AND A.OFIESTADO NOT IN (''EXTORNADO'', ''ANULADO'')'
      +' AND ((NVL(B.FLAEXT,''N'') = ''S'' AND A.NOFID = B.OFIEXT) OR (NVL(B.FLAEXT,''N'') = ''N'' AND A.NOFID = B.PVSLNOFC))'
      +' AND B.BANCOID = C.BANCOID AND B.FORPAGOID = D.TIPDESEID AND B.PVSLBENNR = E.PVSLBENNR AND E.PVSLTIPBE = F.TIPBENEF'
      +' AND B.PVSLBENNR = G.PVSLBENNR(+) AND E.ASOID = H.ASOID(+) AND E.PVSLBENNR = H.PVSLBENNR(+)'
      +' AND H.CODCAREXP = I.CODCAREXP(+) AND I.CODCAREXPEST(+) = ''PENDIENTE'' ORDER BY B.PVSLBENNR';

      xSql1 := 'SELECT BENEFABR, COUNT(*) CANT_LIQUIDACIONES, SUM(NVL(SALDO_CTAIND,0)) SALDO_CTAIND, SUM(NVL(MONTO_DESC_CREDITO,0)) MONTO_DESC_CREDITO, SUM(NVL(MONTO_DESE,0)) MONTO_DESE FROM ('
      +' SELECT B.PVSLBENNR, F.BENEFABR, MAX(NVL(G.SALDO_CTAIND,0)) SALDO_CTAIND, MAX(NVL(K.MONTO_DESC_CREDITO,0)) MONTO_DESC_CREDITO,'
      +' SUM(NVL(B.PVSLMONTO,0)) MONTO_DESE'
      +' FROM PVS203 A, PVS307 B, PVS306 E, TGE186 F,'
      +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) SALDO_CTAIND FROM PVS307 WHERE PVSLAGRID = ''DET'' AND TIPDES IN (''FA'',''FB'',''FI'') GROUP BY PVSLBENNR) G,'
      +' PVS301 H, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV I,'
      +' (SELECT PVSLBENNR, SUM(NVL(PVSLMONTO,0)) MONTO_DESC_CREDITO FROM PVS307 WHERE PVSLAGRID = ''DSC'' AND TIPDES IN (''F'',''C'') GROUP BY PVSLBENNR) K'
      +' WHERE TRUNC(A.FECDESOFICAJ) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECDESOFICAJ) <= '+QuotedStr(dtpfecfinal.Text)
      +' AND A.OFIESTADO NOT IN (''EXTORNADO'', ''ANULADO'')'
      +' AND ((NVL(B.FLAEXT,''N'') = ''S'' AND A.NOFID = B.OFIEXT) OR (NVL(B.FLAEXT,''N'') = ''N'' AND A.NOFID = B.PVSLNOFC))'
      +' AND B.PVSLAGRID IN (''FPG'',''RET'') AND B.FLGVOUCHER = ''N'''
      +' AND B.PVSLBENNR = E.PVSLBENNR'
      +' AND E.PVSLTIPBE = F.TIPBENEF'
      +' AND B.PVSLBENNR = G.PVSLBENNR(+)'
      +' AND E.ASOID = H.ASOID(+) AND E.PVSLBENNR = H.PVSLBENNR(+)'
      +' AND H.CODCAREXP = I.CODCAREXP(+)'
      +' AND I.CODCAREXPEST(+) = ''PENDIENTE'''
      +' AND B.PVSLBENNR = K.PVSLBENNR(+)'
      +' GROUP BY B.PVSLBENNR, F.BENEFABR'
      +' ) GROUP BY BENEFABR';

      Screen.Cursor := crHourGlass;
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         Screen.Cursor := crDefault;
         MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
         rgtiprep.SetFocus;
         btnimprimir.Enabled := False;
         btnaexcel.Enabled := False;
         Exit;
      End;
      btnimprimir.Enabled := True;
      btnaexcel.Enabled := True;
      DM1.cdsReporte1.Close;
      DM1.cdsReporte1.DataRequest(xSql1);
      DM1.cdsReporte1.Open;
      // Limpiado saldo cuenta individual para liquidaciones con mas de un pago
      DM1.cdsReporte.First;
      xcanreg := 1;
      xcanliq := 1;
      xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
      DM1.cdsReporte.Next;
      While Not DM1.cdsReporte.Eof Do
      Begin
         If xpvslbennr = DM1.cdsReporte.FieldByName('PVSLBENNR').AsString Then
         Begin
            DM1.cdsReporte.Edit;
            DM1.cdsReporte.FieldByName('SALDO_CTAIND').AsFloat := 0;
            DM1.cdsReporte.Post;
         End
         Else xcanliq := xcanliq + 1;
         xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
         xcanreg := xcanreg + 1;
         DM1.cdsReporte.Next;
      End;
      // Totales de detalle
      xdetmontodes :=  0;
      xdetmoncueind :=  0;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xdetmontodes  := xdetmontodes   + DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat;
         xdetmoncueind := xdetmoncueind  + DM1.cdsReporte.FieldByName('SALDO_CTAIND').AsFloat;
         DM1.cdsReporte.Next;
      End;
      // Totales del resumen
      xrescanliq      := 0;
      xressalctaind   := 0;
      xresmondesccred := 0;
      xresmondesem    := 0;
      DM1.cdsReporte1.First;
      While Not DM1.cdsReporte1.Eof Do
      Begin
         xrescanliq      := xrescanliq      + DM1.cdsReporte1.FieldByName('CANT_LIQUIDACIONES').AsFloat;
         xressalctaind   := xressalctaind   + DM1.cdsReporte1.FieldByName('SALDO_CTAIND').AsFloat;
         xresmondesccred := xresmondesccred + DM1.cdsReporte1.FieldByName('MONTO_DESC_CREDITO').AsFloat;
         xresmondesem    := xresmondesem    + DM1.cdsReporte1.FieldByName('MONTO_DESE').AsFloat;
         DM1.cdsReporte1.Next;
      End;
      dbgreporte.Selected.Clear;
      dbgreporte.Selected.Add('PVSLBENNR'#9'11'#9'Número de~liquidación'#9#9);
      dbgreporte.Selected.Add('BENEFDES'#9'15'#9'Tipo~beneficio'#9#9);
      dbgreporte.Selected.Add('PVSLFECBE'#9'11'#9'Fecha de~liquidación'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
      dbgreporte.Selected.Add('NUMOFI'#9'11'#9'Número de~oficio'#9#9);
      dbgreporte.Selected.Add('FECDESOFICAJ'#9'10'#9'Fecha de~desemb. caja'#9#9);
      dbgreporte.Selected.Add('ESTOFI'#9'11'#9'Estado~oficio'#9#9);
      dbgreporte.Selected.Add('APENOMCOB'#9'52'#9'Apellido y nombre~del beneficiario'#9#9);
      dbgreporte.Selected.Add('TIPDESEDES'#9'40'#9'Forma de~desembolso'#9#9);
      dbgreporte.Selected.Add('BANCONOM'#9'23'#9'Banco de~desembolso'#9#9);
      dbgreporte.Selected.Add('FECOFI'#9'10'#9'Fecha del~oficio'#9#9);
      dbgreporte.Selected.Add('SALDO_CTAIND'#9'12'#9'Saldo~Cta.Ind'#9#9);
      dbgreporte.Selected.Add('PVSLMONTO'#9'13'#9'Monto~desembolsado'#9#9);
      dbgreporte.Selected.Add('FEC_HOJA_CARGO'#9'18'#9'Fecha~hoja de cargo'#9#9);
      dbgreporte.ApplySelected;
      dbgresumen.Selected.Clear;
      dbgresumen.Selected.Add('BENEFABR'#9'18'#9'Tipo de~liquidación'#9#9);
      dbgresumen.Selected.Add('CANT_LIQUIDACIONES'#9'15'#9'Cantidad~liquidaciones'#9#9);
      dbgresumen.Selected.Add('SALDO_CTAIND'#9'15'#9'Saldo~cta. individual'#9#9);
      dbgresumen.Selected.Add('MONTO_DESC_CREDITO'#9'15'#9'Monto~desc.crédito'#9#9);
      dbgresumen.Selected.Add('MONTO_DESE'#9'15'#9'Monto~desembolsado'#9#9);
      dbgresumen.ApplySelected;
      // Totales del detalle
      TNumericField(DM1.cdsReporte.FieldByName('PVSLMONTO')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('SALDO_CTAIND')).DisplayFormat := '###,###,##0.00';
      dbgreporte.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###,##0.00', xdetmontodes);
      dbgreporte.ColumnByName('SALDO_CTAIND').FooterValue := FormatFloat('###,###,##0.00', xdetmoncueind);
      // Totales del resumen
      TNumericField(DM1.cdsReporte1.FieldByName('CANT_LIQUIDACIONES')).DisplayFormat := '###,##0';
      TNumericField(DM1.cdsReporte1.FieldByName('SALDO_CTAIND')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte1.FieldByName('MONTO_DESC_CREDITO')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte1.FieldByName('MONTO_DESE')).DisplayFormat := '###,###,##0.00';
      dbgresumen.ColumnByName('CANT_LIQUIDACIONES').FooterValue := FormatFloat('###,##0', xrescanliq);
      dbgresumen.ColumnByName('SALDO_CTAIND').FooterValue := FormatFloat('###,###,##0.00', xressalctaind);
      dbgresumen.ColumnByName('MONTO_DESC_CREDITO').FooterValue := FormatFloat('###,###,##0.00', xresmondesccred);
      dbgresumen.ColumnByName('MONTO_DESE').FooterValue := FormatFloat('###,###,##0.00', xresmondesem);
      stnumben.Caption := 'Cantidad desembolsos   : '+  FloatToStrF(xcanreg,ffNumber,8,0);
      stnumliq.Caption := 'Cantidad liquidaciones : '+  FloatToStrF(xcanliq,ffNumber,8,0);
      Screen.Cursor := crDefault;
   End;
   If rgtiprep.ItemIndex = 2 Then
   Begin
      xSql := 'SELECT TO_DATE(A.FECEXT) FECEXT, A.APENOMCOB, B.PVSLBENNR, TO_DATE(B.PVSLFECBE) PVSLFECBE, B.ASODNI,  A.PVSLSALDO PVSLMONTO, C.USERNOM, D.OFDESNOM'
      +' FROM PVS307 A, PVS306 B, TGE006 C, APO110 D, PVS301 E'
      +' WHERE NVL(A.FLAEXT,''N'') = ''S'' AND A.CODREP IS NULL';
      If (Trim(dtpfecinicio.Text) <> '') And (Trim(dtpfecfinal.Text) <> '') Then
         xSql := xSql + ' AND TRUNC(A.FECEXT) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECEXT) <= '+QuotedStr(dtpfecfinal.Text);
      xSql := xSql + ' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSESTLIQ NOT IN (''04'',''13'')'
      +' AND A.USUEXT = C.USERID(+) AND B.ASOID = E.ASOID(+) AND B.PVSEXPNRO = E.PVSEXPNRO(+) AND E.OFIORIEXP = D.OFDESID(+) ORDER BY A.PVSLBENNR';
      xSql1 := 'SELECT BENEFABR, COUNT(*) CANTIDAD, SUM(NVL(PVSLSALDO,0)) MONTO_EXTORNADO FROM'
      +' (SELECT B.BENEFABR, A.PVSLSALDO FROM PVS307 A, TGE186 B, PVS306 C'
      +' WHERE NVL(A.FLAEXT,''N'') = ''S'' AND A.CODREP IS NULL';
      If (Trim(dtpfecinicio.Text) <> '') And (Trim(dtpfecfinal.Text) <> '') Then
         xSql1 := xSql1 + ' AND TRUNC(A.FECEXT) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECEXT) <= '+QuotedStr(dtpfecfinal.Text);
      xSql1 := xSql1 + ' AND C.PVSESTLIQ NOT IN (''04'',''13'') AND A.PVSLAGRID = ''FPG'' AND A.FLGVOUCHER = ''N'''
      +' AND A.PVSLBENNR = C.PVSLBENNR AND A.PVSLTIPBE = B.TIPBENEF) GROUP BY BENEFABR';
      Screen.Cursor := crHourGlass;
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         Screen.Cursor := crDefault;
         MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
         rgtiprep.SetFocus;
         btnimprimir.Enabled := False;
         btnaexcel.Enabled := False;
         Exit;
      End;
      btnimprimir.Enabled := True;
      btnaexcel.Enabled := True;
      DM1.cdsReporte1.Close;
      DM1.cdsReporte1.DataRequest(xSql1);
      DM1.cdsReporte1.Open;
      // Contando registros
      DM1.cdsReporte.First;
      xcanreg := 1;
      xcanliq := 1;
      xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
      DM1.cdsReporte.Next;
      While Not DM1.cdsReporte.Eof Do
      Begin
         If xpvslbennr = DM1.cdsReporte.FieldByName('PVSLBENNR').AsString Then
         Else xcanliq := xcanliq + 1;
         xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
         xcanreg := xcanreg + 1;
         DM1.cdsReporte.Next;
      End;
      xdetmontoext := 0;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xdetmontoext := xdetmontoext + DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat;
         DM1.cdsReporte.Next;
      End;
      xresmontoext := 0;
      xrescanext := 0;
      DM1.cdsReporte1.First;
      While Not DM1.cdsReporte1.Eof Do
      Begin
         xresmontoext := xresmontoext + DM1.cdsReporte1.FieldByName('MONTO_EXTORNADO').AsFloat;
         xrescanext   :=  xrescanext + DM1.cdsReporte1.FieldByName('CANTIDAD').AsFloat;
         DM1.cdsReporte1.Next;
      End;
      stnumben.Caption := 'Cantidad desembolsos   : '+  FloatToStrF(xcanreg,ffNumber,8,0);
      stnumliq.Caption := 'Cantidad liquidaciones : '+  FloatToStrF(xcanliq,ffNumber,8,0);
      dbgreporte.Selected.Clear;
      dbgreporte.Selected.Add('FECEXT'#9'10'#9'Fecha de~extorno'#9#9);
      dbgreporte.Selected.Add('APENOMCOB'#9'52'#9'Apellido y nombre~del beneficiario'#9#9);
      dbgreporte.Selected.Add('PVSLBENNR'#9'11'#9'Número de~liquidación'#9#9);
      dbgreporte.Selected.Add('PVSLFECBE'#9'10'#9'Fecha de~liquidación'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
      dbgreporte.Selected.Add('PVSLMONTO'#9'13'#9'Monto~extornado'#9#9);
      dbgreporte.Selected.Add('USERNOM'#9'30'#9'Usuario que~extorna'#9#9);
      dbgreporte.Selected.Add('OFDESNOM'#9'23'#9'Oficina ori.~expediente'#9#9);
      dbgreporte.ApplySelected;
      TNumericField(DM1.cdsReporte.FieldByName('PVSLMONTO')).DisplayFormat := '###,###,##0.00';
      dbgreporte.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###,##0.00', xdetmontoext);
      dbgresumen.Selected.Clear;
      dbgresumen.Selected.Add('BENEFABR'#9'18'#9'Tipo de~liquidación'#9#9);
      dbgresumen.Selected.Add('CANTIDAD'#9'15'#9'Cantidad~extornos'#9#9);
      dbgresumen.Selected.Add('MONTO_EXTORNADO'#9'15'#9'Monto~extornado'#9#9);
      dbgresumen.ApplySelected;
      TNumericField(DM1.cdsReporte1.FieldByName('MONTO_EXTORNADO')).DisplayFormat := '###,###,##0.00';
      dbgresumen.ColumnByName('MONTO_EXTORNADO').FooterValue := FormatFloat('###,###,##0.00', xresmontoext);
      TNumericField(DM1.cdsReporte1.FieldByName('CANTIDAD')).DisplayFormat := '###,##0';
      dbgresumen.ColumnByName('CANTIDAD').FooterValue := FormatFloat('###,##0', xrescanext);
      Screen.Cursor := crDefault;
      btnimprimir.Enabled := False;
      btnaexcel.Enabled := True;
   End;
   // Inicio: PRE_202207_PRE
   If rgtiprep.ItemIndex = 3 Then
   Begin
      // xSql := 'SELECT B.PVSLBENNR, TO_DATE(B.PVSLFECBE) PVSLFECBE, B.ASODNI, A.PVSLSALDO PVSLMONTO, TO_DATE(A.FECEXT) FECEXT, A.APENOMCOB, C.USERNOM USUEXT, D.OFDESNOM OFIUSUEXT,'
      // +' G.USERNOM USUREP, A.OFIEXT OFICIOEXT, TRUNC(F.FREG) FECOFIEXT, F.FECDESOFICAJ'
      // +' FROM PVS307 A, PVS306 B, TGE006 C, APO110 D, PVS301 E, PVS203 F, TGE006 G'
      // +' WHERE A.FECEXT IS NOT NULL AND A.FECREP IS NOT NULL';
      // If (Trim(dtpfecinicio.Text) <> '') And (Trim(dtpfecfinal.Text) <> '') Then
      //    xSql := xSql + ' AND TRUNC(A.FECEXT) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECEXT) <= '+QuotedStr(dtpfecfinal.Text);
      // xSql := xSql + 'AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSESTLIQ NOT IN (''04'',''13'')'
      //  +' AND A.USUEXT = C.USERID AND C.OFDESID = D.OFDESID'
      // +' AND A.USUREP = G.USERID'
      // +' AND B.ASOID = E.ASOID AND B.PVSLBENNR = E.PVSLBENNR'
      // +' AND A.OFIEXT = F.NOFID'
      // +' ORDER BY A.PVSLBENNR';

      xSql := 'SELECT B.PVSLBENNR, TO_DATE(B.PVSLFECBE) PVSLFECBE, B.ASODNI, A.PVSLSALDO PVSLMONTO, TO_DATE(A.FECEXT) FECEXT, A.APENOMCOB,'
      +' C.USERNOM USUEXT, D.OFDESNOM OFIUSUEXT, G.USERNOM USUREP, A.OFIEXT OFICIOEXT, TRUNC(F.FREG) FECOFIEXT, F.FECDESOFICAJ'
      +' FROM PVS307 A, PVS306 B, TGE006 C, APO110 D, PVS301 E, PVS203 F,'
      +' (SELECT A.PVSLBENNR, MAX(A.CODREP) CODREP,  MAX(B.USERNOM) USERNOM FROM PVS307 A, TGE006 B WHERE NVL(A.FLAREP,''N'') = ''S'' AND A.USUREP = B.USERID GROUP BY A.PVSLBENNR) G'
      +' WHERE NVL(A.FLAEXT,''N'') = ''S'' AND A.CODREP IS NOT NULL';
      If (Trim(dtpfecinicio.Text) <> '') And (Trim(dtpfecfinal.Text) <> '') Then
         xSql := xSql + ' AND TRUNC(A.FECEXT) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECEXT) <= '+QuotedStr(dtpfecfinal.Text);
      xSql := xSql + ' AND A.USUEXT = C.USERID AND C.OFDESID = D.OFDESID AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSESTLIQ NOT IN (''04'',''13'')'
      +' AND B.PVSLBENNR = E.PVSLBENNR AND A.OFIEXT = F.NOFID AND A.PVSLBENNR = G.PVSLBENNR(+) AND A.CODREP = G.CODREP(+) AND B.ASOID = E.ASOID ORDER BY A.PVSLBENNR';


      xSql1 := 'SELECT F.BENEFABR, COUNT(*) CANT_LIQUIDACIONES, SUM(NVL(A.PVSLSALDO,0)) MONTO_DESEM'
      +' FROM PVS307 A, PVS306 B, PVS301 E, TGE186 F'
      +' WHERE NVL(A.FLAEXT,''N'') = ''S'' AND A.CODREP IS NOT NULL';
      // +' WHERE A.FECEXT IS NOT NULL AND A.FECREP IS NOT NULL';
      If (Trim(dtpfecinicio.Text) <> '') And (Trim(dtpfecfinal.Text) <> '') Then
         xSql1 := xSql1 + ' AND TRUNC(A.FECEXT) >= '+QuotedStr(dtpfecinicio.Text)+' AND TRUNC(A.FECEXT) <= '+QuotedStr(dtpfecfinal.Text);
      xSql1 := xSql1 + ' AND A.PVSLAGRID = ''FPG'' AND A.FLGVOUCHER = ''N'''
      +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSESTLIQ IN (''02'',''05'', ''06'')'
      +' AND B.ASOID = E.ASOID AND B.PVSLBENNR = E.PVSLBENNR AND B.PVSLTIPBE = F.TIPBENEF GROUP BY F.BENEFABR';

      Screen.Cursor := crHourGlass;
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         Screen.Cursor := crDefault;
         MessageDlg('No existe información para mostrar.', mtInformation, [mbOk], 0);
         rgtiprep.SetFocus;
         btnimprimir.Enabled := False;
         btnaexcel.Enabled := False;
         Exit;
      End;
      btnimprimir.Enabled := True;
      btnaexcel.Enabled := True;
      DM1.cdsReporte1.Close;
      DM1.cdsReporte1.DataRequest(xSql1);
      DM1.cdsReporte1.Open;
      // Contando registros
      DM1.cdsReporte.First;
      xcanreg := 1;
      xcanliq := 1;
      xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
      DM1.cdsReporte.Next;
      While Not DM1.cdsReporte.Eof Do
      Begin
         If xpvslbennr = DM1.cdsReporte.FieldByName('PVSLBENNR').AsString Then
         Else xcanliq := xcanliq + 1;
         xpvslbennr := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
         xcanreg := xcanreg + 1;
         DM1.cdsReporte.Next;
      End;
      xdetmontoext := 0;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xdetmontoext := xdetmontoext + DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat;
         DM1.cdsReporte.Next;
      End;
      xresmontoext := 0;
      xrescanext := 0;
      DM1.cdsReporte1.First;
      While Not DM1.cdsReporte1.Eof Do
      Begin
         xresmontoext := xresmontoext + DM1.cdsReporte1.FieldByName('MONTO_DESEM').AsFloat;
         xrescanext   := xrescanext   + DM1.cdsReporte1.FieldByName('CANT_LIQUIDACIONES').AsFloat;
         DM1.cdsReporte1.Next;
      End;
      dbgreporte.Selected.Clear;
      dbgreporte.Selected.Add('FECEXT'#9'10'#9'Fecha de~extorno'#9#9);
      dbgreporte.Selected.Add('APENOMCOB'#9'52'#9'Apellido y nombre~del beneficiario'#9#9);
      dbgreporte.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
      dbgreporte.Selected.Add('PVSLBENNR'#9'11'#9'Número de~liquidación'#9#9);
      dbgreporte.Selected.Add('PVSLFECBE'#9'10'#9'Fecha de~liquidación'#9#9);
      dbgreporte.Selected.Add('PVSLMONTO'#9'13'#9'Monto~extornado'#9#9);
      dbgreporte.Selected.Add('USUEXT'#9'32'#9'Usuario que~extorna'#9#9);
      dbgreporte.Selected.Add('OFIUSUEXT'#9'23'#9'Oficina de~extorno'#9#9);
      dbgreporte.Selected.Add('USUREP'#9'32'#9'Usuario~que reprograma'#9#9);
      dbgreporte.Selected.Add('OFICIOEXT'#9'12'#9'Num.ofic.~extornado'#9#9);
      dbgreporte.Selected.Add('FECOFIEXT'#9'12'#9'Fec.ofic.~extornado'#9#9);
      dbgreporte.Selected.Add('FECDESOFICAJ'#9'12'#9'Fecha desem.~caja'#9#9);
      dbgreporte.ApplySelected;
      TNumericField(DM1.cdsReporte.FieldByName('PVSLMONTO')).DisplayFormat := '###,###,##0.00';
      dbgreporte.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###,##0.00', xdetmontoext);
      dbgresumen.Selected.Clear;
      dbgresumen.Selected.Add('BENEFABR'#9'18'#9'Tipo de~liquidación'#9#9);
      dbgresumen.Selected.Add('CANT_LIQUIDACIONES'#9'15'#9'Cantidad~desembolsos'#9#9);
      dbgresumen.Selected.Add('MONTO_DESEM'#9'15'#9'Mto.ext.~pagado'#9#9);
      dbgresumen.ApplySelected;
      TNumericField(DM1.cdsReporte1.FieldByName('MONTO_DESEM')).DisplayFormat := '###,###,##0.00';
      dbgresumen.ColumnByName('MONTO_DESEM').FooterValue := FormatFloat('###,###,##0.00', xresmontoext);
      TNumericField(DM1.cdsReporte1.FieldByName('CANT_LIQUIDACIONES')).DisplayFormat := '###,##0';
      dbgresumen.ColumnByName('CANT_LIQUIDACIONES').FooterValue := FormatFloat('###,##0', xrescanext);
      stnumben.Caption := 'Cantidad desembolsos   : '+  FloatToStrF(xcanreg,ffNumber,8,0);
      stnumliq.Caption := 'Cantidad liquidaciones : '+  FloatToStrF(xcanliq,ffNumber,8,0);
      Screen.Cursor := crDefault;
      btnimprimir.Enabled := False;
      btnaexcel.Enabled := True;
   End;
end;

procedure TFdespagypenpag.btncerrarClick(Sender: TObject);
begin
  Fdespagypenpag.Close;
end;

procedure TFdespagypenpag.btnaexcelClick(Sender: TObject);
begin
   rgaexcel.ItemIndex := -1;
   rgaexcel.Visible := True;
end;

procedure TFdespagypenpag.FormKeyPress(Sender: TObject; var Key: Char);
begin
 If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFdespagypenpag.FormActivate(Sender: TObject);
begin
   rgtiprep.ItemIndex := 0;
   dtpfecinicio.SetFocus;
   btnimprimir.Enabled := False;
   btnaexcel.Enabled := False;
   If DM1.cdsReporte.Active = True Then DM1.cdsReporte.Close;
   If DM1.cdsReporte1.Active = True Then DM1.cdsReporte1.Close;   
end;

procedure TFdespagypenpag.btnimprimirClick(Sender: TObject);
begin
   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      MessageDlg('No existe información para mostrar', mtInformation, [mbOk], 0);
      Exit;
   End;
   If rgtiprep.ItemIndex = 0 Then
   Begin
      ppltittod01.Caption := 'DESEMBOLSOS EFECTUADOS';
      ppltittod02.Caption := 'DEL '+dtpfecinicio.Text+' AL '+dtpfecfinal.Text;
      pplcandesconoficio.Caption := 'Cantidad de registros : '+IntToStr(DM1.cdsReporte.RecordCount);
      pplimpresopordesembolsado.Caption := 'Impreso por : '+DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario);
      pprOficio.print;
   End;

   If rgtiprep.ItemIndex = 1 Then
   Begin
      ppltituloExtorno.Caption := 'EXTORNOS NO REPROGRAMADOS';
      If Trim(dtpfecinicio.Text) <> '' Then
         pplfechaextorno.Caption := 'DEL '+dtpfecinicio.Text+' AL '+dtpfecfinal.Text
      Else
         pplfechaextorno.Caption := 'TOTALES';
      pplimpresoporextorno.Caption := 'Impreso por : '+DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario);
      pplcanregext.Caption := 'Cantidad de registros : '+IntToStr(DM1.cdsReporte.RecordCount);
      pprExtorno.Print;
   End;
end;

procedure TFdespagypenpag.edtBuscarDetKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key=#13 Then
  Begin
    If Length(Trim(edtBuscarDet.Text))>0 Then
    Begin
      edtBuscarDet.Text := '';
      dbgreporte.SetFocus;
    End
    Else
    Begin
      MessageDlg('Debe Digitar El Nombre Del Asociado, Para Iniciar La Busqueda', mtError,[mbOk], 0 );
      edtBuscarDet.SetFocus;
    End;
  End;
end;

procedure TFdespagypenpag.edtBuscarDetChange(Sender: TObject);
begin
   If Length(Trim(edtBuscarDet.Text))>0 Then
      DM1.cdsReporte.Locate('APENOMCOB', VarArrayOf([TRIM(edtBuscarDet.Text)]), [loPartialKey]);
end;

procedure TFdespagypenpag.limpia;
begin
   If DM1.cdsReporte.Active Then DM1.cdsReporte.Close;
   If DM1.cdsReporte1.Active Then DM1.cdsReporte1.Close;
   stnumliq.Caption := '';
   stnumben.Caption := '';
   btnaexcel.Enabled := False;
   btnimprimir.Enabled := False;
end;

procedure TFdespagypenpag.dtpfecinicioChange(Sender: TObject);
begin
limpia;
end;

procedure TFdespagypenpag.dtpfecfinalChange(Sender: TObject);
begin
limpia;
end;

procedure TFdespagypenpag.rgaexcelClick(Sender: TObject);
begin
   If rgaexcel.ItemIndex = 0 Then
   Begin
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         MessageDlg('No existe información para mostrar', mtInformation, [mbOk], 0);
         Exit;
      End;
      If rgtiprep.ItemIndex = 0 Then DM1.ExportaGridExcel(dbgreporte, 'PRE_DETGENOFICIO');
      If rgtiprep.ItemIndex = 1 Then DM1.ExportaGridExcel(dbgreporte, 'PRE_DETDESCAJA');
      If rgtiprep.ItemIndex = 2 Then DM1.ExportaGridExcel(dbgreporte, 'PRE_DETEXTNOPROG');
      If rgtiprep.ItemIndex = 3 Then DM1.ExportaGridExcel(dbgreporte, 'PRE_DETEXTPAG');
   End;
   If rgaexcel.ItemIndex = 1 Then
   Begin
      If DM1.cdsReporte1.RecordCount = 0 Then
      Begin
         MessageDlg('No existe información para mostrar', mtInformation, [mbOk], 0);
         Exit;
      End;
      If rgtiprep.ItemIndex = 0 Then DM1.ExportaGridExcel(dbgresumen, 'PRE_RESGENOFICIO');
      If rgtiprep.ItemIndex = 1 Then DM1.ExportaGridExcel(dbgresumen, 'PRE_RESDESCAJA');
      If rgtiprep.ItemIndex = 2 Then DM1.ExportaGridExcel(dbgresumen, 'PRE_RESEXTNOPROG');
      If rgtiprep.ItemIndex = 3 Then DM1.ExportaGridExcel(dbgresumen, 'PRE_RESEXTPAG');
   End;
   rgaexcel.Visible := False;
end;

end.

