Unit PRE530;
// Inicio Uso Estándares   :  01/08/2011
// Unidad                  :  PRE530.pas
// Formulario              :  FHojaTrabajoCampo.pas
// Fecha de Creación       :  24/04/2019
// Autor                   :  IREVILLA
// Objetivo                :  Mostrar el listado de los asociados sin CADAP (DO y VO)
// Actualizaciones         :
// PRE_201903_HPC          :  Se modifica todo el formulario
//Inicio PRE_201903_HPC
//Se modifica todo el formulario
Interface
Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, wwdblook, StdCtrls, ExtCtrls, Buttons, Wwdbdlg, Grids, DBGrids,
   Wwdbigrd, Wwdbgrid, ppCtrls, ppBands, ppPrnabl, ppClass, ppCache, ppProd,
   ppReport, ppComm, ppRelatv, ppDB, ppDBPipe, ppDBBDE, ppEndUsr,
   ppParameter, ppVar, ppStrtch, ppMemo,
    series,  Chart, ppChrt, jpeg,ppSubRpt, TeeProcs, TeEngine,ppChrtDP,
    db, wwdbdatetimepicker, Mask,wwExport,shellapi, wwDataInspector;
Type
   TFHojaTrabajoCampo = Class(TForm)
      grbRepfPago: TGroupBox;
      BitPrint: TBitBtn;
      BitExporta: TBitBtn;
      btnProcesar: TBitBtn;
      ppbdAutxCenEdu: TppBDEPipeline;
      pprAutxCenEdu: TppReport;
      ppParameterList1: TppParameterList;
      gbControles: TGroupBox;
      btnCerrar: TBitBtn;
    Label16: TLabel;
    GroupBox2: TGroupBox;
    lblDepartamento: TLabel;
    lblProvincia: TLabel;
    lblDistrito: TLabel;
    dblcddptoid: TwwDBLookupComboDlg;
    EdtDpto: TEdit;
    dblcdprovid: TwwDBLookupComboDlg;
    EdtProv: TEdit;
    dblcdDistId: TwwDBLookupComboDlg;
    edtDist: TEdit;
    Label10: TLabel;
    lblContador: TLabel;
    dtgExcel: TwwDBGrid;
    gbTipoCar: TGroupBox;
    cbDo: TCheckBox;
    cbVo: TCheckBox;
    cbCe: TCheckBox;
    cbCo: TCheckBox;
    pprAutxDom: TppReport;
    ppParameterList2: TppParameterList;
    ppbdAutxDom: TppBDEPipeline;
    lblFirmo: TLabel;
    mdesRegPen: TMaskEdit;
    cbCadaps: TCheckBox;
    lblFallecidos: TLabel;
    rgtipubi: TRadioGroup;
    dblcdOficina: TwwDBLookupComboDlg;
    lblOficina: TLabel;
    edtOficina: TEdit;
    lblZona: TLabel;
    edtZona: TEdit;
    dblcdZona: TwwDBLookupComboDlg;
    dblcRegPension: TwwDBLookupComboDlg;
    dblcFirmo: TwwDBLookupComboDlg;
    dblcFallecidos: TwwDBLookupComboDlg;
    Label1: TLabel;
    dblcdApoReg: TwwDBLookupComboDlg;
    dbgPrevio: TwwDBGrid;
    wwDataInspector3: TwwDataInspector;
    wwDataInspector2: TwwDataInspector;
    wwDataInspector1: TwwDataInspector;
    Label2: TLabel;
    dblcdcondat: TwwDBLookupComboDlg;
    Label3: TLabel;
    Label4: TLabel;
    pprAutxOfi: TppReport;
    ppParameterList3: TppParameterList;
    ppbdAutxZona: TppBDEPipeline;
    ppDesigner1: TppDesigner;
    ppHeaderBand1: TppHeaderBand;
    ppTtituloCol: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    ppLabel22: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppDBText5: TppDBText;
    ppLabel32: TppLabel;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppLine1: TppLine;
    ppLine14: TppLine;
    ppLine16: TppLine;
    ppLine18: TppLine;
    ppLine22: TppLine;
    ppLine23: TppLine;
    ppLine24: TppLine;
    ppLine28: TppLine;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppLine5: TppLine;
    ppLine11: TppLine;
    ppDBText1: TppDBText;
    ppLine15: TppLine;
    ppDBText4: TppDBText;
    ppDBText6: TppDBText;
    ppLine17: TppLine;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText12: TppDBText;
    ppLine20: TppLine;
    ppDBText13: TppDBText;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppDBText30: TppDBText;
    ppLine57: TppLine;
    ppLine59: TppLine;
    ppLine94: TppLine;
    ppDBText49: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLabel25: TppLabel;
    ppLabel27: TppLabel;
    ppDBText3: TppDBText;
    ppLabel21: TppLabel;
    ppLabel2: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel18: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLabel26: TppLabel;
    ppLabel28: TppLabel;
    ppDBText2: TppDBText;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppDBText11: TppDBText;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppDBMemo1: TppDBMemo;
    ppLabel30: TppLabel;
    ppDBMemo2: TppDBMemo;
    ppLabel11: TppLabel;
    ppLabel3: TppLabel;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLine10: TppLine;
    ppLine12: TppLine;
    ppLine13: TppLine;
    ppLabel9: TppLabel;
    ppLine19: TppLine;
    ppLine25: TppLine;
    ppLine26: TppLine;
    ppLabel10: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel16: TppLabel;
    ppLine27: TppLine;
    ppLabel17: TppLabel;
    ppLabel29: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLine29: TppLine;
    ppLine91: TppLine;
    ppLabel100: TppLabel;
    ppLine93: TppLine;
    ppLabel101: TppLabel;
    ppLabel102: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLabel31: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppLabel4: TppLabel;
    ppHeaderBand2: TppHeaderBand;
    pplTitDom: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppLabel37: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppImage2: TppImage;
    ppDBText14: TppDBText;
    ppLabel1: TppLabel;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppLine21: TppLine;
    ppLine30: TppLine;
    ppLine31: TppLine;
    ppLine32: TppLine;
    ppLine33: TppLine;
    ppLine34: TppLine;
    ppLine35: TppLine;
    ppLine36: TppLine;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBCalc4: TppDBCalc;
    ppLine37: TppLine;
    ppLine38: TppLine;
    ppDBText17: TppDBText;
    ppLine39: TppLine;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppLine40: TppLine;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppLine41: TppLine;
    ppDBText23: TppDBText;
    ppDBText28: TppDBText;
    ppDBText29: TppDBText;
    ppDBText31: TppDBText;
    ppLine58: TppLine;
    ppLine60: TppLine;
    ppLine42: TppLine;
    ppDBText50: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppGroup5: TppGroup;
    ppGroupHeaderBand5: TppGroupHeaderBand;
    ppLabel41: TppLabel;
    ppLabel42: TppLabel;
    ppDBText24: TppDBText;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppLabel45: TppLabel;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppGroupFooterBand5: TppGroupFooterBand;
    ppGroup6: TppGroup;
    ppGroupHeaderBand6: TppGroupHeaderBand;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppDBText25: TppDBText;
    ppLabel103: TppLabel;
    ppLine95: TppLine;
    ppLine96: TppLine;
    ppLine97: TppLine;
    ppLine98: TppLine;
    ppLine99: TppLine;
    ppLine100: TppLine;
    ppLabel104: TppLabel;
    ppLabel105: TppLabel;
    ppLine101: TppLine;
    ppLine102: TppLine;
    ppLine103: TppLine;
    ppLabel106: TppLabel;
    ppLine104: TppLine;
    ppLine105: TppLine;
    ppLine106: TppLine;
    ppLabel107: TppLabel;
    ppLabel108: TppLabel;
    ppLabel109: TppLabel;
    ppLabel110: TppLabel;
    ppLine107: TppLine;
    ppLabel111: TppLabel;
    ppLabel112: TppLabel;
    ppLabel113: TppLabel;
    ppLabel114: TppLabel;
    ppLabel115: TppLabel;
    ppLabel116: TppLabel;
    ppLine108: TppLine;
    ppLine109: TppLine;
    ppLabel117: TppLabel;
    ppLine110: TppLine;
    ppLabel118: TppLabel;
    ppLabel119: TppLabel;
    ppGroupFooterBand6: TppGroupFooterBand;
    ppHeaderBand3: TppHeaderBand;
    ppTtituloZon: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppSystemVariable8: TppSystemVariable;
    ppLabel58: TppLabel;
    ppSystemVariable9: TppSystemVariable;
    ppLabel59: TppLabel;
    ppLabel70: TppLabel;
    ppDBText32: TppDBText;
    ppLabel71: TppLabel;
    ppImage3: TppImage;
    ppLabel74: TppLabel;
    ppLabel75: TppLabel;
    ppLabel76: TppLabel;
    ppLabel77: TppLabel;
    ppLabel78: TppLabel;
    ppLabel96: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppLine61: TppLine;
    ppLine62: TppLine;
    ppLine63: TppLine;
    ppLine64: TppLine;
    ppLine65: TppLine;
    ppLine66: TppLine;
    ppLine67: TppLine;
    ppLine68: TppLine;
    ppDBText33: TppDBText;
    ppDBText34: TppDBText;
    ppDBCalc5: TppDBCalc;
    ppLine69: TppLine;
    ppLine70: TppLine;
    ppDBText35: TppDBText;
    ppLine71: TppLine;
    ppDBText36: TppDBText;
    ppDBText37: TppDBText;
    ppLine72: TppLine;
    ppDBText38: TppDBText;
    ppDBText39: TppDBText;
    ppDBText40: TppDBText;
    ppLine73: TppLine;
    ppDBText41: TppDBText;
    ppDBText42: TppDBText;
    ppDBText43: TppDBText;
    ppDBText44: TppDBText;
    ppLine74: TppLine;
    ppLine75: TppLine;
    ppLine92: TppLine;
    ppDBText48: TppDBText;
    ppSummaryBand3: TppSummaryBand;
    ppGroup7: TppGroup;
    ppGroupHeaderBand7: TppGroupHeaderBand;
    ppDBText47: TppDBText;
    ppLabel73: TppLabel;
    ppLabel79: TppLabel;
    ppGroupFooterBand7: TppGroupFooterBand;
    ppGroup8: TppGroup;
    ppGroupHeaderBand8: TppGroupHeaderBand;
    ppDBText45: TppDBText;
    ppLabel57: TppLabel;
    ppLabel72: TppLabel;
    ppGroupFooterBand8: TppGroupFooterBand;
    ppGroup9: TppGroup;
    ppGroupHeaderBand9: TppGroupHeaderBand;
    ppDBText46: TppDBText;
    ppLabel80: TppLabel;
    ppLabel81: TppLabel;
    ppGroupFooterBand9: TppGroupFooterBand;
    ppGroup10: TppGroup;
    ppGroupHeaderBand10: TppGroupHeaderBand;
    ppLabel82: TppLabel;
    ppLine76: TppLine;
    ppLine77: TppLine;
    ppLine78: TppLine;
    ppLine79: TppLine;
    ppLine80: TppLine;
    ppLine81: TppLine;
    ppLabel83: TppLabel;
    ppLabel84: TppLabel;
    ppLine82: TppLine;
    ppLine83: TppLine;
    ppLine84: TppLine;
    ppLabel85: TppLabel;
    ppLine85: TppLine;
    ppLine89: TppLine;
    ppLine86: TppLine;
    ppLabel86: TppLabel;
    ppLabel92: TppLabel;
    ppLabel91: TppLabel;
    ppLabel87: TppLabel;
    ppLine87: TppLine;
    ppLabel88: TppLabel;
    ppLabel90: TppLabel;
    ppLabel89: TppLabel;
    ppLabel95: TppLabel;
    ppLabel93: TppLabel;
    ppLabel94: TppLabel;
    ppLine88: TppLine;
    ppLine90: TppLine;
    ppLabel97: TppLabel;
    ppLine2: TppLine;
    ppLabel98: TppLabel;
    ppLabel99: TppLabel;
    ppDBText51: TppDBText;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppDBText52: TppDBText;
    ppGroupFooterBand10: TppGroupFooterBand;

      Procedure BitExportaClick(Sender: TObject);
      Procedure BitPrintClick(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      Procedure btnCerrarClick(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);


    procedure dblcddptoidChange(Sender: TObject);
    procedure dblcddptoidExit(Sender: TObject);
    procedure dblcdprovidChange(Sender: TObject);
    procedure dblcdprovidExit(Sender: TObject);
    procedure dblcdDistIdChange(Sender: TObject);
    procedure rbDomicilioClick(Sender: TObject);
    procedure rbColegioClick(Sender: TObject);
    procedure rgtipubiClick(Sender: TObject);
    procedure dblcdOficinaExit(Sender: TObject);
    procedure dblcdZonaExit(Sender: TObject);
    procedure dblcRegPension1Exit(Sender: TObject);
    procedure btnProcesarClick(Sender: TObject);
    procedure dblcRegPensionExit(Sender: TObject);
    procedure dblcFirmoExit(Sender: TObject);
    procedure dblcFallecidosExit(Sender: TObject);
    procedure dblcdApoRegExit(Sender: TObject);
    procedure dblcdOficinaChange(Sender: TObject);
    procedure dblcdZonaChange(Sender: TObject);
    procedure cbDoClick(Sender: TObject);
    procedure cbVoClick(Sender: TObject);
    procedure cbCeClick(Sender: TObject);
    procedure cbCoClick(Sender: TObject);
    procedure dblcRegPensionChange(Sender: TObject);
    procedure dblcFirmoChange(Sender: TObject);
    procedure dblcFallecidosChange(Sender: TObject);
    procedure dblcdApoRegChange(Sender: TObject);
    procedure cbCadapsClick(Sender: TObject);
    procedure dblcdcondatChange(Sender: TObject);
    procedure dblcdcondatExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);

   Private
    procedure habilita;
    procedure desabilita;

    { Private declarations }
   Public
    { Public declarations }
   End;

Var
   FHojaTrabajoCampo: TFHojaTrabajoCampo;

Implementation

Uses PREDM;

{$R *.dfm}




procedure TFHojaTrabajoCampo.dblcddptoidChange(Sender: TObject);
Var xSql:String;
begin
   desabilita;
   If dblcddptoid.Text <>'' then
   Begin
      If Length(Trim(dblcddptoid.Text)) = 2 Then
      Begin
         EdtDpto.Text := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', dblcddptoid.Text);
         If Trim(EdtDpto.Text) <> '' Then
         Begin
            xSql := 'SELECT CIUDID, CIUDDES FROM APO123 WHERE DPTOID = '+QuotedStr(dblcddptoid.Text)+' ORDER BY CIUDID';
            DM1.cdsProvincia.Close;
            DM1.cdsProvincia.DataRequest(xSql);
            DM1.cdsProvincia.Open;
            dblcdprovid.Selected.Clear;
            dblcdprovid.Selected.Add('CIUDID'#9'4'#9'Código'#9#9);
            dblcdprovid.Selected.Add('CIUDDES'#9'15'#9'Descripción'#9#9);
         End;
         dblcdprovid.Enabled:=true;
      End;
   End
   Else
   Begin
      dblcddptoid.Text := '';
      EdtDpto.Text    := '';
      dblcdprovid.Text := '';
      EdtProv.Text    := '';
      dblcdDistId.Text := '';
      edtDist.Text    := '';
   End;
End;

procedure TFHojaTrabajoCampo.dblcddptoidExit(Sender: TObject);
begin
   If Trim(dblcddptoid.Text) = '' Then
   Begin
      EdtDpto.Text    := '';
      dblcdprovid.Enabled:=false;
      dblcdprovid.Text := '';
      EdtProv.Text    := '';
      dblcdprovid.Enabled:=false;
      dblcdprovid.Text := '';
      EdtProv.Text    := '';
      dblcdDistId.Enabled:=false;
      dblcdDistId.Text := '';
      edtDist.Text    := '';
   End;
end;

procedure TFHojaTrabajoCampo.dblcdprovidChange(Sender: TObject);
Var xSql:String;
begin
   desabilita;
   If dblcdprovid.Text <>'' then
   Begin
      If Length(Trim(dblcdprovid.Text)) = 4 Then
      Begin
         EdtProv.Text := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', dblcdprovid.Text);
         If Trim(EdtProv.Text) <> '' Then
         Begin
            xSql := 'SELECT ZIPID, ZIPDES FROM APO122 WHERE CIUDID = '+QuotedStr(dblcdprovid.Text)+' ORDER BY ZIPID';
            DM1.cdsDist.Close;
            DM1.cdsDist.DataRequest(xSql);
            DM1.cdsDist.Open;
            dblcdDistId.Selected.Clear;
            dblcdDistId.Selected.Add('ZIPID'#9'6'#9'Código'#9#9);
            dblcdDistId.Selected.Add('ZIPDES'#9'25'#9'Descripción'#9#9);
         End;
         dblcdDistId.Enabled:=true;
      End;
   End
   Else
   Begin
      dblcdprovid.Text := '';
      EdtProv.Text    := '';
      dblcdDistId.Text := '';
      edtDist.Text    := '';
   End;
end;

procedure TFHojaTrabajoCampo.dblcdprovidExit(Sender: TObject);
begin
   If Trim(dblcdprovid.Text) = '' Then
   Begin
      EdtProv.Text    := '';
      dblcdDistId.Enabled:=false;
      dblcdDistId.Text := '';
      edtDist.Text    := '';
   End;
end;

procedure TFHojaTrabajoCampo.dblcdDistIdChange(Sender: TObject);
begin
   desabilita;
   If dblcdDistId.Text <>'' then
   Begin
      If Length(Trim(dblcdDistId.Text)) = 6 Then
      Begin
         edtDist.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', dblcdDistId.Text);
      End;
   End
   Else
   Begin
      dblcdDistId.Text := '';
      edtDist.Text    := '';
   End;
end;

Procedure TFHojaTrabajoCampo.BitExportaClick(Sender: TObject);
Begin
   Screen.Cursor := crHourGlass;
   With dtgExcel, dtgExcel.ExportOptions Do
   Begin
      ExportType := wwgetSYLK;
      FileName := 'Resumen.slk';
      Save;
      If Not (esoClipboard In Options) Then
         ShellExecute(Handle, 'Open', PChar(dtgExcel.exportoptions.Filename), Nil, Nil, sw_shownormal);
   End;
   Screen.Cursor := CrDefault;
End;

Procedure TFHojaTrabajoCampo.BitPrintClick(Sender: TObject);
Var xNumColegio: integer;
Var xNomColegio: String;
Begin

   If rgtipubi.ItemIndex = 0 Then
      DM1.cdsReporte.IndexFieldNames := 'PROV_DOM; DIST_DOM';
   If rgtipubi.ItemIndex = 1 Then
   Begin
     Screen.Cursor := crHourGlass;
     DM1.cdsReporte.IndexFieldNames := 'PROV_CENT_EDUC; DIST_CENT_EDUC; CENT_POBL_CENT_EDUC; DESC_CENT_EDUC';
     DM1.cdsReporte.First;
     xNumColegio := 0;
     While Not DM1.cdsReporte.EOF Do
     Begin
        xNumColegio := xNumColegio + 1;
        xNomColegio := DM1.cdsReporte.FieldByName('DESC_CENT_EDUC').AsString;
        While (Not DM1.cdsReporte.EOF) And (DM1.cdsReporte.FieldByName('DESC_CENT_EDUC').AsString = xNomColegio) Do
        Begin
           DM1.cdsReporte.Edit;
           DM1.cdsReporte.FieldByName('NUMCOL').AsInteger := xNumColegio;
           DM1.cdsReporte.Next;
        End;
     End;
     DM1.cdsReporte.IndexFieldNames := 'PROV_CENT_EDUC; DIST_CENT_EDUC; CENT_POBL_CENT_EDUC; DESC_CENT_EDUC';
   End;
   If rgtipubi.ItemIndex = 2 Then
   BEGIN

     Screen.Cursor := crHourGlass;
     DM1.cdsReporte.IndexFieldNames := 'DESC_ZONA_CENT_EDUC; PROV_CENT_EDUC; DIST_CENT_EDUC;DESC_CENT_EDUC';
     DM1.cdsReporte.First;
     xNumColegio := 0;
     While Not DM1.cdsReporte.EOF Do
     Begin
        xNumColegio := xNumColegio + 1;
        xNomColegio := DM1.cdsReporte.FieldByName('DESC_CENT_EDUC').AsString;
        While (Not DM1.cdsReporte.EOF) And (DM1.cdsReporte.FieldByName('DESC_CENT_EDUC').AsString = xNomColegio) Do
        Begin
           DM1.cdsReporte.Edit;
           DM1.cdsReporte.FieldByName('NUMCOL').AsInteger := xNumColegio;
           DM1.cdsReporte.Next;
        End;
     End;
     DM1.cdsReporte.IndexFieldNames := 'DESC_ZONA_CENT_EDUC; PROV_CENT_EDUC; DIST_CENT_EDUC;DESC_CENT_EDUC';
   END;
   Screen.Cursor := CrDefault;
 


   If rgtipubi.ItemIndex = 0 Then
   Begin
      pplTitDom.Caption := 'HOJA DE TRABAJO DE CAMPO POR DOMICILIOS - '+DM1.cdsReporte.FieldByName('DPTO_DOM').AsString;
      pprAutxDom.Print;
      //ppDesigner1.ShowModal;
   End;

   If rgtipubi.ItemIndex = 1 Then
   Begin
      ppTtituloCol.Caption := 'HOJA DE TRABAJO DE CAMPO POR COLEGIOS - '+DM1.cdsReporte.FieldByName('DPTO_CENT_EDUC').AsString;
      pprAutxCenEdu.Print;
      //ppDesigner1.ShowModal;
   End;

   If rgtipubi.ItemIndex = 2 Then
   Begin
      ppTtituloZon.Caption := 'OFICINA - '+DM1.cdsReporte.FieldByName('DESC_OFICINA').AsString;
      pprAutxOfi.Print;
      //ppDesigner1.ShowModal;
   End;
   Screen.Cursor := CrDefault;

End;

Procedure TFHojaTrabajoCampo.FormClose(Sender: TObject;
   Var Action: TCloseAction);
Begin
   DM1.cdsDpto.Close;
   DM1.cdsDpto.Filter := '';
   DM1.cdsDpto.IndexFieldNames := '';

   DM1.cdsProvincia.Close;
   DM1.cdsProvincia.Filter := '';
   DM1.cdsProvincia.IndexFieldNames := '';

   DM1.cdsQry.Close;
   DM1.cdsQry.Filter := '';
   DM1.cdsQry.IndexFieldNames := '';

   Action := caFree;
End;

Procedure TFHojaTrabajoCampo.btnCerrarClick(Sender: TObject);
Begin
   DM1.cdsQry.IndexFieldNames:='';
   Close;
End;

Procedure TFHojaTrabajoCampo.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DialogKey, VK_TAB, 0);
   End;
End;



procedure TFHojaTrabajoCampo.rbDomicilioClick(Sender: TObject);
begin
   dblcddptoid.Text:='';
   dblcdprovid.Text:='';
   dblcdDistId.Text:='';
   dblcdprovid.Enabled:=false;
   dblcdDistId.Enabled:=false;
   cbCadaps.Enabled:=false;
end;

procedure TFHojaTrabajoCampo.rbColegioClick(Sender: TObject);
begin
        dblcddptoid.Text := '';
        dblcdprovid.Text := '';
        dblcdDistId.Text:='';
        dblcdprovid.Enabled:=false;
        dblcdDistId.Enabled:=false;
        cbCadaps.Enabled:=true;

end;


procedure TFHojaTrabajoCampo.rgtipubiClick(Sender: TObject);
begin

   cbCadaps.Checked := False;
   If rgtipubi.ItemIndex = 1 Then
      cbCadaps.Enabled := True
   Else
      cbCadaps.Enabled := False;

   desabilita;
   dblcdOficina.Text := '';
   edtOficina.Text   := '';
   dblcdZona.Text    := '';
   edtZona.Text      := '';
   dblcddptoid.Text  := '';
   EdtDpto.Text      := '';
   dblcdprovid.Text  := '';
   EdtProv.Text      := '';
   dblcdDistId.Text  := '';
   edtDist.Text      := '';
   If (rgtipubi.ItemIndex = 0) Or (rgtipubi.ItemIndex = 1) Then
   Begin
      lblDepartamento.Visible := True;
      dblcddptoid.Visible     := True;
      EdtDpto.Visible         := True;
      lblProvincia.Visible    := True;
      dblcdprovid.Visible     := True;
      EdtProv.Visible         := True;
      lblDistrito.Visible     := True;
      dblcdDistId.Visible     := True;
      edtDist.Visible         := True;
      lblOficina.Visible      := False;
      dblcdOficina.Visible    := False;
      edtOficina.Visible      := False;
      lblZona.Visible         := False;
      dblcdZona.Visible       := False;
      edtZona.Visible         := False;
   End
   Else
   Begin
      lblDepartamento.Visible := False;
      dblcddptoid.Visible     := False;
      EdtDpto.Visible         := False;
      lblProvincia.Visible    := False;
      dblcdprovid.Visible     := False;
      EdtProv.Visible         := False;
      lblDistrito.Visible     := False;
      dblcdDistId.Visible     := False;
      edtDist.Visible         := False;
      lblOficina.Visible      := True;
      lblOficina.top          := 27;
      lblOficina.Left         := 96;
      dblcdOficina.Visible    := True;
      dblcdOficina.top        := 43;
      dblcdOficina.Left       := 96;
      edtOficina.Visible      := True;
      edtOficina.top          := 43;
      edtOficina.Left         := 138;
      lblZona.Visible         := True;
      lblZona.top             := 27;
      lblZona.Left            := 296;
      dblcdZona.Visible       := True;
      dblcdZona.top           := 43;
      dblcdZona.Left          := 296;
      edtZona.Visible         := True;
      edtZona.top             := 43;
      edtZona.Left            := 345;
   End;
end;

procedure TFHojaTrabajoCampo.dblcdOficinaExit(Sender: TObject);
Var xSql:String;
begin
   If Trim(dblcdOficina.Text) = '' Then
      Exit;



   If DM1.cdsOfDes.Locate('OFDESID', dblcdOficina.Text, []) Then
   Begin
      edtOficina.Text := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString;
      xSql := 'SELECT SUBSTR(TRIM(ZONA),1,2) ZONA,'
      +' CASE WHEN SUBSTR(TRIM(ZONA),1,2) = ''Z1'' THEN ''Zona Urbana'''
      +' WHEN SUBSTR(TRIM(ZONA),1,2) = ''Z2'' THEN ''Zona a 4hrs de distancia'''
      +' WHEN SUBSTR(TRIM(ZONA),1,2) = ''Z3'' THEN ''Zona mayor a 4hrs de distancia'''
      +' END DESCRIPCION, COUNT(1) CANTCOLEGIOS FROM ASO_CEN_EDU'
      +' WHERE SUBSTR(TRIM(OFDESID),1,2) = '+QuotedStr(dblcdOficina.Text)
      +' AND ZONA IS NOT NULL GROUP BY SUBSTR(TRIM(ZONA),1,2)'
      +' ORDER BY SUBSTR(TRIM(ZONA),1,2)';
      DM1.cdsZona.Close;
      DM1.cdsZona.DataRequest(xSql);
      DM1.cdsZona.Open;
      dblcdZona.Selected.Clear;
      dblcdZona.Selected.Add('ZONA'#9'6'#9'Código'#9#9);
      dblcdZona.Selected.Add('DESCRIPCION'#9'30'#9'Descripción'#9#9);
      dblcdZona.Selected.Add('CANTCOLEGIOS'#9'11'#9'Cant.Colegios'#9#9);
   End
   Else
   Begin
      MessageDlg('Código de oficina no valido', mtInformation, [mbOk], 0);
      dblcdOficina.Text := '';
      edtOficina.Text   := '';
      dblcdOficina.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.dblcdZonaExit(Sender: TObject);
begin

   If Trim(dblcdZona.Text) = '' Then
      Exit;

   If DM1.cdsZona.Locate('ZONA', dblcdZona.Text, []) Then
      edtZona.Text := DM1.cdsZona.FieldByName('DESCRIPCION').AsString
   Else
   Begin
      MessageDlg('Código de zona no valido', mtInformation, [mbOk], 0);
      dblcdZona.Text := '';
      edtZona.Text   := '';
      dblcdZona.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.dblcRegPension1Exit(Sender: TObject);
begin
   If DM1.cdsRegPension.Locate('REGPENID', dblcRegPension.Text, []) Then
      mdesRegPen.Text := DM1.cdsRegPension.FieldByName('REGPENDES').AsString
   Else
   Begin
      MessageDlg('Código de regimen de pensión no valido', mtInformation, [mbOk], 0);
      dblcRegPension.Text := '';
      mdesRegPen.Text := '';
      dblcRegPension.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.btnProcesarClick(Sender: TObject);
Var
   xWhereTipAso    :String;
   xWhereRegPen    :String;
   xWhereFirCadaps :String;
   xWhereFallecido :String;
   xWhereApoReg    :String;
   xWhereUbiDom    :String;
   xWhereUbiCol    :String;
   xWhereZona      :String;
   xWhereConDat    :String;
   xWhere          :String;
   xSql,XSQL2:String;
begin
   If (rgtipubi.ItemIndex = 0) Or (rgtipubi.ItemIndex = 1) Then
   Begin
      If Trim(dblcddptoid.Text) = '' Then
      Begin
         MessageDlg('(Departamento:). Debe seleccionar una opción valida', mtInformation, [mbOk], 0);
         dblcRegPension.SetFocus;
         Exit;
      End;
   End;
   If rgtipubi.ItemIndex = 2 Then
   Begin
      If Trim(dblcdOficina.Text) = '' Then
      Begin
         MessageDlg('(Oficina:). Debe seleccionar una opción valida', mtInformation, [mbOk], 0);
         dblcdOficina.SetFocus;
         Exit;
      End;
   End;
   If (Not cbDo.Checked) And (Not cbVo.Checked) And (Not cbCe.Checked) And (Not cbCo.Checked) Then
   Begin
     MessageDlg('Al menos un tipo de asociado debe estar seleccionado', mtInformation, [mbOk], 0);
     cbDo.SetFocus;
     Exit;
   End;
   If Trim(dblcRegPension.Text) = '' Then
   Begin
      MessageDlg('(Reg. de Pensión:). Debe seleccionar una opción valida', mtInformation, [mbOk], 0);
      dblcRegPension.SetFocus;
      Exit;
   End;
   If Trim(dblcFirmo.Text) = '' Then
   Begin
      MessageDlg('(Firmo CADAPS). Debe seleccionar una opción valida', mtInformation, [mbOk], 0);
      dblcFirmo.SetFocus;
      Exit;
   End;
   If Trim(dblcFallecidos.Text) = '' Then
   Begin
      MessageDlg('(Fallecidos). Debe seleccionar una opción valida', mtInformation, [mbOk], 0);
      dblcFallecidos.SetFocus;
      Exit;
   End;
   If Trim(dblcdApoReg.Text) = '' Then
   Begin
      MessageDlg('(Aportante y/o Docente Regular). Debe seleccionar una opción valida', mtInformation, [mbOk], 0);
      dblcdApoReg.SetFocus;
      Exit;
   End;
   xWhereTipAso := '';
   If cbDo.Checked Then
      xWhereTipAso := '''DO''';
   If cbVo.Checked Then
   Begin
      If Trim(xWhereTipAso) <> '' Then xWhereTipAso := xWhereTipAso + ',';
      xWhereTipAso := xWhereTipAso + '''VO''';
   End;
   If cbCe.Checked Then
   Begin
      If Trim(xWhereTipAso) <> '' Then xWhereTipAso := xWhereTipAso + ',';
      xWhereTipAso := xWhereTipAso + '''CE''';
   End;
   If cbCo.Checked Then
   Begin
      If Trim(xWhereTipAso) <> '' Then xWhereTipAso := xWhereTipAso + ',';
      xWhereTipAso := xWhereTipAso + '''CO''';
   End;
   xWhereTipAso := 'TIPO_ASOCIADO IN ('+xWhereTipAso+')';
   xWhere := xWhereTipAso;
   xWhereRegPen := '';
   If Trim(dblcRegPension.Text) <> '00' Then
   Begin
      xWhereRegPen := 'CODIGO_REGIMEN_PENSION = '+QuotedStr(dblcRegPension.Text);
      If Trim(xWhere) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereRegPen;
   End;

   xWhereFirCadaps := '';
   If Trim(dblcFirmo.Text) <> 'TODOS' Then
   Begin
       xWhereFirCadaps := ' AUTORIZO_DSCTO = '+QuotedStr(Copy(dblcFirmo.Text,1,1));
       If Trim(xWhere) <> '' Then
          xWhere := xWhere + ' AND ' + xWhereFirCadaps;
   End;

   xWhereFallecido := '';
   If Trim(dblcFallecidos.Text) <> 'TODOS' Then
   Begin
      xWhereFallecido := 'FALLECIDO = '+QuotedStr(Copy(dblcFallecidos.Text,1,1));
      If Trim(xWhere) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereFallecido;
   End;
   xWhereApoReg := '';
   If Trim(dblcdApoReg.Text) <> 'TODOS' Then
   Begin
      xWhereApoReg := 'APORTANTE_REGULAR = '+QuotedStr(Copy(dblcdApoReg.Text,1,1));
      If Trim(xWhere) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereApoReg;
   End;

   xWhereConDat := '';
   If Trim(dblcdcondat.Text) <> 'TODOS' Then
   Begin
      xWhereConDat := 'CONS_DATOS = '+QuotedStr(Copy(dblcdcondat.Text,1,1));
      If Trim(xWhere) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereConDat;
   End;

   xWhereUbiDom := '';
   If rgtipubi.ItemIndex = 0 Then
   Begin
      If Trim(dblcddptoid.Text) <> '' Then
         xWhereUbiDom := 'SUBSTR(ZIPID_DOM, 1,2) = '+QuotedStr(dblcddptoid.Text);
      If Trim(dblcdprovid.Text) <> '' Then
         xWhereUbiDom := xWhereUbiDom + ' AND SUBSTR(ZIPID_DOM, 1,4) = '+QuotedStr(dblcdprovid.Text);
      If Trim(dblcdDistId.Text) <> '' Then
         xWhereUbiDom := xWhereUbiDom + ' AND ZIPID_DOM = '+QuotedStr(dblcdDistId.Text);
      If Trim(xWhereUbiDom) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereUbiDom;
   End;
   xWhereUbiCol := '';
   If rgtipubi.ItemIndex = 1 Then
   Begin
      If Trim(dblcddptoid.Text) <> '' Then
         xWhereUbiCol := 'SUBSTR(ZIPID_CENT_EDUC, 1,2) = '+QuotedStr(dblcddptoid.Text);
      If Trim(dblcdprovid.Text) <> '' Then
         xWhereUbiCol := xWhereUbiCol + ' AND SUBSTR(ZIPID_CENT_EDUC, 1,4) = '+QuotedStr(dblcdprovid.Text);
      If Trim(dblcdDistId.Text) <> '' Then
         xWhereUbiCol := xWhereUbiCol + ' AND ZIPID_CENT_EDUC = '+QuotedStr(dblcdDistId.Text);
      If Trim(xWhereUbiCol) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereUbiCol;
   End;
   xWhereZona := '';
   If rgtipubi.ItemIndex = 2 Then
   Begin
      If Trim(dblcdOficina.Text) <> '' Then
         xWhereZona := 'CODI_OFICINA = '+QuotedStr(dblcdOficina.Text);
      If Trim(dblcdZona.Text) <> '' Then
         xWhereZona := xWhereZona + ' AND CODI_ZONA_CENT_EDUC = '+QuotedStr(dblcdZona.Text);
      If Trim(xWhereZona) <> '' Then
         xWhere := xWhere + ' AND ' + xWhereZona;
   End;

   Screen.Cursor := crHourGlass;
   xSql := 'SELECT DNI_ASOCIADO, TIPO_ASOCIADO, TIENE_APORTE, AUTORIZO_DSCTO, CASE WHEN AUTORIZO_DSCTO = ''S'' THEN 0 ELSE 1 END SINFIRMA, APELLIDOS_NOMBRES,'
   +' FECHA_NACIMIENTO, CODIGO_REGIMEN_PENSION, DESC_REGIMEN_PENSION, APORTANTE_REGULAR, FALLECIDO, RESTRICCIONES_RENIEC, DIRE_DOM, ZIPID_DOM, DPTO_DOM, PROV_DOM,'
   +' DIST_DOM, DESC_CENT_EDUC, ZIPID_CENT_EDUC, DIRE_CENT_EDUC, DPTO_CENT_EDUC, PROV_CENT_EDUC, DIST_CENT_EDUC, CENT_POBL_CENT_EDUC, NIVE_CEN_EDUC, CODI_ZONA_CENT_EDUC,'
   +' DESC_ZONA_CENT_EDUC, CODI_OFICINA, DESC_OFICINA, SIT_ACT_ASO, CONS_DATOS, DIR_PRI_1, DIR_PRI_2, TEL_FIJO, TEL_CELU, CORREO_PRI_1, CORREO_PRI_2, 0 NUMCOL FROM PRE_HOJA_TRABAJO_CAMPO_VW WHERE '+xWhere;
   If cbCadaps.Checked Then
      xsql := xsql+' AND CENEDUID IN (SELECT DISTINCT CENEDUID FROM DB2ADMIN.PRE_HOJA_TRABAJO_CAMPO_VW WHERE '+xWhere+' AND AUTORIZO_DSCTO = ''S'')';

   XSQL2:= 'BEGIN SP_COB_HOJA_TRA_CAMPO('+QuotedStr(xsql)+'); END; ';
   DM1.DCOM1.AppServer.EjecutaSQL(XSQL2);

   xSql := 'Select * From DB2ADMIN.COB_HOJA_TRA_CAMPO_GTT ';
   If rgtipubi.ItemIndex = 0 Then
      xSql := xSql + ' ORDER BY PROV_DOM, DIST_DOM';
   If rgtipubi.ItemIndex = 1 Then
      xSql := xSql + ' ORDER BY PROV_CENT_EDUC, DIST_CENT_EDUC, CENT_POBL_CENT_EDUC, DESC_CENT_EDUC';
   If rgtipubi.ItemIndex = 2 Then
      xSql := xSql + ' ORDER BY DESC_ZONA_CENT_EDUC, PROV_CENT_EDUC, DIST_CENT_EDUC';

   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   Screen.Cursor := CrDefault;
   If DM1.cdsReporte.RecordCount > 0 Then
      Habilita
   Else
      desabilita;
   lblContador.Caption := IntToStr(DM1.cdsReporte.RecordCount) + ' Registros ';
 end;

procedure TFHojaTrabajoCampo.dblcRegPensionExit(Sender: TObject);
begin
   If Trim(dblcRegPension.Text) = '' Then
      Exit;

   If DM1.cdsRegPension.Locate('REGPENID', dblcRegPension.Text, []) Then
      mdesRegPen.Text := DM1.cdsRegPension.FieldByName('REGPENDES').AsString
   Else
   Begin
      MessageDlg('Código de regimen de pensión no valido', mtInformation, [mbOk], 0);
      dblcRegPension.Text := '';
      mdesRegPen.Text := '';
      dblcRegPension.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.dblcFirmoExit(Sender: TObject);
begin
   If Trim(dblcFirmo.Text) = '' Then
      Exit;

   If DM1.cdsQry23.Locate('DESCRIPCION',dblcFirmo.Text, []) Then
   Else
   Begin
      MessageDlg('Selección no valida', mtInformation, [mbOk], 0);
      dblcFirmo.Text := '';
      dblcFirmo.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.dblcFallecidosExit(Sender: TObject);
begin
   If Trim(dblcFallecidos.Text) = '' Then
      Exit;
   If DM1.cdsQry24.Locate('DESCRIPCION',dblcFallecidos.Text, []) Then
   Else
   Begin
      MessageDlg('Selección no valida', mtInformation, [mbOk], 0);
      dblcFallecidos.Text := '';
      dblcFallecidos.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.dblcdApoRegExit(Sender: TObject);
begin
   If Trim(dblcdApoReg.Text) = '' Then
      Exit;
   If DM1.cdsQry25.Locate('DESCRIPCION',dblcdApoReg.Text, []) Then
   Else
   Begin
      MessageDlg('Selección no valida', mtInformation, [mbOk], 0);
      dblcdApoReg.Text := '';
      dblcdApoReg.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.desabilita;
begin
   BitPrint.Enabled := False;
   BitExporta.Enabled := False;
end;

procedure TFHojaTrabajoCampo.habilita;
begin
   BitPrint.Enabled := True;
   BitExporta.Enabled := True;
end;

procedure TFHojaTrabajoCampo.dblcdOficinaChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.dblcdZonaChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.cbDoClick(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.cbVoClick(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.cbCeClick(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.cbCoClick(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.dblcRegPensionChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.dblcFirmoChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.dblcFallecidosChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.dblcdApoRegChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.cbCadapsClick(Sender: TObject);
begin
   desabilita;
   If cbCadaps.Checked  Then
   begin
      dblcFirmo.Text      :='TODOS';
      dblcRegPension.Text :='00';
      dblcFallecidos.Text :='TODOS';
      dblcdApoReg.Text    :='TODOS';
      dblcdcondat.Text    :='TODOS';
      DM1.cdsQry23.Locate('DESCRIPCION',dblcFirmo.Text, []);
      DM1.cdsRegPension.Locate('REGPENID', dblcRegPension.Text, []);
      DM1.cdsQry24.Locate('DESCRIPCION',dblcFallecidos.Text, []);
      DM1.cdsQry25.Locate('DESCRIPCION',dblcdApoReg.Text, []);
      DM1.cdsQry26.Locate('DESCRIPCION',dblcdcondat.Text, []);

      dblcFirmo.Enabled := False;
      dblcRegPension.Enabled := False;
      dblcFallecidos.Enabled := False;
      dblcdApoReg.Enabled    := False;
      dblcdcondat.Enabled    := False;
   end
   Else
   Begin
      dblcFirmo.Enabled := True;
      dblcRegPension.Enabled := True;
      dblcFallecidos.Enabled := True;
      dblcdApoReg.Enabled    := True;
      dblcdcondat.Enabled    := True;

   End;
end;



procedure TFHojaTrabajoCampo.dblcdcondatChange(Sender: TObject);
begin
   desabilita;
end;

procedure TFHojaTrabajoCampo.dblcdcondatExit(Sender: TObject);
begin
   If Trim(dblcdcondat.Text) = '' Then
      Exit;
   If DM1.cdsQry26.Locate('DESCRIPCION',dblcdcondat.Text, []) Then
   Else
   Begin
      MessageDlg('Selección no valida', mtInformation, [mbOk], 0);
      dblcdcondat.Text := '';
      dblcdcondat.SetFocus;
   End;
end;

procedure TFHojaTrabajoCampo.FormActivate(Sender: TObject);
Var
   xSQL: String;
Begin
   rgtipubi.ItemIndex := 0;
   cbCadaps.Enabled := False;
   xSQL := 'SELECT DPTOID,DPTODES FROM APO158';
   DM1.cdsDpto.Close;
   DM1.cdsDpto.DataRequest(xSQL);
   DM1.cdsDpto.Open;
   dblcddptoid.LookupTable := DM1.cdsDpto;
   dblcddptoid.Selected.Clear;
   dblcddptoid.Selected.Add('DPTOID'#9'3'#9'Código'#9#9);
   dblcddptoid.Selected.Add('DPTODES'#9'17'#9'Descripción'#9#9);
   
   xSQL := 'SELECT B.OFDESID, B.OFDESNOM FROM ASO_CEN_EDU A, APO110 B'
   +' WHERE (A.OFDESID IS NOT NULL AND B.OFDESNOM IS NOT NULL)'
   +' AND A.OFDESID = B.OFDESID GROUP BY B.OFDESID, B.OFDESNOM ORDER BY B.OFDESID, B.OFDESNOM';
   DM1.cdsOfDes.Close;
   DM1.cdsOfDes.DataRequest(xSQL);
   DM1.cdsOfDes.Open;
   dblcdOficina.Selected.Clear;
   dblcdOficina.Selected.Add('OFDESID'#9'3'#9'Código'#9#9);
   dblcdOficina.Selected.Add('OFDESNOM'#9'17'#9'Descripción'#9#9);

   xSql := 'SELECT REGPENID, REGPENDES FROM'
   +' (SELECT ''00'' REGPENID, ''TODOS'' REGPENDES FROM DUAL UNION ALL SELECT REGPENID, REGPENDES FROM APO105)'
   +' ORDER BY REGPENID';
   DM1.cdsRegPension.Close;
   DM1.cdsRegPension.DataRequest(xSql);
   DM1.cdsRegPension.Open;
   dblcRegPension.Selected.Clear;
   dblcRegPension.Selected.Add('REGPENID'#9'5'#9'Codigo'#9#9);
   dblcRegPension.Selected.Add('REGPENDES'#9'9'#9'Descripcion'#9#9);

   xSql := 'SELECT ''TODOS'' DESCRIPCION FROM DUAL UNION ALL SELECT ''SI'' DESCRIPCION FROM DUAL UNION ALL SELECT ''NO'' DESCRIPCION FROM DUAL';
   DM1.cdsQry23.Close;
   DM1.cdsQry23.DataRequest(xSql);
   DM1.cdsQry23.Open;
   dblcFirmo.Selected.Clear;
   dblcFirmo.Selected.Add('DESCRIPCION'#9'8'#9'Descripción'#9#9);

   DM1.cdsQry24.Close;
   DM1.cdsQry24.DataRequest(xSql);
   DM1.cdsQry24.Open;
   dblcFallecidos.Selected.Clear;
   dblcFallecidos.Selected.Add('DESCRIPCION'#9'8'#9'Descripción'#9#9);

   DM1.cdsQry25.Close;
   DM1.cdsQry25.DataRequest(xSql);
   DM1.cdsQry25.Open;
   dblcdApoReg.Selected.Clear;
   dblcdApoReg.Selected.Add('DESCRIPCION'#9'8'#9'Descripción'#9#9);

   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;
   dblcdcondat.Selected.Clear;
   dblcdcondat.Selected.Add('DESCRIPCION'#9'8'#9'Descripción'#9#9);

   xSql := 'SELECT ''  '' DNI_ASOCIADO, ''  '' TIPO_ASOCIADO, ''  '' TIENE_APORTE, ''  '' AUTORIZO_DSCTO, ''  '' SINFIRMA, ''  ''APELLIDOS_NOMBRES,'
   +' ''  '' FECHA_NACIMIENTO, ''  '' CODIGO_REGIMEN_PENSION, ''  '' DESC_REGIMEN_PENSION, ''  '' APORTANTE_REGULAR, ''  '' FALLECIDO, ''  '' RESTRICCIONES_RENIEC, ''  '' DIRE_DOM, ''  '' ZIPID_DOM, ''  '' DPTO_DOM, '' '' PROV_DOM,'
   +' ''  '' DIST_DOM, ''  '' DESC_CENT_EDUC, ''  '' ZIPID_CENT_EDUC, ''  '' DIRE_CENT_EDUC, ''  '' DPTO_CENT_EDUC, ''  '' PROV_CENT_EDUC, ''  '' DIST_CENT_EDUC, ''  '' CENT_POBL_CENT_EDUC, ''  '' NIVE_CEN_EDUC, ''  '' CODI_ZONA_CENT_EDUC,'
   +' ''  '' DESC_ZONA_CENT_EDUC, ''  '' CODI_OFICINA, ''  '' DESC_OFICINA, ''  '' SIT_ACT_ASO, ''  '' CONS_DATOS, ''  '' DIR_PRI_1, ''  '' DIR_PRI_2, ''  '' TEL_FIJO, ''  '' TEL_CELU, ''  '' CORREO_PRI_1, ''  '' CORREO_PRI_2, 0 NUMCOL FROM dual ';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   dbgPrevio.Selected.Clear;
   dbgPrevio.Selected.Add('DNI_ASOCIADO'#9'8'#9'DNI~asociado'#9#9);
   dbgPrevio.Selected.Add('TIPO_ASOCIADO'#9'2'#9'Tipo de~asociado'#9#9);
   dbgPrevio.Selected.Add('TIENE_APORTE'#9'1'#9'Asociado~con aporte'#9#9);
   dbgPrevio.Selected.Add('AUTORIZO_DSCTO'#9'2'#9'Firmo~CADAPS'#9#9);
   dbgPrevio.Selected.Add('APELLIDOS_NOMBRES'#9'32'#9'Apellidos y nombre(s) del asociado'#9#9);
   dbgPrevio.Selected.Add('FECHA_NACIMIENTO'#9'10'#9'Fecha de~nacimiento'#9#9);
   dbgPrevio.Selected.Add('CODIGO_REGIMEN_PENSION'#9'2'#9'Código~Reg.pensión'#9#9);
   dbgPrevio.Selected.Add('DESC_REGIMEN_PENSION'#9'17'#9'Descripción~Reg.pensión'#9#9);
   dbgPrevio.Selected.Add('APORTANTE_REGULAR'#9'2'#9'Aportante~regular'#9#9);
   dbgPrevio.Selected.Add('FALLECIDO'#9'2'#9'Fallecido'#9#9);
   dbgPrevio.Selected.Add('RESTRICCIONES_RENIEC'#9'15'#9'Restricciones~RENIEC'#9#9);
   dbgPrevio.Selected.Add('DIRE_DOM'#9'120'#9'Dirección~domiciliaria'#9#9);
   dbgPrevio.Selected.Add('ZIPID_DOM'#9'6'#9'Código Ubigeo~domicilio'#9#9);
   dbgPrevio.Selected.Add('DPTO_DOM'#9'30'#9'Departamento~domicilio'#9#9);
   dbgPrevio.Selected.Add('PROV_DOM'#9'30'#9'Provincia~domicilio'#9#9);
   dbgPrevio.Selected.Add('DIST_DOM'#9'50'#9'Distrito~domicilio'#9#9);
   dbgPrevio.Selected.Add('DESC_CENT_EDUC'#9'45'#9'Centro~educativo'#9#9);
   dbgPrevio.Selected.Add('ZIPID_CENT_EDUC'#9'6'#9'Código ubigeo~centro educativo'#9#9);
   dbgPrevio.Selected.Add('DIRE_CENT_EDUC'#9'120'#9'Dirección~centro educativo'#9#9);
   dbgPrevio.Selected.Add('DPTO_CENT_EDUC'#9'30'#9'Departamento~domicilio'#9#9);
   dbgPrevio.Selected.Add('PROV_CENT_EDUC'#9'30'#9'Provincia~domicilio'#9#9);
   dbgPrevio.Selected.Add('DIST_CENT_EDUC'#9'50'#9'Distrito~domicilio'#9#9);
   dbgPrevio.Selected.Add('CENT_POBL_CENT_EDUC'#9'60'#9'Centro~poblado'#9#9);
   dbgPrevio.Selected.Add('NIVE_CEN_EDUC'#9'40'#9'Nivel~Centro educativo'#9#9);
   dbgPrevio.Selected.Add('CODI_ZONA_CENT_EDUC'#9'2'#9'Código zona~Beneficio'#9#9);
   dbgPrevio.Selected.Add('DESC_ZONA_CENT_EDUC'#9'32'#9'Descripción zona~centro educativo'#9#9);
   dbgPrevio.Selected.Add('CODI_OFICINA'#9'2'#9'Código~oficina'#9#9);
   dbgPrevio.Selected.Add('DESC_OFICINA'#9'40'#9'Descripción~oficina'#9#9);
   dbgPrevio.Selected.Add('SIT_ACT_ASO'#9'17'#9'Situación~del asociado'#9#9);
   dbgPrevio.Selected.Add('CONS_DATOS'#9'1'#9'Consentimiento~datos'#9#9);
   dbgPrevio.Selected.Add('DIR_PRI_1'#9'120'#9'Dirección principal #1'#9#9);
   dbgPrevio.Selected.Add('TEL_FIJO'#9'45'#9'Teléfono~fijo'#9#9);
   dbgPrevio.Selected.Add('CORREO_PRI_1'#9'45'#9'Número de~Beneficio'#9#9);
   dbgprevio.SetControlType( 'DIR_PRI_1', fctCustom , 'wwDataInspector1;T');
   dbgprevio.SetControlType( 'TEL_FIJO', fctCustom , 'wwDataInspector2;T');
   dbgprevio.SetControlType( 'CORREO_PRI_1', fctCustom , 'wwDataInspector3;T');
   dbgPrevio.ApplySelected;

   dblcFirmo.Text      :='NO';
   dblcRegPension.Text :='00';
   mdesRegPen.text     :='TODOS';
   dblcFallecidos.Text :='NO';
   dblcdApoReg.Text    :='SI';
   dblcdcondat.Text    :='TODOS';
   cbDo.Checked := True;
   cbVo.Checked  :=True;
   DM1.cdsQry23.Locate('DESCRIPCION',dblcFirmo.Text, []);
   DM1.cdsRegPension.Locate('REGPENID', dblcRegPension.Text, []);
   DM1.cdsQry24.Locate('DESCRIPCION',dblcFallecidos.Text, []);
   DM1.cdsQry25.Locate('DESCRIPCION',dblcdApoReg.Text, []);
   DM1.cdsQry26.Locate('DESCRIPCION',dblcdcondat.Text, []);


End;

End.
//Fin PRE_201903_HPC
