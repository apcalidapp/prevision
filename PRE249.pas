// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Fnuegenofi
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Generación de Oficios
// Actualizaciones
// HPP_200903_PRE : Se desarrolla la forma de pago cobro en caja derrama
// HPP_200904_PRE : Chequea los botones de impresión
// HPP_201103_PRE : Se añade codigo de banco a los reporte de libretas de ahorro
// HPC_201209_PRE : Se realiza la transferencia del oficio TIPO DE DESEMBOLSO "BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.)"
// SPP_201301_PRE : El pase se realiza de acuerdo a lo indicado en el HPC_201209_PRE
// HPC_201302_PRE : En el reporte apertura de libretas de ahorro por donación. Se añade la dirección domiciliaria y telefono del beneficiario
// SPP_201303_PRE : El pase a producción se realiza a partir del HPC_201302_PRE
// HPC_201303_PRE : Se modifica reporte de "cuenta de ahorro" Debe decir Ref.: Apertura de Cuenta de Ahorro por Donaciòn.
// SPP_201304_PRE : Se realiza el pase a produccion a partir del HPC_201303_PRE
// HPC_201304_PRE : Se añade para tipo de apertura/deposito "Cuenta de ahorro" tipo de moneda (soles, dolares)
// SPP_201305_PRE : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201305_PRE : Se modifica la impresión de oficios de apertura y deposito de cuenta de ahooros.
//                  La impresión se debe hacer con oficios de soles y dolares.
// SPP_201306_PRE : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201307_PRE : Hitos de desembolso de de oficios (CON GENERACION DE DESEMBOLSO)
//                  Se añade nuevo logo institucional
// SPP_201401_PRE : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201402_PRE : Se añade a los reportes de oficios el apellido de casada.  
// SPP_201403_PRE : Se realiza el pase a producción a partir del pase HPC_201402_PRE.
// HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
// HPC_201702_PRE : Se retira el código para insertar registros en las tablas seguimiento de expedientes
//                  Solo se deja el flag que marca que el desembolso ya fue ejecutado
// HPC_201703_PRE : Se añade forma para exportar información de email y movil de los beneficiarios
// HPC_201704_PRE : Se añade el boton "Transferir a caja"
// HPC_201705_PRE : Se modifica el Qry para que tome el numero de oficio directamente del
//                  detalle de las liquidaciones.
// HPC_201706_PRE  : Se guarda en la tabla de transferencias a caja
//                  el numero de oficio completo  
// HPC_201803_PRE  : Se modificó en el Oficio de Depósito el simbolo y denominacion de moneda para el tipo
//                  soles. Los cambios solo se aplicaron en el formulario delphi.  
// PRE_201901_HPC  : Creacicón del botón "Envio SMS"
// PRE_201906_HPC : Se añade a la opción Descargar "Generación de archivo x libreta de ahorros"
// PRE_201907_DAF  : Procedimiento para actualizar la cabecera del oficio
// PRE_201908_HPC  : Proceso de información para generar oficios de transferencias interbancarias
// PRE_202003_HPC  : Se adiciona condición cuando cobra tutor
// PRE_202202_HPC : Se adiciona condición en qry cuando cobra tutor 
// PRE_202207_HPC : Se añade opción para generar oficio forma de pago 22
// PRE_202211_HPC : Se valida que la liquidación este aprobada antes de generar oficio.
// PRE_202212_HPC : Se añade botón para llamar a la forma principal de generación de lotes.
// HPC_202501_PRE : Se añade opción para la anulación de oficios.
Unit PRE249;
Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Grids, Wwdbigrd, Wwdbgrid, Buttons, StdCtrls, ComCtrls, ppDB, DB,
   ppDBPipe, ppDBBDE, ppBands, ppCtrls, ppClass, ppVar, ppPrnabl, ppCache,
   ppComm, ppRelatv, ppProd, ppReport, ppParameter, jpeg, DBGrids; // SPP_201401_PRE
Type
   TFnuegenofi = Class(TForm)
      btncerrar: TBitBtn;
      pgoficios: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      dbgoficios: TwwDBGrid;
      dbgoficiosIButton: TwwIButton;
      dbgdetalle: TwwDBGrid;
      btnimpofi: TBitBtn;
      ppRepGiro: TppReport;
      ppHeaderBand2: TppHeaderBand;
      ppLabel96: TppLabel;
      ppSystemVariable3: TppSystemVariable;
      ppLine25: TppLine;
      pplfechalugarG: TppLabel;
      ppDetailBand2: TppDetailBand;
      ppDBText1: TppDBText;
      ppDBText3: TppDBText;
      ppDBText4: TppDBText;
      ppLabel24: TppLabel;
      ppDBText7: TppDBText;
      ppDBText8: TppDBText;
      ppGroup2: TppGroup;
      ppGroupHeaderBand2: TppGroupHeaderBand;
      pplOficioG: TppLabel;
      ppLabel6: TppLabel;
      ppLabel5: TppLabel;
      pplblAtencion: TppLabel;
      ppLabel7: TppLabel;
      ppLabel8: TppLabel;
      ppLabel9: TppLabel;
      ppLabel10: TppLabel;
      ppLine1: TppLine;
      ppLabel12: TppLabel;
      ppLabel20: TppLabel;
      ppLabel21: TppLabel;
      ppLabel22: TppLabel;
      ppLabel23: TppLabel;
      ppLabel4: TppLabel;
      ppLabel61: TppLabel;
      ppLine2: TppLine;
      pplrepresentanteG: TppLabel;
      pplbancoG: TppLabel;
      ppGroupFooterBand2: TppGroupFooterBand;
      ppLine5: TppLine;
      ppLabel19: TppLabel;
      ppDBCalc1: TppDBCalc;
      ppLabel25: TppLabel;
      ppLabel26: TppLabel;
      ppLabel27: TppLabel;
      ppDBCalc2: TppDBCalc;
      ppLine6: TppLine;
      ppLabel15: TppLabel;
      ppLabel16: TppLabel;
      ppLabel17: TppLabel;
      ppLabel18: TppLabel;
      ppLine3: TppLine;
      ppLabel13: TppLabel;
      ppLine4: TppLine;
      ppLabel14: TppLabel;
      ppLine13: TppLine;
      ppLabel62: TppLabel;
      ppLabel63: TppLabel;
      ppLabel64: TppLabel;
      ppRepApeLib: TppReport;
      ppRepTeleahorro: TppReport;
      ppHeaderBand4: TppHeaderBand;
      pplfechalugarA: TppLabel;
      ppLabel82: TppLabel;
      ppSystemVariable2: TppSystemVariable;
      ppLine19: TppLine;
      ppDetailBand4: TppDetailBand;
      ppDBText20: TppDBText;
      ppDBText22: TppDBText;
      ppLabel3: TppLabel;
      ppDBText23: TppDBText;
      ppSummaryBand3: TppSummaryBand;
      ppLabel77: TppLabel;
      ppLabel79: TppLabel;
      ppLabel86: TppLabel;
      ppLabel87: TppLabel;
      ppLine21: TppLine;
      ppLabel88: TppLabel;
      ppLine22: TppLine;
      ppLabel89: TppLabel;
      ppLine24: TppLine;
      ppLabel93: TppLabel;
      ppLabel94: TppLabel;
      ppLabel95: TppLabel;
      ppGroup3: TppGroup;
      ppGroupHeaderBand3: TppGroupHeaderBand;
      pplOficioA: TppLabel;
      ppLabel68: TppLabel;
      ppLabel69: TppLabel;
      ppLabel71: TppLabel;
      ppLabel72: TppLabel;
      ppLabel73: TppLabel;
      ppLabel74: TppLabel;
      ppLine17: TppLine;
      ppLine18: TppLine;
      ppLabel75: TppLabel;
      ppLabel78: TppLabel;
      ppLabel80: TppLabel;
      ppLabel81: TppLabel;
      ppLabel83: TppLabel;
      pplbancoA: TppLabel;
      ppGroupFooterBand3: TppGroupFooterBand;
      ppLine20: TppLine;
      ppLabel30: TppLabel;
      ppDBCalc5: TppDBCalc;
      ppLabel90: TppLabel;
      ppLabel91: TppLabel;
      ppLabel92: TppLabel;
      ppDBCalc6: TppDBCalc;
      ppLine23: TppLine;
      ppbdepimprime: TppBDEPipeline;
      pplcuentaG: TppLabel;
      ppLabel101: TppLabel;
      ppParameterList1: TppParameterList;
      btngraba: TBitBtn;
      btnofcape: TBitBtn;
      btnofcdep: TBitBtn;
    pprDepLibDol: TppReport;
      ppHeaderBand1: TppHeaderBand;
      pplfechalugarLD: TppLabel;
      ppLine14: TppLine;
      ppLabel99: TppLabel;
      ppSystemVariable4: TppSystemVariable;
      ppDetailBand1: TppDetailBand;
      ppDBText2: TppDBText;
      ppDBText5: TppDBText;
      ppGroup4: TppGroup;
      ppGroupHeaderBand4: TppGroupHeaderBand;
      ppLine26: TppLine;
      ppLabel113: TppLabel;
      ppLine27: TppLine;
      ppLabel114: TppLabel;
      ppLabel115: TppLabel;
      ppLabel116: TppLabel;
      ppLabel117: TppLabel;
      ppGroupFooterBand4: TppGroupFooterBand;
      ppLine28: TppLine;
      ppLine29: TppLine;
      ppLabel118: TppLabel;
      ppLabel119: TppLabel;
      ppDBCalc7: TppDBCalc;
      ppLabel127: TppLabel;
      ppLabel128: TppLabel;
      ppLabel129: TppLabel;
      ppLabel130: TppLabel;
      ppLine30: TppLine;
      ppLabel131: TppLabel;
      ppLine31: TppLine;
      ppLabel132: TppLabel;
      ppLine32: TppLine;
      ppLabel133: TppLabel;
      ppLabel134: TppLabel;
      ppLabel135: TppLabel;
      ppParameterList2: TppParameterList;
      ppHeaderBand3: TppHeaderBand;
      pplfechalugarL: TppLabel;
      ppLine16: TppLine;
      ppLabel1: TppLabel;
      ppSystemVariable1: TppSystemVariable;
      ppDetailBand3: TppDetailBand;
      ppDBText11: TppDBText;
      ppDBText13: TppDBText;
      ppDBText14: TppDBText;
      ppDBText15: TppDBText;
      ppGroup1: TppGroup;
      ppGroupHeaderBand1: TppGroupHeaderBand;
      pplOficioL: TppLabel;
      ppLabel33: TppLabel;
      ppLabel34: TppLabel;
      ppLabel35: TppLabel;
      ppLabel36: TppLabel;
      ppLabel31: TppLabel;
      pplbancoL: TppLabel;
      pplrepresentanteL: TppLabel;
      ppLabel32: TppLabel;
      ppLabel37: TppLabel;
    ppllintipmon: TppLabel;
      ppLabel39: TppLabel;
      ppLabel42: TppLabel;
      ppLabel40: TppLabel;
      ppLabel44: TppLabel;
      ppLabel41: TppLabel;
      ppLabel45: TppLabel;
      ppGroupFooterBand1: TppGroupFooterBand;
      ppLine9: TppLine;
      ppLabel55: TppLabel;
      ppLabel56: TppLabel;
      ppLabel57: TppLabel;
      ppLabel58: TppLabel;
      ppLine11: TppLine;
      ppLabel59: TppLabel;
      ppLine12: TppLine;
      ppLabel60: TppLabel;
      ppLine15: TppLine;
      ppLabel65: TppLabel;
      ppLabel137: TppLabel;
      ppLabel138: TppLabel;
      ppDBText6: TppDBText;
      pplOficioLD: TppLabel;
      pplfecgenofc: TppLabel;
      pplfecgenLD: TppLabel;
      pprchegen: TppReport;
      ppHeaderBand5: TppHeaderBand;
      pplfeccheger: TppLabel;
      ppLabel48: TppLabel;
      ppSystemVariable5: TppSystemVariable;
      ppDetailBand5: TppDetailBand;
      ppDBText9: TppDBText;
      ppDBText10: TppDBText;
      ppDBText12: TppDBText;
      ppSummaryBand1: TppSummaryBand;
      ppLabel52: TppLabel;
      ppLabel53: TppLabel;
      ppLabel54: TppLabel;
      ppLabel67: TppLabel;
      ppLine33: TppLine;
      ppLabel100: TppLabel;
      ppLine34: TppLine;
      ppLabel102: TppLabel;
      ppLine35: TppLine;
      ppLabel108: TppLabel;
      ppLabel109: TppLabel;
      ppLabel139: TppLabel;
      pplnumoficheger: TppLabel;
      ppLabel147: TppLabel;
      ppLine36: TppLine;
      ppLine37: TppLine;
      ppLabel150: TppLabel;
      ppLabel151: TppLabel;
      ppLine38: TppLine;
      ppLabel47: TppLabel;
      ppLabel51: TppLabel;
      ppDBCalc3: TppDBCalc;
      ppDBCalc4: TppDBCalc;
      ppLine10: TppLine;
      ppLabel76: TppLabel;
      ppDBText16: TppDBText;
      pplgenerado_por: TppLabel;
      ppLabel140: TppLabel;
      ppLabel141: TppLabel;
      ppLine39: TppLine;
      ppLabel70: TppLabel;
    ppLabel136: TppLabel;
    ppldireccion: TppLabel;
    ppltelefono: TppLabel;
    pprDepLibSol: TppReport;
    ppHeaderBand6: TppHeaderBand;
    pplfechalugarLS: TppLabel;
    ppLine40: TppLine;
    ppLabel144: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppDetailBand6: TppDetailBand;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppGroup5: TppGroup;
    ppGroupHeaderBand5: TppGroupHeaderBand;
    pplOficioLS: TppLabel;
    ppLabel146: TppLabel;
    ppLine41: TppLine;
    ppLabel159: TppLabel;
    ppLine42: TppLine;
    ppLabel160: TppLabel;
    ppLabel161: TppLabel;
    ppLabel162: TppLabel;
    ppLabel163: TppLabel;
    ppGroupFooterBand5: TppGroupFooterBand;
    ppLine43: TppLine;
    ppLine44: TppLine;
    ppLabel164: TppLabel;
    ppLabel165: TppLabel;
    ppDBCalc9: TppDBCalc;
    ppLabel173: TppLabel;
    ppLabel174: TppLabel;
    ppLabel175: TppLabel;
    ppLabel176: TppLabel;
    ppLine45: TppLine;
    ppLabel177: TppLabel;
    ppLine46: TppLine;
    ppLabel178: TppLabel;
    ppLine47: TppLine;
    ppLabel179: TppLabel;
    ppLabel180: TppLabel;
    ppLabel181: TppLabel;
    pplfecgenLS: TppLabel;
    ppParameterList3: TppParameterList;
    btnDesembolsado: TBitBtn;
    ppImage4: TppImage;
    ppImage3: TppImage;
    ppImage5: TppImage;
    ppImage1: TppImage;
    ppImage6: TppImage;
    ppImage2: TppImage;
    btnexportar: TBitBtn;
    btntransacaja: TBitBtn;
    ppLabel2: TppLabel;
    ppLabel11: TppLabel;
    ppDBText21: TppDBText;
    ppShape1: TppShape;
    ppShape2: TppShape;
    ppShape3: TppShape;
    ppShape4: TppShape;
    ppShape5: TppShape;
    pprTransInterCCI: TppReport;
    ppHeaderBand7: TppHeaderBand;
    ppDetailBand7: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppImage7: TppImage;
    pplOfiTransInterCCI: TppLabel;
    pplFecTransInterCCI: TppLabel;
    ppLine7: TppLine;
    ppLabel38: TppLabel;
    ppLabel29: TppLabel;
    ppLabel43: TppLabel;
    ppLabel46: TppLabel;
    ppLabel49: TppLabel;
    ppShape6: TppShape;
    ppShape7: TppShape;
    ppShape8: TppShape;
    ppShape9: TppShape;
    ppDBText24: TppDBText;
    ppDBText25: TppDBText;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppLabel28: TppLabel;
    ppLabel50: TppLabel;
    ppLabel66: TppLabel;
    ppLabel84: TppLabel;
    ppLine8: TppLine;
    ppLine48: TppLine;
    ppSummaryBand2: TppSummaryBand;
    ppLine49: TppLine;
    ppLabel85: TppLabel;
    ppLabel97: TppLabel;
    ppLabel98: TppLabel;
    pplGenxOfiCCI: TppLabel;
    ppLabel142: TppLabel;
    ppLabel143: TppLabel;
    ppLine50: TppLine;
    ppLine51: TppLine;
    ppLabel145: TppLabel;
    ppLabel154: TppLabel;
    ppLabel155: TppLabel;
    ppLabel182: TppLabel;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    ppLabel183: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel184: TppLabel;
    ppLabel103: TppLabel;
    btnFecdesemb: TBitBtn;
    pprTransCtaBCP: TppReport;
    ppHeaderBand8: TppHeaderBand;
    pplTransFechaBCP: TppLabel;
    ppLabel105: TppLabel;
    ppSystemVariable8: TppSystemVariable;
    pplTransCtaBCP: TppLabel;
    ppLabel107: TppLabel;
    ppLabel110: TppLabel;
    ppLabel111: TppLabel;
    ppImage8: TppImage;
    ppLabel112: TppLabel;
    ppDetailBand8: TppDetailBand;
    ppDBText28: TppDBText;
    ppDBText29: TppDBText;
    ppDBText30: TppDBText;
    ppSummaryBand4: TppSummaryBand;
    ppLabel120: TppLabel;
    ppLabel121: TppLabel;
    ppLabel122: TppLabel;
    ppLabel123: TppLabel;
    ppLabel124: TppLabel;
    ppLabel125: TppLabel;
    ppLine56: TppLine;
    ppLabel126: TppLabel;
    ppLabel148: TppLabel;
    ppLabel149: TppLabel;
    ppLabel152: TppLabel;
    ppLabel153: TppLabel;
    ppDBCalc8: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppShape10: TppShape;
    ppShape11: TppShape;
    ppShape12: TppShape;
    ppShape13: TppShape;
    ppLabel156: TppLabel;
    ppDBText31: TppDBText;
    ppLine52: TppLine;
    ppLine53: TppLine;
    ppLine54: TppLine;
    ppLine55: TppLine;
    btnlotes: TBitBtn;
    // HPC_202501_PRE: Nuevos componentes usados en la generación de oficios.
    btnanulaoficio: TBitBtn;
    gbmotanu: TGroupBox;
    memotanu: TMemo;
      Procedure FormActivate(Sender: TObject);
      Procedure pgoficiosChange(Sender: TObject);
      Procedure dbgoficiosIButtonClick(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      Procedure btngrabaClick(Sender: TObject);
      Procedure ppRepGiroPrintingComplete(Sender: TObject);
      Procedure ppRepTeleahorroPrintingComplete(Sender: TObject);
      Procedure pprDepLibDolPrintingComplete(Sender: TObject);
      Procedure ppRepApeLibPrintingComplete(Sender: TObject);
      Procedure btnofcapeClick(Sender: TObject);
      Procedure btnofcdepClick(Sender: TObject);
      Procedure dbgoficiosDblClick(Sender: TObject);
      Procedure btnimpofiClick(Sender: TObject);
      Function SumaChecksum(xCuenta: String): Double;
      Function SumaChecksumCCI(xCuenta: String): Double;
      Function SumaChecksumLib(xCuenta: String): Double;
      Function TotRegAbonos(): Integer;
      Function VerificaCadena(xCadena: String): String;
      Procedure actdetgrid;
      procedure btntransacajaClick(Sender: TObject);
    procedure ppDBText11Print(Sender: TObject);
    procedure btnDesembolsadoClick(Sender: TObject); //SPP_201401_PRE
    procedure btnexportarClick(Sender: TObject);
    procedure actcaboficio;
    procedure btnFecdesembClick(Sender: TObject);
    procedure btnlotesClick(Sender: TObject);
    // HPC_202501_PRE: Nuevos procedimientos usados en el procedo de anulación de oficios
    procedure btnanulaoficioClick(Sender: TObject);
    procedure dbgoficiosCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure dbgoficiosCellChanged(Sender: TObject);
    // Fin
   Private
      sBuscaFechas : String;

   Public
    { Public declarations }
   End;
Var
   Fnuegenofi: TFnuegenofi;
Implementation

// HPC_202501_PRE: Se añade la unidad PRE316. Anulación de oficios.
Uses PREDM, PRE251, PRE293, PRE322, PRE330, PRE316;


{$R *.dfm}

Procedure TFnuegenofi.FormActivate(Sender: TObject);
Begin
   actcaboficio;
   pgoficios.TabIndex := 0;
End;

Procedure TFnuegenofi.pgoficiosChange(Sender: TObject);
Begin
   If pgoficios.TabIndex = 1 Then
   Begin
      actdetgrid;
   End;
End;

Procedure TFnuegenofi.dbgoficiosIButtonClick(Sender: TObject);
Var
   xSql: String;
Begin
   Try
      Fnueofi := TFnueofi.create(Self);
      Fnueofi.ShowModal;
   Finally
      Fnueofi.Free;
   End;
   // HPC_202501_PRE: Se añade columnas usadas en la anulación de oficios
   xSql := 'SELECT A.NOFID, B.BANCOABR, C.TIPDESEDES, A.MONTOTOT, A.TMONID, A.FECINIC, A.FECFIN, A.OFIESTADO, A.FREG, A.CREUSER, A.BANCOID, A.TIPDESEID,'
   // +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ'
   +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ, USUANU, FECANU, MOTANU'
   +' FROM PVS203 A, TGE105 B, CRE104 C WHERE A.BANCOID   = B.BANCOID AND A.TIPDESEID = C.TIPDESEID ORDER BY A.NOFID DESC';
   // HPC_202501_PRE: Fin
   DM1.cdsOficio.Close;
   DM1.cdsOficio.DataRequest(xSql);
   DM1.cdsOficio.Open;
   DM1.cdsOficio.Locate('NOFID', DM1.numerooficio, []);
   dbgoficios.Refresh;

End;

Procedure TFnuegenofi.btncerrarClick(Sender: TObject);
Begin
   Fnuegenofi.Close;
End;

Procedure TFnuegenofi.btngrabaClick(Sender: TObject);
Var
   xnomarc, Importe, fichero, xNombre, Entero, Decimal: String;
   f: textfile;
   xLinea: String;
   xFalta: Integer;
   xImpCar, Linea, Cabecera, ChecSum, TotReg: String;
   xSql:String;
Begin
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '05' Then
   Begin
      xnomarc := 'C:\SOLEXES\PS'+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,7,4)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,4,2)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,1,2)
      +Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,8,4)+'.TXT';
      fichero := xnomarc;
      AssignFile(f, fichero);
      Rewrite(f);
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         xLinea := '11230022';
         xLinea := xLinea + DM1.cdsDocPago.FieldByName('AGENBCOID').AsString;
         xNombre := Copy(DM1.cdsDocPago.FieldByName('PVSNOMBRE').AsString, 1, 30);
         If Length(xNombre) < 30 Then
         Begin
            xFalta := 30 - Length(xNombre);
            For xFalta := 0 To xFalta - 1 Do
               xNombre := xNombre + ' ';
         End;
         xLinea := xLinea + xNombre;
         xLinea := xLinea + DM1.cdsDocPago.FieldByName('PVSLDNIBEN').AsString;
         Importe := FormatFloat('######.#0', DM1.cdsDocPago.FieldByName('PVSLMONTO').AsFloat);
         Entero := Copy(DM1.StrZero(Importe, 16), 1, 13);
         Decimal := Copy(DM1.StrZero(Importe, 16), 15, 2);
         xLinea := xLinea + Entero;
         xLinea := xLinea + Decimal;
         xLinea := xLinea + '1180';
         writeln(f, xlinea);
         DM1.cdsDocPago.Next;
      End;
      CloseFile(f);
      MessageDlg('Se grabó con Exito el archivo TXT', mtInformation, [mbOk], 0);
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '16' Then
   Begin
      xnomarc := 'C:\SOLEXES\PS'+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,7,4)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,4,2)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,1,2)
      +Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,8,4)+'.TXT';
      fichero := xnomarc;
      AssignFile(f, Fichero);
      Rewrite(f);
      xImpCar := FormatFloat('######.#0', DM1.cdsOficio.FieldByName('MONTOTOT').AsFloat);
      Entero := Copy(DM1.StrZero(xImpCar, 16), 1, 13);
      Decimal := Copy(DM1.StrZero(xImpCar, 16), 15, 2);
      ChecSum := DM1.StrZero(FloatToStr(SumaChecksum('00625395')), 15);
      TotReg := DM1.StrZero(IntToStr(TotRegAbonos()), 6);
      Cabecera := '';
      Cabecera := '#1PC19400625395020      S/' + Entero + Decimal + Copy(DateToStr(DM1.FechaSys), 1, 2) + Copy(DateToStr(DM1.FechaSys), 4, 2) + Copy(DateToStr(DM1.FechaSys), 7, 4) + '-DERRAMAMAGISTERIAL-' + ChecSum + TotReg + '0' + DM1.StrSpace(' ', 15) + '1';
      writeln(f, Cabecera);
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         Linea := '';
         Importe := FormatFloat('######.#0', DM1.cdsDocPago.FieldByName('PVSLMONTO').AsCurrency);
         Entero := Copy(DM1.StrZero(Importe, 16), 1, 13);
         Decimal := Copy(DM1.StrZero(Importe, 16), 15, 2);
         Linea := DM1.StrSpace(' ', 1) + '0' + 'G' + DM1.StrSpace(' ', 20) + VerificaCadena(Copy(Trim(DM1.cdsDocPago.FieldByName('PVSNOMBRE').AsString), 1, 40)) + 'S/' + Entero + Decimal + 'RUC' + DM1.cdsDocPago.FieldByName('DNIRUC').AsString + ' ' + 'F' + Trim(DM1.cdsDocPago.FieldByName('NUMCHEGER').AsString) + '1' + VerificaCadena('PREVISION SOCIAL') + '000';
         writeln(f, Linea);
         DM1.cdsDocPago.Next;
      End;
      CloseFile(f);
      MessageDlg('Se grabó con Exito el archivo TXT', mtInformation, [mbOk], 0);
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '11' Then
   Begin
      xSql := 'SELECT COUNT(1) CUENTA FROM PVS307 WHERE PVSLNOFC = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+' AND PVSLNCTA IS NULL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.FieldByName('CUENTA').AsInteger > 0 Then
      Begin
         MessageDlg('Debe registrar todas las libretas de ahorros del oficio antes de proceder a generar el archivo TXT', mtInformation, [mbOk], 0);
         Exit;
      End;
      xnomarc := 'C:\SOLEXES\PS'+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,7,4)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,4,2)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,1,2)
      +Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,8,4)+'.TXT';
      fichero := xnomarc;
      AssignFile(f, Fichero);
      Rewrite(f);
      xImpCar := FormatFloat('######.#0', DM1.cdsOficio.FieldByName('MONTOTOT').AsFloat);
      Entero := Copy(DM1.StrZero(xImpCar, 16), 1, 13);
      Decimal := Copy(DM1.StrZero(xImpCar, 16), 15, 2);
      ChecSum := DM1.StrZero(FloatToStr(SumaChecksumLib('00625395')), 15);
      TotReg := DM1.StrZero(IntToStr(TotRegAbonos()), 6);
      Cabecera := '';
      Cabecera := '#1PC19400625395020      S/' + Entero + Decimal + Copy(DateToStr(DM1.FechaSys), 1, 2) + Copy(DateToStr(DM1.FechaSys), 4, 2) + Copy(DateToStr(DM1.FechaSys), 7, 4) + '-DERRAMAMAGISTERIAL-' + ChecSum + TotReg + '0' + DM1.StrSpace(' ', 15) + '1';
      writeln(f, Cabecera);
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         Linea := '';
         Importe := FormatFloat('######.#0', DM1.cdsDocPago.FieldByName('PVSLMONTO').AsCurrency);
         Entero := Copy(DM1.StrZero(Importe, 16), 1, 13);
         Decimal := Copy(DM1.StrZero(Importe, 16), 15, 2);
         Linea := DM1.StrSpace(' ', 1) +
                  '2'+
                  'A'+
                  DM1.cdsDocPago.FieldByName('PVSLNCTA').AsString+
                  DM1.StrSpace(' ',20-Length(Trim(DM1.cdsDocPago.FieldByName('PVSLNCTA').AsString)))+
                  VerificaCadena(Copy(Trim(DM1.cdsDocPago.FieldByName('PVSNOMBRE').AsString), 1, 40))+
                  'S/'+ Entero + Decimal+
                  'DNI'+Trim(DM1.cdsDocPago.FieldByName('DOCIDETUT').AsString)
                  +DM1.StrSpace(' ',12-Length(Trim(DM1.cdsDocPago.FieldByName('DOCIDETUT').AsString)))+
                  'F'+
                  DM1.StrSpace(' ',10)+
                  '1'+
                  Trim(DM1.cdsOficio.FieldByName('NOFID').AsString)+
                   DM1.StrSpace(' ',40-Length(Trim(DM1.cdsOficio.FieldByName('NOFID').AsString)))+
                  '001'+
                  DM1.StrSpace(' ',140);
         writeln(f, Linea);
         DM1.cdsDocPago.Next;
      End;
      CloseFile(f);
      MessageDlg('Se grabó con Exito el archivo TXT', mtInformation, [mbOk], 0);
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '20' Then
   Begin
      xnomarc := 'C:\SOLEXES\PS'+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,7,4)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,4,2)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,1,2)
      +Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,8,4)+'.TXT';
      fichero := xnomarc;
      AssignFile(f, Fichero);
      Rewrite(f);
      xImpCar := FormatFloat('######.#0', DM1.cdsOficio.FieldByName('MONTOTOT').AsFloat);
      Entero := Copy(DM1.StrZero(xImpCar, 16), 1, 13);
      Decimal := Copy(DM1.StrZero(xImpCar, 16), 15, 2);
      ChecSum := DM1.StrZero(FloatToStr(SumaChecksumCCI('00625395')), 15);
      TotReg := DM1.StrZero(IntToStr(TotRegAbonos()), 6);
      Cabecera := '';
      Cabecera := '#1PC19400625395020      S/' + Entero + Decimal + Copy(DateToStr(DM1.FechaSys), 1, 2) + Copy(DateToStr(DM1.FechaSys), 4, 2) + Copy(DateToStr(DM1.FechaSys), 7, 4) + '-DERRAMAMAGISTERIAL-' + ChecSum + TotReg + '0' + DM1.StrSpace(' ', 15) + '1';
      writeln(f, Cabecera);
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         Linea := '';
         Importe := FormatFloat('######.#0', DM1.cdsDocPago.FieldByName('PVSLMONTO').AsCurrency);
         Entero := Copy(DM1.StrZero(Importe, 16), 1, 13);
         Decimal := Copy(DM1.StrZero(Importe, 16), 15, 2);
         Linea := DM1.StrSpace(' ', 1)
         +'2'
         +'B'
         + DM1.cdsDocPago.FieldByName('CTAAHOCCI').AsString
         + VerificaCadena(Copy(Trim(DM1.cdsDocPago.FieldByName('PVSNOMBRE').AsString), 1, 40))
         + 'S/' + Entero + Decimal
         + 'DNI' + Trim(DM1.cdsDocPago.FieldByName('PVSLDNIBEN').AsString)
         + DM1.StrSpace(' ',12-Length(Trim(DM1.cdsDocPago.FieldByName('PVSLDNIBEN').AsString)))
         + 'F'
         + DM1.StrSpace(' ',10)
         + '1'
         + Trim(DM1.cdsOficio.FieldByName('NOFID').AsString)+'-TRANS.INTER.BCP-NACION'
         + DM1.StrSpace(' ',40-Length(Trim(DM1.cdsOficio.FieldByName('NOFID').AsString)+'-TRANS.INTER.BCP-NACION'))
         + '000'
         + DM1.StrSpace(' ',140);
         writeln(f, Linea);
        DM1.cdsDocPago.Next;
      End;
      xSql := 'UPDATE PVS203 SET OFIESTADO = ''CONCLUIDO'' WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      DM1.cdsOficio.Edit;
      DM1.cdsOficio.FieldByName('OFIESTADO').AsString := 'CONCLUIDO';
      DM1.cdsOficio.Post;
      CloseFile(f);
      MessageDlg('Se grabó con Exito el archivo TXT', mtInformation, [mbOk], 0);
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '22' Then
   Begin
      xnomarc := 'C:\SOLEXES\PS'+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,7,4)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,4,2)+Copy(DM1.cdsOficio.FieldByName('FECFIN').AsString,1,2)
      +Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,8,4)+'.TXT';
      fichero := xnomarc;
      AssignFile(f, Fichero);
      Rewrite(f);
      xImpCar := FormatFloat('######.#0', DM1.cdsOficio.FieldByName('MONTOTOT').AsFloat);
      Entero := Copy(DM1.StrZero(xImpCar, 16), 1, 13);
      Decimal := Copy(DM1.StrZero(xImpCar, 16), 15, 2);
      ChecSum := DM1.StrZero(FloatToStr(SumaChecksum('00625395')), 15);
      TotReg := DM1.StrZero(IntToStr(TotRegAbonos()), 6);
      Cabecera := '';
      Cabecera := '#1PC19400625395020'+DM1.StrSpace(' ', 6)+'S/' + Entero + Decimal + Copy(DateToStr(DM1.FechaSys), 1, 2) + Copy(DateToStr(DM1.FechaSys), 4, 2) + Copy(DateToStr(DM1.FechaSys), 7, 4) + '-DERRAMAMAGISTERIAL-' + ChecSum + TotReg + '0' + DM1.StrSpace(' ', 15) + '1';
      writeln(f, Cabecera);
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         Linea := '';
         Importe := FormatFloat('######.#0', DM1.cdsDocPago.FieldByName('PVSLMONTO').AsCurrency);
         Entero := Copy(DM1.StrZero(Importe, 16), 1, 13);
         Decimal := Copy(DM1.StrZero(Importe, 16), 15, 2);
         Linea := DM1.StrSpace(' ', 1)+
                  '2'+
                  'A'+
                  DM1.cdsDocPago.FieldByName('CTAAHO_BCP').AsString+
                  DM1.StrSpace(' ', 6)+
                  VerificaCadena(Copy(Trim(DM1.cdsDocPago.FieldByName('PVSNOMBRE').AsString), 1, 40))+
                  'S/'+ Entero + Decimal+
                  'DNI'+
                  DM1.StrSpace(DM1.cdsDocPago.FieldByName('PVSLDNIBEN').AsString,8)+
                  DM1.StrSpace(' ', 4)+
                  'F'+
                  '0000000000'+
                  '1'+
                  'DESEMBOLSO ABONO EN CUENTA BCP'+
                  DM1.StrSpace(' ',10)+
                  '001';      
         writeln(f, Linea);
         DM1.cdsDocPago.Next;
      End;
      CloseFile(f);
      MessageDlg('Se grabó con Exito el archivo TXT', mtInformation, [mbOk], 0);
   End;
End;

Procedure TFnuegenofi.ppRepGiroPrintingComplete(Sender: TObject);
Begin
   DM1.xSgr := 'S';
End;

Procedure TFnuegenofi.ppRepTeleahorroPrintingComplete(Sender: TObject);
Begin
   DM1.xSgr := 'S';
End;

Procedure TFnuegenofi.pprDepLibDolPrintingComplete(Sender: TObject); // SPP_201305_PRE
Begin
   DM1.xSgr := 'DL';
End;

Procedure TFnuegenofi.ppRepApeLibPrintingComplete(Sender: TObject);
Begin
   DM1.xSgr := 'AL';
End;

Procedure TFnuegenofi.btnofcapeClick(Sender: TObject);
Var
   xSql, xrepresentante, xfechalugar, xoficio, xbanco, xcuenta: String;
   xAno, xMes, xDia: Word;
   oficio: String;
Begin
   If DM1.cdsOficio.FieldByName('USUIMPAPE').AsString <> '' Then
   Begin
      If MessageDlg('El oficio ya fue impreso por ' + DM1.cdsOficio.FieldByName('USUIMPAPE').AsString + ', con fecha ' + DM1.cdsOficio.FieldByName('FECIMPAPE').AsString
         + #13 + '¿ Desea volver a imprimir ?', mtConfirmation, [mbYes, mbNo], 0) = mrno Then
         Exit;
   End;
   oficio := DM1.cdsOficio.FieldByName('NOFID').AsString;
   DecodeDate(Date, xAno, xMes, xDia);
   xSql := 'SELECT CIALUGAR FROM TGE101 WHERE CNTCONSOL =' + QuotedStr('S');
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;
   xfechalugar := DM1.cdsQry1.FieldByName('CIALUGAR').AsString + ', ' + DM1.StrZero(CurrToStr(xDia), 2) + ' de ' + DM1.NombreMes(CurrToStr(xMes)) + ' del ' + CurrToStr(xAno);
   xoficio := 'OFICIO N° ' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 5, 7) + '-' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 1, 4) + '-DM-BENEFICIOS';
   xSql := 'SELECT BANCONOM FROM TGE105 WHERE BANCOID = ' + QuotedStr(DM1.cdsOficio.FieldByname('BANCOID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xbanco := DM1.cdsQry.FieldByName('BANCONOM').AsString;
   xcuenta := DM1.cdsOficio.FieldByName('CCBCOID').AsString;
   xrepresentante := DM1.cdsOficio.FieldByName('APENOMREPBAN').AsString;
   pplOficioL.Caption := xoficio;
   pplfechalugarL.Caption := xfechalugar;
   pplrepresentanteL.Caption := xrepresentante;
   pplbancoL.Caption := xbanco;
   pplfecgenofc.Caption := 'Fecha de generación de oficio: ' + Copy(DM1.cdsOficio.FieldByName('FREG').AsString, 1, 10);
   If DM1.cdsOficio.FieldByName('TMONID').AsString = 'D' Then ppllintipmon.Caption := 'Ahorros por DONACION en Moneda Extranjera (dólar) a favor de los siguientes menores:';
   If DM1.cdsOficio.FieldByName('TMONID').AsString = 'S' Then ppllintipmon.Caption := 'Ahorros por DONACION en Moneda de Nuevos Soles a favor de los siguientes menores:';
   ppRepApeLib.Print;
   ppRepApeLib.Stop;
   If DM1.xSgr = 'AL' Then
   Begin
      xSql := 'UPDATE PVS203 '
            + '   SET USUIMPAPE = ' + QuotedStr(DM1.wUsuario)
            + '     , FECIMPAPE = SYSDATE'
           + ' WHERE NOFID = ' + QuotedStr(oficio);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      xSql := 'SELECT A.NOFID, B.BANCOABR, C.TIPDESEDES, A.MONTOTOT, A.TMONID, A.FECINIC, A.FECFIN, A.OFIESTADO, A.FREG, A.CREUSER, A.BANCOID, A.TIPDESEID,'
      +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ'
      +' FROM PVS203 A, TGE105 B, CRE104 C WHERE A.BANCOID   = B.BANCOID AND A.TIPDESEID = C.TIPDESEID ORDER BY A.NOFID DESC';
      DM1.cdsOficio.Close;
      DM1.cdsOficio.DataRequest(xSql);
      DM1.cdsOficio.Open;
      DM1.cdsOficio.Locate('NOFID', oficio, []);
      DM1.cdsOficio.Refresh;
      btnofcape.Enabled := False;
   End;
End;

Procedure TFnuegenofi.btnofcdepClick(Sender: TObject);
Var
   xSql, xrepresentante, xfechalugar, xoficio, xbanco, xcuenta: String;
   xAno, xMes, xDia: Word;
   oficio: String;
Begin
   If DM1.cdsOficio.FieldByName('USUIMPDEP').AsString <> '' Then
   Begin
      If MessageDlg('El oficio ya fue impreso por ' + DM1.cdsOficio.FieldByName('USUIMPDEP').AsString + ', con fecha ' + DM1.cdsOficio.FieldByName('FECIMPDEP').AsString
         + #13 + '¿ Desea volver a imprimir ?', mtConfirmation, [mbYes, mbNo], 0) = mrno Then
         Exit;
   End;
   oficio := DM1.cdsOficio.FieldByName('NOFID').AsString;
   If DM1.cdsOficio.FieldByName('OFIESTADO').AsString = 'INICIAL' Then
   Begin
      DM1.xFlg := 'S';
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         If Trim(DM1.cdsDocPago.FieldByName('CCBCOID').AsString) = '' Then DM1.xFlg := 'N';
         DM1.cdsDocPago.Next;
      End;
      If DM1.xFlg = 'S' Then
      Begin
         xSql := 'UPDATE PVS203 SET OFIESTADO = ''CONCLUIDO'' WHERE NOFID = ' + QuotedStr(oficio);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
      End
      Else
      Begin
         MessageDlg('No sa ha completado el ingreso de todas las cuentas de ahorros', mtInformation, [mbOk], 0);
         Exit;
      End;
   End;
   DecodeDate(Date, xAno, xMes, xDia);
   xSql := 'SELECT CIALUGAR FROM TGE101 WHERE CNTCONSOL =' + QuotedStr('S');
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;
   xfechalugar := DM1.cdsQry1.FieldByName('CIALUGAR').AsString + ', ' + DM1.StrZero(CurrToStr(xDia), 2) + ' de ' + DM1.NombreMes(CurrToStr(xMes)) + ' del ' + CurrToStr(xAno);
   xoficio := 'OFICIO N° ' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 5, 7) + '-' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 1, 4) + '-DM-BENEFICIOS';

   xSql := 'SELECT BANCONOM, CCBCOIDPRE FROM TGE105 WHERE BANCOID = ' + QuotedStr(DM1.cdsOficio.FieldByname('BANCOID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xbanco := DM1.cdsQry.FieldByName('BANCONOM').AsString;
   xcuenta := DM1.cdsOficio.FieldByName('CCBCOID').AsString;
   xrepresentante := DM1.cdsOficio.FieldByName('APENOMREPBAN').AsString;

   If DM1.cdsOficio.FieldByName('TMONID').AsString = 'S' Then
   Begin
      pplOficioLS.Caption := xoficio;
      pplfechalugarLS.Caption := xfechalugar;
      pplfecgenLS.Caption := 'Fecha Generación del oficio : ' + Copy(DM1.cdsOficio.FieldByName('FREG').AsString, 1, 10);
      pprDepLibSol.Print;
      pprDepLibSol.Stop;
   End;
   If DM1.cdsOficio.FieldByName('TMONID').AsString = 'D' Then
   Begin
      pplOficioLD.Caption     := xoficio;
      pplfechalugarLD.Caption := xfechalugar;
      pplfecgenLD.Caption  := 'Fecha Generación del oficio : ' + Copy(DM1.cdsOficio.FieldByName('FREG').AsString, 1, 10);
      pprDepLibDol.Print;
      pprDepLibDol.Stop;
   End;

   If DM1.xSgr = 'DL' Then
   Begin
      xSql := 'UPDATE PVS203 '
            + '   SET USUIMPDEP = ' + QuotedStr(DM1.wUsuario)
            + '     , FECIMPDEP = SYSDATE'
           + ' WHERE NOFID = ' + QuotedStr(oficio);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);

      xSql := 'SELECT A.NOFID, B.BANCOABR, C.TIPDESEDES, A.MONTOTOT, A.TMONID, A.FECINIC, A.FECFIN, A.OFIESTADO, A.FREG, A.CREUSER, A.BANCOID, A.TIPDESEID,'
      // HPC_202501_PRE: Se añaden columnas usadas en la anulación de oficios
      // +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ'      
      +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ, A.USUANU, A.FECANU, A.MOTANU'
      // HPC_202501_PRE: Fin
      +' FROM PVS203 A, TGE105 B, CRE104 C WHERE A.BANCOID   = B.BANCOID AND A.TIPDESEID = C.TIPDESEID ORDER BY A.NOFID DESC';
      DM1.cdsOficio.Close;
      DM1.cdsOficio.DataRequest(xSql);
      DM1.cdsOficio.Open;
      DM1.cdsOficio.Locate('NOFID', oficio, []);
      DM1.cdsOficio.Refresh;
      btnofcdep.Enabled := False;
   End;
End;

Procedure TFnuegenofi.dbgoficiosDblClick(Sender: TObject);
Begin
   pgoficios.TabIndex := 1;
   actdetgrid;
End;

Procedure TFnuegenofi.btnimpofiClick(Sender: TObject);
Var
   oficio, xSql, xrepresentante, xfechalugar, xoficio, xbanco, xcuenta: String;
   xAno, xMes, xDia: Word;
Begin
   If DM1.cdsOficio.FieldByName('USUIMPDEP').AsString <> '' Then
   Begin
      If MessageDlg('El oficio ya fue impreso por ' + DM1.cdsOficio.FieldByName('USUIMPDEP').AsString + ', con fecha ' + DM1.cdsOficio.FieldByName('FECIMPDEP').AsString
         + #13 + '¿ Desea volver a imprimir ?', mtConfirmation, [mbYes, mbNo], 0) = mrno Then
         Exit;
   End;
   oficio := DM1.cdsOficio.FieldByName('NOFID').AsString;
   DM1.xSgr := 'N';
   DecodeDate(Date, xAno, xMes, xDia);
   xSql := 'SELECT CIALUGAR FROM TGE101 WHERE CNTCONSOL =' + QuotedStr('S');
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL);
   DM1.cdsQry1.Open;
   xfechalugar := DM1.cdsQry1.FieldByName('CIALUGAR').AsString + ', ' + DM1.StrZero(CurrToStr(xDia), 2) + ' de ' + DM1.NombreMes(CurrToStr(xMes)) + ' del ' + CurrToStr(xAno);
   xoficio := 'OFICIO N° ' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 5, 7) + '-' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 1, 4) + '-DM-BENEFICIOS';
   xSql := 'SELECT BANCONOM FROM TGE105 WHERE BANCOID = ' + QuotedStr(DM1.cdsOficio.FieldByname('BANCOID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xbanco := DM1.cdsQry.FieldByName('BANCONOM').AsString;
   xcuenta := DM1.cdsOficio.FieldByName('CCBCOID').AsString;
   xrepresentante := DM1.cdsOficio.FieldByName('APENOMREPBAN').AsString;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '05' Then
   Begin
      pplOficioG.Caption := xoficio;
      pplfechalugarG.Caption := xfechalugar;
      pplrepresentanteG.Caption := xrepresentante;
      pplcuentaG.Caption := xcuenta;
      pplbancoG.Caption := xbanco;
      ppRepGiro.Print;
      ppRepGiro.Stop;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '06' Then
   Begin
      pplOficioA.Caption := xoficio;
      pplfechalugarA.Caption := xfechalugar;
      pplgenerado_por.Caption := 'Generado por: ' + DM1.wUsuario + ' el ' + DateToStr(Date);
      ppRepTeleahorro.Print;
      ppRepTeleahorro.Stop;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '16' Then
   Begin
      pplnumoficheger.Caption := xoficio;
      pplfeccheger.Caption := xfechalugar;
      pprchegen.Print;
      pprchegen.Stop;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '19' Then
   Begin
      pplOficioA.Caption := 'OFICIO Nº ' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 5, 7)
         + '-' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 1, 4) + '-DM-BENEFICIOS';
      pplfechalugarA.Caption := xfechalugar;
      pplgenerado_por.Caption := 'Generado por: ' + DM1.wUsuario + ' el ' + DM1.cdsOficio.FieldByName('FREG').AsString;
      ppRepTeleahorro.Print;
      ppRepTeleahorro.Stop;
   End;

   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '20' Then
   Begin
      pplOfiTransInterCCI.Caption := 'OFICIO Nº ' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 5, 7)
         + '-' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 1, 4) + '-DM-BENEFICIOS';
      pplFecTransInterCCI.Caption := xfechalugar;
      pplGenxOfiCCI.Caption := 'Generado por: ' + DM1.wUsuario + ' el ' + DM1.cdsOficio.FieldByName('FREG').AsString;
      pprTransInterCCI.Print;
      pprTransInterCCI.Stop;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '22' Then
   Begin
      pplTransCtaBCP.Caption := 'OFICIO Nº ' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 5, 7)
         + '-' + Copy(DM1.cdsOficio.FieldByName('NOFID').AsString, 1, 4) + '-DM-BENEFICIOS';
      pplTransFechaBCP.Caption := xfechalugar;
      pplGenxOfiCCI.Caption := 'Generado por: ' + DM1.wUsuario + ' el ' + DM1.cdsOficio.FieldByName('FREG').AsString;
      pprTransCtaBCP.Print;
      pprTransCtaBCP.Stop;
   End;

   If DM1.xSgr = 'S' Then
   Begin
      xSql := 'UPDATE PVS203 '
            + '   SET OFIESTADO = ''CONCLUIDO'', '
            + '       USUIMPDEP = ' + QuotedStr(DM1.wUsuario) + ', '
            + '       FECIMPDEP = SYSDATE'
            + ' WHERE NOFID = ' + QuotedStr(oficio);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      xSql := 'SELECT A.NOFID, B.BANCOABR, C.TIPDESEDES, A.MONTOTOT, A.TMONID, A.FECINIC, A.FECFIN, A.OFIESTADO, A.FREG, A.CREUSER, A.BANCOID, A.TIPDESEID,'
      // HPC_202501_PRE: Se añaden columnas usadas en la anulación de oficios
      // +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ'
      +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ, A.USUANU, A.FECANU, A.MOTANU'
      // HPC_202501_PRE: Fin
      +' FROM PVS203 A, TGE105 B, CRE104 C WHERE A.BANCOID   = B.BANCOID AND A.TIPDESEID = C.TIPDESEID ORDER BY A.NOFID DESC';
      DM1.cdsOficio.Close;
      DM1.cdsOficio.DataRequest(xSql);
      DM1.cdsOficio.Open;
      DM1.cdsOficio.Locate('NOFID', oficio, []);
      DM1.cdsOficio.Refresh;
      btnimpofi.Enabled := False;
   End;


End;

Function TFnuegenofi.TotRegAbonos: Integer;
Begin
   Result := 0;
   DM1.cdsDocPago.First;
   While Not DM1.cdsDocPago.Eof Do
   Begin
      Result := Result + 1;
      DM1.cdsDocPago.Next;
   End;
End;

Function TFnuegenofi.SumaChecksum(xCuenta: String): Double;
Begin
   Result := 0;
   DM1.cdsDocPago.First;
   While Not DM1.cdsDocPago.Eof Do
   Begin
      Result := Result + DM1.cdsDocPago.FieldByName('DNIRUC').AsFloat;
      DM1.cdsDocPago.Next;
   End;
   Result := Result + StrToInt(xCuenta);
End;

Function TFnuegenofi.VerificaCadena(xCadena: String): String;
Var
   xAuxiliar, Space: String;
   I: Integer;
Begin
   Result := '';
   For I := 1 To Length(Trim(xCadena)) Do
   Begin
      xAuxiliar := Copy(Trim(xCadena), I, 1);
      If xAuxiliar = 'Ñ' Then xAuxiliar := 'N';
      Result := Result + xAuxiliar;
   End;
   If Length(Trim(Result)) < 40 Then
   Begin
      Space := '';
      For i := 1 To (40 - Length(Trim(Result))) Do
         Space := Space + ' ';
   End;
   Result := Trim(Result) + Space;
End;

Procedure TFnuegenofi.actdetgrid;
Var
   xSql: String;
   xmonto: Double;
Begin
   dm1.wTipDeseId  := DM1.cdsOficio.FieldByName('TIPDESEID').AsString ;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '20' Then
   Begin
      btnDesembolsado.Visible := False;
      btnexportar.Visible := True;
      btnofcape.Visible := False;
      btngraba.Visible := True;
      btntransacaja.Visible := False;
      btnofcdep.Visible := False;
      btnimpofi.Visible := True;
   End
   Else
   Begin
   End;
   btngraba.Visible  := False;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '11' Then
   Begin
      btnofcape.Visible := True;
      btnofcdep.Visible := True;
      btnimpofi.Visible := False;
      If DM1.cdsOficio.FieldByName('USUIMPAPE').AsString = '' Then
         btnofcape.Enabled := True
      Else
         btnofcape.Enabled := False;
      If DM1.cdsOficio.FieldByName('USUIMPDEP').AsString = '' Then
         btnofcdep.Enabled := True
      Else
         btnofcdep.Enabled := False;
   End
   Else
   Begin
      btnofcape.Visible := False;
      btnofcdep.Visible := False;
      btnimpofi.Visible := True;
      If DM1.cdsOficio.FieldByName('USUIMPDEP').AsString = '' Then
      Begin
         btnimpofi.Enabled := True;
      End
      Else
      Begin
         btnimpofi.Enabled := False;
      End;
   End;
   If (DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '05') Or
      (DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '11') Or
      (DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '16') Or
      (DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '20') Or
      (DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '22') Then btngraba.Visible := True;
   If DM1.wNivel = '03' Then
   Begin
      If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '11' Then
      Begin
         btnofcape.Visible := True;
         btnofcdep.Visible := True;
         btnofcape.Enabled := True;
         btnofcdep.Enabled := True;
      End
      Else
      Begin
         btnimpofi.Visible := True;
         btngraba.Visible  := True;
         btnimpofi.Enabled := True;
         btngraba.Enabled  := True;
      End;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '05' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'Documento~de identidad'#9#9);
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('AGENBCODES'#9'25'#9'Agencia del~banco'#9#9);
      dbgdetalle.Selected.Add('DPTODES'#9'20'#9'Departamento~de la agencia'#9#9);
      dbgdetalle.ApplySelected;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '06' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'Documento de~identidad'#9#9);
      dbgdetalle.Selected.Add('PVSLNCTA'#9'10'#9'Número de~Cuenta'#9#9);
      dbgdetalle.ApplySelected;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '11' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'DNI~Beneficiario'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('FECNACMEN'#9'10'#9'Fecha de~nacimiento'#9#9);
      dbgdetalle.Selected.Add('APENOMTUT'#9'30'#9'Apellidos y nombre(s)~del tutor'#9#9);
      dbgdetalle.Selected.Add('DOCIDETUT'#9'10'#9'DNI~Tutor'#9#9);
      dbgdetalle.Selected.Add('CCBCOID'#9'10'#9'Número de~Cuenta'#9#9);
      dbgdetalle.ApplySelected;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '16' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'Documento~de identidad'#9#9);
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('NUMCHEGER'#9'13'#9'Número de cheque~de gerencia'#9#9);
      dbgdetalle.Selected.Add('DNIRUC'#9'11'#9'Código de recojo'#9#9);
      dbgdetalle.Selected.Add('ESTADOLIQ'#9'12'#9'Extornado'#9#9);
      dbgdetalle.ApplySelected;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '19' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'Documento de~identidad'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('PVSLNCTA'#9'10'#9'Número de~Cuenta'#9#9);
      dbgdetalle.ApplySelected;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '20' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'Documento de~identidad'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('CTAAHOCCI'#9'20'#9'Número Cuenta Interbancaria'#9#9);
      dbgdetalle.ApplySelected;
   End;
   If DM1.cdsOficio.FieldByName('TIPDESEID').AsString = '22' Then
   Begin
      dbgdetalle.Selected.Clear;
      dbgdetalle.Selected.Add('PVSNOMBRE'#9'40'#9'Apellidos y~nombres'#9#9);
      dbgdetalle.Selected.Add('PVSLDNIBEN'#9'10'#9'Documento de~identidad'#9#9);
      dbgdetalle.Selected.Add('PVSLMONTO'#9'11'#9'Importe~asignado'#9#9);
      dbgdetalle.Selected.Add('CTAAHO_BCP'#9'14'#9'Número Cuenta~BCP'#9#9);
      dbgdetalle.ApplySelected;
   End;
   dbgdetalle.Selected.Add('EMAILCOB'#9'20'#9'Email del~beneficiario'#9#9);
   dbgdetalle.Selected.Add('MOVILCOB'#9'20'#9'Movil del~beneficiario'#9#9);
   dbgdetalle.Selected.Add('FECHOREMAIL'#9'20'#9'Fecha y hora~notificación EMAIL'#9#9);
   dbgdetalle.Selected.Add('FECHORMOVIL'#9'20'#9'Fecha y hora~notificación SMS'#9#9);
   sBuscaFechas:=' ( '
                +'( TO_DATE(A.PVSLFECBE) >= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString) + ' AND  TO_DATE(A.PVSLFECBE) <= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString) + ' AND NVL(DIFERIDO, ''N'') = ''N'' ) '
                +' or '
                +'( TO_DATE(A.FECDIFLIQ) >= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString) + ' AND  TO_DATE(A.FECDIFLIQ) <= ' + QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString) + ' AND NVL(DIFERIDO, ''N'') = ''S'' ) '
                +' ) ';
   xSql := 'SELECT B.APENOMCOB PVSNOMBRE, B.PVSLMONTO,'
   +' CASE WHEN B.DNICOB IS NOT NULL THEN B.DNICOB ELSE B.PVSLDNIBEN END PVSLDNIBEN,'
   +' B.APENOMTUT, B.DOCIDETUT, B.PVSLNCTA, C.AGENBCODES, D.DPTODES, B.AGENBCOID, B.PVSLDNIBEN, B.PVSLBENNR, G.CCBCOID,'
   +' B.NUMCHEGER, B.DNIRUC, B.DIRDOMCOB, B.CODZIPCOB, B.TELFIJCOB, B.TELMOVCOB, A.PVSEXPNRO, A.ASOID,'
   +' CASE WHEN A.PVSESTLIQ = ''04'' THEN ''EXTORNADO'' ELSE '' '' END ESTADOLIQ,'
   +' CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN E.ASOEMAIL ELSE B.EMAILCOB END EMAILCOB,'
   +' CASE WHEN NVL(A.PVSCOBASO,''X'') = ''S'' THEN E.ASOTELF1 ELSE B.TELMOVCOB END MOVILCOB, FECHOREMAIL, FECHORMOVIL, F.OFIORIEXP, B.CTAAHOCCI, B.CTAAHO_BCP, G.FECNACMEN'
   +' FROM PVS306 A, PVS307 B, COB102 C, APO158 D, APO201 E, PVS301 F, PVS308 G'
   +' WHERE B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+' AND NVL(B.FLGVOUCHER, ''X'') = ''N'''
   +' AND B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'',''06'',''04'')'
   +' AND B.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+) AND A.ASOID = E.ASOID AND A.ASOID = F.ASOID(+) AND A.PVSLBENNR = F.PVSLBENNR(+)'
   +' AND B.PVSLBENNR = G.PVSLBENNR(+) AND B.PVSLDNIBEN = G.DSGDNI(+) AND B.APEPATCOB = G.DSGAPEPAT(+) AND B.APEMATCOB =  G.DSGAPEMAT(+)'
   +' AND B.NOMCOB = G.DSGNOMBR(+)'
   +' ORDER BY B.PVSLBENNR';
   DM1.cdsDocPago.Close;
   DM1.cdsDocPago.DataRequest(xSql);
   DM1.cdsDocPago.Open;
   TNumericField(DM1.cdsDocPago.FieldByName('PVSLMONTO')).DisplayFormat := '###,###,##0.00';
   xMonto := 0;
   DM1.cdsDocPago.First;
   While Not DM1.cdsDocPago.Eof Do
   Begin
      xMonto := xMonto + DM1.cdsDocPago.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDocPago.Next;
   End;
   dbgdetalle.ColumnByName('PVSNOMBRE').FooterValue := 'TOTAL OFICIO :';
   dbgdetalle.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###.#0', xMonto);
   DM1.cdsDocPago.First;
   DM1.xSgr := 'S';
   While Not DM1.cdsDocPago.Eof Do
   Begin
      If Trim(DM1.cdsDocPago.FieldByName('CCBCOID').AsString) = '' Then DM1.xSgr := 'N';
      DM1.cdsDocPago.Next;
   End;
End;

procedure TFnuegenofi.btntransacajaClick(Sender: TObject);
Var
  Boton: Integer;
  xSql:String;
begin
  If Copy(DM1.cdsOficio.FieldByName('OFIESTADO').AsString ,1,1) = 'T' Then
  Begin
     MessageDlg(' DESEMBOLSO YA FUE TRANSFERIDO A LA UNIDAD DE CAJA/BOVEDA ', mtInformation,[mbOk],0);
     Exit;
  End;
  If Copy(DM1.cdsOficio.FieldByName('OFIESTADO').AsString,1,1) = 'P' Then
  Begin
     MessageDlg(' DESEMBOLSO YA FUE PROCESADO POR LA UNIDAD DE CAJA/BOVEDA ', mtInformation,[mbOk],0);
     Exit;
  End;
  Boton := Application.MessageBox ('¿Está Seguro De Realizar La TRANSFERENCIA?','Sistema De Previsión',MB_YESNO+MB_ICONQUESTION);
  If Boton = ID_YES Then
  Begin
     xSql := 'INSERT INTO CAJ_TRA_DEP(NOFID,FECINIC,FECFIN,MOVTOT,MONTO, MONDES, USUTRANS, FECTRANS, TIPDESEID, OFIESTADO, CREANO, CREMES, CREFDES,MODULOID)'
     +' VALUES (' + QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+ ',' + QuotedStr(DM1.cdsOficio.FieldByName('FECINIC').AsString) + ',' + QuotedStr(DM1.cdsOficio.FieldByName('FECFIN').AsString)
     + ',' + IntToStr(DM1.cdsOficio.FieldByName('NUMREGOFI').AsInteger) + ',' + FloatToStr(DM1.cdsOficio.FieldByName('MONTOTOT').AsFloat)+ ',' + QuotedStr(DM1.cdsOficio.FieldByName('MONTDES').AsString)
     + ',' + QuotedStr(DM1.wUsuario)+ ', SYSDATE, ' + QuotedStr(DM1.cdsOficio.FieldByName('TIPDESEID').AsString)+ ',' + QuotedStr('TRANSFERIDO')
     + ', TO_CHAR(SYSDATE,''YYYY''), TO_CHAR(SYSDATE,''MM''), SYSDATE, ' + QuotedStr('PRE')+ ')';
     DM1.DCOM1.AppServer.EjecutaSql(xSql);
     xSql := 'UPDATE PVS203 SET OFIESTADO = ''TRANSFERIDO'' WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString);
     DM1.DCOM1.AppServer.EjecutaSql(xSql);
     DM1.cdsOficio.Edit;
     DM1.cdsOficio.FieldByName('OFIESTADO').AsString := 'TRANSFERIDO';
     DM1.cdsOficio.Post;
     MessageDlg(' DESEMBOLSO TRANSFERIDO CON EXITO A UNIDAD DE CAJA/BOVEDA ', mtInformation,[mbOk],0);
  End;
End;

procedure TFnuegenofi.ppDBText11Print(Sender: TObject);
var xtexto:String;
begin
  xtexto := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsDocPago.FieldByName('CODZIPCOB').AsString,1,2))+'/'+
            DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsDocPago.FieldByName('CODZIPCOB').AsString,1,4))+'/'+
            DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsDocPago.FieldByName('CODZIPCOB').AsString);
   ppldireccion.Caption := Trim(DM1.cdsDocPago.FieldByName('DIRDOMCOB').AsString)+' - '+xtexto;
   ppltelefono.Caption := 'Teléf.: '+Trim(DM1.cdsDocPago.FieldByname('TELFIJCOB').AsString)+' - '+Trim(DM1.cdsDocPago.FieldByname('TELMOVCOB').AsString);
end;

procedure TFnuegenofi.btnDesembolsadoClick(Sender: TObject);
var xSql :String;
begin
   If DM1.cdsOficio.FieldByName('FLGDESOFI').AsString = 'S' Then
   Begin
    MessageDlg('El proceso de desembolso ya fue ejecutado.', mtInformation,[mbOk],0);
    Exit;
   End;
   DM1.cdsDocPago.First;
   If MessageDlg('¿ Esta seguro de marcar el desembolso al oficio ?', mtConfirmation, [mbYes, mbNo], 0) =  mryes Then
   Begin
      xSql := 'UPDATE PVS203 SET FLGDESOFI = ''S'' WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      DM1.cdsOficio.Edit;
      DM1.cdsOficio.FieldByName('FLGDESOFI').AsString := 'S';
      DM1.cdsOficio.Post;
      MessageDlg('Proceso de desembolso ha sido marcado.', mtInformation,[mbOk],0);
   End;
end;


procedure TFnuegenofi.btnexportarClick(Sender: TObject);
begin
   Try
      FexpSMSEMAIL := TFexpSMSEMAIL.create(Self);
      FexpSMSEMAIL.ShowModal;
   Finally
      FexpSMSEMAIL.Free;
   End;
   If DM1.xFlg = 'S' Then actdetgrid;
end;


function TFnuegenofi.SumaChecksumLib(xCuenta: String): Double;
begin
   Result := 0;
   DM1.cdsDocPago.First;
   While Not DM1.cdsDocPago.Eof Do
   Begin
      Result := Result + DM1.cdsDocPago.FieldByName('PVSLNCTA').AsFloat;
      DM1.cdsDocPago.Next;
   End;
   Result := Result + StrToInt(xCuenta);
end;

procedure TFnuegenofi.actcaboficio;
Var xSql:String;
begin
   xSql := 'SELECT A.NOFID, B.BANCOABR, C.TIPDESEDES, A.MONTOTOT, A.TMONID, A.FECINIC, A.FECFIN, A.OFIESTADO, A.FREG, A.CREUSER, A.BANCOID, A.TIPDESEID,'
   // HPC_202501_PRE: Se añaden columnas usadas en la anulación de oficios   
   // +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ'   
   +' A.CCBCOID, A.APENOMREPBAN, A.USUIMPAPE, A.FECIMPAPE, A.USUIMPDEP, A.FECIMPDEP, A.MONTDES, A.CREANO, A.CREMES, A.NUMREGOFI, A.FLGDESOFI, A.FECDESOFICAJ, A.USUANU, A.FECANU, A.MOTANU'
   // HPC_202501_PRE: Fin
   +' FROM PVS203 A, TGE105 B, CRE104 C WHERE A.BANCOID   = B.BANCOID AND A.TIPDESEID = C.TIPDESEID ORDER BY A.NOFID DESC';
   DM1.cdsOficio.Close;
   DM1.cdsOficio.DataRequest(xSql);
   DM1.cdsOficio.Open;
   TNumericField(DM1.cdsOficio.FieldByName('MONTOTOT')).DisplayFormat := '###,###,##0.00';
   dbgoficios.Selected.Clear;
   dbgoficios.Selected.Add('NOFID'#9'11'#9'Número~de oficio'#9#9);
   dbgoficios.Selected.Add('BANCOABR'#9'15'#9'Banco~de desembolso'#9#9);
   dbgoficios.Selected.Add('TIPDESEDES'#9'35'#9'Forma de~desembolso'#9#9);
   dbgoficios.Selected.Add('MONTOTOT'#9'10'#9'Monto total~del oficio'#9#9);
   dbgoficios.Selected.Add('TMONID'#9'1'#9'Tipo de~moneda'#9#9); // SPP_201305_PRE
   dbgoficios.Selected.Add('NUMREGOFI'#9'6'#9'Número de~Registros'#9#9);
   dbgoficios.Selected.Add('FECINIC'#9'10'#9'Fecha~inicial'#9#9);
   dbgoficios.Selected.Add('FECFIN'#9'10'#9'Fecha~final'#9#9);
   dbgoficios.Selected.Add('OFIESTADO'#9'10'#9'Estado del~oficio'#9#9);
   // HPC_202501_PRE: Se añaden columnas usadas en la anulación de oficios
   dbgoficios.Selected.Add('USUANU'#9'15'#9'Usuario~que anula'#9#9);
   dbgoficios.Selected.Add('FECANU'#9'10'#9'Fecha de~anulación'#9#9);
   // HPC_202501_PRE: Fin
   dbgoficios.Selected.Add('FREG'#9'10'#9'Fecha de~generación'#9#9);
   dbgoficios.Selected.Add('CREUSER'#9'15'#9'Usuario que~generó'#9#9);
   dbgoficios.Selected.Add('FLGDESOFI'#9'1'#9'Desembolso~de oficio'#9#9);
   dbgoficios.Selected.Add('FECDESOFICAJ'#9'10'#9'Fec.Desmb.~caja'#9#9);
   dbgoficios.ApplySelected;
end;

function TFnuegenofi.SumaChecksumCCI(xCuenta: String): Double;
begin
   Result := 0;
   DM1.cdsDocPago.First;
   While Not DM1.cdsDocPago.Eof Do
   Begin
      Result := Result +  StrToFloat(Copy(DM1.cdsDocPago.FieldByName('CTAAHOCCI').AsString,11,10));
      DM1.cdsDocPago.Next;
   End;
   Result := Result + StrToInt(xCuenta);
end;



procedure TFnuegenofi.btnFecdesembClick(Sender: TObject);
begin

   If DM1.cdsOficio.FieldByName('OFIESTADO').AsString = 'ANULADO' Then
   Begin
      MessageDlg('Oficio ya se encuentra anulado.', mtError, [mbOk], 0);
      Exit;
   End;

   Try
      FFecDesCaj := TFFecDesCaj.create(Self);
      FFecDesCaj.ShowModal;
   Finally
      FFecDesCaj.Free;
   End;
end;

procedure TFnuegenofi.btnlotesClick(Sender: TObject);
begin
   Try
      Floteprincipal := TFloteprincipal.create(Self);
      Floteprincipal.ShowModal;
   Finally
      Floteprincipal.Free;
   End;
   actcaboficio;
   pgoficios.TabIndex := 0;
end;

// HPC_202501_PRE: Procedimientos usados en la anulación de oficios
procedure TFnuegenofi.btnanulaoficioClick(Sender: TObject);
Var xSql:String;
begin

   If DM1.cdsOficio.FieldByName('OFIESTADO').AsString = 'ANULADO' Then
   Begin
      MessageDlg('Oficio ya se encuentra anulado.', mtError, [mbOk], 0);
      Exit;
   End;

   If Trim(DM1.cdsOficio.FieldByName('FECDESOFICAJ').AsString) <> '' Then
   Begin
      MessageDlg('Oficio ya cuenta con desembolso de caja.'+#13+'No puede ser anulado.', mtError, [mbOk], 0);
      Exit;
   End;

   xSql := 'SELECT COUNT(*) CANTIDAD FROM PVS307 WHERE PVSLNOFC = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+' AND NVL(CNTFLAG,''X'') = ''S''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('CANTIDAD').AsInteger > 0 Then
   Begin
      MessageDlg('Oficio ya cuenta con pago(s) contabilizado(s).'+#13+'No puede ser anulado.', mtError, [mbOk], 0);
      Exit;
   End;

   Try
      FAnulaOficio := TFAnulaOficio.create(Self);
      FAnulaOficio.ShowModal;
   Finally
      FAnulaOficio.Free;
   End;
end;

procedure TFnuegenofi.dbgoficiosCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  If TRIM(DM1.cdsOficio.FieldByName('OFIESTADO').AsString) = 'ANULADO'  Then
     AFont.Color :=  clRed
  Else
     AFont.Color :=  clBlack;
end;

procedure TFnuegenofi.dbgoficiosCellChanged(Sender: TObject);
begin
   If DM1.cdsOficio.FieldByName('OFIESTADO').AsString = 'ANULADO' Then
   Begin
      memotanu.Text := DM1.cdsOficio.FieldByName('MOTANU').AsString;
      gbmotanu.Visible := True;
      dbgoficios.Height := 267;
   End
   Else
   Begin
      memotanu.Text := '';
      gbmotanu.Visible := False;
      dbgoficios.Height := 346;
   End;
end;
// Fin

End.

