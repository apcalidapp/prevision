// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Fautdesapo
// Fecha de Creación : 15/07/2019
// Autor : Sistemas
// Objetivo : Reporte Autorización de descuento ONP
// Actualizaciones
// PRE_201907_HPC : Creación
//Inicio  PRE_201907_HPC : Creación
unit PRE305;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ppCtrls, ppBands, ppVar, jpeg, ppPrnabl,
  ppClass, ppCache, ppProd, ppReport, ppComm, ppRelatv, ppDB, ppDBPipe,
  ppDBBDE, StdCtrls, Buttons, wwdbdatetimepicker, Wwdbigrd, Wwdbgrid,
  ppEndUsr, ppParameter;

type
  TFautdesapo = class(TForm)
    gbfechas: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dtpfecinicio: TwwDBDateTimePicker;
    dtpfecfinal: TwwDBDateTimePicker;
    btnprocesar: TBitBtn;
    bdecarautonp: TppBDEPipeline;
    dbgreporte: TwwDBGrid;
    btnimprimir: TBitBtn;
    btnaexcel: TBitBtn;
    btncerrar: TBitBtn;
    pprcarautonp: TppReport;
    ppDesigner1: TppDesigner;
    ppParameterList1: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppShape9: TppShape;
    ppLabel9: TppLabel;
    ppShape10: TppShape;
    ppLabel10: TppLabel;
    ppShape11: TppShape;
    ppLabel11: TppLabel;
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
    ppShape1: TppShape;
    ppLabel2: TppLabel;
    ppShape2: TppShape;
    ppLabel3: TppLabel;
    ppShape3: TppShape;
    ppLabel4: TppLabel;
    ppShape5: TppShape;
    ppLabel6: TppLabel;
    ppShape6: TppShape;
    ppLabel1: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText10: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppLine3: TppLine;
    pplimpresopor: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppShape4: TppShape;
    ppDBText1: TppDBText;
    ppLabel5: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppShape7: TppShape;
    ppDBText2: TppDBText;
    ppDBText8: TppDBText;
    ppDBText12: TppDBText;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppDBText3: TppDBText;
    ppSystemVariable1: TppSystemVariable;
    procedure btnprocesarClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnimprimirClick(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure dtpfecinicioChange(Sender: TObject);
    procedure dtpfecfinalChange(Sender: TObject);
  private
    xSql:String;
    procedure limpia;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fautdesapo: TFautdesapo;

implementation

uses PREDM;

{$R *.dfm}

procedure TFautdesapo.btnprocesarClick(Sender: TObject);
begin
   Limpia;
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
   xSql := 'SELECT C.OFDESNOM, A.ASODNI, A.ASOCODMOD, A.ASOAPENOMDNI, TO_DATE(A.FECAUTONP) FECAUTONP, A.USUAUTONP, A.NUMAUTONP, B.CREDID, B.CREFOTORG, B.IMPCARONP'
   +' FROM APO201 A, CRE301 B, APO110 C'
   +' WHERE A.REGPENID = ''02'''   //A.ASOTIPID = ''CE'' AND 
   +' AND TO_DATE(A.FECAUTONP) >= '+QuotedStr(dtpfecinicio.Text)+' AND TO_DATE(A.FECAUTONP) <= '+QuotedStr(dtpfecfinal.Text)
   +' AND A.ASOID = B.ASOID(+) AND B.CREESTID = ''02'''
   +' AND A.ORIOPEONP = C.OFDESID ORDER BY C.OFDESNOM, A.ASODNI';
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
   dbgreporte.Selected.Clear;
   dbgreporte.Selected.Add('OFDESNOM'#9'15'#9'Oficina~origen'#9#9);
   dbgreporte.Selected.Add('ASOCODMOD'#9'10'#9'Código~modular'#9#9);
   dbgreporte.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
   dbgreporte.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellidos~y nombre(s)'#9#9);
   dbgreporte.Selected.Add('FECAUTONP'#9'10'#9'Fecha autorización~ONP'#9#9);
   dbgreporte.Selected.Add('USERNOM'#9'25'#9'Usuario~autorización ONP'#9#9);
   dbgreporte.Selected.Add('NUMAUTONP'#9'6'#9'Número~autorización ONP'#9#9);
   dbgreporte.Selected.Add('CREDID'#9'15'#9'Número~crédito'#9#9);
   dbgreporte.Selected.Add('CREFOTORG'#9'10'#9'Fecha~otorgamiento'#9#9);
   dbgreporte.Selected.Add('IMPCARONP'#9'1'#9'Impreso~cargo credito'#9#9);
   dbgreporte.ApplySelected;
end;

procedure TFautdesapo.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFautdesapo.limpia;
begin
   If DM1.cdsReporte.Active Then DM1.cdsReporte.Close;
end;

procedure TFautdesapo.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   end;
end;

procedure TFautdesapo.btnimprimirClick(Sender: TObject);
begin

  Try
   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      limpia;
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
      Exit;
   End;
   pplfechas.Caption := ' FECHA DEL '+dtpfecinicio.Text+' AL '+dtpfecfinal.Text;
   pplimpresopor.Caption:='Impreso por   : '+DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'TGE006','USERNOM');
   pprcarautonp.Print;
   pprcarautonp.Stop;
  except
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
  End;
end;

procedure TFautdesapo.btnaexcelClick(Sender: TObject);
begin
 Try
   If DM1.cdsReporte.RecordCount = 0 Then
   Begin
      limpia;
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
      Exit;
   End;
   DM1.ExportaGridExcel(dbgreporte, 'PRE_LIQAUTONP');
  except
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
  End;   
end;

procedure TFautdesapo.dtpfecinicioChange(Sender: TObject);
begin
   limpia;
end;

procedure TFautdesapo.dtpfecfinalChange(Sender: TObject);
begin
   Limpia;
end;

end.
//Fin  PRE_201907_HPC : Creación
