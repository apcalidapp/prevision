// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FPrevioLiquidacion
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Previo de liquidación
// Actualizaciones
// HPC_201202_PRE 10/02/20002 Desactiva lectura de Foto y Firma de FTP, lee de archivo RENIEC
// DPP_201201_PRE : Se realiza el pase a producción de acuerdo al HPC_201202_PRE
// HPC_201206_PRE : 12/06/2012 Se controla que el monto diferencial no sea menor a 0.
// HPC_201207_PRE : Se verifica si cuenta con registro para aprobración de cancelación por desgravamen.
// DPP_201207_PRE : Se realiza el pase a producción a partir del HPC_201207.
// HPC_201302_PRE : Modificación en el detalle del calculo de beneficios.
// SPP_201303_PRE : Se realiza el pase a producción a partir del HPC_201302_PRE
// HPC_201303_PRE : Se añade etiqueta de regimen de pensión a la hoja de reporte del previo de liquidación.
// SPP_201304_PRE : Se realiza el pase a produccion a partir del HPC_201303_PRE
// HPC_201305_PRE : Se añade etiqueta en el reporte previo de liquidación. La etiqueta muestra cual fue el origen
//                  del expediente que genero la liquidación.
// SPP_201306_PRE : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201306_PRE : Se actualiza el campo de Invalidez en el maestro de asociados si la Liq. es por Invalidez
// SPP_201307_PRE : Se realiza el pase a producción a partir del HPC_201306_PRE.
// HPC_201307_PRE : Se añade nuevo logo institucional
// SPP_201401_PRE : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// SPP_201404_PRE : Se realiza el pase a producción a partir del pase HPC_201402_PRE
// HPC_201504_PRE : Descuentos por aplicaciones de CCI
// HPC_201506_PRE : Se realiza modificaciones para controlar los cambios realizados en las glosas detalle de beneficios y observaciones de la hoja previa de liquidación
// HPC_201507_PRE : Se añade a la sumatoria del detalle de liquidación el registro monto diferencial y se modifica diseño de la hoja de liquidación.
// HPC_201601_PRE		: CAMBIAR DE DO A CE AL GRABAR LA LIQUIDACION DE BENEFICIO
// HPC_201702_PRE : Se corrige inconsistencias de códigos en las actualizaciones de 
//                  Seguimiento de expedientes, liquidaciones y desembolsos
// HPC_201703_PRE : Se añade campo ASOEMAIL En el Qry que lee la maestra de asociados
// HPC_201706_PRE : Se añade a la suma el monto de la liquidación por tabla
// HPC_201802_PRE : Se modifica la presentación del previo de la liquidación de beneficios
// HPC_201805_PRE : Se adiciona registro para controlar la reliquidaciones de beneficio
// HPC_201809_PRE : Se retira procedimiento para borrar fotos del disco duro
// PRE_202003_PRE : Regla temporal por falleciiento covid 
// PRE_202104_HPC : Se añade campo de causa de cese y se modifica la condición.
// PRE 202106_HPC : Se modifica la posición del filtro para caso de fallecimiento por covid  
// PRE_202201_HPC : De la Liquidación previa se retira la imagen del cello en la impresión
// PRE_202207_HPC : Se modifica procedimiento de aplicación de fondo de desgravamen.
// PRE_202211_HPC : Se controla la cancelación automatica de FPD para casos COVID-19 entre las fecha 16/03/2020 y 30/04/2022.
//                  Se actualiza estado de la solicitud de expediente virtual. Se modifica estado a liquidado.
//                  Se añade visualización de documentos para el caso de los expedientes virtuales.
// PRE_202212_HPC : Se modifica la busqueda de gestión de fallecidos 
// PRE_202302_HPC : Se añade un botón para liberar bloqueo de actualización en base de datos
// PRE_202404_HPC : Se añade opción para que guarde log de maestra de asociados cuando se modifique dato en la maestra de asociados.
//                  Se chequea que se haya realizado el proceso de validación antes de liquidar.
// HPC_202501_PRE : Se modifica el procedimiento para generar el número de liquidación. Se activa el proceso de grabación de transacciones. 
Unit PRE230;
Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, StdCtrls, Grids, Wwdbigrd, Wwdbgrid, DBGrids, DB,
   DBClient, fcpanel, fcButton, fcImgBtn, fcShapeBtn, Mask, fcLabel,
   ppPrnabl, ppClass, ppCtrls, ppBands, ppCache, ppDB, ppDBPipe, ppDBBDE,
   ppComm, ppRelatv, ppProd, ppReport, Buttons, ppStrtch, ppSubRpt, IniFiles,
   IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, IdFTP, ppVar, jpeg,
  OleCtrls, SHDocVw,  idHTTP, idMultipartFormData, SIPSvcUTIL, uLkJSON,
  ppParameter; // SPP_201401_PRE

Type
   TFPrevioLiquidacion = Class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Panel5: TPanel;
      lblAsoApeNomDNI: TLabel;
      lblAsoDNI: TLabel;
      lblAsoDir: TLabel;
      lblUbigeoDir: TLabel;
      lblAsoCodMod: TLabel;
      lblCe: TLabel;
      lblUse: TLabel;
      lblUbigeoCe: TLabel;
      lblFecNom: TLabel;
      lblFecCes: TLabel;
      lblUltApo: TLabel;
      lblTotAnoApo: TLabel;
      lblNumResNom: TLabel;
      lblNumResCes: TLabel;
      dbgDetCalBen: TwwDBGrid;
      Panel4: TPanel;
      dbgDetDev: TwwDBGrid;
      Panel6: TPanel;
      dbgDetDes: TwwDBGrid;
      Panel7: TPanel;
      Panel8: TPanel;
      dbgForPag: TwwDBGrid;
      fcSalBen: TfcLabel;
      pprImprimePrevio: TppReport;
      ppHeaderBand1: TppHeaderBand;
      ppDetailBand1: TppDetailBand;
      //Inicio: SPP_201401_PRE
      // ppLabel1: TppLabel;
      // ppLabel2: TppLabel;
      // ppLabel3: TppLabel;
      //Fin: SPP_201401_PRE
      pplblLiqBen: TppLabel;
      pplfecbe: TppLabel;
      ppLine1: TppLine;
      pplAsoApeNomDni: TppLabel;
      pplAsoDni: TppLabel;
      pplZipDes: TppLabel;
      pplAsoDir: TppLabel;
      btnImprimePrevio: TBitBtn;
       ppLabel9: TppLabel;
      pplAsoCodMod: TppLabel;
      pplCentroEducativo: TppLabel;
      pplUse: TppLabel;
      pplasodstlabid: TppLabel;
      ppShape3: TppShape;
      ppLabel10: TppLabel;
      ppLabel11: TppLabel;
      ppLabel12: TppLabel;
      ppLabel13: TppLabel;
      ppLabel14: TppLabel;
      ppLabel15: TppLabel;
      ppLabel16: TppLabel;
      pplFecNom: TppLabel;
      pplFecCes: TppLabel;
      pplAnoApo: TppLabel;
      pplNumResNoM: TppLabel;
      pplNumResCes: TppLabel;
      pplUltApo: TppLabel;
      ppLabel17: TppLabel;
      BDEPDetCalLiq: TppBDEPipeline;
      ppDBText1: TppDBText;
      ppDBText2: TppDBText;
      ppLine2: TppLine;
      ppShape4: TppShape;
      ppShape6: TppShape;
      ppLine3: TppLine;
      ppShape9: TppShape;
      ppSummaryBand1: TppSummaryBand;
      ppShape5: TppShape;
      ppShape7: TppShape;
      ppShape8: TppShape;
      ppSRDevoluciones: TppSubReport;
      ppChildRDevolucion: TppChildReport;
      ppDetailBand2: TppDetailBand;
      BDEPDetDev: TppBDEPipeline;
      ppTitleBand1: TppTitleBand;
      ppLine4: TppLine;
      ppLabel19: TppLabel;
      ppShape10: TppShape;
      ppShape11: TppShape;
      ppDBText5: TppDBText;
      ppDBText6: TppDBText;
      ppSummaryBand2: TppSummaryBand;
      ppLine5: TppLine;
      ppLabel20: TppLabel;
      ppDBCalc2: TppDBCalc;
      ppShape12: TppShape;
      ppShape13: TppShape;
      ppShape14: TppShape;
      ppShape15: TppShape;
      BDEPDetDes: TppBDEPipeline;
      BDEPForPag: TppBDEPipeline;
      BDEPRetJud: TppBDEPipeline;
      BDEPObs: TppBDEPipeline;
      btnGeneraLiquidacion: TBitBtn;
      btncerrar: TBitBtn;
      pplAsodirLab: TppLabel;
      ppldesben: TppLabel;
      pnlvalida: TPanel;
      pnlasoapenomdni: TPanel;
      measoapenomdni: TMaskEdit;
      StaticText1: TStaticText;
      Label1: TLabel;
      pnlasodni: TPanel;
      measodni: TMaskEdit;
      Label2: TLabel;
      btnvalida: TBitBtn;
      btncerrarvalida: TBitBtn;
      pnldetalles: TPanel;
      btncerrargrid: TBitBtn;
      stmensaje: TStaticText;
      dbgDetalles: TwwDBGrid;
      ppLabel4: TppLabel;
      ImagAso: TppImage;
      ppLabel5: TppLabel;
      ppLabel34: TppLabel;
      pplasotelef: TppLabel;
      ppLabel6: TppLabel;
      SRObs: TppSubReport;
      ppChildReport4: TppChildReport;
      ppTitleBand5: TppTitleBand;
      ppLine10: TppLine;
      ppLabel27: TppLabel;
      ppShape35: TppShape;
      ppShape36: TppShape;
      ppDetailBand6: TppDetailBand;
      ppShape37: TppShape;
      ppDBText11: TppDBText;
      ppDBText12: TppDBText;
      ppShape38: TppShape;
      ppSummaryBand6: TppSummaryBand;
      ppLine12: TppLine;
      ppShape39: TppShape;
      ppShape40: TppShape;
      ppLabel29: TppLabel;
      // Inicio: HPC_201506_PRE
      // Componentes retirados por modificación de reporte
      // ppShape41: TppShape;
      // ppLine13: TppLine;
      // ppLabel30: TppLabel;
      // ppLine14: TppLine;
      // pplblUsuario: TppLabel;
      // Fin: HPC_201506_PRE
      ppSRRetJud: TppSubReport;
      ppChildReport3: TppChildReport;
      ppTitleBand4: TppTitleBand;
      ppShape29: TppShape;
      ppShape30: TppShape;
      ppDetailBand5: TppDetailBand;
      ppShape31: TppShape;
      ppDBText9: TppDBText;
      ppDBText10: TppDBText;
      ppShape32: TppShape;
      ppSummaryBand5: TppSummaryBand;
      ppLine11: TppLine;
      ppLabel28: TppLabel;
      ppDBCalc5: TppDBCalc;
      ppShape33: TppShape;
      ppShape34: TppShape;
      SRForPago: TppSubReport;
      ppChildReport2: TppChildReport;
      ppTitleBand3: TppTitleBand;
      ppLine8: TppLine;
      ppLabel23: TppLabel;
      ppShape22: TppShape;
      ppShape23: TppShape;
      ppDetailBand4: TppDetailBand;
      ppDBText7: TppDBText;
      ppDBText8: TppDBText;
      ppShape24: TppShape;
      ppShape25: TppShape;
      ppSummaryBand4: TppSummaryBand;
      ppLine9: TppLine;
      ppLabel24: TppLabel;
      ppDBCalc4: TppDBCalc;
      ppShape26: TppShape;
      ppShape27: TppShape;
      ppSRDescuentos: TppSubReport;
      ppChildReport1: TppChildReport;
      ppTitleBand2: TppTitleBand;
      ppLine6: TppLine;
      ppLabel21: TppLabel;
      ppShape16: TppShape;
      ppShape17: TppShape;
      ppDetailBand3: TppDetailBand;
      ppDBText3: TppDBText;
      ppDBText4: TppDBText;
      ppShape18: TppShape;
      ppShape19: TppShape;
      ppSummaryBand3: TppSummaryBand;
      ppLine7: TppLine;
      ppLabel22: TppLabel;
      ppDBCalc3: TppDBCalc;
      ppShape20: TppShape;
      ppShape21: TppShape;
      ppShape28: TppShape;
      ppLabel25: TppLabel;
      ppLabel26: TppLabel;
      pplSalDis: TppLabel;
      ppLabel7: TppLabel;
      ppLabel8: TppLabel;
      // Inicio: HPC_201506_PRE
      // Componentes añadidos por modificación de reporte
      // ppDBCalc6: TppDBCalc;
      // Fin: HPC_201506_PRE
      ppLabel18: TppLabel;
      ppLabel31: TppLabel;
      ppLabel32: TppLabel;
      ppLabel33: TppLabel;
      ppLabel35: TppLabel;
      IdFTP1: TIdFTP;
      pplimppor: TppLabel;
      ppSystemVariable1: TppSystemVariable;
      ppLabel37: TppLabel;
      // Inicio: SPP_201304_PRE - etiquetas del reporte de previo de liquidación (muestra el regimen de pensión)
      ppLabel36: TppLabel;
      pplregpen: TppLabel;
      pploriexp: TppLabel; // SPP_201306_PRE Veriable que muestra forma de origen del expediente
      ppImage1: TppImage; //  SPP_201401_PRE
      // Inicio HPC_201504_PRE : Descuentos por aplicaciones de CCI
      lblMsgCCI: TLabel; //  SPP_201401_PRE
      // fin HPC_201504_PRE : Descuentos por aplicaciones de CCI
      // Inicio: HPC_201506_PRE
      // Componentes añadidos por modificación de reporte
      ppTotbenAsi: TppLabel;
      ppLine15: TppLine;
//Inicio PRE_202201_HPC
//    ppImage3: TppImage;
//Fin PRE_202201_HPC
      // Inicio: HPC_201507_PRE
      // Se retira linea del diseño de reporte de hoja de liquidación
      // ppShape1: TppShape;
      // Fin: HPC_201507_PRE
      pplblUsuario: TppLabel;
      ppLabel104: TppLabel;
      ppLabel105: TppLabel;
      ppLine37: TppLine;
      ppLine16: TppLine;
      ppLabel3: TppLabel;
      ppLine17: TppLine;
      // Inicio: HPC_201507_PRE
      // Se añade linea del diseño de reporte de hoja de liquidación
      ppShape41: TppShape;
    btndocvirt: TBitBtn;
    // PRE_202302_HPC: Botón para librerar
    btnliberar: TBitBtn;
    // PRE_202404_HPC: Se añade botoón de validación del expediente
    btnvalidaliquidacion: TBitBtn;
    ImagenFoto: TImage;
    pnlpanelWeb: TPanel;
    WebBrowser1: TWebBrowser;
    StaticText2: TStaticText;
    btncerrardoc: TBitBtn;
    pprsincredito: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppLine13: TppLine;
    ppLabel61: TppLabel;
    ppLabel64: TppLabel;
    ppLabel65: TppLabel;
    ppLabel70: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppSystemVariable4: TppSystemVariable;
    ppLabel78: TppLabel;
    ppLabel79: TppLabel;
    ppLabel1: TppLabel;
    ppLabel81: TppLabel;
    ppLabel82: TppLabel;
    ppLabel2: TppLabel;
    ppLabel84: TppLabel;
    ppLabel85: TppLabel;
    pplusenom: TppLabel;
    pplesrcuecre: TppLabel;
    ppLine14: TppLine;
    ppLabel77: TppLabel;
    pplblTitulo1: TppLabel;
    pplblAnalista1: TppLabel;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppImage2: TppImage;
    ppDetailBand7: TppDetailBand;
    ppParameterList1: TppParameterList;
    ppRTodoCredito: TppReport;
    ppDetailBand8: TppDetailBand;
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
    ppDBText35: TppDBText;
    ppDBText36: TppDBText;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppDBText24: TppDBText;
    ppLine20: TppLine;
    ppLblTitulo: TppLabel;
    ppLabel30: TppLabel;
    ppLblCodMod: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    pplblTipCre: TppLabel;
    pplblNomGen: TppLabel;
    pplblNumPre: TppLabel;
    ppLabel41: TppLabel;
    pplblFecPre: TppLabel;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    pplblUse: TppLabel;
    pplblMonto: TppLabel;
    ppLabel44: TppLabel;
    pplblNumCuo: TppLabel;
    ppLabel45: TppLabel;
    pplblTipCli: TppLabel;
    ppLabel46: TppLabel;
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel49: TppLabel;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    ppShpImg: TppShape;
    ppImage3: TppImage;
    ppLabel55: TppLabel;
    ppLabel56: TppLabel;
    ppLabel57: TppLabel;
    ppLabel58: TppLabel;
    ppLblInt: TppLabel;
    ppLblFlat: TppLabel;
    ppLine21: TppLine;
    ppLabel59: TppLabel;
    ppLabel60: TppLabel;
    ppLblCuenta: TppLabel;
    ppLabel62: TppLabel;
    ppLabel63: TppLabel;
    ppLblOriOto: TppLabel;
    pplblRotulo: TppLabel;
    pplblRot02: TppLabel;
    ppLblTipDes: TppLabel;
    ppLblEstado: TppLabel;
    ppLblCuotas: TppLabel;
    ppLabel76: TppLabel;
    ppLabel71: TppLabel;
    ppLabel66: TppLabel;
    ppLabel67: TppLabel;
    ppLabel80: TppLabel;
    pplblTipCliOtorg: TppLabel;
    ppLabel86: TppLabel;
    ppLblDesgravamen: TppLabel;
    ppImage4: TppImage;
    ppLabel68: TppLabel;
    ppLabel69: TppLabel;
    ppLabel72: TppLabel;
    ppLabel73: TppLabel;
    ppLabel74: TppLabel;
    ppLabel75: TppLabel;
    ppLabel83: TppLabel;
    ppLabel87: TppLabel;
    ppLabel88: TppLabel;
    ppLabel89: TppLabel;
    ppLabel90: TppLabel;
    ppLabel91: TppLabel;
    ppLabel92: TppLabel;
    ppLabel93: TppLabel;
    ppLabel94: TppLabel;
    ppLabel95: TppLabel;
    ppLabel96: TppLabel;
    ppLabel97: TppLabel;
    ppLabel98: TppLabel;
    ppLabel99: TppLabel;
    ppLabel100: TppLabel;
    ppLabel101: TppLabel;
    ppLabel102: TppLabel;
    ppLabel103: TppLabel;
    ppLabel106: TppLabel;
    ppLNota2: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel107: TppLabel;
    ppLabel108: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel109: TppLabel;
    ppLabel110: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLine22: TppLine;
    ppLine23: TppLine;
    ppLabel111: TppLabel;
    ppLine24: TppLine;
    ppLine25: TppLine;
    ppLabel112: TppLabel;
    lblSalTot: TppLabel;
    ppLabel113: TppLabel;
    ppLabel114: TppLabel;
    ppLblCuoVen: TppLabel;
    pplblCuoPen: TppLabel;
    ppLabel115: TppLabel;
    pplblMonPag: TppLabel;
    ppLNota1: TppLabel;
    ppLine26: TppLine;
    ppLabel116: TppLabel;
    ppLabel117: TppLabel;
    ppLabel118: TppLabel;
    ppLabel119: TppLabel;
    ppLblUser: TppLabel;
    ppLblApro: TppLabel;
    ppLabel120: TppLabel;
    ppLabel121: TppLabel;
    lblVen: TppLabel;
    lblPen: TppLabel;
    lblTot: TppLabel;
    ppLabel122: TppLabel;
    ppLabel123: TppLabel;
    ppLabel124: TppLabel;
    ppLabel125: TppLabel;
    ppLabel126: TppLabel;
    ppLabel127: TppLabel;
    ppLabel128: TppLabel;
    ppLabel129: TppLabel;
    ppLabel130: TppLabel;
    ppLblCuoDif: TppLabel;
    lblDif: TppLabel;
    ppLabel131: TppLabel;
    pplblCuoProCob: TppLabel;
    ppLabel132: TppLabel;
    lblProCob: TppLabel;
    ppLabel133: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    ppDBCalc13: TppDBCalc;
    ppLabel134: TppLabel;
    ppParameterList2: TppParameterList;
    BDEPTodoCredito: TppBDEPipeline;
    btnGrabaCredito: TBitBtn;
    BitBtn1: TBitBtn;
    ppRepDetCob: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppLabel135: TppLabel;
    LblCodMod5: TppLabel;
    ppLabel136: TppLabel;
    ppLabel137: TppLabel;
    lblTipCre2: TppLabel;
    lblNomGen3: TppLabel;
    lblNumPre2: TppLabel;
    ppLabel138: TppLabel;
    lblFecPre2: TppLabel;
    ppLabel139: TppLabel;
    lblUse2: TppLabel;
    ppLabel140: TppLabel;
    ppLabel141: TppLabel;
    ppLabel142: TppLabel;
    ppLabel143: TppLabel;
    ppLabel144: TppLabel;
    ppLabel145: TppLabel;
    ppLabel146: TppLabel;
    ppLabel147: TppLabel;
    lblLugarGenera: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppLabel148: TppLabel;
    ppLabel149: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel150: TppLabel;
    ppLabel151: TppLabel;
    ppLabel152: TppLabel;
    ppLabel153: TppLabel;
    ppLabel154: TppLabel;
    ppSystemVariable8: TppSystemVariable;
    ppLabel155: TppLabel;
    ppShape2: TppShape;
    ppLabel156: TppLabel;
    ppLabel157: TppLabel;
    ppLabel158: TppLabel;
    ppLabel159: TppLabel;
    ppLabel160: TppLabel;
    ppLabel161: TppLabel;
    ppLabel162: TppLabel;
    ppLabel163: TppLabel;
    ppLabel164: TppLabel;
    ppLabel165: TppLabel;
    ppLabel166: TppLabel;
    ppLabel167: TppLabel;
    ppLabel168: TppLabel;
    ppLine27: TppLine;
    ppLine28: TppLine;
    ppLine29: TppLine;
    ppLine30: TppLine;
    ppLine31: TppLine;
    ppLine32: TppLine;
    ppLabel169: TppLabel;
    ppLabel170: TppLabel;
    ppLabel171: TppLabel;
    ppLabel172: TppLabel;
    ppLabel173: TppLabel;
    ppLabel174: TppLabel;
    ppLine33: TppLine;
    ppImage5: TppImage;
    ppDetailBand9: TppDetailBand;
    ppSubReport2: TppSubReport;
    ppChildReport5: TppChildReport;
    ppDetailBand10: TppDetailBand;
    ppDBText25: TppDBText;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppDBText28: TppDBText;
    ppDBText29: TppDBText;
    ppDBText30: TppDBText;
    ppLabel175: TppLabel;
    ppDBText31: TppDBText;
    ppDBText32: TppDBText;
    ppDBText33: TppDBText;
    ppDBText34: TppDBText;
    ppDBText37: TppDBText;
    ppDBText38: TppDBText;
    ppDBText39: TppDBText;
    ppDBText40: TppDBText;
    ppSummaryBand7: TppSummaryBand;
    ppShape1: TppShape;
    ppDBCalc14: TppDBCalc;
    ppDBCalc15: TppDBCalc;
    ppDBCalc16: TppDBCalc;
    ppLabel176: TppLabel;
    ppSummaryBand8: TppSummaryBand;
    ppSubReport1: TppSubReport;
    ppChildReport6: TppChildReport;
    ppTitleBand6: TppTitleBand;
    ppLabel177: TppLabel;
    ppDetailBand11: TppDetailBand;
    ppSummaryBand9: TppSummaryBand;
    ppShape42: TppShape;
    ppLabel178: TppLabel;
    ppLabel179: TppLabel;
    ppLabel180: TppLabel;
    ppLabel181: TppLabel;
    ppLabel182: TppLabel;
    ppLabel183: TppLabel;
    ppLine34: TppLine;
    ppLine35: TppLine;
    lblUser: TppLabel;
    ppldeufonsol: TppLabel;
    ppldevfonsol: TppLabel;
    pplsalfonsol: TppLabel;
    pplimpdevfscexc: TppLabel;
    pplexcdev: TppLabel;
    pplexcxdev: TppLabel;
    ppLine36: TppLine;
    ppParameterList3: TppParameterList;
    ppBDE1: TppBDEPipeline;
    btnVisualizarNavegador: TBitBtn;
      // Fin: HPC_201507_PRE
      // Fin: HPC_201506_PRE
      Procedure FormActivate(Sender: TObject);
      Procedure fcShapeBtn1Click(Sender: TObject);
      Procedure dbgDetDevDblClick(Sender: TObject);
      Procedure dbgDetDesDblClick(Sender: TObject);
      Procedure btnImprimePrevioClick(Sender: TObject);
      Procedure btnGeneraLiquidacionClick(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      Procedure btnvalidaClick(Sender: TObject);
      Procedure btncerrarvalidaClick(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      Procedure btncerrargridClick(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      procedure ppDBText12Print(Sender: TObject);  // SPP_201307_PRE
      // Inicio: HPC_201506_PRE
      // Procidimiento añadido para la impresión del reporte
      procedure ppLine15Print(Sender: TObject);
    procedure btndocvirtClick(Sender: TObject);
    // PRE_202302_HPC: Procedimiento para liberar bloqueo
    procedure btnliberarClick(Sender: TObject);
    // PRE_202404_HPC: Procedimiento para abrir la forma validación de expediente
    procedure btnvalidaliquidacionClick(Sender: TObject);
    procedure btncerrardocClick(Sender: TObject);
    procedure btnGrabaCreditoClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnVisualizarNavegadorClick(Sender: TObject);
    procedure ActualizarPreviewDocumentos();
    procedure btnVisualizarLiquiClick(Sender: TObject);
      // Fin: HPC_201506_PRE
   Private
   // Inicio: HPC_201809_PRE
   // Se retira procedimiento de borrar fotos
   // Procedure BorraFotos;
   // Fin: HPC_201809_PRE
    { Private declarations }
   Public
    { Public declarations }
   End;
Var
   FPrevioLiquidacion: TFPrevioLiquidacion;

Implementation
// Inicio: PRE_202404_HPC: Se añade unidad PRE226
// Uses PREDM, PRE241, PRE244, PRE229;
Uses PREDM, PRE241, PRE244, PRE229, PRE226, PRE309, CRE937;
// Fin: PRE_202404_HPC

{$R *.dfm}

Procedure TFPrevioLiquidacion.FormActivate(Sender: TObject);

Var
   xSql, xFectmp: String;
Begin
   // Inicio: PRE_202211_HPC
   // Visualización de botón para mostrar documentos de los expedientes virtuales.
   If DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
      btndocvirt.Enabled := True
   Else
   Begin
      btndocvirt.Enabled := False;
      btnVisualizarNavegador.Visible:=false;
      btndocvirt.Visible:=false;
   End;
   // Fin: PRE_202211_HPC
   pnldetalles.Visible := False;
   {
   xSql := 'SELECT SITCTA, ASONCTA, ASOTIPID, REGPENID, CODAFP, ASODESLAB, ASODIRLAB, ASODSTLABID, ASOID, ASOAPENOMDNI, ASOAPEPATDNI, ASOAPEMATDNI, ASONOMDNI, ASODNI, ZIPID, ASOCODMOD, ASOCODAUX, ASODESLAB, ASODSTLABID, USEID'
     + ',UPAGOID, UPROID, ASODIR, TIPDOCCOD, ASODOCNUM, ASOTELF1, IDIMAGE, ASOFRESNOM, ASORESNOM, ASOFRESCESE, ASORESCESE, AUTDESAPO, ASOAPECASDNI, AUTDESAPO, FECAUTDESAPO, ASOEMAIL FROM APO201 WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
   }
   DM1.Carga_cdsAsociado(DM1.cdsExpLiq.FieldByName('ASOID').AsString);  
   lblAsoApeNomDNI.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
   lblAsoDNI.Caption := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
   lblAsoDir.Caption := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
   If Length(Trim(DM1.cdsAsociado.FieldByName('ZIPID').AsString)) = 6 Then lblUbigeoDir.Caption := DM1.desubigeo(DM1.cdsAsociado.FieldByName('ZIPID').AsString);
   lblAsoCodMod.Caption := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
   lblCe.Caption := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
   If Length(Trim(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString)) = 6 Then lblUbigeoCe.Caption := DM1.desubigeo(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString);
   lblUse.Caption := DM1.desuse(DM1.cdsAsociado.FieldByName('USEID').AsString, DM1.cdsAsociado.FieldByName('UPAGOID').AsString, DM1.cdsAsociado.FieldByName('UPROID').AsString);
   lblFecNom.Caption := DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString;
   lblNumResNom.Caption := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
   lblFecCes.Caption := DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString;
   lblNumResCes.Caption := DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString;
   lblUltApo.Caption := DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString;
   xFectmp := '01/' + COPY(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString,6,2) + '/' + COPY(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString,1,4);
   xSql := 'SELECT LAST_DAY(' + QuotedStr(xFectmp) + ') FEC_FIN FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   lblTotAnoApo.Caption := DM1.tiempoTranscurrido(DM1.cdsQry.FieldByName('FEC_FIN').AsDateTime, DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsDateTime, '0');
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'O' Then pploriexp.Caption := 'ORIGEN : OFICIO INTERNO';
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'S' Then pploriexp.Caption := 'ORIGEN : SOLICITUD DEL BENEFICIARIO';
   If Copy(DM1.cdsCalLiq.FieldByName('DESC').AsString, 1, 9) = 'NO EXISTE' Then
      dbgDetCalBen.Font.Color := clRed;
   If DM1.xFlg = 'R' Then
   Begin
     DM1.cdsDetCalLiq.Append;
     DM1.cdsDetCalLiq.FieldByName('DESC').AsString := 'PAGO REALIZADO POR LIQUIDACION ANTERIOR (LIQUIDACION ' + DM1.cdsExpLiq.FieldByName('BENEFDES').AsString + ' Nº ' + DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
     DM1.cdsDetCalLiq.FieldByName('MONTO').AsFloat := DM1.montoliquidacionanterior -(DM1.montoliquidacionanterior*2);
     DM1.cdsDetCalLiq.Post;
     DM1.cdsCalLiq.Append;
     DM1.cdsCalLiq.FieldByName('DESC').AsString := 'LIQUIDACION ANTERIOR X ' + DM1.cdsExpLiq.FieldByName('BENEFDES').AsString + ' Nº ' + DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
     DM1.cdsCalLiq.FieldByName('MONTO').AsCurrency := DM1.montoliquidacionanterior -(DM1.montoliquidacionanterior*2);
     DM1.cdsCalLiq.FieldByName('TIPDES').AsString := 'LA';
     DM1.cdsCalLiq.Post;
     DM1.liquidacionbeneficio := DM1.liquidacionbeneficio +  DM1.montoliquidacionanterior -(DM1.montoliquidacionanterior*2);
   End;
   dbgDetCalBen.ColumnByName('DESC').FooterValue := 'TOTAL BENEFICIO ASIGNADO ' + DM1.cdsExpLiq.FieldByName('BENEFDES').AsString;
   dbgDetCalBen.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.liquidacionbeneficio);
   DM1.devoluciones(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
   TNumericField(DM1.cdsDetDev.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgDetDev.ColumnByName('DESC').FooterValue := 'TOTAL DEVOLUCIONES';
   dbgDetDev.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.montoDevolucion);
   DM1.descuentos(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
   // Inicio: HPC_201805_PRE
   // Se retira el registro de monto por liquidacion anterior para el caso de las
   // re-liquidaciones. Pasa al grupo de detalle de la liquidación.
   // If DM1.xFlg = 'R' Then
   // Begin
   //    DM1.cdsDetDes.Append;
   //    DM1.cdsDetDes.FieldByName('DESC').AsString := 'PAGO REALIZADO POR LIQUIDACION ANTERIOR (LIQUIDACION ' + DM1.cdsExpLiq.FieldByName('BENEFDES').AsString + ' Nº ' + DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   //    DM1.cdsDetDes.FieldByName('MONTO').AsFloat := DM1.montoliquidacionanterior;
   //    DM1.montoDescuento := DM1.montoDescuento + DM1.cdsDetDes.FieldByName('MONTO').AsFloat;
   //    DM1.cdsDetDes.Post;
   // End;
   // Fin: HPC_201805_PRE

   DM1.totalMontoDescuento := 0;
   DM1.cdsDetDes.First;
   While Not DM1.cdsDetDes.Eof Do
   Begin
      DM1.totalMontoDescuento := DM1.totalMontoDescuento + DM1.cdsDetDes.FieldByName('MONTO').AsFloat;
      DM1.cdsDetDes.Next;
   End;
   TNumericField(DM1.cdsDetDes.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgDetDes.ColumnByName('DESC').FooterValue := 'TOTAL DESCUENTOS';
   dbgDetDes.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.totalMontoDescuento);
   If (DM1.liquidacionbeneficio + DM1.montoDevolucion - DM1.totalMontoDescuento)>0 then
      fcSalBen.Caption := FloatToStrF((DM1.liquidacionbeneficio + DM1.montoDevolucion - DM1.totalMontoDescuento - DM1.montoTransferencia), ffNumber, 10, 2)
   Else
      fcSalBen.Caption := '0.00';
   // Inicio: HPC_201802_PRE
   // Nueva presentación del grupo de formas de pago
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'S' Then
   Begin
      // Formas de Pago
      DM1.formadepago(DM1.cdsExpLiq.FieldByname('ASOID').AsString);
      DM1.totalMontoFormadePago := 0;
      DM1.cdsForPag.First;
      While Not DM1.cdsForPag.Eof Do
      Begin
         DM1.totalMontoFormadePago := DM1.totalMontoFormadePago + DM1.cdsForPag.FieldByName('MONTO').AsFloat;
         DM1.cdsForPag.Next;
      End;
      TNumericField(DM1.cdsForPag.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
      dbgForPag.ColumnByName('DESC').FooterValue := 'TOTAL PAGOS';
      dbgForPag.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.totalMontoFormadePago);
   End
   Else
   Begin
      If DM1.cdsForPag.RecordCount = 0 Then
      Begin
         DM1.cdsForPag.Append;
         DM1.cdsForPag.FieldByName('DESC').AsString := 'Sin información de desembolso';
         DM1.cdsForPag.Post;
      End;
   End;
   // Fin: HPC_201802_PRE
   // Observaciones
   DM1.observaciones(DM1.cdsExpLiq.FieldByname('ASOID').AsString);
   If DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
   Begin
     ActualizarPreviewDocumentos();
   End;
   btncerrardoc.Visible:=false;
   btnGrabaCredito.Visible:=false;
   BitBtn1.Visible:=false;
End;

Procedure TFPrevioLiquidacion.fcShapeBtn1Click(Sender: TObject);
Begin
   pnldetalles.Visible := False;
End;

Procedure TFPrevioLiquidacion.dbgDetDevDblClick(Sender: TObject);
Begin
   If Copy(DM1.cdsDetDev.FieldByName('DESC').AsString, 1, 3) = 'DEV' Then
   Begin
      DM1.montoDevolucion := 0;
      DM1.cdsDevApo.First;
      While Not DM1.cdsDevApo.Eof Do
      Begin
         DM1.montoDevolucion := DM1.montoDevolucion + DM1.cdsDevApo.FieldByname('MONTO').AsFloat;
         DM1.cdsDevApo.Next;
      End;
      stmensaje.Caption := 'MONTO DE DEVOLUCION DE APORTES';
      pnldetalles.Visible := True;
      pnldetalles.Top := 232;
      pnldetalles.Left := 112;
      dbgDetalles.DataSource := DM1.dsDevApo;
      dbgDetalles.Selected.Clear;
      dbgDetalles.Selected.Add('TRANSANO'#9'11'#9'Año del~Aporte'#9#9);
      dbgDetalles.Selected.Add('TRANSMES'#9'11'#9'Mes del~Aporte'#9#9);
      dbgDetalles.Selected.Add('MONTO'#9'11'#9'Monto del~Aporte'#9#9);
      dbgDetalles.ApplySelected;
      TNumericField(DM1.cdsDevApo.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
      dbgDetalles.DataSource := DM1.dsDevApo;
      dbgDetalles.ColumnByName('TRANSMES').FooterValue := 'TOTAL';
      dbgDetalles.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.montoDevolucion);
   End;
End;

Procedure TFPrevioLiquidacion.dbgDetDesDblClick(Sender: TObject);
Var
   xSql: String;
   creamort, creinteres, creflat, cremtocob: Double;
   credesgra, cuodes : Double;
Begin
   If Copy(DM1.cdsDetDes.FieldByName('DESC').AsString, 1, 3) = 'NIV' Then
   Begin
      DM1.montoNivApo := 0;
      DM1.cdsNivApo.First;
      While Not DM1.cdsNivApo.Eof Do
      Begin
         DM1.montoNivApo := DM1.montoNivApo + DM1.cdsNivApo.FieldByName('MONTO').AsFloat;
         DM1.cdsNivApo.Next;
      End;
      stmensaje.Caption := 'MONTO DE NIVELACION DE APORTES';
      pnldetalles.Visible := True;
      pnldetalles.Top := 232;
      pnldetalles.Left := 112;
      dbgDetalles.DataSource := DM1.dsNivApo;
      dbgDetalles.Selected.Clear;
      dbgDetalles.Selected.Add('TRANSANO'#9'11'#9'Año del~Aporte'#9#9);
      dbgDetalles.Selected.Add('TRANSMES'#9'11'#9'Mes del~Aporte'#9#9);
      dbgDetalles.Selected.Add('MONTO'#9'11'#9'Monto del~Aporte'#9#9);
      dbgDetalles.ApplySelected;
      TNumericField(DM1.cdsNivApo.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
      dbgDetalles.ColumnByName('TRANSMES').FooterValue := 'TOTAL';
      dbgDetalles.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.montoNivApo);
   End;
   // Para Datagrid pago de cuotas. Se añade la columna MONCOBDESGRAV
   If Copy(DM1.cdsDetDes.FieldByName('CREDID').AsString, 1, 3) <> '' Then
   Begin
      xSql := 'SELECT 0 CRECUOTA, 0 CREAMORT, 0 CREFLAT, 0 CREINTERES, 0 CREMTOCOB, 0 MONCOBDESGRAV FROM DUAL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.cdsQry.EmptyDataSet;
      dbgDetalles.Selected.Clear;
      dbgDetalles.Selected.Add('CRECUOTA'#9'11'#9'Cuota~Cobrada'#9#9);
      dbgDetalles.Selected.Add('CREAMORT'#9'11'#9'Amortización~Cobrada'#9#9);
      dbgDetalles.Selected.Add('CREINTERES'#9'11'#9'Interes~Cobrado'#9#9);
      dbgDetalles.Selected.Add('MONCOBDESGRAV'#9'11'#9'Desgravamen~Cobrado'#9#9);
      dbgDetalles.Selected.Add('CREFLAT'#9'11'#9'Flat~Cobrado'#9#9);
      dbgDetalles.Selected.Add('CREMTOCOB'#9'11'#9'Monto~Cobrado'#9#9);
      dbgDetalles.ApplySelected;
      TNumericField(DM1.cdsQry.FieldByName('CRECUOTA')).DisplayFormat := '###';
      TNumericField(DM1.cdsQry.FieldByName('CREAMORT')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('CREINTERES')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('MONCOBDESGRAV')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('CREFLAT')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('CREMTOCOB')).DisplayFormat := '###,###,##0.00';
      dbgDetalles.DataSource := DM1.dsQry;
      creamort := 0;
      creinteres := 0;
      creflat := 0;
      cremtocob := 0;
      credesgra := 0;
      DM1.cdsCalCuo.First;
      While Not DM1.cdsCalCuo.Eof Do
      Begin
         If DM1.cdsCalCuo.FieldByName('CREDID').AsString = DM1.cdsDetDes.FieldByName('CREDID').AsString Then
         Begin
            DM1.cdsQry.Append;
            DM1.cdsQry.FieldByName('CRECUOTA').AsString     := DM1.cdsCalCuo.FieldByName('CRECUOTA').AsString;
            DM1.cdsQry.FieldByName('CREFLAT').AsFloat       := DM1.cdsCalCuo.FieldByName('CREFLAT').AsFloat;
            DM1.cdsQry.FieldByName('MONCOBDESGRAV').AsFloat := DM1.cdsCalCuo.FieldByName('MONCOBDESGRAV').AsFloat;
            DM1.cdsQry.FieldByName('CREINTERES').AsFloat    := DM1.cdsCalCuo.FieldByName('CREINTERES').AsFloat;
            DM1.cdsQry.FieldByName('CREAMORT').AsFloat      := DM1.cdsCalCuo.FieldByName('CREAMORT').AsFloat;
            DM1.cdsQry.FieldByName('CREMTOCOB').AsFloat     := DM1.cdsCalCuo.FieldByName('CREMTO').AsFloat;
            DM1.cdsQry.Post;
            creamort := creamort     + DM1.cdsQry.FieldByName('CREAMORT').AsFloat;
            creinteres := creinteres + DM1.cdsQry.FieldByName('CREINTERES').AsFloat;
            creflat := creflat       + DM1.cdsQry.FieldByName('CREFLAT').AsFloat;
            credesgra := credesgra   + DM1.cdsQry.FieldByName('MONCOBDESGRAV').AsFloat;
            cremtocob := cremtocob   + DM1.cdsQry.FieldByName('CREMTOCOB').AsFloat;
         End;
         DM1.cdsCalCuo.Next;
      End;
      dbgDetalles.ColumnByName('CRECUOTA').FooterValue := 'TOTAL';
      dbgDetalles.ColumnByName('CREAMORT').FooterValue := FormatFloat('###,###.#0', creamort);
      dbgDetalles.ColumnByName('CREINTERES').FooterValue := FormatFloat('###,###.#0', creinteres);
      dbgDetalles.ColumnByName('CREFLAT').FooterValue := FormatFloat('###,###.#0', creflat);
      dbgDetalles.ColumnByName('MONCOBDESGRAV').FooterValue := FormatFloat('###,###.#0', credesgra);
      dbgDetalles.ColumnByName('CREMTOCOB').FooterValue := FormatFloat('###,###.#0', cremtocob);
      stmensaje.Caption := 'CUOTAS DE CREDITOS PAGADAS POR BENEFICIOS';
      pnldetalles.Visible := True;
   End;
End;

Procedure TFPrevioLiquidacion.btnImprimePrevioClick(Sender: TObject);
Var
   xSql: String;
   // Inicio: HPC_201506_PRE
   // Variable para contabilizar el total de la cuenta individual
   xnTotCtaInd: Double;
   PictureFoto: TPicture;   
   // Fin: HPC_201506_PRE
Begin
   // dm1.CargaImagenes(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
   // ImagAso.Picture.Assign(DM1.Jpg);
   DM1.CargaRENIEC(DM1.cdsAsociado.FieldByName('ASODNI').AsString, '000437');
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
   PictureFoto := TPicture.Create;
   PictureFoto.Graphic := ImagenFoto.Picture.Graphic;
   ImagAso.Picture.Assign(PictureFoto);
   pplblLiqBen.Caption := 'EXPEDIENTE DE BENEFICIO Nº ' + Copy(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString, 5, 7);
   pplfecbe.Caption := 'FECHA : ' + DateToStr(DM1.cdsExpLiq.FieldByName('FREG').AsDateTime);
   ppldesben.Caption := DM1.DevuelveValor('TGE186', 'BENEFDES', 'TIPBENEF', DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString);
   // Inicio: HPC_201506_PRE
   // Realiza sumatoria para encontrar el total de la cuenta individual
   DM1.cdsCalLiq.First;
   xnTotCtaInd := 0;
   While Not DM1.cdsCalLiq.Eof Do
   Begin
      If DM1.cdsCalLiq.FieldByName('TIPDES').AsString <> 'TC' Then
         xnTotCtaInd := xnTotCtaInd + DM1.cdsCalLiq.FieldByName('MONTO').AsCurrency;
      DM1.cdsCalLiq.Next;
   End;
   ppTotbenAsi.Caption := FloatToStrF(xnTotCtaInd,ffNumber,7,2);
   DM1.cdsCalLiq.First;
   // Fin: HPC_201506_PRE

   // Inicio: SPP_201307_PRE
   If (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '01') And (DM1.cdsExpLiq.FieldByName('PVSTIPRET').AsString = '1')  Then
      ppldesben.Caption := ppldesben.Caption + ' (INVALIDEZ TEMPORAL-PARCIAL)';
   // Fin: SPP_201307_PRE
   pplAsoApeNomDni.Caption := DM1.cdsAsociado.FieldByname('ASOAPENOMDNI').AsString;
   pplAsoDni.Caption := DM1.cdsAsociado.FieldByname('ASODNI').AsString;
   pplAsoDir.Caption := DM1.cdsAsociado.FieldByname('ASODIR').AsString;
   pplZipDes.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 2)) + '/'
      + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 4)) + '/'
      + DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString);
   pplAsoCodMod.Caption := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
   // Inicio: SPP_201304_PRE - Se actualiza etiqueta de regimen de pensión en la hoja de reporte "previo de liquidación"
   pplregpen.Caption := DM1.DevuelveValor('APO105', 'REGPENABR', 'REGPENID', Copy(DM1.cdsAsociado.FieldByName('REGPENID').AsString,1,2));
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03' Then
   Begin
      // Inicio: SPP_201306_PRE
      // xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A''';
      xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A'''
      +' AND SUBSTR(PROV,4,2) = '+QuotedStr(DM1.cdsAsociado.FieldByName('CODAFP').AsString);
      // Fin: SPP_201306_PRE
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      pplregpen.Caption := pplregpen.Caption + ' - ' + DM1.cdsQry.FieldByName('DESAFP').AsString;
   End;
   // Fin: SPP_201304_PRE
   pplasotelef.Caption := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
   pplCentroEducativo.Caption := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
   pplAsodirLab.Caption := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
   pplasodstlabid.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString, 1, 2)) + '/'
      + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString, 1, 4)) + '/'
      + DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString);
   xSql := 'SELECT USENOM FROM APO101 WHERE USEID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('USEID').AsString)
      + ' AND UPAGOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString) + ' AND UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   // Inicio: HPC_201506_PRE
   // Se modifica la etiqueta que decia U.S.E. por UGEL
   // pplUse.Caption := 'U.S.E. : ' + DM1.cdsQry.FieldByName('USENOM').AsString;
   pplUse.Caption := 'UGEL. : ' + DM1.cdsQry.FieldByName('USENOM').AsString;
   // Fin: HPC_201506_PRE
   If DM1.xFlg = 'R' Then
   Begin
      pplFecNom.Caption := DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString;
      pplFecCes.Caption := DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString;
      pplNumResNoM.Caption := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
      pplNumResCes.Caption := DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString;
      pplAnoApo.Caption := lblTotAnoApo.Caption;
   End
   Else
   Begin
      pplFecNom.Caption := DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString;
      pplFecCes.Caption := DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString;
      pplNumResNoM.Caption := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
      pplNumResCes.Caption := DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString;
      pplAnoApo.Caption := lblTotAnoApo.Caption;
   End;
   pplUltApo.Caption := DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString;
   pplSalDis.Caption := fcSalBen.Caption;
   pplblUsuario.Caption := UpperCase(DM1.DevuelveValor('SEGURIDAD.M_USUARIO', 'NOMBRE_COMPLETO', 'ID_USUARIO', DM1.wUsuario));
   pplimppor.Caption := 'IMPRESO POR : ' + UpperCase(DM1.DevuelveValor('SEGURIDAD.M_USUARIO', 'NOMBRE_COMPLETO', 'ID_USUARIO', DM1.wUsuario));
   pprImprimePrevio.Print;
   pprImprimePrevio.Stop;
End;

Procedure TFPrevioLiquidacion.btnGeneraLiquidacionClick(Sender: TObject);
Var
   xSql:String;
Begin
   If (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '03') Then
   Begin
       xSql := 'SELECT B.ESTAPRDES '
       +' FROM ASO_FAC_GES_CAB A, ASO_FAC_GES_DET B '
       +' WHERE A.NUMMEM = '+QuotedStr('EXP'+DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
       +'  AND A.IDEGESFAL = B.IDEGESFAL '
       +'  AND B.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
       +'  AND  B.ESTAPRDES <>''CERRADO'' '
       +' UNION ALL '
       +'SELECT C.ESTAPRDES '
       +'FROM ASO_FAC_GES_CAB A, ASO_FAC_GES_DET B, ASO_FAC_GES_DET_CRE C '
       +' WHERE  A.NUMMEM = '+QuotedStr('EXP'+DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
       +' AND  A.IDEGESFAL = B.IDEGESFAL '
       +' AND  B.ASOID     = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
       +' AND  B.ESTAPRDES =''CERRADO''  '
       +' AND  B.IDEGESFAL = C.IDEGESFAL '
       +' AND  B.ASOID     = C.ASOID ';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If (DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'POR APLICAR') and (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString <> '0895') Then
      Begin
         MessageDlg('Se necesita que el Equipo de Cobranzas, realice la Evaluación para la Aplicación del Fondo de Desgravamen sobre el asociado, sin ello, no se prodrá realizar la liquidación.', mtCustom, [mbOk], 0);
         Exit;
      End;
   End;

   If DM1.montoDiferencial < 0 Then
   Begin
     MessageDlg('Forma de cálculo no definida para monto diferencial negativo'+chr(13)
               +'                   << Bloqueo Temporal >>                   ', mtCustom, [mbOk], 0);
     Exit;
   End;

   If DM1.liquidacionbeneficio = 0 Then
   Begin
      Beep;
      MessageDlg('No existe monto asignado a esta liquidación', mtInformation, [mbOk], 0);
      Exit;
   End;
   // Inicio: PRE_202404_HPC, Se chequea si fue validado antes de liquidar.
   If Trim(DM1.cdsExpLiq.FieldByName('USR_VALI_LIQUID').AsString) = '' Then
   Begin
      MessageDlg('Debe primero validar el proceso de la liquidación.', mtInformation, [mbOk], 0);
      Exit;
   End;
   // Fin: PRE_202404_HPC
   pnlvalida.Visible := true;
   pnlvalida.Left := 152;
   pnlvalida.Top := 192;
   measoapenomdni.SetFocus;
End;

Procedure TFPrevioLiquidacion.btncerrarClick(Sender: TObject);
Var xSql:String;
Begin
   xSql := 'Begin'
   +' SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
   +quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + ');'
   +' End;';
   DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
   FPrevioLiquidacion.Close;
End;

Procedure TFPrevioLiquidacion.btnvalidaClick(Sender: TObject);
Var
   // Inicio: PRE_202302_HPC
   // Variable para capturar año actual
   // xSql, xinicio, xfinal: String;
   xSql, xinicio, xfinal: String;
   // Fin: PRE_202302_HPC
   xcodseg, xReg, xApo201log,NombrePDF,vnrocta:String;
   montofondo:Double;
Begin
   //Primero validar el DNI y el apellido y nombre
   xSql := 'SELECT ASODNI, ASOAPENOMDNI FROM PVS301 WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString) + ' AND PVSEXPNRO = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If Trim(DM1.cdsQry.FieldByName('ASODNI').AsString) <> Trim(measodni.Text) Then
   Begin
      Beep;
      MessageDlg('DNI del asociado mal ingresada', mtInformation, [mbOk], 0);
      Exit;
   End;
   If Trim(DM1.cdsQry.FieldByName('ASOAPENOMDNI').AsString) <> Trim(measoapenomdni.Text) Then
   Begin
      Beep;
      MessageDlg('Apellidos y nombres mal ingresado', mtInformation, [mbOk], 0);
      Exit;
   End;
   //Valida si tiene cuotas bloqueadas
   If DM1.Bloqueados(DM1.cdsExpLiq.FieldByName('ASOID').AsString) Then
   Begin
      Beep;
      MessageDlg('Asociado posee crédito con al menos una cuota Bloqueada', mtInformation, [mbOk], 0);
      Exit;
   End;
   //Genera la liquidación
   If MessageDlg('¿ Seguro de crear la Liquidación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      //-------------------------
      //--- Inicio de Transacción
      //-------------------------
      // HPC_202501_PRE: Se activa el proceso de grabación de transacciones
      xSql := 'SELECT DB2ADMIN.FN_GENNUMLIQ NUMLIQ FROM DUAL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.numeroLiquidacion := DM1.cdsQry.FieldByName('NUMLIQ').AsString;
      DM1.DCOM1.AppServer.SOLStartTransaction;
      Try
         pnlvalida.Visible := False;
         DM1.cntanomm := Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2);
         // Hallando numero de liquidación
         //rmz DM1.numeroLiquidacion := DM1.Gennumliq;
         // Inicio: PRE_202211_HPC
         // Se controla la cancelación automatica de FPD para casos COVID-19 entre las fecha 16/03/2020 y 30/04/2022.
         If ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString = '0895') And
            ((DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime >= StrToDate('16/03/2020')) And (DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime <= StrToDate('30/04/2022')))) Then
         Begin
            xSql := 'SELECT ASOID,IDEGESFAL FROM ASO_FAC_GES_DET WHERE ASOID='+QuotedStr(DM1.cdsAsociado.fieldbyname('ASOID').asstring)+' AND ESTADO=''02'' AND ESTAPRDES=''POR APLICAR'' ';
            DM1.cdsQry.Close;
            DM1.cdsQry.DataRequest(xSql);
            DM1.cdsQry.Open;
            If DM1.cdsQry.RecordCount>0 Then
            Begin
               xSql :=
                  '   DECLARE '
                  + '    XSCORRELATIVO VARCHAR2(10);  '
                  + ' BEGIN '
                  + '    XSCORRELATIVO := FC_COB_FDD_GET_CORRELATIVO; '
                  + '    SP_COB_FDD_APLICAR(XSCORRELATIVO, ' + QuotedStr(DM1.wUsuario)
                  + ',' + QuotedStr(DM1.cdsAsociado.fieldbyname('ASOID').asstring)
                  + ',' + QuotedStr(DM1.cdsQry.fieldbyname('IDEGESFAL').asstring)
                  + ',' + QuotedStr(DM1.xOfiDes)
                  + ',' + QuotedStr('FALLECIMIENTO COVID')
                  +', ''N'''
                  + ',' + QuotedStr(DM1.numeroLiquidacion)
                  + ');'
                  + '    UPDATE ASO_FAC_GES_DET '
                  + '       SET ESTAPRDES = ''APLICADO'' '
                  + '          ,USUAPRDES = ' + QuotedStr(DM1.wUsuario)
                  + '          ,FECAPRDES = SYSDATE '
                  + '          ,SUSAPRDES = '+QuotedStr('LIQ Nº ')+QuotedStr(DM1.numeroLiquidacion)+ QuotedStr(' - ') + QuotedStr('FALLECIMIENTO COVID')
                  + '          ,CORRELATIVO = XSCORRELATIVO '
                  + '     WHERE IDEGESFAL = ' + QuotedStr(DM1.cdsQry.fieldbyname('IDEGESFAL').AsString)
                  + '       AND ASOID = ' + QuotedStr(DM1.cdsAsociado.fieldbyname('ASOID').asstring) + ';'
                  // Inicio: PRE_202211_HPC
                  // Se retira COMMIT;
                  //  + '    COMMIT; '
                  // Fin: PRE_202211_HPC
                  + ' END;';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               DM1.cdsQry.Close;
               DM1.cdsObs.Append;
               DM1.cdsObs.FieldByName('DESC').AsString := 'DEUDA SE APLICÓ CON EL FONDO DE PROTECCION DESGRAVAMEN';
               DM1.cdsObs.FieldByName('GRABAR').AsString := 'S';
               DM1.cdsObs.Post;
            End;
         End
         Else
         Begin
            If ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString='02') And ((DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString<>'0895'))) Then
            Begin
               // Inicio: PRE_202212_HPC
               // Se modifica la busqueda del estado de  gestión de fallecidos
               // xSql := 'SELECT ASOID,IDEGESFAL, ESTAPRDES FROM ASO_FAC_GES_DET WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.fieldbyname('ASOID').asstring)+' AND ESTADO = ''02''';
               xSql := 'SELECT B.ESTAPRDES FROM ASO_FAC_GES_CAB A, ASO_FAC_GES_DET B'
               +' WHERE A.NUMMEM = '+QuotedStr('EXP'+DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
               +' AND A.IDEGESFAL = B.IDEGESFAL'
               +' AND B.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
               +' AND B.ESTAPRDES <>''CERRADO'''
               +' UNION ALL'
               +' SELECT C.ESTAPRDES'
               +' FROM ASO_FAC_GES_CAB A, ASO_FAC_GES_DET B, ASO_FAC_GES_DET_CRE C'
               +' WHERE A.NUMMEM = '+QuotedStr('EXP'+DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
               +' AND A.IDEGESFAL = B.IDEGESFAL'
               +' AND B.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
               +' AND B.ESTAPRDES = ''CERRADO'''
               +' AND B.IDEGESFAL = C.IDEGESFAL'
               +' AND B.ASOID = C.ASOID';
               // Fin: PRE_202212_HPC
               DM1.cdsQry.Close;
               DM1.cdsQry.DataRequest(xSql);
               DM1.cdsQry.Open;
               If DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'NO APLICA' Then
               Begin
                  DM1.cdsObs.Append;
                  DM1.cdsObs.FieldByName('DESC').AsString := 'DEUDA NO APLICA AL FONDO DE PROTECCION DESGRAVAMEN';
                  DM1.cdsObs.FieldByName('GRABAR').AsString := 'S';
                  DM1.cdsObs.Post;
               End;
               If DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'APLICADO' Then
               Begin
                  DM1.cdsObs.Append;
                  DM1.cdsObs.FieldByName('DESC').AsString := 'DEUDA SE APLICÓ CON EL FONDO DE PROTECCION DESGRAVAMEN';
                  DM1.cdsObs.FieldByName('GRABAR').AsString := 'S';
                  DM1.cdsObs.Post;
               End;
            End;
         End;
         DM1.Grabadevoluciones(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         If (((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString = '0895') And
             ((DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime < StrToDate('16/03/2020')) Or (DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime > StrToDate('30/04/2022'))))
            Or ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString <> '0895'))
            Or (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString <> '02')) Then
         BEGIN
            DM1.Grabanivelaciones(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            DM1.Grabacreditos(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         END;
         // Fin: PRE_202211_HPC
         montofondo := 0;
         DM1.cdsFonSol.First;
         While Not DM1.cdsFonSol.Eof Do
         Begin
            montofondo := montofondo  + DM1.cdsFonSol.FieldByName('IMP_COB_FSC').AsFloat;
            DM1.cdsFonSol.Next;
         End;
         If (((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString = '0895') And
            ((DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime < StrToDate('16/03/2020')) Or (DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime > StrToDate('30/04/2022'))))
            Or ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString <> '0895'))
            Or (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString <> '02')) Then
         BEGIN
            DM1.GrabaFondoSolidario(DM1.cdsAsociado.FieldByName('ASOID').AsString,montofondo);
         END;
         DM1.Grabaretencion(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.Grabafamiliares(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.Grabacartasdesignacion(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.Grabadetalleliquidacion(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.Grabacabeceraliquidacion(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.Grabasolicitudliquidacion(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.BackupCtaInd;
         DM1.BackupNivDev;
         xinicio := Copy(DateToStr(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsDateTime), 4, 2);
         xfinal := Copy(DateToStr(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsDateTime), 4, 2);
         DM1.actualizaaportes(DM1.cdsAsociado.FieldByName('ASOID').AsString, DM1.numeroLiquidacion, DateToStr(DM1.FechaSys), xinicio, xfinal, 'G');
         DM1.actualizalibretasdeahorro(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.actualiza_aso_resolucion;
         xSql := 'UPDATE PVS306 A SET A.MONLIQBEN = (SELECT SUM(NVL(B.PVSLMONTO,0)) FROM PVS307 B WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + '  AND A.PVSLBENNR = B.PVSLBENNR'
         + ' AND B.PVSLAGRID = ''DET'' AND B.TIPDES IN (''FA'',''FI'',''FB'', ''MD'',''BR'',''BF'',''BI'', ''LA'')) WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS306 A SET A.MONDES = (SELECT SUM(NVL(B.PVSLMONTO,0)) FROM PVS307 B WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + '  AND A.PVSLBENNR = B.PVSLBENNR'
         + ' AND B.PVSLAGRID = ''DSC'' AND TRIM(B.TIPDES) <> ''J'') WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS306 A SET A.MONDEV = (SELECT SUM(NVL(B.PVSLMONTO,0)) FROM PVS307 B WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + '  AND A.PVSLBENNR = B.PVSLBENNR'
         + ' AND B.PVSLAGRID = ''DEV'') WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS306 A SET A.MONPAG = (SELECT SUM(NVL(B.PVSLMONTO,0)) FROM PVS307 B WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + '  AND A.PVSLBENNR = B.PVSLBENNR'
         + ' AND B.PVSLAGRID IN  (''FPG'', ''RET'')) WHERE A.PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         // Inicio: PRE_202404_HPC
         // Se inserta procedimiento para guardar cambios del apo201 en la tabla apo201_log
         xSql := 'UPDATE DB2ADMIN.APO201 SET ASOTIPID = ''CE'', ASOSITID = ''CE'' WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
         QuotedStr(xSql)+','+
         QuotedStr(DM1.wUsuario)+','+
         QuotedStr('PRE')
         +', ''N'' ); END;';
         DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
         // Fin: PRE_202404_HPC
         // SE ACTUALIZA EL CAMPO DE FALLECIDO EN MAESTRO SI LIQ ES POR FALLECIMIENTO
         If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString='02' then
         Begin
            // Inicio: PRE_202404_HPC
            // Se inserta procedimiento para guardar cambios del apo201 en la tabla apo201_log
            xSQL := 'UPDATE DB2ADMIN.APO201 SET FALLECIDO = ''S'', TIPO_FALL_ID = ''X LIQ.FALL'' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
            QuotedStr(xSQL)+','+
            QuotedStr(DM1.wUsuario)+','+
            QuotedStr('PRE')
            +', ''N'' ); END;';
            DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
            // Fin: PRE_202404_HPC
         End;
         If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString='03' then
         Begin
            // Inicio: PRE_202404_HPC
            // Se inserta procedimiento para guardar cambios del apo201 en la tabla apo201_log
            xSQL := 'UPDATE DB2ADMIN.APO201 SET INVALIDEZ = ''S'', TIPO_INVA_ID = ''X LIQ.INVA'' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
            QuotedStr(xSQL)+','+
            QuotedStr(DM1.wUsuario)+','+
            QuotedStr('PRE')
            +', ''N'' ); END;';
            DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
            // Fin: PRE_202404_HPC
         End;
         xSQL:='Update COB_APLI_CCI_DET '
         +   'SET NUMLIQBEN = '+QuotedStr( DM1.numeroLiquidacion )
         + 'where ASOID='+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' and NUMLIQBEN is null';
         DM1.DCOM1.AppServer.EjecutaSQL(xSQL);

         //RMZ
         vnrocta:='';
         If Length(trim(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString))>0 Then
                vnrocta:= DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString
          Else  vnrocta:= DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
          xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''5'',NROCTA='+QuotedStr(vnrocta)+' WHERE CODSOL = '+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
         //FIN
         //rmz DM1.DCOM1.AppServer.SOLCommit;

         DM1.DCOM1.AppServer.SOLCommit;

      Except
         MessageDlg('Error al intentar actualizar la Base de datos', mtInformation, [mbOk], 0);
         //rmz DM1.DCOM1.AppServer.SOLRollBack;
         DM1.DCOM1.AppServer.SOLRollBack;
         btnGeneraLiquidacion.Enabled := False;
         DM1.xSgr := 'G';
         btncerrar.OnClick(btncerrar);
         Exit;
      End;
      // rmz xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      //  DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      // Se Retira registro de tabla que controla los asociado que estan siendo actualizados por un usuario.
      xSql := 'DELETE FROM SIOPRE.SIO_SOLICITUD_BENEFI_CONTROL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND ASODNI = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASODNI').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      //----------------------
      //--- Fin de Transacción
      //----------------------
      // HPC_202501_PRE: Fin

      // Inicio: PRE_202404_HPC - Añade historial de seguimiento para las reliquidaciones
      If DM1.xFlg = 'R' Then
      Begin
         xcodseg := DM1.CodigoSeguimiento(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
         +', ''03'', ''11'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End
      Else
      Begin
         xcodseg := DM1.CodigoSeguimiento(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
         +', ''03'', ''20'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;


      // Fin: PRE_202404_HPC

      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest('Select PVSESTADO,PVSLBENNR from PVS301 WHERE PVSEXPNRO='+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString));
      DM1.cdsQry.Open;
      DM1.cdsExpLiq.Edit;
      DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString := DM1.cdsQry.Fieldbyname('PVSESTADO').AsString;
      DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString := DM1.cdsQry.Fieldbyname('PVSLBENNR').AsString;
      DM1.cdsExpLiq.Post;
      IF DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
      Begin
        DM1.GrabarDocumentosDespues(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString,DM1.cdsExpLiq.FieldByName('ASOID').AsString,DM1.wUsuario,DM1.cdsQry.Fieldbyname('PVSLBENNR').AsString,DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      End;

      MessageDlg('Liquidación Generada de manera satisfactoria', mtInformation, [mbOk], 0);
      btnGeneraLiquidacion.Enabled := False;
      DM1.xSgr := 'G';
      btncerrar.OnClick(btncerrar);

      // Fin: PRE_202302_HPC
   End;
End;

Procedure TFPrevioLiquidacion.btncerrarvalidaClick(Sender: TObject);
Begin
   pnlvalida.Visible := False;
End;

Procedure TFPrevioLiquidacion.FormClose(Sender: TObject;
   Var Action: TCloseAction);
Begin
   Action := caFree;
End;

Procedure TFPrevioLiquidacion.btncerrargridClick(Sender: TObject);
Begin
   pnldetalles.Visible := False;
End;

Procedure TFPrevioLiquidacion.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
End;

// Inicio: HPC_201809_PRE
// Se retira procedimiento de borrar fotos
// Procedure TFPrevioLiquidacion.BorraFotos;
// Var
//    search: TSearchRec;
//    nFiles: integer;
// Begin
//    nFiles := FindFirst('C:\SOLEXES\*.JPG', faAnyFile, search);
//    While nFiles = 0 Do
//    Begin
//       SysUtils.DeleteFile('C:\SOLEXES\' + Search.Name);
//       nFiles := FindNext(Search);
//    End;
//    FindClose(Search);
// End;
// Fin: HPC_201809_PRE



// Inicio: SPP_201307_PRE
procedure TFPrevioLiquidacion.ppDBText12Print(Sender: TObject);
begin
  If Copy(DM1.cdsObs.FieldByName('DESC').AsString,1,5) = 'SALDO' Then
     ppDBText12.BlankWhenZero := False
  Else
     ppDBText12.BlankWhenZero := True;
End;
// Fin: SPP_201307_PRE

// Inicio: HPC_201506_PRE
// Se controla la linea de total de cuenta individual en el reporte hoja previa de liquidación. 
procedure TFPrevioLiquidacion.ppLine15Print(Sender: TObject);
begin
  If DM1.cdsCalLiq.FieldByName('TIPDES').AsString = 'TC' Then
     ppLine15.Visible := True
  Else
     ppLine15.Visible := False;
end;
// Fin: HPC_201506_PRE

// Inicio: PRE_202211_HPC
// Procedimiento que muestra documentos de los expedientes virtuales.
procedure TFPrevioLiquidacion.btndocvirtClick(Sender: TObject);
Var
   xTexto, Response: String;
   HTTPClient: TidHTTP;
   ImageStream: TIdMultipartFormDataStream;
   Params: TStringList;
   xServerImg:String;
begin
   ActualizarPreviewDocumentos();

end;
// Fin: PRE_202211_HPC


// Inicio: PRE_202302_HPC
// Procediento que libera bloqueo
procedure TFPrevioLiquidacion.btnliberarClick(Sender: TObject);
var xAno, xSql:String;
begin
   xAno := Copy(DateToStr(date), 7, 4);
   xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
   DM1.DCOM1.AppServer.EjecutaSql(xSql);
end;
// Fin: PRE_202302_HPC

// Inicio: PRE_202404_HPC - Abre forma para la validación del expediente
procedure TFPrevioLiquidacion.btnvalidaliquidacionClick(Sender: TObject);
begin
   DM1.xFlgValLiq := 'E';
   Try
      Fvalliqben := TFvalliqben.Create(Self);
      Fvalliqben.ShowModal;
   Finally
      Fvalliqben.Free;
      If DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
      Begin
        ActualizarPreviewDocumentos();
      End;
   End;
end;
// Fin: PRE_202404_HPC - Abre forma para la validación del expediente

procedure TFPrevioLiquidacion.btncerrardocClick(Sender: TObject);
begin
   btndocvirt.Enabled := True;
end;

procedure TFPrevioLiquidacion.btnGrabaCreditoClick(Sender: TObject);
VAR xsql,NombrePDF: string;
begin
      //RMZ ADICIONAL AL VIRTUAL LOS CREDITOS Y FSC Y EXISTEN
       xSql := 'SELECT ASOID, CREDID, CREINTERES, CREDFLAT, ASOTIPID, SUBSTR(CREDID,10,6) NUMERO, CREFOTORG, TMONABR, CREMTOOTOR, CREESTID,'
             + 'CRENUMCUO, CRESDOACT, TIPCREDES, CREESTADO, TIPDESEID, TIPCREID, USUARIO, FORPAGOID, TASFONDES, OFDESID FROM CRE301 A '
             + ' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
             + '   AND EXISTS(SELECT CREDID FROM CRE310 B WHERE B.ASOID=A.ASOID AND B.CREDID=A.CREDID AND B.CREESTID NOT IN (''13'',''04'') AND B.NROOPE='+QuotedStr(DM1.cdsCabLiq.Fieldbyname('PVSLBENNR').AsString)+') '
             + ' ORDER BY CREFOTORG DESC';
     DM1.cdsCreditos.Close;
     DM1.cdsCreditos.DataRequest(xSql);
     DM1.cdsCreditos.Open;
     If DM1.cdsCreditos.RecordCount>0 then
     Begin

        xSql := 'SELECT A.ASOID, A.CREDID, A.CREFOTORG, A.FORPAGOID, A.CREESTADO ESTA_CRED, A.OFDESID,  A.CREINTERES, A.CREDFLAT, A.ASOTIPID, A.TIPDESEID, A.TIPCREID, A.CREMTOOTOR, A.TASFONDES,  B.CRECUOTA, B.CREFVEN, B.CREMTO,'
        +' CASE WHEN B.CREFVEN <> B.CREFVENINI THEN ''(D)'' ELSE NULL END AS REPRO, B.CREESTID, B.CREANO, B.CREMES,'
        +' CASE WHEN NVL(B.CREMTOCOB,0) = 0 THEN NVL(B.CREAMORT,0) ELSE NVL(B.CRECAPITAL,0) END AS AMORT, CASE WHEN NVL(B.CREMTOCOB,0) = 0 THEN NVL(B.CREINTERES,0)  ELSE NVL(B.CREMTOINT,0) END AS INTER,'
        +' CASE WHEN NVL(B.CREMTOCOB,0) = 0 THEN NVL(B.CREFLAT,0) ELSE NVL(B.CREMTOFLAT,0) END AS GASTO, CASE WHEN NVL(B.CREMTOCOB,0) = 0 THEN NVL(B.MONPACDESGRAV,0) ELSE NVL(B.MONCOBDESGRAV,0) END AS DESGR,'
        +' CASE WHEN NVL(B.CREMTOCOB,0) = 0 THEN NVL(B.CREINTERES,0)-NVL(B.int_fin_pac_ip,0) ELSE NVL(B.CREMTOINT,0)-NVL(B.int_fin_pag_ip,0) END INT_COMP,'
        +' CASE WHEN NVL(B.CREMTOCOB,0) = 0 THEN NVL(B.int_fin_pac_ip,0) ELSE NVL(B.int_fin_pag_ip,0) END INT_PROC,'
        +' NVL(B.CREMTOCOB,0) CREMTOCOB, NVL(B.CREMTOEXC,0)-NVL(B.CREAPLEXC,0) CREMTOEXC, B.CREESTADO, B.CREFVENINI'
        +' FROM CRE301 A, CRE302 B, (SELECT A.ASOID, A.CREDID FROM CRE301 A, CRE302 B, CRE310 C'
        +' WHERE A.ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND A.CREESTID NOT IN (''04'', ''13'')'
        +' AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID'
        +' AND A.ASOID = C.ASOID AND A.CREDID = C.CREDID AND C.NROOPE = '+QuotedStr(DM1.cdsCabLiq.Fieldbyname('PVSLBENNR').AsString)
        +' GROUP BY A.ASOID, A.CREDID) Z'
        +' WHERE A.ASOID = Z.ASOID AND A.CREDID = Z.CREDID'
        +' AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID'
        +' ORDER BY A.ASOID, A.CREDID, B.CRECUOTA';
        DM1.cdsReporte.Close;
        DM1.cdsReporte.DataRequest(xSql);
        DM1.cdsReporte.Open;

       //cabcera de cronograma
       ppLblTitulo.Caption := 'CRONOGRAMA DE PAGOS Nº : '+DM1.cdsCreditos.FieldByName('CREDID').AsString+' AL '+ DateToStr(date);
       ppLblOriOto.Caption := DM1.cdsCreditos.FieldByName('OFDESID').AsString+' - '+DM1.DevuelveValor('APO110', 'OFDESNOM', 'OFDESID', DM1.cdsCreditos.FieldByName('OFDESID').AsString);
       xSql := 'SELECT USENOM FROM APO101 WHERE UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString)
       +' AND UPAGOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString)+' AND USEID = '+QuotedStr(DM1.cdsAsociado.FieldByName('USEID').AsString);
       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest(xSql);
       DM1.cdsQry.Open;
       pplblUse.Caption := DM1.cdsAsociado.FieldByName('USEID').AsString+' - '+DM1.cdsQry.FieldByName('USENOM').AsString;
       ppLblCodMod.Caption := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
       ppLblEstado.Caption := DM1.cdsReporte.FieldByName('ESTA_CRED').AsString;
       pplblFecPre.Caption := DM1.cdsReporte.FieldByName('CREFOTORG').AsString;
       pplblNomGen.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
       pplblNumPre.Caption := DM1.cdsReporte.FieldByName('CREDID').AsString;
       ppLblInt.Caption := DM1.cdsReporte.FieldByName('CREINTERES').AsString;
       ppLblFlat.Caption := DM1.cdsReporte.FieldByName('CREDFLAT').AsString;
       pplblTipCliOtorg.Caption := DM1.cdsReporte.FieldByName('ASOTIPID').AsString + ' - ' + DM1.RecuperaDatos('APO107','ASOTIPID',DM1.cdsReporte.FieldByName('ASOTIPID').AsString,'ASOTIPDES');
       pplblTipCli.Caption := DM1.cdsAsociado.FieldByName('ASOTIPID').AsString+' - '+DM1.DevuelveValor('APO107', 'ASOTIPDES', 'ASOTIPID', DM1.cdsAsociado.FieldByName('ASOTIPID').AsString);
       ppLblTipDes.Caption := DM1.cdsReporte.FieldByName('TIPDESEID').AsString+' - '+DM1.DevuelveValor('CRE104', 'TIPDESEABR', 'TIPDESEID', DM1.cdsReporte.FieldByName('TIPDESEID').AsString);
       pplblTipCre.Caption := DM1.cdsReporte.FieldByName('TIPCREID').AsString+' - '
       +DM1.DevuelveValor('CRE110', 'TIPCREDES', 'TIPCREID', DM1.cdsReporte.FieldByName('TIPCREID').AsString);
       If DM1.cdsReporte.FieldByName('TIPDESEID').AsString <> '10' Then pplblTipCre.Caption := pplblTipCre.Caption + '  [NORMAL]'
       Else pplblTipCre.Caption := pplblTipCre.Caption + '  [REFINANCIADO]';
       ppLblCuenta.Caption := DM1.cdsAsociado.FieldByName('ASONCTA').AsString+' - ['+DM1.cdsAsociado.FieldByName('SITCTA').AsString+']';
       pplblMonto.Caption :=  FormatFloat('###,###.00',DM1.cdsReporte.FieldByName('CREMTOOTOR').AsFloat);
       ppLblDesgravamen.Caption := FormatFloat('##0.000%', DM1.cdsReporte.FieldByName('TASFONDES').AsFloat);
       ppLblUser.Caption:='Impreso por   : '+DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario);
       ppLblApro.Caption:='Otorgado por  : '+DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.cdsCreditos.FieldByName('USUARIO').AsString);

        IF DM1.cdsReporte.RecordCount>0 Then
        Begin
          BDEPTodoCredito.DataSource :=  DM1.dsReporte;
          pprTodoCredito.AllowPrintToFile:=True;
          pprTodoCredito.DeviceType      :='PDFFile';
          NombrePDF := 'C:\SOLEXES\CRED0_'+DM1.cdsReporte.FieldByName('ASOID').AsString+'.PDF';
          pprTodoCredito.TextFileName    := NombrePDF;
          pprTodoCredito.ShowPrintDialog := False;
          pprTodoCredito.Print;
          pprTodoCredito.Stop;
          Finsdocvirt.guardadocumento(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString, '16', NombrePDF);
          pprTodoCredito.AllowPrintToFile := False;
          pprTodoCredito.ShowPrintDialog := True;
          pprTodoCredito.DeviceType      :='Screen';
          pprTodoCredito.TextFileName    := '';
        End;
     End
     Else
     Begin
        MessageDlg('No existe créditos aplicados con beneficio para adjuntar a expediente virtual.', mtInformation, [mbOK], 0);
        exit;
     End;
end;

procedure TFPrevioLiquidacion.BitBtn1Click(Sender: TObject);
VAR xsql,NombrePDF: string;
begin
  XSQL:='SELECT A.ASOID,A.NUM_DEU,A.NRO_REF_FSC,A.FEC_REF_FSC,B.FORPAGODES,A.FEC_APL_FSC,A.IMP_APL_FSC,C.ESTDES,'
       +' A.USU_APL_FSC,A.IMP_COB_FSC,A.ULT_FEC_COB,A.IMP_SAL_FSC,FORPAGID,A.ID_EST_FSC,A.OBS_FSC,A.FREG_ANULA,A.USER_ANULA,OBS_ANULA, A.OFI_CREACION'
       +' FROM COB_FSC_DEUDA_FSC_CAB A,COB101 B, CRE113 C '
       +' WHERE ASOID  = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
       +'   AND EXISTS(SELECT NUM_DEU FROM COB_FSC_PAGOS_AL_FSC B WHERE B.ASOID=A.ASOID AND B.NUM_DEU=A.NUM_DEU AND B.EST_COB_COD NOT IN (''13'',''04'') AND B.NROOPE='+QuotedStr(DM1.cdsCabLiq.Fieldbyname('PVSLBENNR').AsString)+') '
       +'   AND A.FORPAGID = B.FORPAGOID(+) AND A.ID_EST_FSC = C.ESTID(+) '
       +' ORDER BY NUM_DEU,FEC_APL_FSC DESC ';
     DM1.cdsFonSolCab.Close;
     DM1.cdsFonSolCab.DataRequest(xSql);
     DM1.cdsFonSolCab.Open;
     
     If DM1.cdsFonSolCab.RecordCount>0 then
     Begin
         xSql := 'SELECT ASOID, NUM_DEU, COR_COB_DEU, TIP_MOV_DEU, IMP_COB_DEU, USU_COB_DEU, FEC_COB_DEU, HOR_COB_DEU, '
              +'       BANCOID, CCBCOID, '
              +'       CASE WHEN NVL(IMP_EXC_DEV,0)>0 THEN IMP_EXC_DEV END DEVOLUCION, '
              +'       CASE WHEN NVL(IMP_EXC_APL,0)>0 THEN IMP_EXC_APL END APLICACION, '
              +'       CASE WHEN NVL(IMP_EXC_DEV,0)=0 THEN IMP_COB_DEU END COBRADO, '
              +'       NROOPE, FOPERAC, AREAID, FORPAGID, FORPAGABR, EST_COB_COD, EST_COB_DES, '
              +'       OFI_CREACION, ANO_COB, MES_COB, FEC_CRE_COB_FSC, '
              +'       IMP_EXC_DEV, IMP_EXC_APL, IMP_EXC_DEV, NUM_DEV_EXC, OBS_COB_DEU, OFDESNOM '
              +'FROM COB_FSC_PAGOS_AL_FSC A, APO110 B '
              +'WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
              +'  AND NUM_DEU = ' + QuotedStr(DM1.cdsFonSolCab.FieldByName('NUM_DEU').AsString)
              +'  AND OFI_CREACION = OFDESID(+) '
              +'  AND EST_COB_COD NOT IN (''04'',''13'') '
              +'ORDER BY COR_COB_DEU';
       DM1.cdsFonSolDet.Close;
       DM1.cdsFonSolDet.DataRequest(xsql);
       DM1.cdsFonSolDet.Open;
       lblNumPre2.Caption := DM1.cdsFonSolCab.FieldByname('NUM_DEU').AsString;
       lblFecPre2.Caption := DM1.cdsFonSolCab.FieldByname('FEC_APL_FSC').AsString;

       xSql := 'SELECT NUM_DEU, FEC_APL_FSC, FORPAGID, OFI_CREACION, IMP_APL_FSC, IMP_COB_FSC, IMP_EXC_DEU, IMP_EXC_DEV '
              +'FROM COB_FSC_DEUDA_FSC_CAB '
              +'WHERE ASOID = ' + QuotedStr(DM1.cdsFonSolCab.FieldByName('ASOID').AsString)
              +'  AND NUM_DEU = ' + QuotedStr(DM1.cdsFonSolCab.FieldByName('NUM_DEU').AsString);
       DM1.cdsQry2.Close;
       DM1.cdsQry2.DataRequest(xSql);
       DM1.cdsQry2.Open;
       ppldeufonsol.Caption := FloatToStrF(DM1.cdsQry2.FieldByName('IMP_APL_FSC').AsFloat, ffNumber, 10, 2);
       ppldevfonsol.Caption := FloatToStrF(DM1.cdsQry2.FieldByName('IMP_COB_FSC').AsFloat, ffNumber, 10, 2);
       pplsalfonsol.Caption := FloatToStrF(DM1.cdsQry2.FieldByName('IMP_APL_FSC').AsFloat
                                        - DM1.cdsQry2.FieldByName('IMP_COB_FSC').AsFloat, ffNumber, 10, 2);
       pplimpdevfscexc.Caption := FloatToStrF(DM1.cdsQry2.FieldByName('IMP_EXC_DEU').AsFloat, ffNumber, 10, 2);
       pplexcdev.Caption := FloatToStrF(DM1.cdsQry2.FieldByName('IMP_EXC_DEV').AsFloat, ffNumber, 10, 2);
       pplexcxdev.Caption := FloatToStrF(DM1.cdsQry2.FieldByName('IMP_EXC_DEU').AsFloat
                                        - DM1.cdsQry2.FieldByName('IMP_EXC_DEV').AsFloat, ffNumber, 10, 2);
       lblUser.Caption := 'Impreso por : ' + DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario);
       LblCodMod5.Caption := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
       lblNomGen3.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
       lblNumPre2.Caption := DM1.cdsFonSolCab.FieldByName('NUM_DEU').AsString;
       lblFecPre2.Caption := DM1.cdsFonSolCab.FieldByName('FEC_APL_FSC').AsString;
       lblTipCre2.Caption := DM1.cdsFonSolCab.FieldByName('FORPAGODES').AsString;
       lblLugarGenera.Caption := DM1.DevuelveValor('APO110', 'OFDESNOM', 'OFDESID', DM1.cdsFonSolCab.FieldByName('OFI_CREACION').AsString);
       lblUse2.Caption := DM1.cdsAsociado.FieldByName('USEID').AsString;

       ppRepDetCob.AllowPrintToFile := True;
       ppRepDetCob.DeviceType       := 'PDFFile';
       NombrePDF := 'C:\SOLEXES\FSC_'+DM1.cdsAsociado.FieldByName('ASOID').AsString+'.PDF';
       ppRepDetCob.TextFileName    := NombrePDF;
       ppRepDetCob.ShowPrintDialog := False;
       ppRepDetCob.Print;
       ppRepDetCob.Stop;
       Finsdocvirt.guardadocumento(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString, '34', NombrePDF);
       ppRepDetCob.AllowPrintToFile := False;
       ppRepDetCob.ShowPrintDialog := True;
       ppRepDetCob.DeviceType      :='Screen';
       ppRepDetCob.TextFileName    := '';
     End
     Else
     Begin
        MessageDlg('No existe pagos aplicados con beneficio para adjuntar a expediente virtual.', mtInformation, [mbOK], 0);
        exit;
     End;

end;

procedure TFPrevioLiquidacion.btnVisualizarNavegadorClick(Sender: TObject);
  var xServerImg,xTexto:String;
begin
   xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
   Try
      xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString;
      DM1.AbreNavegador(xTexto);
   Finally
   End;
end;

procedure TFPrevioLiquidacion.ActualizarPreviewDocumentos();
var
   xTexto: String;
   xServerImg:String;
Begin
   Try
       xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
       xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString;
       WebBrowser1.Navigate(xTexto);
   Except
      MessageDlg('HAY PROBLEMAS AL CONECTARSE CON EL SERVIDOR', mtWarning, [mbOk], 0);
   End;
End;

procedure TFPrevioLiquidacion.btnVisualizarLiquiClick(Sender: TObject);
var xServerImg:String;
begin
   Try
      xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
      xServerImg:=xServerImg+'/SolicitudBeneficio/imprimirHojaLiquidacionBeneficio?PVSLBENNR='+DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString+'&USUARIO='+DM1.wUsuario;
      FViewDocumento:= TFViewDocumento.Create(Self);
      FViewDocumento.xURL_VIEW_DOCUMENTO:= xServerImg;
      FViewDocumento.Showmodal;
   Finally
      FViewDocumento.free;
   End;
end;

End.
