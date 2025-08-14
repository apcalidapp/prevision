// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE903
// Formulario           : FLiqxRegPen
// Fecha de Creación    : 11/06/2019
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Liquidaciones por régimen de pensión
// PRE_201905_HPC       : Creación
//Inicio PRE_201905_HPC
//Reporte de liquidaciones por régimen de pensión
unit PRE903;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, wwdbdatetimepicker, Grids, Wwdbigrd, Wwdbgrid,
  DBGrids, ppCtrls, ppBands, ppVar, jpeg, ppPrnabl, ppClass, ppCache,
  ppProd, ppReport, ppComm, ppRelatv, ppDB, ppDBPipe, ppDBBDE, Buttons, db;

type
  TFLiqxRegPen = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dtpfecfinal: TwwDBDateTimePicker;
    dtpfecinicio: TwwDBDateTimePicker;
    btnimprimir: TBitBtn;
    btnaexcel: TBitBtn;
    btncerrar: TBitBtn;
    bdeLiqxRegPen: TppBDEPipeline;
    pprLiqxRegPen: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape9: TppShape;
    ppLabel9: TppLabel;
    ppShape13: TppShape;
    ppImage1: TppImage;
    ppLabel16: TppLabel;
    ppltituloExtorno: TppLabel;
    pplfechas: TppLabel;
    ppLabel19: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable6: TppSystemVariable;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppShape5: TppShape;
    ppDetailBand2: TppDetailBand;
    ppSummaryBand1: TppSummaryBand;
    ppLine3: TppLine;
    pplimpresopor: TppLabel;
    dbgAExcel: TDBGrid;
    dbgreporte: TwwDBGrid;
    btnprocesar: TBitBtn;
    ppLabel13: TppLabel;
    ppShape10: TppShape;
    ppLabel10: TppLabel;
    ppShape17: TppShape;
    ppLabel17: TppLabel;
    ppShape18: TppShape;
    ppLabel18: TppLabel;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppShape2: TppShape;
    ppShape3: TppShape;
    ppLabel2: TppLabel;
    ppShape4: TppShape;
    ppLabel3: TppLabel;
    ppShape6: TppShape;
    ppLabel4: TppLabel;
    ppShape7: TppShape;
    ppLabel5: TppLabel;
    ppShape8: TppShape;
    ppLabel6: TppLabel;
    ppShape11: TppShape;
    ppShape12: TppShape;
    ppLabel7: TppLabel;
    ppShape14: TppShape;
    ppLabel8: TppLabel;
    ppShape15: TppShape;
    ppLabel11: TppLabel;
    ppShape16: TppShape;
    ppLabel12: TppLabel;
    ppShape19: TppShape;
    ppLabel14: TppLabel;
    ppShape20: TppShape;
    ppLabel15: TppLabel;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    ppDBCalc13: TppDBCalc;
    ppDBCalc14: TppDBCalc;
    ppDBCalc15: TppDBCalc;
    ppDBCalc16: TppDBCalc;
    ppLine1: TppLine;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    procedure btnprocesarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure limpia;
    procedure btncerrarClick(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FLiqxRegPen: TFLiqxRegPen;

implementation

uses PREDM;

{$R *.dfm}

procedure TFLiqxRegPen.btnprocesarClick(Sender: TObject);
Var xSql:String;
   x20530ret, x19990ret, xAFPret, xneret, xtotret: Double;
   x20530inv, x19990inv, xAFPinv, xneinv, xtotinv: Double;
   x20530fal, x19990fal, xAFPfal, xnefal, xtotfal: Double;
   xtotgen: Double;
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
   If dtpfecfinal.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha final no puede ser mayor a la fecha de hoy', mtInformation, [mbOk], 0);
      dtpfecfinal.SetFocus;
      Exit;
   End;
   xSql := 'SELECT ORDEN, ANO,  MES,'
   +' SUM(NVL(RETIRO_20530,0)) RETIRO_20530, SUM(NVL(RETIRO_19990,0)) RETIRO_19990, SUM(NVL(RETIRO_AFP,0)) RETIRO_AFP, SUM(NVL(RETIRO_NE,0)) RETIRO_NE, SUM(NVL(RETIRO_TOTAL,0)) RETIRO_TOTAL,'
   +' SUM(NVL(INVALI_20530,0)) INVALI_20530, SUM(NVL(INVALI_19990,0)) INVALI_19990, SUM(NVL(INVALI_AFP,0)) INVALI_AFP, SUM(NVL(INVALI_NE,0)) INVALI_NE, SUM(NVL(INVALI_TOTAL,0)) INVALI_TOTAL,'
   +' SUM(NVL(FALLEC_20530,0)) FALLEC_20530, SUM(NVL(FALLEC_19990,0)) FALLEC_19990, SUM(NVL(FALLEC_AFP,0)) FALLEC_AFP, SUM(NVL(FALLEC_NE,0)) FALLEC_NE, SUM(NVL(FALLEC_TOTAL,0)) FALLEC_TOTAL,'
   +' SUM(NVL(TOTAL,0)) TOTAL'
   +' FROM'
   +' (SELECT TO_CHAR(PVSLFECBE,''YYYYMM'') ORDEN,  TRIM(TO_CHAR(PVSLFECBE,''YYYY'')) ANO, TRIM(F_MES(TO_CHAR(PVSLFECBE,''MM''))) MES,'
   +' CASE WHEN PVSLTIPBE = ''01'' AND NVL(REGPENID,''XX'') = ''01'' THEN 1 ELSE 0 END RETIRO_20530,'
   +' CASE WHEN PVSLTIPBE = ''01'' AND NVL(REGPENID,''XX'') = ''02'' THEN 1 ELSE 0 END RETIRO_19990,'
   +' CASE WHEN PVSLTIPBE = ''01'' AND NVL(REGPENID,''XX'') = ''03'' THEN 1 ELSE 0 END RETIRO_AFP,'
   +' CASE WHEN PVSLTIPBE = ''01'' AND NVL(REGPENID,''XX'') NOT IN (''01'',''02'',''03'') THEN 1 ELSE 0 END RETIRO_NE,'
   +' CASE WHEN PVSLTIPBE = ''01'' THEN 1 ELSE 0 END RETIRO_TOTAL,'
   +' CASE WHEN PVSLTIPBE = ''03'' AND NVL(REGPENID,''XX'') = ''01'' THEN 1 ELSE 0 END INVALI_20530,'
   +' CASE WHEN PVSLTIPBE = ''03'' AND NVL(REGPENID,''XX'') = ''02'' THEN 1 ELSE 0 END INVALI_19990,'
   +' CASE WHEN PVSLTIPBE = ''03'' AND NVL(REGPENID,''XX'') = ''03'' THEN 1 ELSE 0 END INVALI_AFP,'
   +' CASE WHEN PVSLTIPBE = ''03'' AND NVL(REGPENID,''XX'') NOT IN (''01'',''02'',''03'') THEN 1 ELSE 0 END INVALI_NE,'
   +' CASE WHEN PVSLTIPBE = ''03'' THEN 1 ELSE 0 END INVALI_TOTAL,'
   +' CASE WHEN PVSLTIPBE = ''02'' AND NVL(REGPENID,''XX'') = ''01'' THEN 1 ELSE 0 END FALLEC_20530,'
   +' CASE WHEN PVSLTIPBE = ''02'' AND NVL(REGPENID,''XX'') = ''02'' THEN 1 ELSE 0 END FALLEC_19990,'
   +' CASE WHEN PVSLTIPBE = ''02'' AND NVL(REGPENID,''XX'') = ''03'' THEN 1 ELSE 0 END FALLEC_AFP,'
   +' CASE WHEN PVSLTIPBE = ''02'' AND NVL(REGPENID,''XX'') NOT IN (''01'',''02'',''03'') THEN 1 ELSE 0 END FALLEC_NE,'
   +' CASE WHEN PVSLTIPBE = ''02'' THEN 1 ELSE 0 END FALLEC_TOTAL,'
   +' 1 TOTAL'
   +' FROM PVS306'
   +' WHERE PVSLFECBE >= '+QuotedStr(dtpfecinicio.Text)+' AND PVSLFECBE <= '+QuotedStr(dtpfecfinal.Text)
   +' AND PVSESTLIQ NOT IN (''04'',''13''))'
   +' GROUP BY ORDEN, ANO,  MES'
   +' ORDER BY ORDEN';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      limpia;
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
      Exit;
   End;
   DM1.cdsReporte.First;
   x20530ret := 0;
   x20530inv := 0;
   x20530fal := 0;
   x19990ret := 0;
   x19990inv := 0;
   x19990fal := 0;
   xAFPret   := 0;
   xAFPinv   := 0;
   xAFPfal   := 0;
   xneret    := 0;
   xneinv    := 0;
   xnefal    := 0;
   xtotret   := 0;
   xtotinv   := 0;
   xtotfal   := 0;
   xtotgen   := 0;
   While Not DM1.cdsReporte.Eof Do
   Begin
      x20530ret := x20530ret + DM1.cdsReporte.FieldByName('RETIRO_20530').AsInteger;
      x19990ret := x19990ret + DM1.cdsReporte.FieldByName('RETIRO_19990').AsInteger;
      xAFPret   := xAFPret   + DM1.cdsReporte.FieldByName('RETIRO_AFP').AsInteger;
      xneret    := xneret    + DM1.cdsReporte.FieldByName('RETIRO_NE').AsInteger;
      xtotret   := xtotret   + DM1.cdsReporte.FieldByName('RETIRO_TOTAL').AsInteger;
      x20530inv := x20530inv + DM1.cdsReporte.FieldByName('INVALI_20530').AsInteger;
      x19990inv := x19990inv + DM1.cdsReporte.FieldByName('INVALI_19990').AsInteger;
      xAFPinv   := xAFPinv   + DM1.cdsReporte.FieldByName('INVALI_AFP').AsInteger;
      xneinv    := xneinv    + DM1.cdsReporte.FieldByName('INVALI_NE').AsInteger;
      xtotinv   := xtotinv   + DM1.cdsReporte.FieldByName('INVALI_TOTAL').AsInteger;
      x20530fal := x20530fal + DM1.cdsReporte.FieldByName('FALLEC_20530').AsInteger;
      x19990fal := x19990fal + DM1.cdsReporte.FieldByName('FALLEC_19990').AsInteger;
      xAFPfal   := xAFPfal   + DM1.cdsReporte.FieldByName('FALLEC_AFP').AsInteger;
      xnefal    := xnefal    + DM1.cdsReporte.FieldByName('FALLEC_NE').AsInteger;
      xtotfal   := xtotfal   + DM1.cdsReporte.FieldByName('FALLEC_TOTAL').AsInteger;
      xtotgen   := xtotgen   + DM1.cdsReporte.FieldByName('TOTAL').AsInteger;
      DM1.cdsReporte.Next;
   End;
   dbgreporte.Selected.Clear;
   dbgreporte.Selected.Add('ANO'#9'4'#9'Año de~proceso'#9#9);
   dbgreporte.Selected.Add('MES'#9'14'#9'Mes de~proceso'#9#9);
   dbgreporte.Selected.Add('RETIRO_20530'#9'8'#9'20530'#9'F'#9'Retiro');
   dbgreporte.Selected.Add('RETIRO_19990'#9'8'#9'19990'#9'F'#9'Retiro');
   dbgreporte.Selected.Add('RETIRO_AFP'#9'8'#9'AFP'#9'F'#9'Retiro');
   dbgreporte.Selected.Add('RETIRO_NE'#9'8'#9'N.E.'#9'F'#9'Retiro');
   dbgreporte.Selected.Add('RETIRO_TOTAL'#9'8'#9'Total'#9'F'#9'Retiro');
   dbgreporte.Selected.Add('INVALI_20530'#9'8'#9'20530'#9'F'#9'Invalidez');
   dbgreporte.Selected.Add('INVALI_19990'#9'8'#9'19990'#9'F'#9'Invalidez');
   dbgreporte.Selected.Add('INVALI_AFP'#9'8'#9'AFP'#9'F'#9'Invalidez');
   dbgreporte.Selected.Add('INVALI_NE'#9'8'#9'N.E.'#9'F'#9'Invalidez');
   dbgreporte.Selected.Add('INVALI_TOTAL'#9'8'#9'Total'#9'F'#9'Invalidez');
   dbgreporte.Selected.Add('FALLEC_20530'#9'8'#9'20530'#9'F'#9'Fallecimiento');
   dbgreporte.Selected.Add('FALLEC_19990'#9'8'#9'19990'#9'F'#9'Fallecimiento');
   dbgreporte.Selected.Add('FALLEC_AFP'#9'8'#9'AFP'#9'F'#9'Fallecimiento');
   dbgreporte.Selected.Add('FALLEC_NE'#9'8'#9'N.E.'#9'F'#9'Fallecimiento');
   dbgreporte.Selected.Add('FALLEC_TOTAL'#9'8'#9'Total'#9'F'#9'Fallecimiento');
   dbgreporte.Selected.Add('TOTAL'#9'8'#9'Total~general'#9#9);
   TNumericField(DM1.cdsReporte.FieldByName('RETIRO_20530')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('RETIRO_19990')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('RETIRO_AFP')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('RETIRO_NE')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('RETIRO_TOTAL')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('INVALI_20530')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('INVALI_19990')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('INVALI_AFP')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('INVALI_NE')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('INVALI_TOTAL')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('FALLEC_20530')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('FALLEC_19990')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('FALLEC_AFP')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('FALLEC_NE')).DisplayFormat := '##,###';
   TNumericField(DM1.cdsReporte.FieldByName('FALLEC_TOTAL')).DisplayFormat := '##,###';
   dbgreporte.ColumnByName('RETIRO_20530').FooterValue := FormatFloat('###,###',x20530ret);
   dbgreporte.ColumnByName('RETIRO_19990').FooterValue := FormatFloat('###,###',x19990ret);
   dbgreporte.ColumnByName('RETIRO_AFP').FooterValue   := FormatFloat('###,###',xAFPret);
   dbgreporte.ColumnByName('RETIRO_NE').FooterValue    := FormatFloat('###,###',xneret);
   dbgreporte.ColumnByName('RETIRO_TOTAL').FooterValue := FormatFloat('###,###',xtotret);
   dbgreporte.ColumnByName('INVALI_20530').FooterValue := FormatFloat('###,###',x20530inv);
   dbgreporte.ColumnByName('INVALI_19990').FooterValue := FormatFloat('###,###',x19990inv);
   dbgreporte.ColumnByName('INVALI_AFP').FooterValue   := FormatFloat('###,###',xAFPinv);
   dbgreporte.ColumnByName('INVALI_NE').FooterValue    := FormatFloat('###,###',xneinv);
   dbgreporte.ColumnByName('INVALI_TOTAL').FooterValue := FormatFloat('###,###',xtotinv);
   dbgreporte.ColumnByName('FALLEC_20530').FooterValue := FormatFloat('###,###',x20530fal);
   dbgreporte.ColumnByName('FALLEC_19990').FooterValue := FormatFloat('###,###',x19990fal);
   dbgreporte.ColumnByName('FALLEC_AFP').FooterValue   := FormatFloat('###,###',xAFPfal);
   dbgreporte.ColumnByName('FALLEC_NE').FooterValue    := FormatFloat('###,###',xnefal);
   dbgreporte.ColumnByName('FALLEC_TOTAL').FooterValue := FormatFloat('###,###',xtotfal);
   dbgreporte.ColumnByName('TOTAL').FooterValue := FormatFloat('###,###',xtotgen);
   dbgreporte.ApplySelected;
end;

procedure TFLiqxRegPen.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   end;
end;

procedure TFLiqxRegPen.limpia;
begin
   If DM1.cdsReporte.Active Then DM1.cdsReporte.Close;
end;

procedure TFLiqxRegPen.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFLiqxRegPen.btnaexcelClick(Sender: TObject);
begin
  DM1.ExportaGridExcel(dbgreporte, 'PRE_LiqxRegPen');
end;

procedure TFLiqxRegPen.btnimprimirClick(Sender: TObject);
begin
   pplimpresopor.Caption:='Impreso por   : '+DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','USERNOM');
   pplfechas.Caption := 'Del '+dtpfecinicio.Text+' al '+dtpfecfinal.Text;
   pprLiqxRegPen.Print;
   pprLiqxRegPen.Stop;
end;

end.
//Fin PRE_201905_HPC
