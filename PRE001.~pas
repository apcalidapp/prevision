// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE001
// Formulario           : FPrincipal
// Fecha de Creación    : 01/06/2003
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Menu principal
//
// Actualizaciones      :
// HPC_201305_PRE : Se añaden botones de menu "Resumen por tipo de desembolso" y "Indicadores Previsionales de Calidad"
// SPP_201306_PRE : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201307_PRE : Se añade opción de Liquidaciones por tipo de beneficio.
//                  Se retira la forma FCuentaInd y se hace llamado directo a la forma Fctaindres
// SPP_201401_PRE : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201402_PRE : Etiqueta de desarrollo. Se añade opción "Resumen de Liquidaciones con CADAPS" en sub menu reportes y Socket.
// SPP_201403_PRE : Se realiza el pase a producción a partir del pase HPC_201402_PRE
// HPC_201502_PRE : Se modifica cierre de aplicación cuando la versión es incorrecta.
// HPC_201508_PRE : Se añade opción de reporte Asociados aplicadoa al CII
// HPC_201509_PRE : Categorizar Causas de Cese
// HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
// HPC_201610_PRE : CREAR Y MODIFICAR INDICADORES DE CALIDAD
// HPC_201705_PRE : Se añadel el speedbutton "sbextrepdesembolso" y "spdespagypenpag"
// Extornos de formas de pago y reporte de desembolsos pagados y pendientes de pago.
// HPC_201706_PRE : Se pone en invisible el menú "Reportes y Estadisticos" antes de ingresar a la opción.
// HPC_201709_PRE : Se añaden opciones al menu principal "Liquidaciones por causas de cese" y "Hojas de cargo"
// HPC_201801_PRE : Generación de Reporte de Cesantes sin Liquidación
// HPC_201802_PRE : Se añade reporte "Liquidaciones por oficio interno"
// HPC_201804_PRE : Se añade opción del reporte de "Reportes liquidaciones RG"
// HPC_201805_PRE : Se modifica el formulario dfm
// HPC_201808_PRE : Jerarquía del módulo del Control de Ticket
// HPC_201813_PRE : Se modifica rutina de control de acceso al sistema
// HPC_201812_PRE : Control de cambio de versión en el formulario
// PRE_201901_HPC : Control de cambio de versión en el formulario
// PRE_201903_HPC : Control de cambio de versión en el formulario
// PRE_201905_HPC : Se añade la opción "Liquidaciones por Regimen de Pensión y cambio de versión
// PRE_201907_HPC : Se añade reporte de Autorización ONP, se añade opción de Impresión ONP.
// PRE_201908_HPC : Control de cambio de versión en el formulario
// HPC_201909_PRE : Cobranza de Interés en proceso a las cuotas anticipadas
// HPC_201910_PRE : Cobranza de Interés en proceso a las cuotas anticipadas con estado En proceso de cobranza
// PRE_COVID_01   : Cambios de UEGENCIA en acceso a RENIEC
// PRE_202205_HPC : Cambio de versión
// PRE_202207_HPC : Se añade menú de liquidaciones antiguas.
// PRE_202209_HPC : cambio de versión
// PRE_202211_HPC : Se añade etiqueta de versión.
//                  Se añade sub menu de opción de aprobación de liquidaciones.
// PRE_202301_HPC : Se añade opción para la edición de mensajes de texto de los reportes.
// PRE_202404_HPC : Se añade opción "Liq. atend. desem./por desem."
//                  Se traslada reporte "ppRReniec", "Liquidación de beneficio", "Descuentos y devoluciones"
Unit PRE001;

Interface

Uses
   msgdlgs, Windows, Messages, SysUtils, Classes, fcLabel, StdCtrls,
   Controls, ExtCtrls, Buttons, ComCtrls, ToolWin, Forms, DB, dialogs,
   ppCtrls, wwDBigrd, fcButton, fcImgBtn, fcShapeBtn, Mant,
   IdSMTP, IdMessage,
   ControlGridDisp, Gauges, Graphics, wwdblook, ppBands, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd, ppReport,
  ppParameter, SIPSvcUTIL, uLkJSON, ppDB, ppDBPipe, ppDBBDE, Variants,
  ppVar, ppRegion, ppStrtch, ppSubRpt, jpeg;

Type
   TFPrincipal = Class(TForm)
      clbPrincipal: TCoolBar;
      tlbPrincipal: TToolBar;
      Z1sbReglas: TSpeedButton;
      Z1sbMovimientos: TSpeedButton;
      Z1sbSalida: TSpeedButton;
      fclCxP: TfcLabel;
      lblVersion: TLabel;
      Z1sbProcesos: TSpeedButton;
      pnlReferencias: TPanel;
      pnlProcesos: TPanel;
      pnlMovimientos: TPanel;
      pnlReportes1: TPanel;
      Z1sbCamPassw: TSpeedButton;
      fcLabel1: TfcLabel;
      sbmanrec: TSpeedButton;
      sbrepbenatextipapg: TSpeedButton;
      sbLiqBen: TSpeedButton;
      sbExpBen: TSpeedButton;
      sbretjud: TSpeedButton;
      sbnuegenofi: TSpeedButton;
      sbnueconta: TSpeedButton;
      sbcobliq: TSpeedButton;
      sbreliquidaciones: TSpeedButton;
      sbrepxtipben: TSpeedButton;
      sbrepliqxdep: TSpeedButton;
      sbrepnivdevben: TSpeedButton;
      sbrepcuocreben: TSpeedButton;
      sbmancardes: TSpeedButton;
      SpeedButton2: TSpeedButton;
      sbmanlibaho: TSpeedButton;
      sbmanret: TSpeedButton;
      spdEstBen: TSpeedButton;
      spdCredPend: TSpeedButton;
    spbBenAnoOcu: TSpeedButton;
      spliqanu: TSpeedButton;
      spdcueinddis: TSpeedButton;
      sbMatrizResClick: TSpeedButton;
    spdresliq: TSpeedButton; // SPP_201306_PRE Se modifica el nombre del boton para manejar seguridad
      sbCtaIndLote: TSpeedButton;
      sbReportePostReest: TSpeedButton;
      sbmaninv: TSpeedButton;
      sbmansep: TSpeedButton;
      sbmancapdeu: TSpeedButton;
      sbBenefxDptoUgelTipo: TSpeedButton;
      sbRptCartaDesig: TSpeedButton;
      sbAutxCenEdu: TSpeedButton;
      spdBenCheGer: TSpeedButton;
    sbBenefDetxDptoUgel: TSpeedButton;
      sbHojaTrabajoCampo: TSpeedButton;
    sbrepxtipdes: TSpeedButton;
    sbIndGestion: TSpeedButton;
    sbliqxTipBen: TSpeedButton;
    Label1: TLabel;
    sbresliqconCADAPS: TSpeedButton;
    Label2: TLabel;
    sbAsoAplCCI: TSpeedButton;
    sbMantCauCes: TSpeedButton;
    sbContaExtorno: TSpeedButton;
    sbextrepdesembolso: TSpeedButton;
    spdespagypenpag: TSpeedButton;
    spdocxedadysexo: TSpeedButton;
    sprepcausacese: TSpeedButton;
    pnlCesantesSinLiquidacion: TPanel;
    sbProgramarReporte: TSpeedButton;
    sbReportesCesantes: TSpeedButton;
    sbVisorProgramacion: TSpeedButton;
    sbprogdesem: TSpeedButton;
    Z1Reportes2: TSpeedButton;
    Z1Reportes1: TSpeedButton;
    pnlReportes2: TPanel;
    sprephojcar: TSpeedButton;
    sbCesantesSinLiqui: TSpeedButton;
    sbliqxofiint: TSpeedButton;
    sprepliqRG: TSpeedButton;
    pnlVentanilla: TPanel;
    lblNumVentanilla: TLabel;
    SEMAFORO: TShape;
    btnIniAtencion: TButton;
    btnFinAtencion: TButton;
    btnAsigna: TButton;
    pnlAsignacion: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    estNumVen: TEdit;
    dblPantalla: TwwDBLookupCombo;
    btnOK: TButton;
    btnCancel: TButton;
    btnLimpiar: TButton;
    pnlDesasignar: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    edtUsuario: TEdit;
    btnDesasignarOK: TButton;
    btnDesasignarCancel: TButton;
    edtPassword: TEdit;
    sbLiqxRegPen: TSpeedButton;
    pprautdesonp: TppReport;
    ppHeaderBand4: TppHeaderBand;
    ppLabel22: TppLabel;
    ppLine1: TppLine;
    ppShape48: TppShape;
    ppShape49: TppShape;
    ppShape50: TppShape;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppShape51: TppShape;
    ppShape52: TppShape;
    ppShape53: TppShape;
    pplnumautonp: TppLabel;
    pplfecautonp: TppLabel;
    pplcodpen: TppLabel;
    ppDetailBand7: TppDetailBand;
    ppLabel29: TppLabel;
    pplasoapenomdni: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    pplasodni: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLine2: TppLine;
    ppShape54: TppShape;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    sbautdesonp: TSpeedButton;
    spbEnvioEmailLiq: TSpeedButton;
    sbexpsalcred: TSpeedButton;
    sbLiqAnt: TSpeedButton;
    sbaproliq: TSpeedButton;
    // PRE_202301_HCP: Nuevo botón para acceder a la forma de edición de mensajes.
    sbedicionmensajes: TSpeedButton;
    sbliquidacionesatendidas: TSpeedButton;
    sbmanfechapago: TSpeedButton;
    ImagenFoto: TImage;
    ImagenFirma: TImage;
    ppRReniec: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape41: TppShape;
    ppLabel21: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppShape79: TppShape;
    ppShape78: TppShape;
    ppShape76: TppShape;
    ppShape77: TppShape;
    ppShape75: TppShape;
    ppShape74: TppShape;
    ppShape40: TppShape;
    ppShape39: TppShape;
    ppShape29: TppShape;
    ppShape19: TppShape;
    ppShape69: TppShape;
    ppShape71: TppShape;
    ppShape32: TppShape;
    ppShape67: TppShape;
    ppShape66: TppShape;
    ppShape65: TppShape;
    ppShape64: TppShape;
    ppShape31: TppShape;
    ppShape28: TppShape;
    ppShape26: TppShape;
    ppShape21: TppShape;
    ppShape4: TppShape;
    ppShape3: TppShape;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppShape5: TppShape;
    ppShape6: TppShape;
    ppShape7: TppShape;
    ppShape8: TppShape;
    ppShape9: TppShape;
    ppShape10: TppShape;
    ppShape11: TppShape;
    ppShape12: TppShape;
    ppShape13: TppShape;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppShape14: TppShape;
    ppShape15: TppShape;
    ppShape16: TppShape;
    ppShape17: TppShape;
    ppShape18: TppShape;
    ppShape20: TppShape;
    ppShape22: TppShape;
    ppShape23: TppShape;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppShape24: TppShape;
    ppShape25: TppShape;
    ppShape27: TppShape;
    ppShape33: TppShape;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppShape34: TppShape;
    ppShape35: TppShape;
    ppShape36: TppShape;
    ppShape37: TppShape;
    ppShape38: TppShape;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppShape2: TppShape;
    ppFirma: TppImage;
    ppFoto: TppImage;
    ppLabel143: TppLabel;
    ppLabel144: TppLabel;
    pplDocAltRepRen: TppLabel;
    ppShape68: TppShape;
    ppLabel146: TppLabel;
    pplEstCivRepRen: TppLabel;
    pplSexoRepRen: TppLabel;
    pplEstVotRepRen: TppLabel;
    pplGraInsRepRen: TppLabel;
    pplResRepRen: TppLabel;
    ppShape72: TppShape;
    ppLabel145: TppLabel;
    ppShape73: TppShape;
    pplLugDomRepRen: TppLabel;
    ppLabel17: TppLabel;
    ppShape30: TppShape;
    pplPreUrbImpRen: TppLabel;
    ppLabel20: TppLabel;
    pplDesUrbImpRen: TppLabel;
    ppShape60: TppShape;
    ppShape61: TppShape;
    ppShape62: TppShape;
    ppLabel141: TppLabel;
    ppShape63: TppShape;
    pplPreDirImpRen: TppLabel;
    ppLabel147: TppLabel;
    pplDesDirImpRen: TppLabel;
    ppLabel142: TppLabel;
    pplEtaDirImpRen: TppLabel;
    ppLabel149: TppLabel;
    ppLabel150: TppLabel;
    pplPreBloImpRen: TppLabel;
    pplDesBloImpRen: TppLabel;
    ppShape80: TppShape;
    ppShape83: TppShape;
    ppShape84: TppShape;
    ppShape85: TppShape;
    ppLabel153: TppLabel;
    ppLabel162: TppLabel;
    pplPreIntImpren: TppLabel;
    pplDesIntImpRen: TppLabel;
    ppShape86: TppShape;
    ppShape87: TppShape;
    ppLabel163: TppLabel;
    pplNumDirImpRen: TppLabel;
    ppShape88: TppShape;
    ppShape89: TppShape;
    ppShape90: TppShape;
    ppShape91: TppShape;
    ppLabel164: TppLabel;
    ppLabel165: TppLabel;
    pplManImpren: TppLabel;
    pplLotImpren: TppLabel;
    ppLNumLib: TppLabel;
    ppLFecAct: TppLabel;
    ppLabel42: TppLabel;
    ppLDNI: TppLabel;
    ppLapePat: TppLabel;
    ppLApeMat: TppLabel;
    ppLNombres: TppLabel;
    ppLApeCasada: TppLabel;
    ppLNomPad: TppLabel;
    ppLNomMad: TppLabel;
    pplEstatura: TppLabel;
    ppLNumdocsus: TppLabel;
    ppLFecIns: TppLabel;
    ppLFecEmiDoc: TppLabel;
    ppLFecExp: TppLabel;
    ppLFecNac: TppLabel;
    ppLLugNac: TppLabel;
    ppFooterBand1: TppFooterBand;
    ppParameterList1: TppParameterList;
    BDEPDetDev: TppBDEPipeline;
    BDEPForPag: TppBDEPipeline;
    BDEPObs: TppBDEPipeline;
    BDEPRetJud: TppBDEPipeline;
    BDEPDetDes: TppBDEPipeline;
    BDEPDetCalLiq: TppBDEPipeline;
    pprImprimeLiquidacion: TppReport;
    ppHeaderBand2: TppHeaderBand;
    pplblLiqBen: TppLabel;
    ppldesben: TppLabel;
    pplfecliq: TppLabel;
    ppLine3: TppLine;
    ppLabel43: TppLabel;
    pplAsoApeNomDniLiq: TppLabel;
    pplAsoDniliq: TppLabel;
    pplZipDes: TppLabel;
    pplAsoDir: TppLabel;
    pplAsoCodMod: TppLabel;
    pplCentroEducativo: TppLabel;
    pplUse: TppLabel;
    pplUseZip: TppLabel;
    ppShape42: TppShape;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    pplFecNom: TppLabel;
    pplFecCes: TppLabel;
    pplAnoApo: TppLabel;
    pplNumResNoM: TppLabel;
    pplNumResCes: TppLabel;
    pplUltApo: TppLabel;
    pplasotelef: TppLabel;
    ImagAso: TppImage;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLabel56: TppLabel;
    ppLabel57: TppLabel;
    ppLabel58: TppLabel;
    ppLabel90: TppLabel;
    pplregpen: TppLabel;
    pploriexp: TppLabel;
    ppImage1: TppImage;
    ppDetailBand2: TppDetailBand;
    ppSummaryBand1: TppSummaryBand;
    ppSRDevoluciones: TppSubReport;
    ppChildRDevolucion: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppLine6: TppLine;
    ppLabel60: TppLabel;
    ppShape56: TppShape;
    ppShape57: TppShape;
    ppDetailBand3: TppDetailBand;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppShape58: TppShape;
    ppShape59: TppShape;
    ppSummaryBand2: TppSummaryBand;
    ppLine7: TppLine;
    ppLabel61: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppShape70: TppShape;
    ppShape81: TppShape;
    ppLabel62: TppLabel;
    SRObs: TppSubReport;
    ppChildReport4: TppChildReport;
    ppTitleBand5: TppTitleBand;
    ppLine10: TppLine;
    ppLabel64: TppLabel;
    ppShape82: TppShape;
    ppShape92: TppShape;
    ppDetailBand6: TppDetailBand;
    ppShape93: TppShape;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppShape94: TppShape;
    ppSummaryBand6: TppSummaryBand;
    pprregotros: TppRegion;
    pplotraforpag06: TppImage;
    pplotraforpag02: TppLabel;
    pplliquidadopor: TppLabel;
    pplotraforpag01: TppLine;
    pplotraforpag04: TppLine;
    pplotraforpag08: TppLabel;
    pplotraforpag07: TppLine;
    pplaprobadopor: TppLabel;
    ppLabel139: TppLabel;
    pprregcheger: TppRegion;
    pplchegen01: TppImage;
    pplchegen02: TppLine;
    pplchegen03: TppLabel;
    pplchegen05: TppLabel;
    pplchegen04: TppLine;
    pplchegen06: TppLabel;
    pplchegen07: TppLabel;
    pplchegen08: TppLabel;
    pplchegen09: TppLabel;
    pprregdepctacajmon: TppRegion;
    ppImage3: TppImage;
    ppLine13: TppLine;
    ppLabel65: TppLabel;
    pplbendepctacajnac: TppLabel;
    ppLine14: TppLine;
    ppldnidepctacajnac: TppLabel;
    ppLabel132: TppLabel;
    ppLabel134: TppLabel;
    ppLabel135: TppLabel;
    ppLine12: TppLine;
    ppShape95: TppShape;
    ppShape96: TppShape;
    ppLabel66: TppLabel;
    ppanula: TppLabel;
    pplimppor: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel67: TppLabel;
    ppSRRetJud: TppSubReport;
    ppChildReport3: TppChildReport;
    ppTitleBand4: TppTitleBand;
    ppShape97: TppShape;
    ppShape98: TppShape;
    ppDetailBand5: TppDetailBand;
    ppShape99: TppShape;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppShape100: TppShape;
    ppSummaryBand5: TppSummaryBand;
    ppLine11: TppLine;
    ppLabel68: TppLabel;
    ppDBCalc5: TppDBCalc;
    ppShape101: TppShape;
    ppShape102: TppShape;
    ppLabel69: TppLabel;
    SRForPago: TppSubReport;
    ppChildReport2: TppChildReport;
    ppTitleBand3: TppTitleBand;
    ppLine8: TppLine;
    ppLabel70: TppLabel;
    ppShape103: TppShape;
    ppShape104: TppShape;
    ppDetailBand4: TppDetailBand;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppShape105: TppShape;
    ppShape106: TppShape;
    ppSummaryBand4: TppSummaryBand;
    ppLine9: TppLine;
    ppLabel71: TppLabel;
    ppDBCalc4: TppDBCalc;
    ppShape107: TppShape;
    ppShape108: TppShape;
    ppLabel72: TppLabel;
    ppSRDescuentos: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand2: TppTitleBand;
    ppLine15: TppLine;
    ppLabel73: TppLabel;
    ppShape109: TppShape;
    ppShape110: TppShape;
    ppDetailBand8: TppDetailBand;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppShape111: TppShape;
    ppShape112: TppShape;
    ppSummaryBand3: TppSummaryBand;
    ppLine16: TppLine;
    ppLabel74: TppLabel;
    ppDBCalc3: TppDBCalc;
    ppShape113: TppShape;
    ppShape114: TppShape;
    ppShape115: TppShape;
    ppLabel75: TppLabel;
    ppLabel76: TppLabel;
    pplSalDis: TppLabel;
    ppLabel77: TppLabel;
    ppLabel78: TppLabel;
    ppParameterList2: TppParameterList;
    pprdesdev: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppSystemVariable3: TppSystemVariable;
    ppLabel79: TppLabel;
    ppLabel80: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel81: TppLabel;
    ppLabel82: TppLabel;
    pppvslbennr: TppLabel;
    ppasoapenomdni: TppLabel;
    ppLabel94: TppLabel;
    ppLabel95: TppLabel;
    pppvslfecbe: TppLabel;
    ppLabel96: TppLabel;
    pptipobenabr: TppLabel;
    ppLabel97: TppLabel;
    ppLabel98: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLine27: TppLine;
    ppLabel83: TppLabel;
    ppLabel84: TppLabel;
    ppLabel85: TppLabel;
    ppLine28: TppLine;
    ppImage2: TppImage;
    ppDetailBand9: TppDetailBand;
    ppsrdevapo: TppSubReport;
    ppChildReport6: TppChildReport;
    ppTitleBand6: TppTitleBand;
    ppLabel86: TppLabel;
    ppShape116: TppShape;
    ppLabel87: TppLabel;
    ppLabel89: TppLabel;
    ppLabel91: TppLabel;
    ppLine19: TppLine;
    ppLine21: TppLine;
    ppLabel88: TppLabel;
    ppLabel92: TppLabel;
    ppLabel93: TppLabel;
    ppLabel99: TppLabel;
    ppLabel100: TppLabel;
    ppLabel101: TppLabel;
    ppDetailBand13: TppDetailBand;
    ppDBText21: TppDBText;
    ppDBTmes: TppDBText;
    ppDBText23: TppDBText;
    ppSummaryBand13: TppSummaryBand;
    ppLine25: TppLine;
    ppLabel102: TppLabel;
    ppDBCalc17: TppDBCalc;
    ppLine30: TppLine;
    ppLine26: TppLine;
    ppsrnivapo: TppSubReport;
    ppChildReport5: TppChildReport;
    ppTitleBand7: TppTitleBand;
    ppLabel103: TppLabel;
    ppShape117: TppShape;
    ppShape118: TppShape;
    ppLabel104: TppLabel;
    ppShape119: TppShape;
    ppLabel105: TppLabel;
    ppLabel106: TppLabel;
    ppLabel107: TppLabel;
    ppLabel108: TppLabel;
    ppLabel109: TppLabel;
    ppLabel110: TppLabel;
    ppLabel111: TppLabel;
    ppDetailBand10: TppDetailBand;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText20: TppDBText;
    ppSummaryBand9: TppSummaryBand;
    ppLine23: TppLine;
    ppLine24: TppLine;
    ppLabel112: TppLabel;
    ppDBCalc16: TppDBCalc;
    ppLine31: TppLine;
    srcreditos: TppSubReport;
    ppChildReport9: TppChildReport;
    ppTitleBand9: TppTitleBand;
    ppShape120: TppShape;
    ppLabel113: TppLabel;
    ppLabel114: TppLabel;
    ppLabel115: TppLabel;
    ppLabel116: TppLabel;
    ppLabel117: TppLabel;
    ppLabel118: TppLabel;
    ppLabel119: TppLabel;
    ppLabel120: TppLabel;
    ppLabel121: TppLabel;
    ppLabel122: TppLabel;
    ppLabel123: TppLabel;
    ppLabel124: TppLabel;
    ppLabel125: TppLabel;
    ppLine38: TppLine;
    ppLine39: TppLine;
    ppLine40: TppLine;
    ppLine41: TppLine;
    ppLine42: TppLine;
    ppLine43: TppLine;
    ppLine44: TppLine;
    ppLine45: TppLine;
    ppLine46: TppLine;
    ppLabel126: TppLabel;
    ppLine47: TppLine;
    ppLabel129: TppLabel;
    ppLabel136: TppLabel;
    ppLabel137: TppLabel;
    ppLabel138: TppLabel;
    ppDetailBand11: TppDetailBand;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText36: TppDBText;
    ppLabel127: TppLabel;
    ppDBText22: TppDBText;
    ppDBText24: TppDBText;
    ppDBText34: TppDBText;
    ppDBText35: TppDBText;
    ppSummaryBand7: TppSummaryBand;
    ppLabel128: TppLabel;
    ppDBCalc12: TppDBCalc;
    ppDBCalc13: TppDBCalc;
    ppDBCalc14: TppDBCalc;
    ppLine22: TppLine;
    ppDBCalc15: TppDBCalc;
    ppLabel130: TppLabel;
    ppLine20: TppLine;
    ppLine29: TppLine;
    ppDBCalc18: TppDBCalc;
    ppDBCalc1: TppDBCalc;
    ppDBCalc22: TppDBCalc;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText13: TppDBText;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLabel131: TppLabel;
    ppLine17: TppLine;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppLine18: TppLine;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppDBCalc20: TppDBCalc;
    ppDBCalc21: TppDBCalc;
    srFonSol: TppSubReport;
    ppChildReport8: TppChildReport;
    ppTitleBand10: TppTitleBand;
    ppShape121: TppShape;
    ppLabel133: TppLabel;
    ppLabel140: TppLabel;
    ppShape122: TppShape;
    ppLabel148: TppLabel;
    ppShape123: TppShape;
    ppLabel151: TppLabel;
    ppShape124: TppShape;
    ppLabel152: TppLabel;
    ppLabel154: TppLabel;
    ppLabel155: TppLabel;
    ppLabel156: TppLabel;
    ppDetailBand12: TppDetailBand;
    ppDBText29: TppDBText;
    ppDBText30: TppDBText;
    ppDBText31: TppDBText;
    ppDBText32: TppDBText;
    ppDBText33: TppDBText;
    ppSummaryBand8: TppSummaryBand;
    ppLabel157: TppLabel;
    ppLine33: TppLine;
    ppLine34: TppLine;
    ppLine35: TppLine;
    ppDBCalc11: TppDBCalc;
    srCCI: TppSubReport;
    ppChildReport7: TppChildReport;
    ppTitleBand8: TppTitleBand;
    ppShape125: TppShape;
    ppShape126: TppShape;
    ppShape127: TppShape;
    ppLabel158: TppLabel;
    ppLabel159: TppLabel;
    ppShape128: TppShape;
    ppLabel160: TppLabel;
    ppLabel161: TppLabel;
    ppLabel166: TppLabel;
    ppLabel167: TppLabel;
    ppLabel168: TppLabel;
    ppLabel169: TppLabel;
    ppLabel170: TppLabel;
    ppDetailBand14: TppDetailBand;
    ppDBText25: TppDBText;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppDBText28: TppDBText;
    ppSummaryBand10: TppSummaryBand;
    ppDBCalc19: TppDBCalc;
    ppLine32: TppLine;
    ppLine37: TppLine;
    ppLine48: TppLine;
    ppLabel171: TppLabel;
    ppFooterBand2: TppFooterBand;
    ppSystemVariable2: TppSystemVariable;
    ppbdepfonsol: TppBDEPipeline;
    ppbdepcreditos: TppBDEPipeline;
    ppbdepnivapo: TppBDEPipeline;
    ppbdepnivapoppField1: TppField;
    ppbdepnivapoppField2: TppField;
    ppbdepnivapoppField3: TppField;
    ppbdepnivapoppField4: TppField;
    ppbdepnivapoppField5: TppField;
    ppbdepnivapoppField6: TppField;
    ppbdepdevapo: TppBDEPipeline;
    dbeCCI: TppBDEPipeline;
    spdCueInd: TSpeedButton;
    ppSRDetalle: TppSubReport;
    ppChildReport10: TppChildReport;
    ppTitleBand11: TppTitleBand;
    ppDetailBand15: TppDetailBand;
    ppSummaryBand11: TppSummaryBand;
    ppLine49: TppLine;
    ppLabel44: TppLabel;
    ppShape129: TppShape;
    ppShape130: TppShape;
    ppDBText37: TppDBText;
    ppDBText38: TppDBText;
    ppShape131: TppShape;
    ppShape132: TppShape;
    ppLine50: TppLine;
    ppLine51: TppLine;
    ppLabel45: TppLabel;
    ppShape133: TppShape;
    ppShape134: TppShape;
    ppLabel172: TppLabel;
    ppTotbenAsi: TppLabel;
    sbgenpagbonpend: TSpeedButton;
    sbCuentaInd: TSpeedButton;
      Procedure bbtnTachoDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; Var Accept: Boolean);
      Procedure lbOrdenDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; Var Accept: Boolean);
      Procedure wwDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; Var Accept: Boolean);
      Procedure wwDBGrid3DragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; Var Accept: Boolean);
      Procedure FormShow(Sender: TObject);
      Procedure Z1sbReferenciasClick(Sender: TObject);
      Procedure Z1sbReglasMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure Z1sbMovimientosMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure Z1sbReportesMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure dbgMovCxPMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure SacaMenu(Sender: TObject);
      Procedure dbgOPagoMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure lbFiltroOPDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; Var Accept: Boolean);
      Procedure lbOrdenOPDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; Var Accept: Boolean);
      Procedure Z1sbMenuRegistro5Click(Sender: TObject);
      Procedure Z1sbMaestrosMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure FormCreate(Sender: TObject);
      Procedure Z1sbSalidaClick(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      Procedure Z1sbSalidaMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure Z1sbProcesosMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure Z1sbRepLibAhAbClick(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure Z1sbCamPasswClick(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      Procedure Z1sbReglasClick(Sender: TObject);
      Procedure Z1sbMovimientosClick(Sender: TObject);
      Procedure Z1sbProcesosClick(Sender: TObject);
      Procedure Z1sbReportesClick(Sender: TObject);
      Procedure Z1sbtnContabilizaClick(Sender: TObject);
      Procedure Z1sbLiqAnterioresClick(Sender: TObject);
      Procedure sbmanrecClick(Sender: TObject);
      Procedure sbrepbenatextipapgClick(Sender: TObject);
      Procedure sbLiqBenClick(Sender: TObject);
      Procedure sbExpBenClick(Sender: TObject);
      Procedure sbnuecontaClick(Sender: TObject);
      Procedure sbretjudClick(Sender: TObject);
      Procedure sbnuegenofiClick(Sender: TObject);
      Procedure sbcobliqClick(Sender: TObject);
      Procedure sbreliquidacionesClick(Sender: TObject);
      Procedure sbrepxtipbenClick(Sender: TObject);
      Procedure sbrepliqxdepClick(Sender: TObject);
      Procedure sbrepnivdevbenClick(Sender: TObject);
      Procedure sbrepcuocrebenClick(Sender: TObject);
      Procedure sbmancardesClick(Sender: TObject);
      Procedure SpeedButton16Click(Sender: TObject);
      Procedure SpeedButton2Click(Sender: TObject);
      Procedure sbmanlibahoClick(Sender: TObject);
//      Procedure spdReferenClick(Sender: TObject);
      Procedure sbrepestxsexClick(Sender: TObject);
      Procedure spdCredPendClick(Sender: TObject);
//      Procedure spdControlClick(Sender: TObject);
      Procedure spdCueIndClick(Sender: TObject);
      Procedure pnlReportes1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
      Procedure spliqanuClick(Sender: TObject);
      Procedure spdcueinddisClick(Sender: TObject);
      Procedure sbMatrizResClickClick(Sender: TObject);
      Procedure sbCuentaIndClick(Sender: TObject);
      Procedure spdresliqClick(Sender: TObject); // SPP_201306_PRE
      Procedure sbCtaIndLoteClick(Sender: TObject);
      Procedure sbReportePostReestClick(Sender: TObject);
      Procedure sbmanretClick(Sender: TObject);
      Procedure sbmaninvClick(Sender: TObject);
      Procedure sbmancapdeuClick(Sender: TObject);
      Procedure sbmansepClick(Sender: TObject);
      Procedure sbBenefxDptoUgelTipoClick(Sender: TObject);
      Procedure sbRptCartaDesigClick(Sender: TObject);
      Procedure spbBenAnoOcuClick(Sender: TObject);
      Procedure sbAutxCenEduClick(Sender: TObject);
//      procedure spdBenCheGerClick(Sender: TObject);
      procedure sbBenefDetxDptoUgelClick(Sender: TObject);
      procedure sbHojaTrabajoCampoClick(Sender: TObject);
    procedure sbrepxtipdesClick(Sender: TObject);
    procedure sbIndGestionClick(Sender: TObject);
    procedure sbliqxTipBenClick(Sender: TObject);  // SPP_201401_PRE
    procedure sbresliqconCADAPSClick(Sender: TObject); // SPP_201403_PRE
    procedure sbAsoAplCCIClick(Sender: TObject);
    procedure sbMantCauCesClick(Sender: TObject);
    procedure sbContaExtornoClick(Sender: TObject);
    procedure sbextrepdesembolsoClick(Sender: TObject);
    procedure spdespagypenpagClick(Sender: TObject);
    procedure spdocxedadysexoClick(Sender: TObject);
    procedure sprepcausaceseClick(Sender: TObject);
    procedure sprephojcarClick(Sender: TObject);
    procedure sbCesantesSinLiquiMouseMove(Sender: TObject;
      Shift: TShiftState; X, Y: Integer);
    procedure sbCesantesSinLiquiClick(Sender: TObject);
    procedure spdespagypenpagMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure spdocxedadysexoMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure sbProgramarReporteClick(Sender: TObject);
    procedure sbVisorProgramacionClick(Sender: TObject);
    procedure sbReportesCesantesClick(Sender: TObject);
    procedure sprepcausaceseMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure sprephojcarMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure sbprogdesemClick(Sender: TObject);
    procedure Z1Reportes2Click(Sender: TObject);
    procedure Z1Reportes2MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure sbliqxofiintMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure sbliqxofiintClick(Sender: TObject);
    procedure sprepliqRGClick(Sender: TObject);
    procedure btnAsignaClick(Sender: TObject);
    procedure btnIniAtencionClick(Sender: TObject);
    procedure btnFinAtencionClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnLimpiarClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnDesasignarOKClick(Sender: TObject);
    procedure btnDesasignarCancelClick(Sender: TObject);
    procedure sbLiqxRegPenClick(Sender: TObject);
    procedure sbautdesonpClick(Sender: TObject);
    procedure spbEnvioEmailLiqClick(Sender: TObject);
    procedure sbexpsalcredClick(Sender: TObject);
    procedure sbLiqAntClick(Sender: TObject);
    procedure sbaproliqClick(Sender: TObject);
    procedure sbedicionmensajesClick(Sender: TObject);
    // PRE_202404_HPC: Prodecimiento para ingreso a opción de liquidaciones atendidas.
    procedure spdEstBenClick(Sender: TObject);
    procedure sbmanfechapagoClick(Sender: TObject);
    procedure sbliquidacionesatendidasClick(Sender: TObject);
    procedure ppDBText8Print(Sender: TObject);
    procedure ppDBText10Print(Sender: TObject);
    procedure ppDBText12Print(Sender: TObject);
    procedure ppLine50Print(Sender: TObject);
    procedure srcreditosPrint(Sender: TObject);
    procedure ppsrnivapoPrint(Sender: TObject);
    procedure ppsrdevapoPrint(Sender: TObject);
    procedure ppLabel39Print(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ppLabel127Print(Sender: TObject);
    procedure sbgenpagbonpendClick(Sender: TObject);
   Private
    { Private declarations }
      sNumVenta,sPantalla : String;
      Function VerificaVersion: Boolean;
      Procedure Verpercadpas;
      procedure bloqueamenu;
      procedure Desbloqueamenu;
   Public
      pnltool2, pnltool3: TPanel;
      Mtx, Mtx1, MCabLiq, MRecLiq, MtxOficioP: TMant;

      Procedure ListaComponentes(xForm: TForm);
      Procedure AppMessage(Var Msg: TMsg; Var Handled: Boolean);
      Procedure MueveMouse(xObjeto: TObject; Shift: TShiftState; X, Y: Integer);
      PROCEDURE CreaDM_CtaInd;
      Procedure ImprimeRENIEC(xDni:String);
      procedure imprimeliquidacion;
      procedure imprimecargoabono;
      procedure cargadetalleliquidacion;
      procedure cargadetalledevoluciones;
      procedure cargadetalledescuentos;
      procedure cargadetalleformadepago;
      procedure cargadetalleretencionesjudiciales;
      procedure cargadetalleobservaciones;
   End;

Var
   FPrincipal: TFPrincipal;
   xFechasys: TDate;

Implementation
Uses PREDM, PRE570, PRE395, PRE311, PRE861, PRE227, PRE245,
   PRE247, PRE249, PRE252, PRE258, PRE238, PRE927, PRE928, PRE929, PRE259,
   PRE268, PRE239, PRE269, PRE232, Math, PRE862, PRE271,
   PRE282, PRE274, PRE930, PRE931, PRE320, PRE932,  PRE933,
   PRE203, PRE206, PRE209, PRE211, PRE290, PRE291, PRE966,
   PRE417, PRE530, PRE286, PRE288, PRE938, PRE936, PRE939, PRE022,
   PRE940, PRE215, PRE301, PRE216, PRE296, PRE297, PRE300, PRE302, PRE601, PRE600, PRE602,
   PRE221, PRE303, PRE304,WSAutenticacion,PRE903,PRE305,PREDMCI, PRE272CI,PRE934CI,
   PRE965, PRE306, PRE307, PRE310, PRE335, PRE314, PRE309, PRE225, PRE224,
  PRE315;

{$R *.DFM}

Function TFPrincipal.VerificaVersion: Boolean;
Var
   xSQL: String;
Begin
   Result := False;
   xSQL := 'SELECT CODIGO,DESCRIP,VERSION,USUARIO,FLAGSTD,PREFIJO,MODDIFC,VERSIG '
         + '  FROM TGE600 WHERE CODIGO =''' + DM1.wModulo + '''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   If lblVersion.Caption = DM1.cdsQry.FieldByName('VERSION').AsString Then
      Result := True
   Else
   Begin
      ShowMessage('Para poder continuar, es necesario que actualice la Versión');
      DM1.DCOM1.Connected := False;
      //Inicio: HPC_201502_PRE
      Result:=False;
      //Fin: HPC_201502_PRE
      Application.Terminate;
   End
End;

Procedure TFPrincipal.bbtnTachoDragOver(Sender, Source: TObject; X, Y: Integer;
   State: TDragState; Var Accept: Boolean);
Begin
   Accept := True;
End;

Procedure TFPrincipal.lbOrdenDragOver(Sender, Source: TObject; X, Y: Integer;
   State: TDragState; Var Accept: Boolean);
Begin
   Accept := True;
End;

Procedure TFPrincipal.wwDBGrid2DragOver(Sender, Source: TObject; X, Y: Integer;
   State: TDragState; Var Accept: Boolean);
Begin
   Accept := True;
End;

Procedure TFPrincipal.wwDBGrid3DragOver(Sender, Source: TObject; X, Y: Integer;
   State: TDragState; Var Accept: Boolean);
Begin
   Accept := True;
End;

Procedure TFPrincipal.FormShow(Sender: TObject);
Begin
   Screen.Cursor := CrDefault;
   spbEnvioEmailLiq.Enabled:=True;
End;

Procedure TFPrincipal.Z1sbReferenciasClick(Sender: TObject);
Begin
   SacaMenu(Sender);
   {MRefe := TMant.Create(Self);
   With MRefe Do
   Begin
      Try
         User := DM1.wUsuario;
         Titulo := '';
         Module := DM1.wModulo;
         DComC := DM1.DCOM1;
         Tipo := 'NORMAL';
         ControlGridDisp := cgdPrincipal;
         Execute;
      Finally
         Free;
      End;
   End;}
End;

Procedure TFPrincipal.Z1sbReglasMouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
   pnlReferencias.Left := TSpeedButton(Sender).Left + 10;
   pnlReferencias.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := True;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
End;

Procedure TFPrincipal.Z1sbMaestrosMouseMove(Sender: TObject; Shift: TShiftState;
   X, Y: Integer);
Begin
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
End;

Procedure TFPrincipal.Z1sbMovimientosMouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
   pnlMovimientos.Left := TSpeedButton(Sender).Left + 10;
   pnlMovimientos.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := True;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
End;

Procedure TFPrincipal.Z1sbReportesMouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
   pnlReportes1.Left := TSpeedButton(Sender).Left + 10;
   pnlReportes1.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes2.Visible := False;
   pnlReportes1.Visible := True;
End;

Procedure TFPrincipal.dbgMovCxPMouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
   SacaMenu(Sender);
End;

Procedure TFPrincipal.SacaMenu(Sender: TObject);
Begin
   clbPrincipal.Enabled := True;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
   // PRE_202404_HPC: Se retira panel no usado.
   // pnlResumen.Visible := False;
   pnlCesantesSinLiquidacion.Visible := False
End;

Procedure TFPrincipal.dbgOPagoMouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
   SacaMenu(Sender);
End;

Procedure TFPrincipal.lbFiltroOPDragOver(Sender, Source: TObject; X,
   Y: Integer; State: TDragState; Var Accept: Boolean);
Begin
   Accept := True;
End;

Procedure TFPrincipal.lbOrdenOPDragOver(Sender, Source: TObject; X,
   Y: Integer; State: TDragState; Var Accept: Boolean);
Begin
   Accept := True;
End;

Procedure TFPrincipal.Z1sbMenuRegistro5Click(Sender: TObject);
Begin
   SacaMenu(Sender);
End;

Procedure TFPrincipal.FormCreate(Sender: TObject);
var
  xsql:String;
Begin
   {
   DM1.BlqComponentes(Self);
   If (DM1.wAdmin = 'G') Or (DM1.wAdmin = 'M') Then
   Begin
      DM1.wGrupoTmp := '';
      Application.OnMessage := AppMessage;
      ListaComponentes(Self);
   End
   }
   sbAutxCenEdu.Enabled := true;
   XSQL:='Select url_ser_reniec From db2admin.cre_par_gen_sis ';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(XSQL);
   DM1.cdsQry.Open;
   DM1.V_URL_RENIEC := TRIM(DM1.cdsQry.FieldByname('url_ser_reniec').AsString);
   DM1.cdsQry.Close;
   
   DM1.xOfiDes := DM1.CrgDescrip('USERID=' + QuotedStr(Trim(DM1.wUsuario)), 'TGE006', 'OFDESID');
   xSQL:='SELECT OFDESID,USERID,PANTALLA,VENTANILLA,OPERACION,FECREG FROM TICKET_ASG_VEN_MOD_USU '
       +' WHERE OFDESID='+QuotedStr(DM1.xOfiDes)+ ' AND USERID='+QuotedStr(Trim(DM1.wUsuario))+' AND OPERACION='+QuotedStr(DM1.wModulo);
   DM1.cdsQry27.Close;
   DM1.cdsQry27.DataRequest(xSQL);
   DM1.cdsQry27.Open;
   If  DM1.cdsQry27.RecordCount>0 Then
   Begin
      sNumVenta := Trim(DM1.cdsQry27.FieldByname('VENTANILLA').AsString);
      sPantalla := Trim(DM1.cdsQry27.FieldByname('PANTALLA').AsString);
      btnFinAtencion.Enabled:=False;
      pnlVentanilla.Visible := true;
      pnlVentanilla.Width:=204;
      pnlVentanilla.Height:=135;
      lblNumVentanilla.Caption := 'De la Ventanilla '+sNumVenta+' -> '+sPantalla;
      bloqueamenu;
   End
   Else
   Begin
      pnlVentanilla.Visible := true;
      lblNumVentanilla.Caption := 'Sin Asignación de Ventanilla';
      pnlVentanilla.Width:=179;
      pnlVentanilla.Height:=62;
   End;
End;

Procedure TFPrincipal.AppMessage(Var Msg: TMsg; Var Handled: Boolean);
Begin
   If Msg.message = WM_KEYDOWN Then
   Begin
      If (Msg.wParam = VK_F5) Then
      Begin
      End;
   End;
End;

Procedure TFPrincipal.Z1sbSalidaClick(Sender: TObject);
Begin
   Close;
End;

Procedure TFPrincipal.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
   DM1.DCOM1.Connected := False;
   Application.Terminate;
End;

Procedure TFPrincipal.Z1sbSalidaMouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
   pnlCesantesSinLiquidacion.Visible := False;
End;

Procedure TFPrincipal.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Begin
   SacaMenu(Self);
End;

Procedure TFPrincipal.Z1sbProcesosMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
Begin
   pnlProcesos.Left := TSpeedButton(Sender).Left + 10;
   pnlProcesos.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := True;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
End;

Procedure TFPrincipal.Z1sbRepLibAhAbClick(Sender: TObject);
Begin
   SacaMenu(Sender);
   Try
      FRepLibAhorro := TFRepLibAhorro.Create(Self);
      FRepLibAhorro.ShowModal;
   Finally
      FRepLibAhorro.Free;
   End;
End;

Procedure TFPrincipal.FormActivate(Sender: TObject);
Var
   xSQL, xSQL2, xRuta: String;
   xbol: Boolean;
Begin
   xRuta := UpperCase(ExtractFilePath(Application.ExeName));
   If Trim(xRuta)<>'C:\SOLEXES\' Then
   Begin
      MessageDlg(' EL SISTEMA Debe Ejecutase Desde :  >>> C:\SOLExes\ <<<  VERIFIQUE LA RUTA !!!! ', mtError, [mbOk], 0);
      Application.Terminate;
      Exit;
   End;
   
   xSQL2 := 'SELECT DB2ADMIN.SF_CONTROL_ACCESO('+QuotedStr(DM1.wUsuario)+','+QuotedStr(DM1.wModulo)+') MENSAJE FROM DUAL';
   DM1.cdsQry1.Close;
   DM1.cdsQry1.DataRequest(xSQL2);
   DM1.cdsQry1.Open;
   If copy(DM1.cdsQry1.FieldByName('Mensaje').AsString,1,3)='Err' Then
   Begin
      ShowMessage(DM1.cdsQry1.FieldByName('Mensaje').AsString);
      Application.Terminate;
      Exit;
   End;

   xbol := VerificaVersion;
   if xbol = False then
      exit;
   Verpercadpas;
   lblVersion.Height := 13;
   lblVersion.Left := 16;
   lblVersion.Top := 432;
   {
   	If Copy(DM1.CrgArea(DM1.wUsuario), 6, 2) = '03' Then spdControl.Enabled := True;
    Try
       DM1.AccesosUsuarios(DM1.wModulo, DM1.wUsuario, '1', '');
    Except
    End;
   }

   xSQL := 'USERID =' + QuotedStr(DM1.wUsuario);
   Caption := 'Módulo de Previsión Social   -   Usuario:  ' + DM1.DisplayDescrip('prvTGE', 'TGE006', 'USERNOM', xSQL, 'USERNOM');

End;

Procedure TFPrincipal.Z1sbCamPasswClick(Sender: TObject);
Var
   xSQL: String;
   xpassact, xpassnue: String;
   xdiasduracpass: Integer;
Begin
   SacaMenu(Sender);
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'Z1sbCamPassw') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   DM1.cdsUser.Close;
   DM1.cdsUser.DataRequest('SELECT USERID,USERNOM,PASSWORD,FECEXP,OFDESID,CTLFAC,FLGAUT,FECINI_PWD,FECFIN_PWD,DIASEXP_PWD,DIASDURAC_PWD,CTRL_IP FROM TGE006 WHERE USERID=''' + DM1.wUsuario + '''');
   DM1.cdsUser.Open;
   xpassact := DM1.cdsUser.FieldByName('PASSWORD').AsString;
   xdiasduracpass := DM1.cdsUser.FieldByName('DIASDURAC_PWD').AsInteger;
   FCPassw := TFCPassw.Create(Self);
   FCPassw.dbeUsuario.Text := DM1.wUsuario;
   FCPassw.dbeNombre.Text := DM1.cdsUser.FieldByname('USERNOM').AsString;
   FCPassw.dbeUsuario.Text := DM1.wUsuario;
   FCPassw.sPassword := DM1.cdsUser.FieldByname('PASSWORD').AsString;
   FCPassw.sModulo := DM1.wModulo;
   FCPassw.wcdsUsuarios := DM1.cdsUser;
   Try
      FCPassw.ShowModal;
   Finally
      FCPassw.Free;
   End;

   xSQL := 'SELECT PASSWORD FROM TGE006 WHERE USERID = ' + QuotedStr(DM1.wUsuario);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xpassnue := DM1.cdsQry.FieldByName('PASSWORD').AsString;
   If xpassact <> xpassnue Then
   Begin
      xSql := 'UPDATE TGE006 '
            + '   SET FECINI_PWD = TO_DATE(SYSDATE), '
            + '       FECFIN_PWD = TO_DATE(SYSDATE)+' + IntToStr(xdiasduracpass)
            + ' WHERE USERID     = ' + QuotedStr(DM1.wUsuario);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      Application.Terminate;
   End;
End;

Procedure TFPrincipal.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DialogKey, VK_TAB, 0);
   End;
End;

Procedure TFPrincipal.ListaComponentes(xForm: TForm);
Var
   i: Integer;
Begin
   For i := 0 To xForm.ComponentCount - 1 Do
   Begin

      If xForm.Components[i].ClassName = 'TPanel' Then
         TPanel(xForm.components[i]).OnMouseMove := MueveMouse;
      If xForm.Components[i].ClassName = 'TButton' Then
         TButton(xForm.components[i]).OnMouseMove := MueveMouse;
      If xForm.Components[i].ClassName = 'TBitBtn' Then
         TBitBtn(xForm.components[i]).OnMouseMove := MueveMouse;
      If xForm.Components[i].ClassName = 'TSpeedButton' Then
         TSpeedButton(xForm.components[i]).OnMouseMove := MueveMouse;
      If xForm.Components[i].ClassName = 'TwwIButton' Then
         TwwIButton(xForm.components[i]).OnMouseMove := MueveMouse;
      xForm.onMouseMove := MueveMouse;
   End;
End;

Procedure TFPrincipal.MueveMouse(xObjeto: TObject; Shift: TShiftState; X,
   Y: Integer);
Var
   xComponente: String;
   xForma: TForm;
Begin
   xForma := Screen.ActiveForm;
   xComponente := xForma.Name;

   If xObjeto Is TForm Then
   Else
   Begin
      xComponente := xComponente + '.' + TControl(xObjeto).Name;

      DM1.wObjetoForma := xForma.Name;
      DM1.wObjetoNombr := TControl(xObjeto).Name;
      If Copy(DM1.wObjetoNombr, 2, 1) = '2' Then
         DM1.wObjetoDescr := DM1.wObjetoDesPr + ' - ' + TControl(xObjeto).Hint
      Else
      Begin
         DM1.wObjetoDescr := TControl(xObjeto).Hint;
      End;
   End;
End;

Procedure TFPrincipal.Z1sbReglasClick(Sender: TObject);
Begin
   pnlReferencias.Left := TSpeedButton(Sender).Left + 10;
   pnlReferencias.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := True;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
End;

Procedure TFPrincipal.Z1sbMovimientosClick(Sender: TObject);
Begin
   pnlMovimientos.Left := TSpeedButton(Sender).Left + 10;
   pnlMovimientos.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := True;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := False;
End;

Procedure TFPrincipal.Z1sbProcesosClick(Sender: TObject);
Begin
   pnlProcesos.Left := TSpeedButton(Sender).Left + 10;
   pnlProcesos.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := True;
   pnlReportes1.Visible := False;
   pnlReportes1.Visible := False;
End;

Procedure TFPrincipal.Z1sbReportesClick(Sender: TObject);
Begin
   pnlReportes1.Left := TSpeedButton(Sender).Left + 10;
   pnlReportes1.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes2.Visible := True;
   pnlReportes1.Visible := True;
End;

Procedure TFPrincipal.Z1sbtnContabilizaClick(Sender: TObject);
Var
   xSQL: String;
Begin
   SacaMenu(Sender);
   xSQL := 'Select TDIARID,TDIARDES,TDIARNUM,TDIAREST,AUTONUM,FLAGBCOCJA,TDIARMAN,'
         + '       REGISTRO,FLAGALM,TDIARABR,FLAGPDT,FLAGPL,FLGPLPER,TDIARID1,FLAGAF '
         + '  From TGE104';
   DM1.cdsTDiario.Filter := '';
   DM1.cdsTDiario.Filtered := False;
   DM1.cdsTDiario.IndexFieldNames := '';
   DM1.cdsTDiario.Close;
   DM1.cdsTDiario.DataRequest(xSQL);
   DM1.cdsTDiario.Open;
End;

Procedure TFPrincipal.Z1sbLiqAnterioresClick(Sender: TObject);
Begin
   SacaMenu(Sender);
   Try
      FLiqAnteriores := TFLiqAnteriores.create(Self);
      FLiqAnteriores.ShowModal;
   Finally
      FLiqAnteriores.Free;
   End;
End;

Procedure TFPrincipal.sbmanrecClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmanrec') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FmanReclamos := TFmanReclamos.create(Self);
      FmanReclamos.ShowModal;
   Finally
      FmanReclamos.Free;
   End;
End;

Procedure TFPrincipal.sbrepbenatextipapgClick(Sender: TObject);
Begin
    If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbrepbenatextipapg') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FrepXTipPag := TFrepXTipPag.create(Self);
      FrepXTipPag.ShowModal;
   Finally
      FrepXTipPag.Free;
   End;
End;

Procedure TFPrincipal.sbLiqBenClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbLiqBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   DM1.xSgr := '';
   DM1.xTipLiq := 'L';
   Try
      FBuscaLiqBeneficios := TFBuscaLiqBeneficios.create(Self);
      FBuscaLiqBeneficios.ShowModal;
   Finally
      FBuscaLiqBeneficios.Free;
   End;
End;

Procedure TFPrincipal.sbExpBenClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FExpedientebeneficio := TFExpedientebeneficio.create(Self);
      FExpedientebeneficio.ShowModal;
   Finally
      FExpedientebeneficio.Free;
   End;
End;

Procedure TFPrincipal.sbnuecontaClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbnueconta') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FNueCont := TFNueCont.create(Self);
      FNueCont.ShowModal;
   Finally
      FNueCont.Free;
   End;
End;

Procedure TFPrincipal.sbretjudClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbretjud') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fretencionjudicial := TFretencionjudicial.create(Self);
      Fretencionjudicial.ShowModal;
   Finally
      Fretencionjudicial.Free;
   End;
End;

Procedure TFPrincipal.sbnuegenofiClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbnuegenofi') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
     Exit;
   End;
   SacaMenu(Sender);
   Try
      Fnuegenofi := TFnuegenofi.create(Self);
      Fnuegenofi.ShowModal;
   Finally
      Fnuegenofi.Free;
   End;
End;

Procedure TFPrincipal.sbcobliqClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbcobliq') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fcobliq := TFcobliq.create(Self);
      Fcobliq.ShowModal;
   Finally
      Fcobliq.Free;
   End;
End;

Procedure TFPrincipal.sbreliquidacionesClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbreliquidaciones') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   DM1.xSgr := '';
   DM1.xTipLiq := 'R';
   Try
      Fbuscareliquidacion := TFbuscareliquidacion.create(Self);
      Fbuscareliquidacion.ShowModal;
   Finally
      Fbuscareliquidacion.Free;
   End;
End;

Procedure TFPrincipal.sbrepxtipbenClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbrepxtipben') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Frepxtipben := TFrepxtipben.create(Self);
      Frepxtipben.ShowModal;
   Finally
      Frepxtipben.Free;
   End;
End;

Procedure TFPrincipal.sbrepliqxdepClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbrepliqxdep') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FRepliqxDpto := TFRepliqxDpto.create(Self);
      FRepliqxDpto.ShowModal;
   Finally
      FRepliqxDpto.Free;
   End;
End;

Procedure TFPrincipal.sbrepnivdevbenClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbrepnivdevben') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FNivApo := TFNivApo.create(Self);
      FNivApo.ShowModal;
   Finally
      FNivApo.Free;
   End;
End;

Procedure TFPrincipal.sbrepcuocrebenClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbrepcuocreben') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fcuocrexben := TFcuocrexben.create(Self);
      Fcuocrexben.ShowModal;
   Finally
      Fcuocrexben.Free;
   End;
End;

Procedure TFPrincipal.sbmancardesClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmancardes') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fmancardes := TFmancardes.create(Self);
      Fmancardes.ShowModal;
   Finally
      Fmancardes.Free;
   End;
End;

Procedure TFPrincipal.SpeedButton16Click(Sender: TObject);
Begin
   SacaMenu(Sender);
   Try
      FrepxtipbenCon := TFrepxtipbenCon.create(Self);
      FrepxtipbenCon.ShowModal;
   Finally
      FrepxtipbenCon.Free;
   End;
End;

Procedure TFPrincipal.SpeedButton2Click(Sender: TObject);
Begin
   SacaMenu(Sender);
   DM1.xFlg := 'M';
   Try
      FDatFam := TFDatFam.create(Self);
      FDatFam.ShowModal;
   Finally
      FDatFam.Free;
   End;
End;

Procedure TFPrincipal.sbmanlibahoClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmanlibaho') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FlibAho := TFlibAho.create(Self);
      FlibAho.ShowModal;
   Finally
      FlibAho.Free;
   End;
End;

{
Procedure TFPrincipal.spdReferenClick(Sender: TObject);
Begin
   SacaMenu(Sender);
   Try
      Fprimanuit := TFprimanuit.create(Self);
      Fprimanuit.ShowModal;
   Finally
      Fprimanuit.Free;
   End;
End;
}

// Inicio: PRE_202404_HPC
// Se retira procedimientos no usados
// Procedure TFPrincipal.spdEstBenMouseMove(Sender: TObject;
//    Shift: TShiftState; X, Y: Integer);
// Begin
//    pnlResumen.Left := pnlReportes1.Left + pnlReportes1.Width ;
//    pnlResumen.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height + 10;
//    pnlResumen.Visible := True;
// End;
// 
// Procedure TFPrincipal.sbrepbenatextipapgMouseMove(Sender: TObject;
//    Shift: TShiftState; X, Y: Integer);
// Begin
//    pnlResumen.Visible := False;
// End;
// Fin: PRE_202404_HPC

Procedure TFPrincipal.sbrepestxsexClick(Sender: TObject);
Begin
   SacaMenu(Sender);
   Try
      FRepResSex := TFRepResSex.create(Self);
      FRepResSex.ShowModal;
   Finally
      FRepResSex.Free;
   End;
End;

Procedure TFPrincipal.spdCredPendClick(Sender: TObject);
Begin
   
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdCredPend') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   
   SacaMenu(Sender);
   Try
      Frepcrepen := TFrepcrepen.create(Self);
      Frepcrepen.ShowModal;
   Finally
      Frepcrepen.Free;
   End;
End;

{
Procedure TFPrincipal.spdControlClick(Sender: TObject);
Var
  xSQL: String;
Begin

   If DM1.CrgDescrip('USERID=' + QuotedStr(Trim(DM1.wUsuario)) + ' AND GRUPOID=''GRPPRE''', 'TGE007', 'GRUPOID') <> 'GRPPRE' Then Exit;
   If Copy(DM1.CrgArea(DM1.wUsuario), 6, 2) <> '03' Then Exit;
   SacaMenu(sender);
   Try
      fCtrAcceso := TfCtrAcceso.create(self);
      xSQL := 'SELECT MODULOID,AREADES FROM CRE117 WHERE MODULOID IN (''PRE'') ORDER BY MODULOID';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSQL);
      DM1.cdsQry.Open;
      xSQL := 'SELECT TABLA,GRUPO,CAMPODES FROM SIS001 WHERE COMPONENTE IS NULL AND SUBSTR(GRUPO,4,1)=''0'' AND MODULOID IN (''PRE'') ' +
              ' GROUP BY TABLA,GRUPO,CAMPODES ORDER BY TABLA,GRUPO,CAMPODES';
      DM1.cdsQry3.Close;
      DM1.cdsQry3.DataRequest(xSQL);
      DM1.cdsQry3.Open;
      xSQL := 'SELECT PERFIL,USUARIO,HREG FROM SIS002 ORDER BY PERFIL';
      DM1.cdsQry5.Close;
      DM1.cdsQry5.DataRequest(xSQL);
      DM1.cdsQry5.Open;
      fCtrAcceso.dblEqUsr.Text := 'PRE';
      fCtrAcceso.Showmodal;
   Finally
      fCtrAcceso.free;
   End;
End;
}

// Inicio: PRE_202404_HPC
// Procedure TFPrincipal.spdCueIndMouseMove(Sender: TObject;
//    Shift: TShiftState; X, Y: Integer);
// Begin
//    pnlResumen.Visible := False;
// End;
// Fin: PRE_202404_HPC

Procedure TFPrincipal.spdCueIndClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdCueInd') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   DM1.xSgr := 'R';
   DM1.xpvslbennr := '';
   Try
      CreaDM_CtaInd;
      Fprocueind2 := TFprocueind2.create(Self);
      Fprocueind2.ShowModal;
   Finally
      Fprocueind2.Free;
   End;
End;

// Inicio: PRE_202404_HPC
// Procedure TFPrincipal.spbBenAnoOcuMouseMove(Sender: TObject;
//    Shift: TShiftState; X, Y: Integer);
// Begin
//    pnlResumen.Visible := False;
// End;
// Fin: PRE_202404_HPC


Procedure TFPrincipal.pnlReportes1MouseMove(Sender: TObject;
   Shift: TShiftState; X, Y: Integer);
Begin
     // Inicio: PRE_202404_HPC
     // Se retira panel no usado, se añade nuevo panel.
     // pnlResumen.Visible := False;
     pnlCesantesSinLiquidacion.Visible := False;
     // Fin: PRE_202404_HPC
End;

Procedure TFPrincipal.spliqanuClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spliqanu') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      frepliqanu := Tfrepliqanu.create(Self);
      frepliqanu.ShowModal;
   Finally
      frepliqanu.Free;
   End;
End;

Procedure TFPrincipal.spdcueinddisClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdcueinddis') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      fcueinddis := Tfcueinddis.create(Self);
      fcueinddis.ShowModal;
   Finally
      fcueinddis.Free;
   End;
End;

Procedure TFPrincipal.sbMatrizResClickClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbMatrizResClick') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FMatResTec := TFMatResTec.create(Self);
      FMatResTec.ShowModal;
   Finally
      FMatResTec.Free;
   End;
End;

Procedure TFPrincipal.sbCuentaIndClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbCuentaInd') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fctaindres := TFctaindres.create(Self);
      Fctaindres.ShowModal;
   Finally
      Fctaindres.Free;
   End;
End;

Procedure TFPrincipal.spdresliqClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdresliq') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fresliqben := TFresliqben.create(Self);
      Fresliqben.ShowModal;
   Finally
      Fresliqben.Free;
   End;
End;
Procedure TFPrincipal.sbCtaIndLoteClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbCtaIndLote') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   DM1.xSgr := 'R';
   Try
      CreaDM_CtaInd;
      FrmListaCtaIndBloque2 := TFrmListaCtaIndBloque2.create(Self);
      FrmListaCtaIndBloque2.ShowModal;
   Finally
      FrmListaCtaIndBloque2.Free;
   End;
End;

Procedure TFPrincipal.sbReportePostReestClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbReportePostReest') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   DM1.xSgr := 'R';
   Try
      FRMREPORTEPOSTRESST := TFRMREPORTEPOSTRESST.create(Self);
      FRMREPORTEPOSTRESST.ShowModal;
   Finally
      FRMREPORTEPOSTRESST.Free;
   End;
End;

Procedure TFPrincipal.sbmanretClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmanret') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fmantabret := TFmantabret.create(Self);
      Fmantabret.ShowModal;
   Finally
      Fmantabret.Free;
   End;
End;

Procedure TFPrincipal.sbmaninvClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmaninv') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fmantabinv := TFmantabinv.create(Self);
      Fmantabinv.ShowModal;
   Finally
      Fmantabinv.Free;
   End;
End;

Procedure TFPrincipal.sbmancapdeuClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmancapdeu') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fmantabcapdeu := TFmantabcapdeu.create(Self);
      Fmantabcapdeu.ShowModal;
   Finally
      Fmantabcapdeu.Free;
   End;
End;

Procedure TFPrincipal.sbmansepClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmansep') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fmantabsep := TFmantabsep.create(Self);
      Fmantabsep.ShowModal;
   Finally
      Fmantabsep.Free;
   End;
End;

Procedure TFPrincipal.Verpercadpas;
Var
   xSql: String;
   xfecfin: TDate;
   xdiasexppass, xdiasduracpass: Integer;
   xdiasfaltantes: Integer;
   xpassact, xpassnue: String;
Begin
   xSql := 'SELECT TO_DATE(nvl(FECINI_PWD,sysdate)) FECINI_PWD, '
      + '       TO_DATE(nvl(FECFIN_PWD,sysdate+30)) FECFIN_PWD, '
      + '       nvl(DIASEXP_PWD,7) DIASEXP_PWD, '
      + '       nvl(DIASDURAC_PWD,30) DIASDURAC_PWD, PASSWORD '
      + '  FROM TGE006 WHERE USERID = ' + QuotedStr(DM1.wUsuario);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xfecfin := DM1.cdsQry.FieldByName('FECFIN_PWD').AsDateTime;
   xdiasexppass := DM1.cdsQry.FieldByName('DIASEXP_PWD').AsInteger;
   xdiasduracpass := DM1.cdsQry.FieldByName('DIASDURAC_PWD').AsInteger;
   xpassact := DM1.cdsQry.FieldByName('PASSWORD').AsString;
   xSql := 'SELECT TO_DATE(' + QuotedStr(DateToStr(xfecfin)) + ') - TO_DATE(SYSDATE) DIASFALTANTE FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xdiasfaltantes := DM1.cdsQry.FieldByName('DIASFALTANTE').AsInteger; // dias que faltan
   If xdiasfaltantes <= xdiasexppass Then
   Begin
      If xdiasfaltantes <= 0 Then
         MessageDlg('SU CONTRASEÑA HA CADUCADO, DEBE CAMBIARLA AHORA', mtCustom, [mbOk], 0)
      Else
         If xdiasfaltantes = 1 Then
            MessageDlg('*** FALTA 1 DíA PARA EL VENCIMIENTO DE SU PASSWORD. ***'#13'                            SE SUGIERE CAMBIAR LA CONTRASEÑA', mtCustom, [mbOk], 0)
         Else
            MessageDlg('*** FALTAN ' + IntToStr(xdiasfaltantes) + ' DÍAS PARA EL VENCIMIENTO DE SU PASSWORD. ***'#13'                            SE SUGIERE CAMBIAR LA CONTRASEÑA', mtCustom, [mbOk], 0);
      DM1.cdsUser.Close;
      DM1.cdsUser.DataRequest('SELECT USERID,USERNOM,PASSWORD,FECEXP,OFDESID,CTLFAC,FLGAUT,FECINI_PWD,FECFIN_PWD,DIASEXP_PWD,DIASDURAC_PWD,CTRL_IP FROM TGE006 WHERE USERID=''' + DM1.wUsuario + '''');
      DM1.cdsUser.Open;
      FCPassw := TFCPassw.Create(Self);
      FCPassw.dbeUsuario.Text := DM1.wUsuario;
      FCPassw.dbeNombre.Text := DM1.cdsUser.FieldByname('USERNOM').AsString;
      FCPassw.dbeUsuario.Text := DM1.wUsuario;
      FCPassw.sPassword := DM1.cdsUser.FieldByname('PASSWORD').AsString;
      FCPassw.sModulo := DM1.wModulo;
      FCPassw.wcdsUsuarios := DM1.cdsUser;
      Try
         FCPassw.ShowModal;
      Finally
         FCPassw.Free;
      End;
      xSql := 'SELECT PASSWORD FROM TGE006 WHERE USERID = ' + QuotedStr(DM1.wUsuario);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xpassnue := DM1.cdsQry.FieldByName('PASSWORD').AsString;
      If xpassact <> xpassnue Then
      Begin
         xSql := 'UPDATE TGE006 '
               + '   SET FECINI_PWD = TO_DATE(SYSDATE), '
               + '       FECFIN_PWD = TO_DATE(SYSDATE)+' + IntToStr(xdiasduracpass)
               + ' WHERE USERID     = ' + QuotedStr(DM1.wUsuario);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         Application.Terminate;
      End;
      If xdiasfaltantes <= 0 Then Application.Terminate;
   End
   Else
      If xdiasfaltantes <= 0 Then Application.Terminate;
End;

Procedure TFPrincipal.sbBenefxDptoUgelTipoClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbBenefxDptoUgelTipo') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FRptPagBenXTipo := TFRptPagBenXTipo.create(Self);
      FRptPagBenXTipo.ShowModal;
   Finally
      FRptPagBenXTipo.Free;
   End;
End;

Procedure TFPrincipal.sbRptCartaDesigClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbRptCartaDesig') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FRptCartaDesignatario := TFRptCartaDesignatario.create(Self);
      FRptCartaDesignatario.ShowModal;
   Finally
      FRptCartaDesignatario.Free;
   End;

End;

Procedure TFPrincipal.spbBenAnoOcuClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spbBenAnoOcu') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Frepxtipbenxocu := TFrepxtipbenxocu.create(Self);
      Frepxtipbenxocu.ShowModal;
   Finally
      Frepxtipbenxocu.Free;
   End;
End;


Procedure TFPrincipal.sbAutxCenEduClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbAutxCenEdu') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FrmAutxCenEdu := TFrmAutxCenEdu.create(self);
      FrmAutxCenEdu.Showmodal;
   Finally
      FrmAutxCenEdu.free;
   End;
End;

{
procedure TFPrincipal.spdBenCheGerClick(Sender: TObject);
begin
   SacaMenu(sender);
   If DM1.CrgDescrip('USERID=' + QuotedStr(Trim(DM1.wUsuario))
       + ' AND GRUPOID=''GRPPRE''', 'TGE007', 'GRUPOID') <> 'GRPPRE' Then
   Begin
      ShowMessage('No tiene acceso a esta opción');
      Exit;
   End;

   Try
      FGenCheGerBen:= TFGenCheGerBen.create(self);
      FGenCheGerBen.Showmodal;
   Finally
      FGenCheGerBen.free;
   End;

end;
}

procedure TFPrincipal.sbBenefDetxDptoUgelClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbBenefDetxDptoUgel') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FRptPagBenDet := TFRptPagBenDet.Create(Self);
      FRptPagBenDet.ShowModal;
   Finally
      FRptPagBenDet.Free;
   End;
end;

procedure TFPrincipal.sbHojaTrabajoCampoClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbHojaTrabajoCampo') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(sender);
   Try
      FHojaTrabajoCampo := TFHojaTrabajoCampo.Create(self);
      FHojaTrabajoCampo.Showmodal;
   Finally
      FHojaTrabajoCampo.Free;
   End;
end;

procedure TFPrincipal.sbrepxtipdesClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbrepxtipdes') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(sender);
   Try
      Frepxtipdes := TFrepxtipdes.Create(self);
      Frepxtipdes.Showmodal;
   Finally
      Frepxtipdes.Free;
   End;
end;

procedure TFPrincipal.sbIndGestionClick(Sender: TObject);
// var xSql:String;
begin
   // xSql := 'SELECT TO_CHAR(FECPAG,''YYYY'') AÑO FROM PVS307 WHERE FECPAG IS NOT NULL GROUP BY TO_CHAR(FECPAG,''YYYY'') ORDER BY TO_CHAR(FECPAG,''YYYY'') DESC ';
   // DM1.cdsAgencias.Close;
   // DM1.cdsAgencias.DataRequest(xSQL);
   // DM1.cdsAgencias.Open;
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbIndGestion') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(sender);
   Try
      fIndGestion := TfIndGestion.Create(self);
      fIndGestion.Showmodal;
   Finally
      fIndGestion.Free;
   End;
end;

procedure TFPrincipal.sbliqxTipBenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbliqxTipBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FLiqxTipBen := TFLiqxTipBen.Create(self);
      FLiqxTipBen.Showmodal;
   Finally
      FLiqxTipBen.Free;
   End;
end;


procedure TFPrincipal.sbresliqconCADAPSClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbresliqconCADAPS') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(sender);   
   Try
      FresliqconCADAPS := TFresliqconCADAPS.Create(self);
      FresliqconCADAPS.Showmodal;
   Finally
      FresliqconCADAPS.Free;
   End;
end;

procedure TFPrincipal.sbAsoAplCCIClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbAsoAplCCI') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FbAsoAplCCI := TFbAsoAplCCI.Create(self);
      FbAsoAplCCI.Showmodal;
   Finally
      FbAsoAplCCI.Free;
   End;
end;

procedure TFPrincipal.sbMantCauCesClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbMantCauCes') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FrmMantenimientoCausaCese := TFrmMantenimientoCausaCese.Create(self);
      FrmMantenimientoCausaCese.Showmodal;
   Finally
      FrmMantenimientoCausaCese.Free;
   End;
end;

procedure TFPrincipal.sbContaExtornoClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbContaExtorno') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FContaExtorno := TFContaExtorno.Create(self);
      FContaExtorno.Showmodal;
   Finally
      FContaExtorno.Free;
   End;
end;

procedure TFPrincipal.sbextrepdesembolsoClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbextrepdesembolso') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FExtRepDes := TFExtRepDes.Create(self);    
      FExtRepDes.Showmodal;
   Finally
      FExtRepDes.Free;
   End;
end;

procedure TFPrincipal.spdespagypenpagClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdespagypenpag') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fdespagypenpag := TFdespagypenpag.Create(self);
      Fdespagypenpag.Showmodal;
   Finally
      Fdespagypenpag.Free;
   End;
end;

procedure TFPrincipal.spdocxedadysexoClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdocxedadysexo') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fasoxedadysexo := TFasoxedadysexo.Create(self);
      Fasoxedadysexo.Showmodal;
   Finally
      Fasoxedadysexo.Free;
   End;
end;

procedure TFPrincipal.sprepcausaceseClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sprepcausacese') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Frepcausacese := TFrepcausacese.Create(self);
      Frepcausacese.Showmodal;
   Finally
      Frepcausacese.Free;
   End;
end;

procedure TFPrincipal.sprephojcarClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sprephojcar') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Frephojcar := TFrephojcar.Create(self);
      Frephojcar.Showmodal;
   Finally
      Frephojcar.Free;
   End;

end;

procedure TFPrincipal.sbCesantesSinLiquiMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
   pnlCesantesSinLiquidacion.Left := pnlReportes2.Left + pnlReportes2.Width - 20;
   pnlCesantesSinLiquidacion.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height + 10;
   pnlCesantesSinLiquidacion.BringToFront;
   pnlCesantesSinLiquidacion.Visible := True;
end;

procedure TFPrincipal.sbCesantesSinLiquiClick(Sender: TObject);
begin
   SacaMenu(sender);
   If pnlCesantesSinLiquidacion.Visible Then
      pnlCesantesSinLiquidacion.Visible := False
   Else
      pnlCesantesSinLiquidacion.Visible := True;
   pnlCesantesSinLiquidacion.Left := pnlReportes2.Left + pnlReportes2.Width - 20;
   pnlCesantesSinLiquidacion.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height + 10;
end;

procedure TFPrincipal.spdespagypenpagMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
    pnlCesantesSinLiquidacion.Visible := False
end;

procedure TFPrincipal.spdocxedadysexoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
    pnlCesantesSinLiquidacion.Visible := False
end;

procedure TFPrincipal.sbProgramarReporteClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbProgramarReporte') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      ProgCesaSinLiqui := TProgCesaSinLiqui.Create(self);
      ProgCesaSinLiqui.Showmodal;
   Finally
      ProgCesaSinLiqui.Free;
   End;
end;

procedure TFPrincipal.sbVisorProgramacionClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbVisorProgramacion') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      VisorProgCesaSinLiqui := TVisorProgCesaSinLiqui.Create(self);
      VisorProgCesaSinLiqui.Showmodal;
   Finally
      VisorProgCesaSinLiqui.Free;
   End;
end;

procedure TFPrincipal.sbReportesCesantesClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbReportesCesantes') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      ReportesCesaSinLiqui := TReportesCesaSinLiqui.Create(self);
      ReportesCesaSinLiqui.Showmodal;
   Finally
      ReportesCesaSinLiqui.Free;
   End;
end;

procedure TFPrincipal.sprepcausaceseMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  pnlCesantesSinLiquidacion.Visible := False
end;

procedure TFPrincipal.sprephojcarMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
   pnlCesantesSinLiquidacion.Visible := False
end;

procedure TFPrincipal.sbprogdesemClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbprogdesem') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FProgDesembolso := TFProgDesembolso.Create(self);
      FProgDesembolso.Showmodal;
   Finally
      FProgDesembolso.Free;
   End;
end;

procedure TFPrincipal.Z1Reportes2Click(Sender: TObject);
begin
   pnlReportes2.Left := TSpeedButton(Sender).Left + 10;
   pnlReportes2.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := True;
end;

procedure TFPrincipal.Z1Reportes2MouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
   pnlReportes2.Left := TSpeedButton(Sender).Left + 10;
   pnlReportes2.Top := TSpeedButton(Sender).Top + TSpeedButton(Sender).Height;
   pnlReferencias.Visible := False;
   pnlMovimientos.Visible := False;
   pnlProcesos.Visible := False;
   pnlReportes1.Visible := False;
   pnlReportes2.Visible := True;
   pnlCesantesSinLiquidacion.Visible := False
end;

procedure TFPrincipal.sbliqxofiintMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
   pnlCesantesSinLiquidacion.Visible := False
end;

procedure TFPrincipal.sbliqxofiintClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbliqxofiint') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fliqxofiint := TFliqxofiint.Create(self);
      Fliqxofiint.Showmodal;
   Finally
      Fliqxofiint.Free;
   End;
end;

procedure TFPrincipal.sprepliqRGClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sprepliqRG') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FRepLiqRG := TFRepLiqRG.Create(self);
      FRepLiqRG.Showmodal;
   Finally
      FRepLiqRG.Free;
   End;
end;

procedure TFPrincipal.btnAsignaClick(Sender: TObject);
var
  xSQL:String;
begin
  xSQL:='SELECT OPERACION FROM ASO_TICKETS_PANTALLA WHERE OFICINA='+QuotedStr(DM1.xOfiDes);
  DM1.cdsQry26.close;
  DM1.cdsQry26.DataRequest(xSQL);
  DM1.cdsQry26.open;
  dblPantalla.LookupTable := DM1.cdsQry26;
  pnlAsignacion.Visible:=true;
  pnlVentanilla.Enabled:=false;

  If Length(trim(sNumVenta))>0 Then
  begin
    btnOK.Enabled       := False;
    estNumVen.Enabled   := False;
    dblPantalla.Enabled := False;
    btnLimpiar.Enabled  := True;
  end
  else
  begin
    btnOK.Enabled       := True;
    estNumVen.Enabled   := True;
    dblPantalla.Enabled := True;
    btnLimpiar.Enabled  := False;
  end;

  estNumVen.Text:= sNumVenta;
  dblPantalla.Text:= sPantalla;
end;

procedure TFPrincipal.btnIniAtencionClick(Sender: TObject);
var
  xSQL: String;
begin
    xSQL:='SELECT FLGATE FROM TICKET_MOD_CTRL_VEN_MOV '+
          ' WHERE OFIDES='+QuotedStr(DM1.xOfiDes)+
          ' AND PANTALLA='+QuotedStr(sPantalla)+
          ' AND NUMVEN='+QuotedStr(sNumVenta)+
          ' AND TIPOPE='+QuotedStr(DM1.wModulo)+
          ' AND USUVEN='+QuotedStr(dm1.wUsuario)+
          ' AND TRUNC(FECATE) = TRUNC(SYSDATE)';
    DM1.cdsqry.close;
    DM1.cdsqry.DataRequest(xSQL);
    DM1.cdsqry.open;
    If (DM1.cdsQry.FieldByname('FLGATE').AsString)='V' Then
    Begin
       xsql:='UPDATE TICKET_MOD_CTRL_VEN_MOV SET FLGATE=''M'' '+
             ' WHERE OFIDES='+QuotedStr(DM1.xOfiDes)+
             ' AND PANTALLA='+QuotedStr(sPantalla)+
             ' AND NUMVEN='+QuotedStr(sNumVenta)+
             ' AND TIPOPE='+QuotedStr(DM1.wModulo)+
             ' AND USUVEN='+QuotedStr(dm1.wUsuario)+
             ' AND TRUNC(FECATE) = TRUNC(SYSDATE)';
       DM1.DCOM1.AppServer.EjecutaSQL(xSql);
       SEMAFORO.Brush.Color := clRed;
       btnIniAtencion.Enabled:=False;
       btnFinAtencion.Enabled:=True;
       Desbloqueamenu;
    End;
end;

procedure TFPrincipal.btnFinAtencionClick(Sender: TObject);
var
  xSQL: String;
begin
   Try
      xSQL:='UPDATE TICKET_MOD_CTRL_VEN_MOV SET FLGATE=''V'''+
          ' WHERE OFIDES='+QuotedStr(DM1.xOfiDes)+
          ' AND PANTALLA='+QuotedStr(sPantalla)+
          ' AND NUMVEN='+QuotedStr(sNumVenta)+
          ' AND TIPOPE='+QuotedStr(DM1.wModulo)+
          ' AND USUVEN='+QuotedStr(dm1.wUsuario)+
          ' AND TRUNC(FECATE) = TRUNC(SYSDATE)';
      DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      SEMAFORO.Brush.Color := clLime;
      bloqueamenu;
      btnIniAtencion.Enabled:=True;
      btnFinAtencion.Enabled:=False;
   Except
      Desbloqueamenu;
      ShowMessage( 'Error al Terminar la atención');
   End;
end;

procedure TFPrincipal.btnOKClick(Sender: TObject);
var
  xSQL: String;
begin
  If Length(trim(estNumVen.Text))=0 Then
  begin
    ShowMessage('El módulo no tiene ventanilla asignada');
    exit;
  end;

  If Length(trim(dblPantalla.Text))=0 Then
  begin
    ShowMessage('Debe ingresar la Pantalla de Visualización');
    exit;
  end;

  xSQL:='SELECT OFDESID,USERID,PANTALLA,VENTANILLA,OPERACION,FECREG FROM TICKET_ASG_VEN_MOD_USU '
       +' WHERE OFDESID='+QuotedStr(DM1.xOfiDes)+ ' AND USERID='+QuotedStr(Trim(DM1.wUsuario))+' AND OPERACION='+QuotedStr(DM1.wModulo)+' '
       +' AND PANTALLA='+QuotedStr(dblPantalla.Text)+'  AND VENTANILLA='+QuotedStr(Trim(estNumVen.Text)) ;
  DM1.cdsQry27.Close;
  DM1.cdsQry27.DataRequest(xSQL);
  DM1.cdsQry27.Open;
  If  DM1.cdsQry27.RecordCount>0 Then
  Begin
     ShowMessage('Modulo ya esta asignado a la ventanilla');
     exit;
  End;
  DM1.cdsQry27.Close;


  xSQL:='Select COUNT(1) ASIGNADOS FROM TICKET_MOD_CTRL_VEN_MOV '+
        ' WHERE OFIDES='+QuotedStr(DM1.xOfiDes)+
        ' AND PANTALLA='+QuotedStr(dblPantalla.Text)+
        ' AND   NUMVEN='+QuotedStr(estNumVen.Text)+
        ' AND   USUVEN='+QuotedStr(dm1.wUsuario)+
        ' AND TRUNC(FECATE) = TRUNC(SYSDATE)' +
        ' AND FLGATE IS NOT NULL ';
  DM1.cdsQry27.Close;
  DM1.cdsQry27.DataRequest(xSQL);
  DM1.cdsQry27.Open;

  If  DM1.cdsQry27.Fieldbyname('ASIGNADOS').AsInteger>0 Then
  BEGIN
      XSQL:= 'INSERT INTO TICKET_MOD_CTRL_VEN_MOV (OFIDES,PANTALLA, NUMVEN, TIPOPE, USUVEN, FECATE, FLGATE) VALUES ('+
             QuotedStr(DM1.xOfiDes)+','+QuotedStr(dblPantalla.Text)+','+QuotedStr(estNumVen.Text)+','+
             QuotedStr(DM1.wModulo)+','+QuotedStr(DM1.wUsuario)+',SYSDATE,'+QuotedStr('V')+')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSQL);             
  END;
        

  xSQL:='Insert Into TICKET_ASG_VEN_MOD_USU(OFDESID,USERID,PANTALLA,VENTANILLA,OPERACION,FECREG) '
       +' Values('+QuotedStr(DM1.xOfiDes)+','+QuotedStr(Trim(DM1.wUsuario))+','+QuotedStr(dblPantalla.Text)+','
       + QuotedStr(Trim(estNumVen.Text))+','+QuotedStr(DM1.wModulo)+',sysdate)';
   DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
   sNumVenta := Trim(estNumVen.Text);
   sPantalla := Trim(dblPantalla.Text);


  If (length(sNumVenta)>0) And (length(sPantalla)>0) Then
  Begin
      lblNumVentanilla.Caption := 'De la Ventanilla '+sNumVenta+' -> '+sPantalla;
      pnlVentanilla.Width:=204;
      pnlVentanilla.Height:=135;
      pnlVentanilla.Enabled:=true;
      pnlAsignacion.Visible:=false;
      dblPantalla.LookupTable := nil;
      btnFinAtencion.Enabled:=False;
      bloqueamenu;
  End;
  dblPantalla.LookupTable := nil;
end;

procedure TFPrincipal.btnLimpiarClick(Sender: TObject);
begin
  If Length(trim(estNumVen.Text))=0 Then
  begin
    ShowMessage('El módulo no tiene ventanilla asignada');
    exit;
  end;
  pnlDesasignar.Top:=532;
  pnlDesasignar.Left:=205;
  pnlDesasignar.Visible:=true;
  pnlAsignacion.Visible:=false;
  edtUsuario.Text:='';
  edtPassword.Text:='';
  dblPantalla.LookupTable := nil;
end;

procedure TFPrincipal.btnCancelClick(Sender: TObject);
begin
  pnlVentanilla.Enabled:=true;
  pnlAsignacion.Visible:=false;
  dblPantalla.LookupTable := nil;
end;

procedure TFPrincipal.btnDesasignarOKClick(Sender: TObject);
var
  xSQL:String;
  v_SOAP_CLIENT : WSAutenticacionSoap;
  AutenticarIntranetResult:Boolean;
  param1,param2,param3,param4,param5,param6 :WideString;
begin

      param1:= WideString(edtUsuario.Text);
      param2:= WideString(UpperCase(edtPassword.text));
      Param3:= WideString('');
      param6:= WideString('');

      v_SOAP_CLIENT:=GetWSAutenticacionSoap(true,DM1.CrgDescrip('CODURL=' + QuotedStr('AUTORIZACION'), 'URL_WS_MAE', 'URL'),nil);
      v_SOAP_CLIENT.AutenticarIntranet(param1,param2,param3,param6,AutenticarIntranetResult,param4,param5);

      If (AutenticarIntranetResult) Then
      begin

        DM1.xOfiDes := DM1.CrgDescrip('USERID=' + QuotedStr(Trim(DM1.wUsuario)), 'TGE006', 'OFDESID');      
       xSQL:='DELETE TICKET_MOD_CTRL_VEN_MOV '+
             ' WHERE OFIDES='+QuotedStr(DM1.xOfiDes)+
             ' AND PANTALLA='+QuotedStr(sPantalla)+
             ' AND NUMVEN='+QuotedStr(sNumVenta)+
             ' AND TIPOPE='+QuotedStr(DM1.wModulo)+
             ' AND USUVEN='+QuotedStr(dm1.wUsuario);
             DM1.DCOM1.AppServer.EjecutaSQL(xSQL);

         xSQL:='DELETE TICKET_ASG_VEN_MOD_USU  '
              +' WHERE OFDESID='+QuotedStr(DM1.xOfiDes)+ ' AND USERID='+QuotedStr(Trim(DM1.wUsuario))+' AND OPERACION='+QuotedStr(DM1.wModulo)+' '
              +' AND PANTALLA='+QuotedStr(dblPantalla.Text)+'  AND VENTANILLA='+QuotedStr(Trim(estNumVen.Text)) ;
        DM1.DCOM1.AppServer.EjecutaSQL(xSQL);

        sNumVenta:='';
        sPantalla:='';
        Desbloqueamenu;
        lblNumVentanilla.Caption := 'Sin Asignación de Ventanilla';
        pnlVentanilla.Width:=179;
        pnlVentanilla.Height:=62;
        pnlVentanilla.Enabled:=true;
        pnlAsignacion.Visible:=false;
        pnlDesasignar.Visible:=false;
        dblPantalla.LookupTable := nil;
      End
      Else
      Begin
        MessageDlg('USUARIO Y/O CONTRASEÑA INCORRECTA', mtError, [mbYes], 0);
        Exit;
      End;
end;

procedure TFPrincipal.btnDesasignarCancelClick(Sender: TObject);
begin
  pnlAsignacion.Visible:=true;
  pnlDesasignar.Visible:=false;
end;

procedure TFPrincipal.bloqueamenu;
begin
  Z1sbReglas.Enabled      := False;
  Z1Reportes1.Enabled     := False;
  Z1Reportes2.Enabled     := False;
  Z1sbProcesos.Enabled    := False;
  Z1sbMovimientos.Enabled := False;
  Z1sbReglas.Enabled      := False;
  Z1sbSalida.Enabled      := True;
end;

procedure TFPrincipal.Desbloqueamenu;
begin
  Z1sbReglas.Enabled      := True;
  Z1Reportes1.Enabled     := True;
  Z1Reportes2.Enabled     := True;
  Z1sbProcesos.Enabled    := True;
  Z1sbMovimientos.Enabled := True;
  Z1sbReglas.Enabled      := True;
  If SEMAFORO.Brush.Color = clRed Then  Z1sbSalida.Enabled := False;
end;

procedure TFPrincipal.sbLiqxRegPenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbLiqxRegPen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(sender);
   Try
      FLiqxRegPen := TFLiqxRegPen.Create(self);
      FLiqxRegPen.Showmodal;
   Finally
      FLiqxRegPen.Free;
   End;
end;

procedure TFPrincipal.sbautdesonpClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbautdesonp') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fautdesapo := TFautdesapo.Create(self);
      Fautdesapo.Showmodal;
   Finally
      Fautdesapo.Free;
   End;
end;
// Fin: PRE_201907_HPC
procedure TFPrincipal.CreaDM_CtaInd;
begin
   try
      if (DMCI=nil )  then
      begin
         DMCI:=TDMCI.Create( Application );
         DMCI.DCOMCI := DM1.DCOM1;

         DMCI.cdsQry.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry1.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry9.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry19.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry20.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry21.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry22.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry24.RemoteServer :=DM1.DCOM1;
         DMCI.cdsQry25.RemoteServer :=DM1.DCOM1;
         DMCI.cdsResol.RemoteServer :=DM1.DCOM1;
         DMCI.cdsAsociado.RemoteServer :=DM1.DCOM1;
         DMCI.cdsAsociados.RemoteServer :=DM1.DCOM1;
         DMCI.cdsRepCCIDet.RemoteServer :=DM1.DCOM1;
         DMCI.cdsLeyPen.RemoteServer :=DM1.DCOM1;
         DMCI.cdsCuentas.RemoteServer :=DM1.DCOM1;
         DMCI.cdsRepCCI.RemoteServer :=DM1.DCOM1;
         DMCI.cdsRec.RemoteServer :=DM1.DCOM1;
         DMCI.cdsSexo.RemoteServer :=DM1.DCOM1;
         DMCI.cdsCarta.RemoteServer :=DM1.DCOM1;
         DMCI.cdsUpro.RemoteServer :=DM1.DCOM1;
         DMCI.cdsUpago.RemoteServer :=DM1.DCOM1;
         DMCI.cdsUse.RemoteServer :=DM1.DCOM1;
         DMCI.cdsOfidesAso.RemoteServer :=DM1.DCOM1;
         DMCI.cdsCtaIndCab.RemoteServer :=DM1.DCOM1;
         DMCI.cdsCtaIndAnoAct.RemoteServer :=DM1.DCOM1;
         DMCI.cdsTransacciones.RemoteServer :=DM1.DCOM1;
         DMCI.cdsOfidesAso.RemoteServer :=DM1.DCOM1;
         DMCI.cdsUse.RemoteServer :=DM1.DCOM1;
         DMCI.cdsCtaIndResAnoAnt.RemoteServer :=DM1.DCOM1;
         DMCI.wUsuario:=DM1.wUsuario;
         DMCI.wGrupo  := DM1.wGrupo;
         DMCI.wModulo := DM1.wModulo;
      end;
   finally
   end;
end;

procedure TFPrincipal.spbEnvioEmailLiqClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spbEnvioEmailLiq') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fenviomasivoliq := TFenviomasivoliq.Create(self);
      Fenviomasivoliq.Showmodal;
   Finally
      Fenviomasivoliq.Free;
   End;
end;

procedure TFPrincipal.sbexpsalcredClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbexpsalcred') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fexpsalcre := TFexpsalcre.create(Self);
      Fexpsalcre.ShowModal;
   Finally
      Fexpsalcre.Free;
   End;
end;

procedure TFPrincipal.sbLiqAntClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbLiqAnt') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FvisLiqAntiguas := TFvisLiqAntiguas.create(Self);
      FvisLiqAntiguas.ShowModal;
   Finally
      FvisLiqAntiguas.Free;
   End;
end;

procedure TFPrincipal.sbaproliqClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbaproliq') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Faprobliquidaciones := TFaprobliquidaciones.create(Self);
      Faprobliquidaciones.ShowModal;
   Finally
      Faprobliquidaciones.Free;
   End;
end;

procedure TFPrincipal.sbedicionmensajesClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbedicionmensajes') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      fedicionmensaje := Tfedicionmensaje.create(Self);
      fedicionmensaje.ShowModal;
   Finally
      fedicionmensaje.Free;
   End;
end;

// Inicio: PRE_202404_HPC
// Procedimiento que llama a la nueva forma resportes de liquidaciones atendidas.
procedure TFPrincipal.sbliquidacionesatendidasClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbliquidacionesatendidas') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fliqatendesemxdesem := TFliqatendesemxdesem.create(Self);
      Fliqatendesemxdesem.ShowModal;
   Finally
      Fliqatendesemxdesem.Free;
   End;
end;
// Fin: PRE_202404_HPC


procedure TFPrincipal.spdEstBenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'spdEstBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      FRepResSex := TFRepResSex.create(Self);
      FRepResSex.ShowModal;
   Finally
      FRepResSex.Free;
   End;
end;

procedure TFPrincipal.sbmanfechapagoClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'sbmanfechapago') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   SacaMenu(Sender);
   Try
      Fmanfechapago := TFmanfechapago.create(Self);
      Fmanfechapago.ShowModal;
   Finally
      Fmanfechapago.Free;
   End;
end;

procedure TFPrincipal.ImprimeRENIEC(xDni: String);
Var PictureFoto,PictureFirma: TPicture;
    NombrePDF:String;
begin
   // PRE_202404_HPC: Nueva carga de RENIEC
   DM1.CargaRENIEC(xDni, '000438');
   If DM1.Reg = Nil Then Exit;
   // presentar FOTO
   If(DM1.Reg.Field['FOTO'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenFoto);
	    Except
      End;
   End;
   // presentar FIRMA
   If(DM1.Reg.Field['FIRMA'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, ImagenFirma);
	    Except
	    End;
   End;
   ppLNumLib.Caption :=  VarToStrDef(DM1.Reg.Field['NUMLIB'].Value,'');
   ppLDNI.Caption :=  VarToStrDef(DM1.Reg.Field['ASODNI'].Value,'');
   ppLapePat.Caption:= VarToStrDef(DM1.Reg.Field['APEPAT'].Value,'');
   ppLApeMat.Caption:= VarToStrDef(DM1.Reg.Field['APEMAT'].Value,'');
   ppLNombres.Caption:= VarToStrDef(DM1.Reg.Field['NOMBRE'].Value,'');
   ppLApeCasada.Caption:= VarToStrDef(DM1.Reg.Field['APECAS'].Value,'');
   pplDocAltRepRen.Caption := VarToStrDef(DM1.Reg.Field['CODDOCSUS'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['DESDOCSUS'].Value,'');
   pplEstCivRepRen.Caption := VarToStrDef(DM1.Reg.Field['CODESTCIV'].Value,'') +' '+VarToStrDef(DM1.Reg.Field['ESTCIV'].Value,'');
   pplSexoRepRen.Caption   := Copy(VarToStrDef(DM1.Reg.Field['SEXO'].Value,''),1,1) +' '+VarToStrDef(DM1.Reg.Field['SEXO'].Value,'');
   pplEstVotRepRen.Caption := VarToStrDef(DM1.Reg.Field['FLACONVOT'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['DESVOT'].Value,'');
   pplGraInsRepRen.Caption := VarToStrDef(DM1.Reg.Field['CODGRAINS'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['GRAINS'].Value,'');
   pplResRepRen.Caption := VarToStrDef(DM1.Reg.Field['CODRES'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['RESTRICCIONES'].Value,'');
   pplLugDomRepRen.Caption := VarToStrDef(DM1.Reg.Field['LUGDOM'].Value,'');
   pplPreUrbImpRen.Caption := VarToStrDef(DM1.Reg.Field['PRECODURBAN'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['PREDESURBAN'].Value,'');
   pplPreUrbImpRen.Caption := VarToStrDef(DM1.Reg.Field['PRECODURBAN'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['PREDESURBAN'].Value,'');
   pplDesUrbImpRen.Caption := VarToStrDef(DM1.Reg.Field['DESURBAN'].Value,'');
   pplPreDirImpRen.Caption := VarToStrDef(DM1.Reg.Field['PRECODDIRECC'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['PREDESDIRECC'].Value,'');
   pplDesDirImpRen.Caption := VarToStrDef(DM1.Reg.Field['DESDIRECC'].Value,'');
   pplNumDirImpRen.Caption := VarToStrDef(DM1.Reg.Field['NUMDIRECC'].Value,'');
   pplEtaDirImpRen.Caption := VarToStrDef(DM1.Reg.Field['DESETAPA'].Value,'');
   pplPreBloImpRen.Caption := VarToStrDef(DM1.Reg.Field['PRECODBLOCK'].Value,'')+' '+ VarToStrDef(DM1.Reg.Field['PREDESBLOCK'].Value,'');
   pplDesBloImpRen.Caption := VarToStrDef(DM1.Reg.Field['DESBLOCK'].Value,'');
   pplPreIntImpren.Caption := VarToStrDef(DM1.Reg.Field['PRECODINTER'].Value,'')+' '+VarToStrDef(DM1.Reg.Field['PREDESINTER'].Value,'');
   pplDesIntImpRen.Caption := VarToStrDef(DM1.Reg.Field['DESINTER'].Value,'');
   pplManImpren.Caption := VarToStrDef(DM1.Reg.Field['DESMANZA'].Value,'');
   pplLotImpren.Caption := VarToStrDef(DM1.Reg.Field['DESLOTE'].Value,'');
   ppLNomPad.Caption:=  VarToStrDef(DM1.Reg.Field['NOMPAD'].Value,'');
   ppLNomMad.Caption:= VarToStrDef(DM1.Reg.Field['NOMMAD'].Value,'');
   ppLEstatura.Caption:= VarToStrDef(DM1.Reg.Field['ESTATURA'].Value,'');
   ppLNumdocsus.Caption:= VarToStrDef(DM1.Reg.Field['NUMDOCSUS'].Value,'');
   ppLFecIns.Caption:= VarToStrDef(DM1.Reg.Field['FECINS'].Value,'');
   ppLFecEmiDoc.Caption:= VarToStrDef(DM1.Reg.Field['FECEMIDOC'].Value,'');
   ppLFecExp.Caption:= VarToStrDef(DM1.Reg.Field['FECEXP'].Value,'');
   ppLFecNac.Caption:= VarToStrDef(DM1.Reg.Field['FECNAC'].Value,'');
   ppLLugNac.Caption:= VarToStrDef(DM1.Reg.Field['LUGNAC'].Value,'');
   ppLFecAct.Caption:= VarToStrDef(DM1.Reg.Field['FECACT'].Value,'');
   PictureFoto := TPicture.Create;
   PictureFirma := TPicture.Create;
   PictureFoto.Graphic := ImagenFoto.Picture.Graphic;
   PictureFirma.Graphic := ImagenFirma.Picture.Graphic;
   ppFoto.Picture.Assign(PictureFoto);
   ppFirma.Picture.Assign(PictureFirma);
   If DM1.xFlgGrabDocExpVirt = 'S' Then
   Begin
      ppRReniec.AllowPrintToFile := True;
      ppRReniec.DeviceType       := 'PDFFile';
      NombrePDF := 'C:\SOLEXES\RENIEC_'+DM1.cdsAsociado.FieldByName('ASOID').AsString+'.PDF';
      ppRReniec.TextFileName     := NombrePDF;
      ppRReniec.ShowPrintDialog  := False;
      ppRReniec.Print;
      ppRReniec.Stop;
      // Consulta RENIEC 14
      Finsdocvirt.guardadocumento(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString, '14', NombrePDF);
      ppRReniec.AllowPrintToFile := False;
      ppRReniec.ShowPrintDialog := True;
      ppRReniec.DeviceType      :='Screen';
      ppRReniec.TextFileName    := '';
   End
   Else
   Begin
      ppRReniec.Print;
      ppRReniec.Stop;
   End;
end;

procedure TFPrincipal.imprimeliquidacion;
Var xSql:String;
    NombrePDF:String;
    PictureFoto: TPicture;
begin
   DM1.CargaFirmaJefe(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString);
   ppImage3.Picture.Assign(DM1.Jpg);
   pplchegen01.Picture.Assign(DM1.Jpg);
   pplotraforpag06.Picture.Assign(DM1.Jpg);
   // ppImage5.Picture.Assign(DM1.Jpg);
   pprregotros.Visible        := True;
   pprregdepctacajmon.Visible := False;
   pprregcheger.Visible       := False;
   DM1.CargaRENIEC(DM1.cdsCabLiq.FieldByName('ASODNI').AsString, '000437');
   If DM1.Reg = Nil Then Exit;
   // presentar FOTO
   If(DM1.Reg.Field['FOTO'].Value <> '') Then
   Begin
      Try
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenFoto);
   	  Except
      End;
   End;
   PictureFoto := TPicture.Create;
   PictureFoto.Graphic := ImagenFoto.Picture.Graphic;
   ImagAso.Picture.Assign(PictureFoto);
   ppTotbenAsi.Caption := FloatToStrF(DM1.liquidacionbeneficio,ffNumber,10,2);
   pplregpen.Caption := DM1.DevuelveValor('APO105', 'REGPENABR', 'REGPENID', Copy(DM1.cdsAsociado.FieldByName('REGPENID').AsString,1,2));
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03' Then
   Begin
      xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A'''
      +' AND SUBSTR(PROV,4,2) = '+QuotedStr(DM1.cdsAsociado.FieldByName('CODAFP').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      pplregpen.Caption := pplregpen.Caption + ' - ' + DM1.cdsQry.FieldByName('DESAFP').AsString;
   End;
   If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '04') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '13') Then
   Begin
      ppanula.Visible := True;
      ppanula.Caption := 'LIQUIDACION ANULADA POR : ' + UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsCabLiq.FieldByName('PVSUSUANUL').AsString))
         + ' EL : ' + DM1.cdsCabLiq.FieldByName('PVSFANUL').AsString;
   End
   Else
      ppanula.Visible := False;
   ppldesben.Caption := DM1.DevuelveValor('TGE186', 'BENEFDES', 'TIPBENEF', DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString);
   If (DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString = '01') And (DM1.cdsCabLiq.FieldByName('PVSTIPRET').AsString = '1')  Then
      ppldesben.Caption := ppldesben.Caption + ' (INVALIDEZ TEMPORAL-PARCIAL)';
   pplblLiqBen.Caption := '';
   If DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '05' Then
      pplblLiqBen.Caption := 'RE-';
   pplblLiqBen.Caption := pplblLiqBen.Caption+'LIQUIDACION DE BENEFICIO Nº ' + Copy(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString, 5, 7);
   pplfecliq.Caption := 'FECHA : ' + DM1.cdsCabLiq.FieldByname('HREG').AsString;
   // pplAsoApeNomDni.Caption := DM1.cdsCabLiq.FieldByname('ASOAPENOMDNI').AsString;
   // pplAsoDni.Caption := DM1.cdsCabLiq.FieldByname('ASODNI').AsString;

   pplAsoDniliq.Caption := DM1.cdsCabLiq.FieldByname('ASODNI').AsString;
   pplAsoApeNomDniLiq.Caption := DM1.cdsCabLiq.FieldByname('ASOAPENOMDNI').AsString;

   pplasotelef.Caption := DM1.cdsCabLiq.FieldByname('ASOTELF1').AsString;
   pplAsoDir.Caption := DM1.cdsCabLiq.FieldByname('ASODIR').AsString;
   pplZipDes.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsCabLiq.FieldByName('ZIPID').AsString, 1, 2)) + '/'
      + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsCabLiq.FieldByName('ZIPID').AsString, 1, 4)) + '/'
      + DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsCabLiq.FieldByName('ZIPID').AsString);
   pplAsoCodMod.Caption := DM1.cdsCabLiq.FieldByName('ASOCODMOD').AsString;
   pplCentroEducativo.Caption := DM1.cdsCabLiq.FieldByName('ASODESLAB').AsString;
   xSql := 'SELECT USENOM FROM APO101 WHERE USEID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('USEID').AsString)
      + ' AND UPAGOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('UPAGOID').AsString) + ' AND UPROID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('UPROID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   pplUse.Caption := 'U.S.E. : ' + DM1.cdsQry.FieldByName('USENOM').AsString;
   pplUseZip.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString, 1, 2)) + '/'
      + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString, 1, 4)) + '/'
      + DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString);
   pplFecNom.Caption := DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsString;
   pplFecCes.Caption := DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsString;
   pplNumResNoM.Caption := DM1.cdsCabLiq.FieldByName('ASORESNOM').AsString;
   pplNumResCes.Caption := DM1.cdsCabLiq.FieldByName('ASORESCESE').AsString;
   pplUltApo.Caption := DM1.cdsCabLiq.FieldByName('PVSLULAP').AsString;
   pplAnoApo.Caption := DM1.cdsCabLiq.FieldByName('PVSLTAAP').AsString;
   // fcSalBen.Caption := FloatToStrF((DM1.liquidacionbeneficio + DM1.montoDevolucion - DM1.montoDescuento), ffNumber, 10, 2);
   pplSalDis.Caption := FloatToStrF((DM1.liquidacionbeneficio + DM1.montoDevolucion - DM1.montoDescuento), ffNumber, 10, 2);

   pplliquidadopor.Caption := UpperCase(DM1.DevuelveValor('SEGURIDAD.M_USUARIO', 'NOMBRE_COMPLETO', 'ID_USUARIO', DM1.cdsCabLiq.FieldByName('USUARIO').AsString));
   pplimppor.Caption := 'IMPRESO POR:' +UpperCase(DM1.DevuelveValor('SEGURIDAD.M_USUARIO', 'NOMBRE_COMPLETO', 'ID_USUARIO', DM1.wUsuario));
   If Trim(DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString) <> '' Then
      pplaprobadopor.Caption := UpperCase(DM1.DevuelveValor('SEGURIDAD.M_USUARIO', 'NOMBRE_COMPLETO', 'ID_USUARIO', DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString))
   Else
      pplaprobadopor.Caption := '';

   If DM1.cdsCabLiq.FieldByName('FORSOLBEN').AsString = 'O' Then pploriexp.Caption := 'ORIGEN : OFICIO INTERNO';
   If DM1.cdsCabLiq.FieldByName('FORSOLBEN').AsString = 'S' Then pploriexp.Caption := 'ORIGEN : SOLICITUD DEL BENEFICIARIO';

   If Dm1.xFlgGrabDocExpVirt = 'S' Then
   Begin
      pprImprimeLiquidacion.AllowPrintToFile := True;
      pprImprimeLiquidacion.DeviceType       := 'PDFFile';
      NombrePDF := 'C:\SOLEXES\LIQBEN_'+DM1.cdsAsociado.FieldByName('ASOID').AsString+'.PDF';
      pprImprimeLiquidacion.TextFileName    := NombrePDF;
      pprImprimeLiquidacion.ShowPrintDialog := False;
      pprImprimeLiquidacion.Print;
      pprImprimeLiquidacion.Stop;
      Finsdocvirt.guardadocumento(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString, '27', NombrePDF);
      pprImprimeLiquidacion.AllowPrintToFile := False;
      pprImprimeLiquidacion.ShowPrintDialog := True;
      pprImprimeLiquidacion.DeviceType      :='Screen';
      pprImprimeLiquidacion.TextFileName    := '';
   End
   Else
   Begin
      If DM1.xFlgImprimePDF = 'S' Then
      Begin
         pprImprimeLiquidacion.ShowPrintDialog := False;
         pprImprimeLiquidacion.AllowPrintToFile:= True;
         pprImprimeLiquidacion.DeviceType      := 'PDFFile';
         pprImprimeLiquidacion.TextFileName    := DM1.xArchivoLiqPDF;
         pprImprimeLiquidacion.Print;
         pprImprimeLiquidacion.Stop;
         pprImprimeLiquidacion.AllowPrintToFile := False;
         pprImprimeLiquidacion.ShowPrintDialog := True;
         pprImprimeLiquidacion.DeviceType      :='Screen';
         pprImprimeLiquidacion.TextFileName    := '';
      End
      Else
      Begin
         pprImprimeLiquidacion.AllowPrintToFile := False;
         pprImprimeLiquidacion.ShowPrintDialog := True;
         pprImprimeLiquidacion.DeviceType      :='Screen';
         pprImprimeLiquidacion.TextFileName    := '';
         pprImprimeLiquidacion.Print;
         pprImprimeLiquidacion.Stop;
      End;
   End;
end;

procedure TFPrincipal.ppDBText8Print(Sender: TObject);
begin
   If Copy(DM1.cdsForPag.FieldByName('DESC').AsString, 1, 1) = '*' Then
      ppDBText8.Visible := False
   Else
      ppDBText8.Visible := True;
end;

procedure TFPrincipal.ppDBText10Print(Sender: TObject);
begin
   If Copy(DM1.cdsRetJud.FieldByName('DESC').AsString, 1, 1) = '*' Then
      ppDBText10.Visible := False
   Else
      ppDBText10.Visible := True;
end;

procedure TFPrincipal.ppDBText12Print(Sender: TObject);
begin
  If Copy(DM1.cdsObs.FieldByName('DESC').AsString,1,5) = 'SALDO' Then
     ppDBText12.BlankWhenZero := False
  Else
     ppDBText12.BlankWhenZero := True;
end;

procedure TFPrincipal.ppLine50Print(Sender: TObject);
begin
   If DM1.cdsDetCalLiq.FieldByName('TIPDES').AsString = 'TC' Then
      ppLine50.Visible := True
   Else
      ppLine50.Visible := False;
end;
procedure TFPrincipal.cargadetalleliquidacion;
Var xSql:String;
begin
   xSql := 'SELECT PVSLCONCE, PVSLMONTO, TIPDES FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND PVSLAGRID = ''DET'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsQry.First;
   DM1.cdsDetCalLiq.Close;
   DM1.cdsDetCalLiq.Open;
   DM1.cdsDetCalLiq.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsDetCalLiq.Append;
      DM1.cdsDetCalLiq.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      DM1.cdsDetCalLiq.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDetCalLiq.FieldByName('TIPDES').AsString := DM1.cdsQry.FieldByName('TIPDES').AsString;
      DM1.cdsDetCalLiq.Post;
      If DM1.cdsQry.FieldByName('TIPDES').AsString <> 'TC' Then
         DM1.liquidacionbeneficio := DM1.liquidacionbeneficio + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsQry.Next;
   End;
   If DM1.cdsDetCalLiq.RecordCount = 0 Then
   Begin
      DM1.cdsDetCalLiq.Append;
      DM1.cdsDetCalLiq.FieldByName('DESC').AsString := 'Error no existe información de calculo de beneficio';
      DM1.cdsDetCalLiq.Post;
   End;
end;

procedure TFPrincipal.cargadetalledevoluciones;
Var xSql:String;
begin
   xSql := 'SELECT PVSLCONCE, PVSLMONTO  FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID = ''DEV'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsQry.First;
   DM1.cdsDetDev.Close;
   DM1.cdsDetDev.Open;
   DM1.cdsDetDev.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsDetDev.Append;
      DM1.cdsDetDev.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      DM1.cdsDetDev.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDetDev.Post;
      DM1.montoDevolucion := DM1.montoDevolucion + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsQry.Next;
   End;
   If DM1.cdsDetDev.RecordCount = 0 Then
   Begin
      DM1.cdsDetDev.Append;
      DM1.cdsDetDev.FieldByName('DESC').AsString := 'No existen conceptos por devolución';
      DM1.cdsDetDev.Post;
   End;
end;

procedure TFPrincipal.cargadetalledescuentos;
Var xSql:String;
begin
   xSql := 'SELECT PVSLCONCE, PVSLMONTO, CREDID FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID = ''DSC'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsQry.First;
   DM1.cdsDetDes.Close;
   DM1.cdsDetDes.Open;
   DM1.cdsDetDes.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsDetDes.Append;
      DM1.cdsDetDes.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      DM1.cdsDetDes.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDetDes.FieldByName('CREDID').AsString := DM1.cdsQry.FieldByName('CREDID').AsString;
      DM1.montoDescuento := DM1.montoDescuento + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDetDes.Post;
      DM1.cdsQry.Next;
   End;
   If DM1.cdsDetDes.RecordCount = 0 Then
   Begin
      DM1.cdsDetDes.Append;
      DM1.cdsDetDes.FieldByName('DESC').AsString := 'No existen conceptos por descuentos';
      DM1.cdsDetDes.Post;
   End;
end;

procedure TFPrincipal.cargadetalleformadepago;
Var xSql:String;
begin
   xSql := 'SELECT PVSLCONCE, PVSLMONTO, PVSLNOFC, NROCHEQUE, PVSLNVOU, PVSLDNIBEN, PVSAPENOM_BEN, FORPAGOID FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID = ''FPG'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsQry.First;
   DM1.cdsForPag.Close;
   DM1.cdsForPag.Open;
   DM1.cdsForPag.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsForPag.Append;
      If Copy(DM1.cdsQry.FieldByName('PVSLCONCE').AsString, 1, 1) <> '*' Then
      Begin
         If DM1.cdsQry.FieldByName('PVSLNOFC').AsString <> '' Then
            DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString + ' [OFC:' + DM1.cdsQry.FieldByName('PVSLNOFC').AsString + ']'
         Else
            If DM1.cdsQry.FieldByName('NROCHEQUE').AsString <> '' Then
               DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString + ' [CHQ:' + DM1.cdsQry.FieldByName('NROCHEQUE').AsString + ']'
            Else
               DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      End
      Else
         DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString + ' [VOUCHER N° ' + DM1.cdsQry.FieldByName('PVSLNVOU').AsString + ']';
      DM1.cdsForPag.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsQry.FieldByName('PVSLDNIBEN').AsString;
      DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := DM1.cdsQry.FieldByName('PVSAPENOM_BEN').AsString;
      DM1.cdsForPag.FieldByName('FORPAGID').AsString := DM1.cdsQry.FieldByName('FORPAGOID').AsString;
      DM1.cdsForPag.Post;
      DM1.totalMontoFormadePago := DM1.totalMontoFormadePago + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsQry.Next;
   End;
   If DM1.cdsForPag.RecordCount = 0 Then
   Begin
      DM1.cdsForPag.Append;
      DM1.cdsForPag.FieldByName('DESC').AsString := 'Sin información de desembolso';
      DM1.cdsForPag.Post;
   End;
end;

procedure TFPrincipal.cargadetalleretencionesjudiciales;
Var xSql:String;
begin
   xSql := 'SELECT PVSLCONCE, PVSLMONTO  FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID = ''RET'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsRetJud.Close;
   DM1.cdsRetJud.Open;
   DM1.cdsRetJud.EmptyDataSet;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      While Not DM1.cdsQry.Eof Do
      Begin
         DM1.cdsRetJud.Append;
         DM1.cdsRetJud.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
         DM1.cdsRetJud.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
         DM1.cdsRetJud.Post;
         DM1.totalMontoFormadePago := DM1.totalMontoFormadePago + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
         DM1.cdsQry.Next;
      End;
   End;
end;

procedure TFPrincipal.cargadetalleobservaciones;
Var xSql:String;
begin
   xSql := 'SELECT PVSLCONCE, PVSLMONTO  FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID = ''OBS'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsQry.First;
   DM1.cdsObs.Close;
   DM1.cdsObs.Open;
   DM1.cdsObs.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsObs.Append;
      DM1.cdsObs.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      DM1.cdsObs.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsObs.Post;
      DM1.cdsQry.Next;
   End;
   If DM1.cdsObs.RecordCount = 0 Then
   Begin
      DM1.cdsObs.Append;
      DM1.cdsObs.FieldByName('DESC').AsString := 'No existen observaciones registradas';
      DM1.cdsObs.Post;
   End;
end;

procedure TFPrincipal.imprimecargoabono;
Var
   xSql: String;
   NombrePDF:String;
begin
   xSql := 'SELECT A.CREDID, A.CRECUOTA, A.CREAMORT, A.CREINTERES, A.MONCOBDESGRAV, A.CREFLAT, A.CREMTOCOB, B.CREFVEN, B.CREFVENINI,'
   +' NVL(A.INT_FIN_PAG_IP,0) INT_FIN_PAG_IP, NVL(A.CREINTERES,0)-NVL(A.INT_FIN_PAG_IP,0) INT_COMP'
   +' FROM CRE310 A, CRE302 B'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
   +' AND A.CREDOCPAG = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)+' AND A.CREESTID NOT IN (''04'', ''13'')'
   +' AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID AND A.CRECUOTA = B.CRECUOTA'
   +' ORDER BY A.CREDID, A.CRECUOTA';
   DM1.cdsQry20.Close;
   DM1.cdsQry20.DataRequest(xSql);
   DM1.cdsQry20.Open;

   xSql := 'select A.CODAPLICA, A.CREDID, A.MONAPL, A.PERAPL, B.FECOPERA, B.NUMOPERA'
   +' FROM COB_APLI_CCI_DET A, COB_APLI_CCI_CAB B'
   +' WHERE NUMLIQBEN = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.CODAPLICA=B.CODAPLICA'
   +' ORDER BY A.CREDID';
   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;

   xSql := 'SELECT TRANSANO, B.MESDESL, TRANSMTO'
   +' FROM APO301 A, TGE181 B'
   +' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
   +' AND TRANSNOPE = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.TRANSMES = B.MESIDR ORDER BY TRANSANO, TRANSMES';
   DM1.cdsQry21.Close;
   DM1.cdsQry21.DataRequest(xSql);
   DM1.cdsQry21.Open;

   xSql := 'SELECT APOANO, B.MESDESL, DEVMTO'
   +' FROM APO305 A, TGE181 B'
   +' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
   +' AND TRANSNOPE = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.APOMES = B.MESIDR'
   +' AND USUANU IS NULL ORDER BY APOANO, APOMES';
   DM1.cdsQry22.Close;
   DM1.cdsQry22.DataRequest(xSql);
   DM1.cdsQry22.Open;

   xSql := 'SELECT B.NUM_DEU, B.IMP_COB_DEU, USU_COB_DEU, B.EST_COB_COD, B.EST_COB_DES'
   +' FROM COB_FSC_DEUDA_FSC_CAB A, COB_FSC_PAGOS_AL_FSC B'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
   +' AND A.ASOID = B.ASOID AND A.NUM_DEU = B.NUM_DEU'
   +' AND B.NROOPE = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND B.EST_COB_COD NOT IN (''04'',''13'')';
   DM1.cdsQry23.Close;
   DM1.cdsQry23.DataRequest(xSql);
   DM1.cdsQry23.Open;

   pppvslbennr.Caption := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   pppvslfecbe.Caption := DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString;
   ppasoapenomdni.Caption := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;

   xSql := 'SELECT BENEFDES FROM TGE186 WHERE TIPBENEF = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   pptipobenabr.Caption := DM1.cdsQry.FieldByName('BENEFDES').AsString;

   If (DM1.cdsQry20.RecordCount > 0) Or (DM1.cdsQry21.RecordCount > 0) Or (DM1.cdsQry22.RecordCount > 0) Or (DM1.cdsQry23.RecordCount > 0) Then
   Begin
      If Dm1.xFlgGrabDocExpVirt = 'S' Then
      Begin
         pprdesdev.AllowPrintToFile:=True;
         pprdesdev.DeviceType      :='PDFFile';
         NombrePDF := 'C:\SOLEXES\DESDEV_'+DM1.cdsAsociado.FieldByName('ASOID').AsString+'.PDF';
         pprdesdev.TextFileName    := NombrePDF;
         pprdesdev.ShowPrintDialog := False;
         pprdesdev.Print;
         pprdesdev.Stop;
         Finsdocvirt.guardadocumento(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString, '21', NombrePDF);
         pprdesdev.AllowPrintToFile := False;
         pprdesdev.ShowPrintDialog := True;
         pprdesdev.DeviceType      :='Screen';
         pprdesdev.TextFileName    := '';
      End
      Else
      Begin
         If DM1.xFlgImprimePDF = 'S' Then
         Begin
            pprdesdev.ShowPrintDialog := False;
            pprdesdev.AllowPrintToFile:= True;
            pprdesdev.DeviceType      := 'PDFFile';
            pprdesdev.TextFileName    := DM1.xArchivoCarPDF;
            pprdesdev.Print;
            pprdesdev.Stop;
            pprdesdev.AllowPrintToFile := False;
            pprdesdev.ShowPrintDialog := True;
            pprdesdev.DeviceType      :='Screen';
            pprdesdev.TextFileName    := '';
         End
         Else
         Begin
            pprdesdev.AllowPrintToFile := False;
            pprdesdev.ShowPrintDialog := True;
            pprdesdev.DeviceType      :='Screen';
            pprdesdev.TextFileName    := '';
            pprdesdev.Print;
            pprdesdev.Stop;
         End;
      End;
   End;
End;

procedure TFPrincipal.srcreditosPrint(Sender: TObject);
begin
   If DM1.cdsQry20.RecordCount = 0 Then srcreditos.Visible := False;
end;

procedure TFPrincipal.ppsrnivapoPrint(Sender: TObject);
begin
   If DM1.cdsQry21.RecordCount = 0 Then ppsrnivapo.Visible := False;
end;

procedure TFPrincipal.ppsrdevapoPrint(Sender: TObject);
begin
   If DM1.cdsQry22.RecordCount = 0 Then ppsrdevapo.Visible := False;
end;


procedure TFPrincipal.ppLabel39Print(Sender: TObject);
begin
   If DM1.cdsQry20.FieldByName('CREFVEN').AsString <> DM1.cdsQry20.FieldByName('CREFVENINI').AsString Then
      ppLabel39.Visible := True
   Else
      ppLabel39.Visible := False;
end;

procedure TFPrincipal.Button1Click(Sender: TObject);
Var xnomarc, xSql, xLinea, fichero:String;
   f: textfile;
begin
      xSql := 'SELECT RPAD(B.ASODNI,8,'' '') ASODNI, RPAD(B.ASOAPEPATDNI,40,'' '') ASOAPEPATDNI, RPAD(B.ASOAPEMATDNI,40,'' '') ASOAPEMATDNI, RPAD(B.ASONOMDNI,35,'' '') ASONOMDNI,'
      +' RPAD(''000186'',12, '' '') ID_EMPRESA FROM DB2ADMIN.DATA_FSC_FALLECIDOS A, DB2ADMIN.APO201 B WHERE A.ASODNI = B.ASODNI';
      DM1.cdsDocPago.Close;
      DM1.cdsDocPago.DataRequest(xSql);
      DM1.cdsDocPago.Open;
      xnomarc := 'C:\SOLEXES\DETALLE_FSC.TXT';
      fichero := xnomarc;
      AssignFile(f, fichero);
      Rewrite(f);
      DM1.cdsDocPago.First;
      While Not DM1.cdsDocPago.Eof Do
      Begin
         xLinea :=          Copy(DM1.cdsDocPago.FieldByName('ASODNI').AsString,1,8);
         xLinea := xLinea + Copy(DM1.cdsDocPago.FieldByName('ASOAPEPATDNI').AsString,1,40);
         xLinea := xLinea + Copy(DM1.cdsDocPago.FieldByName('ASOAPEMATDNI').AsString,1,40);
         xLinea := xLinea + Copy(DM1.cdsDocPago.FieldByName('ASONOMDNI').AsString,1,40);
         xLinea := xLinea + Copy(DM1.cdsDocPago.FieldByName('ID_EMPRESA').AsString,1,12);
         writeln(f, xlinea);
         DM1.cdsDocPago.Next;
      End;
      CloseFile(f);
      MessageDlg('Se grabó con Exito el archivo TXT', mtInformation, [mbOk], 0);
end;

procedure TFPrincipal.ppLabel127Print(Sender: TObject);
begin
   If DM1.cdsQry20.FieldByName('CREFVEN').AsString <> DM1.cdsQry20.FieldByName('CREFVENINI').AsString Then
      ppLabel127.Visible := True
   Else
      ppLabel127.Visible := False;
end;

procedure TFPrincipal.sbgenpagbonpendClick(Sender: TObject);
begin

   SacaMenu(Sender);
   Try
      fbonpenpag := Tfbonpenpag.create(Self);
      fbonpenpag.ShowModal;
   Finally
      fbonpenpag.Free;
   End;

end;

Initialization
   registerclasses([TLabel, TBevel, TppLabel]);
End.