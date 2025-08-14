// Inicio Uso Estándares : 01/08/2011
// Unidad                : Previsión Social
// Formulario            : Fcuocrexben
// Fecha de Creación     : 01/08/2011
// Autor                 : Equipo de desarrollo
// Objetivo              : Cuotas de créditos descuentos por Beneficios
// Actualizaciones
// HPC_201307_PRE   : Añade imagen del nuevo logo institucional
// SPP_201401_PRE   : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201503_PRE   : Se añade a la consulta lo recuperado por el FSC

unit PRE929;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, wwdbdatetimepicker, ppDB, ppDBPipe, ppDBBDE,
  ppComm, ppRelatv, ppProd, ppClass, ppReport, ppVar, ppPrnabl, ppCtrls,
  ppBands, ppCache, Grids, Wwdbigrd, Wwdbgrid, DBGrids, DB, jpeg,
  DBClient, ExtCtrls, ppEndUsr, ppParameter, Wwdatsrc, wwclient;

type
  TFcuocrexben = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbdtpInicial: TwwDBDateTimePicker;
    dbdtpFinal: TwwDBDateTimePicker;
    dbgcuocre: TwwDBGrid;
    btnImprime: TBitBtn;
    btnPrevio: TBitBtn;
    btnaexcel: TBitBtn;
    btncerrar: TBitBtn;
    pprcuocrepagxben: TppReport;
    ppHeaderBand1: TppHeaderBand;
    pplblTitulo: TppLabel;
    ppltitulo02: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel22: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppSystemVariable3: TppSystemVariable;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppShape2: TppShape;
    ppLabel2: TppLabel;
    ppShape3: TppShape;
    ppLabel3: TppLabel;
    ppShape4: TppShape;
    ppLabel4: TppLabel;
    ppShape6: TppShape;
    ppLabel5: TppLabel;
    ppShape7: TppShape;
    ppLabel6: TppLabel;
    ppShape8: TppShape;
    ppLabel9: TppLabel;
    ppShape10: TppShape;
    ppLabel10: TppLabel;
    ppShape11: TppShape;
    ppLabel11: TppLabel;
    ppShape12: TppShape;
    ppLabel12: TppLabel;
    ppShape14: TppShape;
    ppLabel16: TppLabel;
    ppShape15: TppShape;
    ppLabel17: TppLabel;
    ppShape16: TppShape;
    ppLabel20: TppLabel;
    ppDetailBand1: TppDetailBand;
// HPC_201503_PRE   : Se añade a la consulta lo recuperado por el FSC
    //ppDBText1: TppDBText;
// HPC_201503_PRE   : Se añade a la consulta lo recuperado por el FSC
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppDBCalc1: TppDBCalc;
    ppLine1: TppLine;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppLine2: TppLine;
    pplimppor: TppLabel;
    bdecuocrepagxben: TppBDEPipeline;
    dbgcuo: TDBGrid;
    ppLabel119: TppLabel;
    ppImage1: TppImage;
    rgtiporeporte: TRadioGroup;
    cdsreportedetalle: TClientDataSet;
    dsreportedetalle: TDataSource;
    pprDetalle: TppReport;
    ppdbDetalle: TppBDEPipeline;
    ppd1: TppDesigner;
    ppParameterList1: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable6: TppSystemVariable;
    ppShape5: TppShape;
    ppLabel21: TppLabel;
    ppLabel35: TppLabel;
    ppImage2: TppImage;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel40: TppLabel;
    ppLabel36: TppLabel;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppLabel41: TppLabel;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppLabel45: TppLabel;
    ppLabel46: TppLabel;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLabel47: TppLabel;
    ppLine8: TppLine;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLine9: TppLine;
    ppLabel52: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppDBText23: TppDBText;
    ppDBText24: TppDBText;
    ppDBText26: TppDBText;
    ppDBText25: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppLine3: TppLine;
    pplImpDet: TppLabel;
    ppDBCalc9: TppDBCalc;
    ppLine10: TppLine;
    cdsQryX: TwwClientDataSet;
    dsQry27: TwwDataSource;
    ppDBCalc10: TppDBCalc;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    ppDBCalc13: TppDBCalc;
    ppLabel53: TppLabel;
    ppDBCalc14: TppDBCalc;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btncerrarClick(Sender: TObject);
    procedure btnImprimeClick(Sender: TObject);
    procedure btnPrevioClick(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure rgtiporeporteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fcuocrexben: TFcuocrexben;

implementation

uses PREDM, Math;

{$R *.dfm}

procedure TFcuocrexben.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFcuocrexben.btncerrarClick(Sender: TObject);
begin
  Fcuocrexben.Close;
end;

procedure TFcuocrexben.btnImprimeClick(Sender: TObject);
begin
  If rgtiporeporte.ItemIndex = 0 Then
  Begin
    ppltitulo02.Caption := 'DEL '+dbdtpInicial.Text+' AL '+dbdtpFinal.Text;
    pplimppor.Caption := 'IMPRESO POR : '+ UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.wUsuario ));
    pprcuocrepagxben.Print;
    pprcuocrepagxben.Stop;
   End
   Else
   Begin
     ppLabel14.Caption := 'DEL '+dbdtpInicial.Text+' AL '+dbdtpFinal.Text;
     pplImpDet.Caption := 'IMPRESO POR : '+ UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.wUsuario ));
     //ppd1.ShowModal;
     pprDetalle.Print;
     pprDetalle.Stop;
   End;
end;

procedure TFcuocrexben.btnPrevioClick(Sender: TObject);
Var xSql, XSQLFS:String;
cueret, cueinv, cuefal, monret, moninv, monfal:Double;
Begin
   If dbdtpFinal.Text = '' Then
   Begin
      MessageDlg('Ingrese la fecha final', mtInformation, [mbOk], 0);
      dbdtpFinal.SetFocus;
      Exit;
   End;
   If dbdtpInicial.Date > dbdtpFinal.Date Then
   Begin
      MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final', mtInformation, [mbOk], 0);
      dbdtpInicial.SetFocus;
      Exit;
   End;
   If trunc(dbdtpFinal.DateTime-dbdtpInicial.DateTime)+1 > 31 Then
   Begin
      MessageDlg('Máximo número de dias(31)', mtError, [mbOk], 0);
      dbdtpFinal.SetFocus;
      Exit;
   End;
   If rgtiporeporte.ItemIndex = -1 Then
   Begin
      MessageDlg('Debe seleccionar el tipo de reporte', mtInformation, [mbOk], 0);
      rgtiporeporte.SetFocus;
      Exit;
   End;
   If rgtiporeporte.ItemIndex = 0 Then
   Begin
      dbgcuocre.ColumnByName('CUERET').FooterValue := FormatFloat('###,###',0);
      dbgcuocre.ColumnByName('CUEINV').FooterValue := FormatFloat('###,###',0);
      dbgcuocre.ColumnByName('CUEFAL').FooterValue := FormatFloat('###,###',0);
      dbgcuocre.ColumnByName('CUETOT').FooterValue := FormatFloat('###,###',0);
      dbgcuocre.ColumnByName('MONRET').FooterValue := FormatFloat('###,###.#0',0);
      dbgcuocre.ColumnByName('MONINV').FooterValue := FormatFloat('###,###.#0',0);
      dbgcuocre.ColumnByName('MONFAL').FooterValue := FormatFloat('###,###.#0',0);
      dbgcuocre.ColumnByName('MONTOT').FooterValue := FormatFloat('###,###.#0',0);
      If dbdtpInicial.Text = '' Then
      Begin
         MessageDlg('Ingrese la fecha inicial', mtInformation, [mbOk], 0);
         dbdtpInicial.SetFocus;
         Exit;
      End;
      If dbdtpFinal.Text = '' Then
      Begin
         MessageDlg('Ingrese la fecha final', mtInformation, [mbOk], 0);
         dbdtpFinal.SetFocus;
         Exit;
      End;
      If dbdtpInicial.Date > dbdtpFinal.Date Then
      Begin
         MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final', mtInformation, [mbOk], 0);
         dbdtpInicial.SetFocus;
         Exit;
      End;
      xSql := 'SELECT A.TIPCREID, B.TIPCREDES,'
      +' SUM(NVL(A.CUERET,0)) CUERET, SUM(NVL(A.MONRET,0)) MONRET,'
      +' SUM(NVL(A.CUEFAL,0)) CUEFAL, SUM(NVL(A.MONFAL,0)) MONFAL,'
      +' SUM(NVL(A.CUEINV,0)) CUEINV, SUM(NVL(A.MONINV,0)) MONINV,'
      +' SUM(NVL(A.CUERET,0)+NVL(A.CUEFAL,0)+NVL(A.CUEINV,0)) CUETOT, SUM(NVL(A.MONRET,0)+NVL(A.MONFAL,0)+NVL(A.MONINV,0)) MONTOT'
      +' FROM (SELECT TIPCREID, CASE WHEN PVSLTIPBE= ''01'' THEN CUENTA END CUERET, CASE WHEN PVSLTIPBE= ''01'' THEN CREMTOCOB END MONRET,'
      +'                        CASE WHEN PVSLTIPBE= ''02'' THEN CUENTA END CUEFAL, CASE WHEN PVSLTIPBE= ''02'' THEN CREMTOCOB END MONFAL,'
      +'                        CASE WHEN PVSLTIPBE= ''03'' THEN CUENTA END CUEINV, CASE WHEN PVSLTIPBE= ''03'' THEN CREMTOCOB END MONINV'
      +' FROM( SELECT PVSLTIPBE, TIPCREID, COUNT(*) CUENTA, SUM(NVL(CREMTOCOB,0)) CREMTOCOB FROM (SELECT A.PVSLTIPBE, SUBSTR(B.CREDID,7,2) TIPCREID,'
      +' B.CREDID, SUM(C.CREMTOCOB) CREMTOCOB FROM PVS306 A, CRE301 B, CRE310 C WHERE TO_DATE(PVSLFECBE) >= '+QuotedStr(dbdtpInicial.Text)+' AND TO_DATE(PVSLFECBE) <= '+QuotedStr(dbdtpFinal.Text)
      +' AND PVSESTLIQ IN (''02'', ''05'', ''06'')'
      +' AND A.ASOID = B.ASOID AND B.CREDID = C.CREDID AND C.CREESTID NOT IN (''04'',''13'')'
      +' AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = C.CREDOCPAG(+) AND TO_DATE(A.PVSLFECBE) = C.CREFPAG(+)'
      +' GROUP BY B.TIPCREID, A.PVSLTIPBE, B.CREDID)'
      +' GROUP BY PVSLTIPBE, TIPCREID)) A, CRE110 B'
      +' WHERE A.TIPCREID = B.TIPCREID GROUP BY A.TIPCREID, B.TIPCREDES';
      xSql := xSql + ' UNION ALL '
      +'SELECT ''00'' TIPCREID, ''RECUPERO POR F.S.C'' TIPCREDES, '
      +  'sum(CASE WHEN PVSLTIPBE= ''01'' THEN CUENTA END) CUERET, sum(CASE WHEN PVSLTIPBE= ''01'' THEN CREMTOCOB END) MONRET, '
      +  'sum(CASE WHEN PVSLTIPBE= ''02'' THEN CUENTA END) CUEFAL, sum(CASE WHEN PVSLTIPBE= ''02'' THEN CREMTOCOB END) MONFAL, '
      +  'sum(CASE WHEN PVSLTIPBE= ''03'' THEN CUENTA END) CUEINV, sum(CASE WHEN PVSLTIPBE= ''03'' THEN CREMTOCOB END) MONINV,  '
      +  'sum( nvl(CUENTA,0) ) CUETOT, '
      +  'sum( nvl(CREMTOCOB,0) ) MONTOT '
      +'FROM( '
      +       'SELECT PVSLTIPBE, count(*) cuenta, '
      +             ' sum(b.imp_cob_deu) CREMTOCOB '
      +         'FROM PVS306 A, cob_fsc_pagos_al_fsc B '
      +        'WHERE TO_DATE(PVSLFECBE) >= '+QuotedStr(dbdtpInicial.Text)+' AND TO_DATE(PVSLFECBE) <= '+QuotedStr(dbdtpFinal.Text)
      +         ' and PVSESTLIQ IN (''02'', ''05'', ''06'') '
      +         ' and A.ASOID=B.ASOID and PVSLBENNR=NROOPE and PVSLFECBE=FOPERAC '
      +        'group by PVSLTIPBE '
      +    ' ) ';
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         MessageDlg('No existe información para mostrar.', mtError, [mbOk], 0);
         btnImprime.Enabled := False;
         btnaexcel.Enabled  := False;
         Exit;
      End
      Else
      Begin
         btnImprime.Enabled := True;
         btnaexcel.Enabled  := True;
      End;
      dbgcuocre.DataSource := DM1.dsReporte;
      dbgcuocre.Selected.Clear;
      dbgcuocre.Selected.Add('TIPCREDES'#9'38'#9'Concepto de Descuento por Beneficio'#9#9);
      dbgcuocre.Selected.Add('CUERET'#9'4'#9'Cantidad~en Retiro'#9#9);
      dbgcuocre.Selected.Add('MONRET'#9'11'#9'Monto en~Retiro'#9#9);
      dbgcuocre.Selected.Add('CUEFAL'#9'4'#9'Cantidad en~Fallecimiento'#9#9);
      dbgcuocre.Selected.Add('MONFAL'#9'11'#9'Monto en~Fallecimiento'#9#9);
      dbgcuocre.Selected.Add('CUEINV'#9'4'#9'Cantidad en~Invalidez'#9#9);
      dbgcuocre.Selected.Add('MONINV'#9'11'#9'Monto en~Invalidez'#9#9);
      dbgcuocre.Selected.Add('CUETOT'#9'4'#9'Cantidad~Total'#9#9);
      dbgcuocre.Selected.Add('MONTOT'#9'12'#9'Monto~Total'#9#9);
      dbgcuocre.ApplySelected;
      TNumericField(DM1.cdsReporte.FieldByName('MONRET')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONINV')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONFAL')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('MONTOT')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsReporte.FieldByName('CUERET')).DisplayFormat := '###,###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CUEINV')).DisplayFormat := '###,###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CUEFAL')).DisplayFormat := '###,###,##0';
      TNumericField(DM1.cdsReporte.FieldByName('CUETOT')).DisplayFormat := '###,###,##0';
      cueret := 0; cueinv := 0; cuefal := 0; monret := 0; moninv := 0; monfal := 0;
      DM1.cdsReporte.First;
      While Not DM1.cdsReporte.Eof Do
      Begin
         cueret := cueret + DM1.cdsReporte.FieldByName('CUERET').AsFloat;
         cueinv := cueinv + DM1.cdsReporte.FieldByName('CUEINV').AsFloat;
         cuefal := cuefal + DM1.cdsReporte.FieldByName('CUEFAL').AsFloat;
         monret := monret + DM1.cdsReporte.FieldByName('MONRET').AsFloat;
         moninv := moninv + DM1.cdsReporte.FieldByName('MONINV').AsFloat;
         monfal := monfal + DM1.cdsReporte.FieldByName('MONFAL').AsFloat;
         DM1.cdsReporte.Next;
      End;
      dbgcuocre.ColumnByName('TIPCREDES').FooterValue := 'TOTALES : ';
      dbgcuocre.ColumnByName('CUERET').FooterValue := FormatFloat('###,###',cueret);
      dbgcuocre.ColumnByName('CUEINV').FooterValue := FormatFloat('###,###',cueinv);
      dbgcuocre.ColumnByName('CUEFAL').FooterValue := FormatFloat('###,###',cuefal);
      dbgcuocre.ColumnByName('CUETOT').FooterValue := FormatFloat('###,###',cueret+cueinv+cuefal);
      dbgcuocre.ColumnByName('MONRET').FooterValue := FormatFloat('###,###.#0',monret);
      dbgcuocre.ColumnByName('MONINV').FooterValue := FormatFloat('###,###.#0',moninv);
      dbgcuocre.ColumnByName('MONFAL').FooterValue := FormatFloat('###,###.#0',monfal);
      dbgcuocre.ColumnByName('MONTOT').FooterValue := FormatFloat('###,###.#0',monret+moninv+monfal);
   End;


   If rgtiporeporte.ItemIndex = 1 Then
   Begin
      cdsreportedetalle.Filtered:=False;
      cdsreportedetalle.Filter:='';


      xSql := 'SELECT A.ASOID, A.PVSLBENNR, A.PVSLFECBE, B.BENEFABR, A.ASODNI, A.ASOAPENOMDNI, D.REGPENABR, A.MONLIQBEN FROM PVS306 A, TGE186 B, APO201 C, APO105 D'
      +' WHERE TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpInicial.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpFinal.Text)
      +' AND A.PVSESTLIQ NOT IN (''04'', ''13'')'
      +' AND A.PVSLTIPBE = B.TIPBENEF'
      +' AND A.ASOID = C.ASOID'
      +' AND C.REGPENID = D.REGPENID ORDER BY A.PVSLBENNR';
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      cdsreportedetalle.EmptyDataSet;
      While Not DM1.cdsReporte.Eof Do
      Begin
         cdsreportedetalle.Append;
         cdsreportedetalle.FieldByName('ASOID').AsString        := DM1.cdsReporte.FieldByName('ASOID').AsString;
         cdsreportedetalle.FieldByName('PVSLBENNR').AsString    := DM1.cdsReporte.FieldByName('PVSLBENNR').AsString;
         cdsreportedetalle.FieldByName('BENEFABR').AsString     := DM1.cdsReporte.FieldByName('BENEFABR').AsString;
         cdsreportedetalle.FieldByName('PVSLFECBE').AsDateTime  := DM1.cdsReporte.FieldByName('PVSLFECBE').AsDateTime;
         cdsreportedetalle.FieldByName('ASODNI').AsString       := DM1.cdsReporte.FieldByName('ASODNI').AsString;
         cdsreportedetalle.FieldByName('ASOAPENOMDNI').AsString := DM1.cdsReporte.FieldByName('ASOAPENOMDNI').AsString;
         cdsreportedetalle.FieldByName('REGPENABR').AsString    := DM1.cdsReporte.FieldByName('REGPENABR').AsString;
         cdsreportedetalle.FieldByName('MONLIQBEN').AsFloat     := DM1.cdsReporte.FieldByName('MONLIQBEN').AsFloat;
         cdsreportedetalle.Post;
         DM1.cdsReporte.Next;
      End;
      If DM1.cdsReporte.RecordCount = 0 Then
      Begin
         MessageDlg('No existe información para mostrar.', mtError, [mbOk], 0);
         btnImprime.Enabled := False;
         btnaexcel.Enabled  := False;
         Exit;
      End
      Else
      Begin
         btnImprime.Enabled := True;
         btnaexcel.Enabled  := True;
      End;
      
      dbgcuocre.DataSource := dsreportedetalle;
      // Créditos
      cdsreportedetalle.First;
      While Not cdsreportedetalle.Eof Do
      Begin
         xSql := 'SELECT MAX(CREDID) CREDID FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(cdsreportedetalle.FieldByName('PVSLBENNR').AsString)+' AND TIPDES = ''C''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xSql := 'SELECT B.TIPCREDES, A.CREDID, A.CREFOTORG FROM CRE301 A, CRE110 B WHERE A.ASOID = '+QuotedStr(cdsreportedetalle.FieldByName('ASOID').AsString)
         +' AND A.CREDID = '+QuotedStr(DM1.cdsQry.FieldByName('CREDID').AsString)+' AND A.TIPCREID = B.TIPCREID';
         DM1.cdsQry1.Close;
         DM1.cdsQry1.DataRequest(xSql);
         DM1.cdsQry1.Open;
         If DM1.cdsQry1.RecordCount = 1 Then
         Begin
            cdsreportedetalle.Edit;
            cdsreportedetalle.FieldByName('TIPCREDES').AsString := DM1.cdsQry1.FieldByName('TIPCREDES').AsString;
            cdsreportedetalle.FieldByName('CREDID').AsString    := DM1.cdsQry1.FieldByName('CREDID').AsString;
            cdsreportedetalle.FieldByName('CREFOTORG').AsDateTime := DM1.cdsQry1.FieldByName('CREFOTORG').AsDateTime;
            cdsreportedetalle.Post;
         End;
      cdsreportedetalle.Next;
      End;
      // Fondo solidario
      cdsreportedetalle.First;
      While Not cdsreportedetalle.Eof Do
      Begin
         If Trim(cdsreportedetalle.FieldByName('CREDID').AsString) = '' Then
         Begin
            xSql := 'SELECT MAX(CREDID) NUM_DEU, SUM(NVL(PVSLMONTO,0)) PVSLMONTO FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(cdsreportedetalle.FieldByName('PVSLBENNR').AsString)+' AND TIPDES = ''F''';
            DM1.cdsQry.Close;
            DM1.cdsQry.DataRequest(xSql);
            DM1.cdsQry.Open;
            xSql := 'SELECT B.FEC_APL_FSC, B.OBS_FSC, A.CRE_APL_FSC, C.CREDID, C.CREFOTORG from COB_FSC_DEUDA_FSC_DET A, COB_FSC_DEUDA_FSC_CAB B, CRE301 C'
            +' WHERE A.ASOID = '+QuotedStr(cdsreportedetalle.FieldByName('ASOID').AsString)+' AND A.NUM_DEU = '+QuotedStr(DM1.cdsQry.FieldByName('NUM_DEU').AsString)
            +' AND A.ASOID = B.ASOID AND A.NUM_DEU = B.NUM_DEU AND A.ASOID = C.ASOID AND A.CRE_APL_FSC = C.CREDID';
            DM1.cdsQry1.Close;
            DM1.cdsQry1.DataRequest(xSql);
            DM1.cdsQry1.Open;

            XSQLFS:='SELECT NUM_DEU, IMP_COB_DEU, FEC_COB_DEU FROM cob_fsc_pagos_al_fsc '
                   +' WHERE ASOID = '+QuotedStr(cdsreportedetalle.FieldByName('ASOID').AsString)+' AND NUM_DEU = '+QuotedStr(DM1.cdsQry.FieldByName('NUM_DEU').AsString)
                   +  ' AND NROOPE= '+QuotedStr(cdsreportedetalle.FieldByName('PVSLBENNR').AsString);
            cdsQryX.Close;
            cdsQryX.DataRequest(XSQLFS);
            cdsQryX.Open;

            If DM1.cdsQry1.RecordCount = 1 Then
            Begin
               cdsreportedetalle.Edit;
               cdsreportedetalle.FieldByName('TIPCREDES').AsString      := DM1.cdsQry1.FieldByName('OBS_FSC').AsString;
               cdsreportedetalle.FieldByName('CREDID').AsString         := DM1.cdsQry.FieldByName('NUM_DEU').AsString;
               cdsreportedetalle.FieldByName('CREFOTORG').AsDateTime    := DM1.cdsQry1.FieldByName('FEC_APL_FSC').AsDateTime;
               cdsreportedetalle.FieldByName('CREDIDORI').AsString      := DM1.cdsQry1.FieldByName('CREDID').AsString;
               cdsreportedetalle.FieldByName('CREFOTORGORI').AsDateTime := DM1.cdsQry1.FieldByName('CREFOTORG').AsDateTime;

               cdsreportedetalle.FieldByName('MONAPLCRE').AsFloat       := cdsQryX.FieldByName('IMP_COB_DEU').AsFloat;

               cdsreportedetalle.Post;
            End;
         End;
         cdsreportedetalle.Next;
      End;
      // Saldos de creditos descontados
      cdsreportedetalle.First;
      While Not cdsreportedetalle.Eof Do
      Begin
         xSql := 'SELECT A.SALCREANTLIQ, B.MONAPLCRE, C.SALCREDESLIQ FROM'
         +' (SELECT SUM(NVL(SALCREANTLIQ,0)) SALCREANTLIQ FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(cdsreportedetalle.FieldByName('PVSLBENNR').AsString)+' AND TIPDES = ''C'') A,'
         +' (SELECT PVSLMONTO MONAPLCRE FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(cdsreportedetalle.FieldByName('PVSLBENNR').AsString)+' AND PVSLAGRID = ''OBS'' AND PVSLCONCE = ''DESCUENTO POR PRESTAMO EFECTUADO'') B,'
         +' (SELECT PVSLMONTO SALCREDESLIQ FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(cdsreportedetalle.FieldByName('PVSLBENNR').AsString)+' AND PVSLAGRID = ''OBS'' AND SUBSTR(PVSLCONCE,1,25) = ''SALDO DE LA DEUDA DESPUES'') C';
         DM1.cdsQry1.Close;
         DM1.cdsQry1.DataRequest(xSql);
         DM1.cdsQry1.Open;
         If DM1.cdsQry1.RecordCount = 1 Then
         Begin
            cdsreportedetalle.Edit;
            cdsreportedetalle.FieldByName('SALCREANTLIQ').AsFloat := DM1.cdsQry1.FieldByName('SALCREANTLIQ').AsFloat;
            cdsreportedetalle.FieldByName('MONAPLCRE').AsFloat    := DM1.cdsQry1.FieldByName('MONAPLCRE').AsFloat;
            cdsreportedetalle.FieldByName('SALCREDESLIQ').AsFloat := DM1.cdsQry1.FieldByName('SALCREDESLIQ').AsFloat;
            cdsreportedetalle.Post;
         End;
         cdsreportedetalle.Next;
      End;
      // Monto aplicado FPD
      cdsreportedetalle.First;
      While Not cdsreportedetalle.Eof Do
      Begin
         xSql := 'SELECT MAX(''S'') APLFPD, SUM(NVL(CREMTOCOB,0)) MONAPLFPD FROM CRE310 WHERE ASOID = '+QuotedStr(cdsreportedetalle.FieldByName('ASOID').AsString)
         +' AND FORPAGID IN (''40'',''41'') AND CREESTID NOT IN (''04'',''13'', ''99'') AND NUMDEV IS NULL';
         DM1.cdsQry1.Close;
         DM1.cdsQry1.DataRequest(xSql);
         DM1.cdsQry1.Open;
         If DM1.cdsQry1.FieldByName('APLFPD').AsString = 'S' Then
         Begin
            cdsreportedetalle.Edit;
            cdsreportedetalle.FieldByName('APLFPD').AsString   := DM1.cdsQry1.FieldByName('APLFPD').AsString;
            cdsreportedetalle.FieldByName('MONAPLFPD').AsFloat := DM1.cdsQry1.FieldByName('MONAPLFPD').AsFloat;
            cdsreportedetalle.Post;
         End;
         cdsreportedetalle.Next;
      End;

      cdsreportedetalle.Filtered:=False;
      cdsreportedetalle.Filter:='MONAPLCRE>0 or APLFPD=''S''';
      cdsreportedetalle.Filtered:=True;


      dbgcuocre.Selected.Clear;
      dbgcuocre.Selected.Add('PVSLBENNR'#9'11'#9'Número~liquidación'#9#9);
      dbgcuocre.Selected.Add('BENEFABR'#9'15'#9'Tipo~beneficio'#9#9);
      dbgcuocre.Selected.Add('PVSLFECBE'#9'10'#9'Fecha~beneficio'#9#9);
      dbgcuocre.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
      dbgcuocre.Selected.Add('ASOAPENOMDNI'#9'60'#9'Apellidos y nombres~del asociado'#9#9);
      dbgcuocre.Selected.Add('REGPENABR'#9'15'#9'Regimen~pensión'#9#9);
      dbgcuocre.Selected.Add('TIPCREDES'#9'25'#9'Tipo~crédito'#9#9);
      dbgcuocre.Selected.Add('CREDID'#9'15'#9'Número~crédito'#9#9);
      dbgcuocre.Selected.Add('CREFOTORG'#9'10'#9'Fecha~otorgamiento'#9#9);
      dbgcuocre.Selected.Add('CREDIDORI'#9'15'#9'Crédito~origen'#9#9);
      dbgcuocre.Selected.Add('CREFOTORGORI'#9'10'#9'Fecha~origen'#9#9);
      dbgcuocre.Selected.Add('MONLIQBEN'#9'12'#9'Monto~liquidación'#9#9);
      dbgcuocre.Selected.Add('SALCREANTLIQ'#9'12'#9'Sal.Cred.~Antes.Liq.'#9#9);
      dbgcuocre.Selected.Add('MONAPLCRE'#9'12'#9'Sal.Apli.~Cred.'#9#9);
      dbgcuocre.Selected.Add('SALCREDESLIQ'#9'12'#9'Sal.Cred.~Desp.Liq.'#9#9);
      dbgcuocre.Selected.Add('APLFPD'#9'12'#9'Apl.~FPD'#9#9);
      dbgcuocre.Selected.Add('MONAPLFPD'#9'12'#9'Monto~FPD'#9#9);
      dbgcuocre.ApplySelected;
      TNumericField(cdsreportedetalle.FieldByName('MONLIQBEN')).DisplayFormat := '###,###,##0.00';
      TNumericField(cdsreportedetalle.FieldByName('SALCREANTLIQ')).DisplayFormat := '###,###,##0.00';
      TNumericField(cdsreportedetalle.FieldByName('MONAPLCRE')).DisplayFormat := '###,###,##0.00';
      TNumericField(cdsreportedetalle.FieldByName('SALCREDESLIQ')).DisplayFormat := '###,###,##0.00';
      TNumericField(cdsreportedetalle.FieldByName('MONAPLFPD')).DisplayFormat := '###,###,##0.00';
   End;
End;

procedure TFcuocrexben.btnaexcelClick(Sender: TObject);
begin
   If rgtiporeporte.ItemIndex = 0 Then
   Begin
      dbgcuo.DataSource := DM1.dsReporte;
      DM1.HojaExcel('REPORTE', DM1.dsReporte, dbgcuo)
   End
   Else
   Begin
      dbgcuo.DataSource := dsreportedetalle;
      DM1.HojaExcel('REPORTE', dsreportedetalle, dbgcuo);
   End;

end;

procedure TFcuocrexben.rgtiporeporteClick(Sender: TObject);
begin
   DM1.cdsReporte.Close;
   cdsreportedetalle.EmptyDataSet;
   btnImprime.Enabled := False;
   btnaexcel.Enabled  := False;
end;

end.
