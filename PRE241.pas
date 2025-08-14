// Inicio uso estándares: 01/08/2011
// Unidad		        : PRE241.pas
// Formulario		    : FDepProsegur
// Fecha de Creación	: 15/12/1993
// Autor			    : Área de Desarrollo de Sistemas
// Objetivo		        : Liquidación de Beneficios
// Actualizaciones:
// HPC_200906_PRE                  : Marca Beneficio por Fallecimiento en Maestro Asociados
// HPC_201003_PRE (HPP_201004_PRE) : Devoluciones al FSC
// HPC_201110_PRE	   02/08/2011    : Cambia Título de Re-Liquidaciones ("RE-LIQUIDACION..")
// HPC_201110_PRE	- HPP_201106_PRE : Pase a Producción el 12/08/2011
// HPC_201202_PRE 10/02/20002 Desactiva lectura de Foto y Firma de FTP, lee de archivo RENIEC
// DPP_201201_PRE  : Se realiza el pase a producción de acuerdo al HPC_201202_PRE
// HPC_201207_PRE  : Inserta cambio por implementación de Fondo de Desgravamen
// DPP_201207_PRE  : Se realiza el pase a producción a partir del HPC_201207
// HPC_201303_PRE  : Se añade etiqueta de regimen de pensión a la hoja de reporte del previo de liquidación.
// SPP_201304_PRE  : Se realiza el pase a produccion a partir del HPC_201303_PRE
// HPC_201305_PRE  : Se añade etiqueta que muestra cual es el origen del expediente que origino la liquidación
// SPP_201306_PRE  : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201306_PRE  : Se añade mensaje en la glosa observación de la hoja de liquidación de beneficio
//                   Se añade mensaje "RETIRO (INVALIDEZ TEMPORAL-PARCIAL)"  
// SPP_201307_PRE  : Se realiza el pase a producción a partir del HPC_201306_PRE.
// HPC_201307_PRE  : Se añade nuevo logo institucional
//                   Se coloca hito para el seguimiento de expediente     
// SPP_201401_PRE  : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201504_PRE  : Descuentos por aplicaciones de CCI
// HPC_201506_PRE : Se realiza modificaciones para controlar los cambios realizados en las glosas detalle de beneficios y observaciones de la hoja de liquidación
// HPC_201507_PRE : Se modifica el diseño de la hoja de liquidación de beneficio
// HPC_201601_PRE		: CAMBIAR DE DO A CE AL GRABAR LA LIQUIDACION DE BENEFICIO
// HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
// HPC_201704_PRE : Se modifica el script de insert en las tablas cabecera y detalle de liquidación
// HPC_201705_PRE : Se deshabilita botones de la forma de liquidaciòn de beneficios.
// HPC_201802_PRE : Se modifica la el mensaje de la forma de desembolso
// HPC_201809_PRE : Se añade boton para impresión cheque de gerencia.
//                  Se modifica reporte hoja de liquidación.
// HPC_201909_PRE : Cobranza de Interés en proceso a las cuotas anticipadas
// PRE_201911_HPC : Se añade sello del jefe de previsión social en los reportes de liquidaciones
// PRE_202003_HPC : Cobra tutor
// PRE_202106_HPC : Se adicionó un filtro en la actualización de familiares
// PRE_202207_HPC : Se añade forma de pago 22, transferencia BCP.
// PRE_202211_HPC : Se añade la visualización de los documentos en el caso que la liquidación
//                  haya sido generado por un expediente virtual. 
// PRE_202212_HPC : Se añade opciones para grabar los documentos de liquidación, cargos/abonos (expedientes virtuales).
// PRE_202302_HPC : Mejoras en las capturas de los clients data set.
// PRE_202401_HPC : Se procede a retirar procedimientos y funcionaes no usadas.
//                  Se añade procedimiento para registrar en lof de maestra de asociados

Unit PRE241;

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, StdCtrls, Grids, Wwdbigrd, Wwdbgrid, DBGrids, DB,
   DBClient, fcpanel, fcButton, fcImgBtn, fcShapeBtn, Mask, fcLabel,
   ppPrnabl, ppClass, ppCtrls, ppBands, ppCache, ppDB, ppDBPipe, ppDBBDE,
   ppComm, ppRelatv, ppProd, ppReport, Buttons, ppStrtch, ppSubRpt,
   ppParameter, DBCtrls, ppVar, jpeg, IniFiles, IdBaseComponent,
   IdComponent, IdTCPConnection, IdTCPClient, IdFTP, wwdbdatetimepicker, ppBarCod,
  ppRegion, OleCtrls, SHDocVw,  idHTTP, idMultipartFormData, SIPSvcUTIL, uLkJSON,
  ppModule, daDataModule, Wwdatsrc, wwclient;

Type
   TFLiquidacionBeneficio = Class(TForm)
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
      pnlanula: TPanel;
      gbanula: TGroupBox;
      btnconfirmaanula: TBitBtn;
      btncerraranulacion: TBitBtn;
      Label1: TLabel;
      Label2: TLabel;
      Panel9: TPanel;
      meusuanu: TEdit;
      Panel10: TPanel;
      mefecanu: TEdit;
      Panel11: TPanel;
      meobs: TEdit;
      Label3: TLabel;
      btnImprimePrevio: TBitBtn;
      btndesdev: TBitBtn;
      btnAnulaLiqBen: TBitBtn;
      btncerrar: TBitBtn;
      btnmodresnom: TBitBtn;
      btnModForPagLiqBen: TBitBtn;
      pnldetalles: TPanel;
      btncerrargrid: TBitBtn;
      stmensaje: TStaticText;
      dbgDetalles: TwwDBGrid;
    lblFec: TLabel;
    Panel12: TPanel;
    lblOpe: TLabel;
    Panel13: TPanel;
    meNumOpe: TEdit;
    meFecOpe: TwwDBDateTimePicker;
    bbtnCopiar: TBitBtn;
    bbtnNueva: TBitBtn;
    bbtnActFP: TBitBtn;
    bbtnFecDif: TBitBtn;
    pnlDiferido: TPanel;
    GroupBox1: TGroupBox;
    bbtnCerrarDif: TBitBtn;
    bbtnConfirmaDif: TBitBtn;
    Label6: TLabel;
    Panel15: TPanel;
    dbdtpFecDif: TwwDBDateTimePicker;
    Bevel1: TBevel;
    lblNumLiq: TLabel;
    lblFecLiq: TLabel;
    lblFecDif: TLabel;
    lblDif: TLabel;
    Label7: TLabel;
    btncheger: TBitBtn;
    pprcarrec: TppReport;
    ppDetailBand12: TppDetailBand;
    ppLabel106: TppLabel;
    ppLabel107: TppLabel;
    ppLabel108: TppLabel;
    ppLabel109: TppLabel;
    ppLabel110: TppLabel;
    pplpvsnombre: TppLabel;
    ppldni: TppLabel;
    pplfecha: TppLabel;
    ppLabel111: TppLabel;
    ppLabel112: TppLabel;
    ppLabel113: TppLabel;
    ppldes01: TppLabel;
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
    ppLabel126: TppLabel;
    ppbcDNI: TppBarCode;
    ppImage4: TppImage;
    ppLabel127: TppLabel;
    ppLabel128: TppLabel;
    ppLabel130: TppLabel;
    ppLabel131: TppLabel;
    ppLabel133: TppLabel;
    pplfechahora: TppLabel;
    ppLine37: TppLine;
    ppImage5: TppImage;
    btndocvirt: TBitBtn;
    pnlpanelWeb: TPanel;
    WebBrowser1: TWebBrowser;
    StaticText2: TStaticText;
    btnAdjLiqben: TBitBtn;
    btnValidaLiqBen: TBitBtn;
    ImagenFoto: TImage;
    ImagenFirma: TImage;
    btncerrardoc: TBitBtn;
    btnaprobar: TBitBtn;
    btnquiapro: TBitBtn;
    btnGrabaCredito: TBitBtn;
    btngrabFSCDES: TBitBtn;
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
    ppImage1: TppImage;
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
    ppLabel3: TppLabel;
    ppLNota2: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLine22: TppLine;
    ppLine23: TppLine;
    ppLabel8: TppLabel;
    ppLine24: TppLine;
    ppLine25: TppLine;
    ppLabel9: TppLabel;
    lblSalTot: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLblCuoVen: TppLabel;
    pplblCuoPen: TppLabel;
    ppLabel12: TppLabel;
    pplblMonPag: TppLabel;
    ppLNota1: TppLabel;
    ppLine26: TppLine;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLblUser: TppLabel;
    ppLblApro: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    lblVen: TppLabel;
    lblPen: TppLabel;
    lblTot: TppLabel;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel129: TppLabel;
    ppLabel26: TppLabel;
    ppLblCuoDif: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    pplblCuoProCob: TppLabel;
    ppLabel132: TppLabel;
    lblProCob: TppLabel;
    ppLabel29: TppLabel;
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
    ppImage6: TppImage;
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
    chkAlExpVirt: TCheckBox;
    pnlMsj: TPanel;
    StaticText1: TStaticText;
    Panel14: TPanel;
    btnMsjMotiSalir: TButton;
    pnlmenanu: TPanel;
    btnVerObsAnula: TBitBtn;
    edtMsjMotivoAnula: TMemo;
    daDataModule1: TdaDataModule;
    btnVisualizarNavegador: TBitBtn;
    btnVisualizarLiqui: TBitBtn;
    btnRegenerarDocumentos: TBitBtn;
    cdsBuscarEsta: TwwClientDataSet;
    dsBuscarEsta: TwwDataSource;
      Procedure FormActivate(Sender: TObject);
      Procedure fcShapeBtn1Click(Sender: TObject);
      Procedure dbgDetDevDblClick(Sender: TObject);
      Procedure dbgDetDesDblClick(Sender: TObject);
      Procedure btnImprimePrevioClick(Sender: TObject);
      Procedure btnconfirmaanulaClick(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      Procedure btnAnulaLiqBenClick(Sender: TObject);
      Procedure btncerraranulacionClick(Sender: TObject);
      Procedure btncerrargridClick(Sender: TObject);
      Procedure btnModForPagLiqBenClick(Sender: TObject);
      Procedure btnmodresnomClick(Sender: TObject);
      procedure bbtnCopiarClick(Sender: TObject);
      procedure bbtnNuevaClick(Sender: TObject);
      procedure bbtnActFPClick(Sender: TObject);
      procedure bbtnFecDifClick(Sender: TObject);
      procedure bbtnCerrarDifClick(Sender: TObject);
      procedure bbtnConfirmaDifClick(Sender: TObject);
      procedure btndocvirtClick(Sender: TObject);
      procedure btnAdjLiqbenClick(Sender: TObject);
      procedure btndesdevClick(Sender: TObject);
      procedure btncargoabonoClick(Sender: TObject);
      procedure btnValidaLiqBenClick(Sender: TObject);
      procedure btncerrardocClick(Sender: TObject);
    procedure btnaprobarClick(Sender: TObject);
    procedure btnquiaproClick(Sender: TObject);
    procedure btnGrabaCreditoClick(Sender: TObject);
    procedure btngrabFSCDESClick(Sender: TObject);
    procedure btnMsjMotiSalirClick(Sender: TObject);
    procedure pnlmenanuClick(Sender: TObject);
    procedure btnVerObsAnulaClick(Sender: TObject);
    procedure btnVisualizarNavegadorClick(Sender: TObject);
    procedure btnVisualizarLiquiClick(Sender: TObject);
    procedure btnRegenerarDocumentosClick(Sender: TObject);
   Private
      sNuevaLiq : String;
      Procedure AnulaPagos(xAsoId, xCreDid, xDocPag, xFrmPag, xFecPag: String);
      Procedure AplicaSaldoPre(xAsoId, xCreDid: String);
      Procedure BotonesEstado( bEstado : Boolean );
      Procedure CopiaBeneficio;
      Procedure GrabaDetFamilia;
      Procedure CopiarLiquidacion;
      Procedure ActualizarDetalleLiquidacion;
      procedure ActualizarPreviewDocumentos();
    { Private declarations }
   Public
    { Public declarations }
   End;

Var
   FLiquidacionBeneficio: TFLiquidacionBeneficio;

Implementation

Uses PREDM, PRE242, PRE244, PRE246, PRE254, Math, PRE309, PRE226, PRE001,
  CRE937;

{$R *.dfm}

Procedure TFLiquidacionBeneficio.FormActivate(Sender: TObject);
Var
   xSql: String;
Begin
   If DM1.xFlgAprobar = 'S' Then
   Begin
      btnquiapro.Top  :=  758;
      btnquiapro.Left :=  507;
      If DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'POR APROBAR' Then
      Begin
         btnaprobar.Visible := True;
         btnquiapro.Visible := False;
      End
      Else
      Begin
         btnaprobar.Visible := False;
         btnquiapro.Visible := True;
      End;
   End
   Else
   Begin
      btnaprobar.Visible := False;
      btnquiapro.Visible := False;
   End;
   
   DM1.Carga_cdsAsociado(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   btnRegenerarDocumentos.Enabled:=false;
   btnVisualizarLiqui.Enabled:=false;
   If DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
   Begin
      btndocvirt.Enabled := True;
      btnAdjLiqben.Enabled := True;
      If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '02') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '06') Then
      Begin
        btnVisualizarLiqui.Enabled:=true;
      End;

       xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG,'
       +' A.HREG, A.PVSESTLIQ, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID,'
       +' A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID, A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID,A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN,'
       +' A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI,'
       +' A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, B.FORSOLBEN, B.OFIORIEXP, B.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE, CASE WHEN NVL(A.APROBADO,''X'') = ''S'' THEN ''APROBADO'' ELSE ''POR APROBAR'' END ESTADO'
       +' FROM PVS306 A, PVS301 B WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
       +' AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = B.PVSLBENNR(+)';
      cdsBuscarEsta.Close;
      cdsBuscarEsta.DataRequest(xSql);
      cdsBuscarEsta.Open;

      If ((DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '02') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '06')) And (cdsBuscarEsta.FieldByName('ESTADO').AsString = 'POR APROBAR') Then
      Begin
        btnRegenerarDocumentos.Enabled:=true;
      End;
   End
   Else
   Begin
      btndocvirt.Enabled := False;
      btnAdjLiqben.Enabled := False;
      btnVisualizarNavegador.Visible:=false;
      btnRegenerarDocumentos.Visible:=false;
      btndocvirt.Visible:=false;
   End;

   sNuevaLiq := 'N';
   pnlanula.Visible := False;
   pnldetalles.Visible := False;
   btnVerObsAnula.Enabled:=false;
   If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '13') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '04') Then
   Begin
      pnlmenanu.Visible := True;
      btnAnulaLiqBen.Enabled := False;
      btnVerObsAnula.Enabled:=true;
      btnModForPagLiqBen.Enabled := False;
      btnmodresnom.Enabled := False;
      bbtnCopiar.Visible := False;
      bbtnActFP.Visible := False;
      bbtnFecDif.Visible := False;
      edtMsjMotivoAnula.Text := DM1.cdsCabLiq.FieldByName('PVSMOTANUL').AsString;
      BotonesEstado(False);
   End
   Else
   begin
      bbtnCopiar.Visible:= True;
      pnlmenanu.Visible := False;
      pnlMsj.Visible    := False;
   end;

   If DM1.cdsCabLiq.FieldByName('CNTFLAG').AsString = 'S' Then
      btnAnulaLiqBen.Caption := 'Extornar'
   Else
      btnAnulaLiqBen.Caption := 'Anular';

   If DM1.xFlg = 'R' Then
   Begin
      btnModForPagLiqBen.Visible := False;
      btnAnulaLiqBen.Visible := False;
      bbtnCopiar.Visible := False;
      bbtnActFP.Visible := False;
      bbtnFecDif.Visible := False;
   End;

   If (DM1.wofides = '01') And  (DM1.cdsCabLiq.FieldByName('OFIORIEXP').AsString = '01') Then
      btncheger.Enabled := True
   Else
      btncheger.Enabled := False;

   lblAsoApeNomDNI.Caption := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
   lblAsoDNI.Caption := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
   lblAsoDir.Caption := DM1.cdsCabLiq.FieldByName('ASODIR').AsString;
   If Length(Trim(DM1.cdsCabLiq.FieldByName('ZIPID').AsString)) = 6 Then lblUbigeoDir.Caption := DM1.desubigeo(DM1.cdsCabLiq.FieldByName('ZIPID').AsString);
   lblAsoCodMod.Caption := DM1.cdsCabLiq.FieldByName('ASOCODMOD').AsString;
   lblCe.Caption := DM1.cdsCabLiq.FieldByName('ASODESLAB').AsString;
   If Length(Trim(DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString)) = 6 Then lblUbigeoCe.Caption := DM1.desubigeo(DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString);
   lblUse.Caption := DM1.desuse(DM1.cdsCabLiq.FieldByName('USEID').AsString, DM1.cdsCabLiq.FieldByName('UPAGOID').AsString, DM1.cdsCabLiq.FieldByName('UPROID').AsString);
   lblFecNom.Caption := DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsString;
   lblFecCes.Caption := DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsString;
   lblNumResNom.Caption := DM1.cdsCabLiq.FieldByName('ASORESNOM').AsString;
   lblNumResCes.Caption := DM1.cdsCabLiq.FieldByName('ASORESCESE').AsString;
   lblUltApo.Caption := DM1.cdsCabLiq.FieldByName('PVSLULAP').AsString;
   lblTotAnoApo.Caption := DM1.cdsCabLiq.FieldByName('PVSLTAAP').AsString;
   lblNumLiq.Caption := Copy(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString,5,10);
   lblFecLiq.Caption := DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString;

   lblDif.Visible:=False;
   lblFecDif.Visible:=False;
   if DM1.cdsCabLiq.FieldByName('FECDIFLIQ').AsString<>'' then
   begin
      lblDif.Visible:=True;
      lblFecDif.Visible:=True;
      lblFecDif.Caption := DM1.cdsCabLiq.FieldByName('FECDIFLIQ').AsString;
   end;

   DM1.liquidacionbeneficio := 0;
   Fprincipal.cargadetalleliquidacion;
   dbgDetCalBen.ColumnByName('DESC').FooterValue := 'TOTAL BENEFICIO ASIGNADO '
      + DM1.DevuelveValor('TGE186', 'BENEFDES', 'TIPBENEF', DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString);
   dbgDetCalBen.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.liquidacionbeneficio);

   DM1.montoDevolucion := 0;
   FPrincipal.cargadetalledevoluciones;
   TNumericField(DM1.cdsDetDev.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgDetDev.ColumnByName('DESC').FooterValue := 'TOTAL DEVOLUCIONES';
   dbgDetDev.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.montoDevolucion);

   DM1.montoDescuento := 0;
   FPrincipal.cargadetalledescuentos;
   TNumericField(DM1.cdsDetDes.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgDetDes.ColumnByName('DESC').FooterValue := 'TOTAL DESCUENTOS';
   dbgDetDes.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.montoDescuento);
   fcSalBen.Caption := FloatToStrF((DM1.liquidacionbeneficio + DM1.montoDevolucion - DM1.montoDescuento), ffNumber, 10, 2);

   DM1.totalMontoFormadePago := 0;
   FPrincipal.cargadetalleformadepago;
   TNumericField(DM1.cdsForPag.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgForPag.ColumnByName('DESC').FooterValue := 'TOTAL PAGOS';
   dbgForPag.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.totalMontoFormadePago);

   FPrincipal.cargadetalleretencionesjudiciales;
   FPrincipal.cargadetalleobservaciones;


   xSql:='SELECT a.pvslbennr, '
       +   'nvl((select max(case when pvslnofc is not null then ''S'' else ''N'' end) '
       +         ' from PVS307 b '
       +        ' where a.pvslbennr = b.pvslbennr and pvslnofc is not null ),''N'') tiene_num_ofi '
       + ' FROM PVS306 a '
       + 'WHERE ASOID = '''+DM1.cdsCabLiq.FieldByName('ASOID').AsString+''' '
       +  ' and PVSESTLIQ not in (''13'', ''04'') '
       +  ' and a.pvslbennr='''+DM1.cdsCabLiq.FieldByname('pvslbennr').AsString+''' and numbenori is not null ';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSql);
  DM1.cdsQry.Open;
  bbtnActFP.Visible:=False;
  if (DM1.cdsQry.RecordCount=1) and (DM1.cdsQry.FieldByname('tiene_num_ofi').AsString='N') then
  begin
    bbtnActFP.Visible:=True
  end;
  bbtnFecDif.Visible:=False;
  if (DM1.cdsCabLiq.FieldByName('DIFERIDO').AsString='S') and (DM1.cdsQry.FieldByname('tiene_num_ofi').AsString='N') then
     bbtnFecDif.Visible:=True;

  btnGrabaCredito.Visible:=false;
  btncerrardoc.Visible:=false;
  btnAdjLiqben.Visible:=false;
  If DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
  begin
     ActualizarPreviewDocumentos();
  End;
End;

Procedure TFLiquidacionBeneficio.fcShapeBtn1Click(Sender: TObject);
Begin
   pnldetalles.Visible := False;
End;

Procedure TFLiquidacionBeneficio.dbgDetDevDblClick(Sender: TObject);
Var
   xSql: String;
   apomonto, devmto: Double;
Begin
   If Copy(DM1.cdsDetDev.FieldByName('DESC').AsString, 1, 3) = 'DEV' Then
   Begin
      xSql := 'SELECT APOANO, APOMES, APOMONTO, DEVMTO FROM APO305 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         + ' AND USUANU IS NULL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.cdsQry.First;
      apomonto := 0;
      devmto := 0;
      While Not DM1.cdsQry.Eof Do
      Begin
         apomonto := apomonto + DM1.cdsQry.FieldByName('APOMONTO').AsFloat;
         devmto := devmto + DM1.cdsQry.FieldByName('DEVMTO').AsFloat;
         DM1.cdsQry.Next;
      End;
      dbgDetalles.DataSource := DM1.dsQry;
      dbgDetalles.Selected.Clear;
      dbgDetalles.Selected.Add('APOANO'#9'11'#9'Año de la~Devolución'#9#9);
      dbgDetalles.Selected.Add('APOMES'#9'11'#9'Mes de la~Devolución'#9#9);
      dbgDetalles.Selected.Add('APOMONTO'#9'11'#9'Monto del~Aporte'#9#9);
      dbgDetalles.Selected.Add('DEVMTO'#9'11'#9'Monto~Devuelto'#9#9);
      dbgDetalles.ApplySelected;
      TNumericField(DM1.cdsQry.FieldByName('APOMONTO')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('DEVMTO')).DisplayFormat := '###,###,##0.00';
      pnldetalles.Visible := True;
      pnldetalles.Top := 240;
      pnldetalles.Left := 32;
      stmensaje.Caption := 'DEVOLUCIONES DE APORTES PAGADAS POR BENEFICIOS';
      dbgDetalles.ColumnByName('APOMES').FooterValue := 'TOTAL';
      dbgDetalles.ColumnByName('APOMONTO').FooterValue := FormatFloat('###,###.#0', apomonto);
      dbgDetalles.ColumnByName('DEVMTO').FooterValue := FormatFloat('###,###.#0', devmto);
   End;
End;

Procedure TFLiquidacionBeneficio.dbgDetDesDblClick(Sender: TObject);
Var
   xSql: String;
   transmto, apovalor, creamort, creinteres, creflat, credesgrav, cremtocob: Double;
Begin
  // Para pago de cuotas
   If Copy(DM1.cdsDetDes.FieldByName('CREDID').AsString, 1, 3) <> '' Then
   Begin
    xSql := 'SELECT CRECUOTA, CREAMORT, CREINTERES, MONCOBDESGRAV, CREFLAT, CREMTOCOB FROM CRE310'
         + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND CREDID = ' + QuotedStr(DM1.cdsDetDes.FieldByName('CREDID').AsString)
         + ' AND CREDOCPAG = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         + ' AND CREESTID NOT IN (''04'',''13'')';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.cdsQry.First;
      creamort := 0;
      creinteres := 0;
      creflat := 0;
      cremtocob := 0;
      credesgrav := 0;
      While Not DM1.cdsQry.Eof Do
      Begin
         creamort := creamort + DM1.cdsQry.FieldByName('CREAMORT').AsFloat;
         creinteres := creinteres + DM1.cdsQry.FieldByName('CREINTERES').AsFloat;
         creflat := creflat + DM1.cdsQry.FieldByName('CREFLAT').AsFloat;
         cremtocob := cremtocob + DM1.cdsQry.FieldByName('CREMTOCOB').AsFloat;
         credesgrav := credesgrav + DM1.cdsQry.FieldByName('MONCOBDESGRAV').AsFloat; // HPC_201207
         DM1.cdsQry.Next;
      End;
      DM1.cdsQry.First;
      dbgDetalles.DataSource := DM1.dsQry;
      dbgDetalles.Selected.Clear;
      dbgDetalles.Selected.Add('CRECUOTA'#9'11'#9'Cuota~Cobrada'#9#9);
      dbgDetalles.Selected.Add('CREAMORT'#9'11'#9'Amortización~Cobrada'#9#9);
      dbgDetalles.Selected.Add('CREINTERES'#9'11'#9'Interes~Cobrado'#9#9);
      dbgDetalles.Selected.Add('CREFLAT'#9'11'#9'Flat~Cobrado'#9#9);
      dbgDetalles.Selected.Add('MONCOBDESGRAV'#9'11'#9'Desgravamen~Cobrado'#9#9); // HPC_201207
      dbgDetalles.Selected.Add('CREMTOCOB'#9'11'#9'Monto~Cobrado'#9#9);
      dbgDetalles.ApplySelected;
      TNumericField(DM1.cdsQry.FieldByName('CRECUOTA')).DisplayFormat := '###';
      TNumericField(DM1.cdsQry.FieldByName('CREAMORT')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('CREINTERES')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('CREFLAT')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('MONCOBDESGRAV')).DisplayFormat := '###,###,##0.00';  // HPC_201207
      TNumericField(DM1.cdsQry.FieldByName('CREMTOCOB')).DisplayFormat := '###,###,##0.00';
      pnldetalles.Visible := True;
      pnldetalles.Top := 240;
      pnldetalles.Left := 32;
      dbgDetalles.ColumnByName('CRECUOTA').FooterValue := 'TOTAL';
      dbgDetalles.ColumnByName('CREAMORT').FooterValue := FormatFloat('###,###.#0', creamort);
      dbgDetalles.ColumnByName('CREINTERES').FooterValue := FormatFloat('###,###.#0', creinteres);
      dbgDetalles.ColumnByName('CREFLAT').FooterValue := FormatFloat('###,###.#0', creflat);
      dbgDetalles.ColumnByName('MONCOBDESGRAV').FooterValue := FormatFloat('###,###.#0', credesgrav); // HPC_201207
      dbgDetalles.ColumnByName('CREMTOCOB').FooterValue := FormatFloat('###,###.#0', cremtocob);
      stmensaje.Caption := 'CUOTAS DE CREDITOS PAGADAS POR BENEFICIOS';
   End;
  // Nivelaciones de beneficios
   If Copy(DM1.cdsDetDes.FieldByName('DESC').AsString, 1, 3) = 'NIV' Then
   Begin
      xSql := 'SELECT A.TRANSANO, A.TRANSMES, A.TRANSMTO, B.APOVALOR FROM APO301 A, APO117 B'
         + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('PVSLBENNR').AsString)
         + ' AND A.TRANSANO = B.APOANO AND A.TRANSMES = B.APOMES';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.cdsQry.First;
      transmto := 0;
      apovalor := 0;
      While Not DM1.cdsQry.Eof Do
      Begin
         transmto := transmto + DM1.cdsQry.FieldByName('TRANSMTO').AsFloat;
         apovalor := apovalor + DM1.cdsQry.FieldByName('APOVALOR').AsFloat;
         DM1.cdsQry.Next;
      End;
      DM1.cdsQry.First;
      dbgDetalles.DataSource := DM1.dsQry;
      dbgDetalles.Selected.Clear;
      dbgDetalles.Selected.Add('TRANSANO'#9'11'#9'Año de la~Nivelación'#9#9);
      dbgDetalles.Selected.Add('TRANSMES'#9'11'#9'Mes de la~Nivelación'#9#9);
      dbgDetalles.Selected.Add('TRANSMTO'#9'11'#9'Monto de la~Nivelación'#9#9);
      dbgDetalles.Selected.Add('APOVALOR'#9'11'#9'Monto del~Aporte'#9#9);
      dbgDetalles.ApplySelected;
      TNumericField(DM1.cdsQry.FieldByName('TRANSMTO')).DisplayFormat := '###,###,##0.00';
      TNumericField(DM1.cdsQry.FieldByName('APOVALOR')).DisplayFormat := '###,###,##0.00';
      pnldetalles.Visible := true;
      pnldetalles.Top := 240;
      pnldetalles.Left := 32;
      stmensaje.Caption := 'NIVELACIONES DE APORTES PAGADAS POR BENEFICIOS';
      dbgDetalles.ColumnByName('TRANSMES').FooterValue := 'TOTAL';
      dbgDetalles.ColumnByName('TRANSMTO').FooterValue := FormatFloat('###,###.#0', transmto);
      dbgDetalles.ColumnByName('APOVALOR').FooterValue := FormatFloat('###,###.#0', apovalor);
   End;
End;

Procedure TFLiquidacionBeneficio.btnImprimePrevioClick(Sender: TObject);
Begin
   DM1.xFlgGrabDocExpVirt := 'N';
   DM1.xFlgImprimePDF := 'N';
   If chkAlExpVirt.Checked Then
      Dm1.xFlgGrabDocExpVirt:='S' Else  Dm1.xFlgGrabDocExpVirt:='';
   FPrincipal.imprimeliquidacion;
   FPrincipal.imprimecargoabono;
End;

Procedure TFLiquidacionBeneficio.btnconfirmaanulaClick(Sender: TObject);
Var
   xtextoanula,
   xApo201log, xReg, xAsoId, xCredId,  xDocPag, xSql, xCrefPag, xFrmPag, xEstid, xcntflg, xinicio, xfinal, xestsol: String;
   xestfon, xcodseg :String;
Begin
   If Length(Trim(meobs.Text)) = 0 Then
   Begin
      MessageDlg('Ingrese motivo de la anulación ', mtInformation, [mbOk], 0);
      meobs.SetFocus;
      Exit;
   End;
   if lblOpe.Visible then
   begin
      If Length(Trim(meNumOpe.Text)) = 0 Then
      Begin
          MessageDlg('Ingrese el Número de Operación ', mtInformation, [mbOk], 0);
          meNumOpe.SetFocus;
          Exit;
      End;
      If Length(Trim(meFecOpe.Text)) = 0 Then
      Begin
          MessageDlg('Ingrese la Fecha de Operación ', mtInformation, [mbOk], 0);
          meFecOpe.SetFocus;
          Exit;
      End;
   end;
   If DM1.cdsCabLiq.FieldByName('CNTFLAG').AsString = 'S' Then
   Begin
      xtextoanula := '¿Seguro de extornar esta liquidación?';
      xEstid := '04';
   End
   Else
   Begin
      xtextoanula := '¿Seguro de anular esta liquidación?';
      xEstid := '13';
   End;
   If MessageDlg(xtextoanula, mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE DB2ADMIN.APO201 SET ASOTIPID = ''DO'',ASOSITID = ''DO'' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
      xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
      QuotedStr(xSql)+','+
      QuotedStr(DM1.wUsuario)+','+
      QuotedStr('PRE')
      +', ''S'' ); END;';
      DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
      xcntflg := Copy(DateToStr(Date), 7, 4) + Copy(DateToStr(Date), 4, 2);
      If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '02') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '06') Then
      Begin
      // Solicitud de la liquidación
         If DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '02' Then xestsol := '01';
         If DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '06' Then xestsol := '05';
         xSql := 'UPDATE PVS301 SET PVSLBENNR=NULL, PVSLFECBE=NULL, PVSESTADO=' + QuotedStr(xestsol)
            + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString) + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
      End;
      If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '05') Then
      Begin
      // Solicitud de la liquidación
         xSql := 'UPDATE PVS301 SET '
         + 'ASOFRESNOM = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsString) + ', ASORESNOM = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASORESNOM').AsString)
         + ', ASOFRESCESE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsString) + ', ASORESCESE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASORESCESE').AsString)
         + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString) + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
      End;
      //  SE LIMPIA EL CAMPO DE FALLECIDO AL MOMENTO DE ANULAR LA LIQUIDACION
      if DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString='02' then
      begin
         xSQL := 'UPDATE DB2ADMIN.APO201 SET FALLECIDO = ''N'', TIPO_FALL_ID = NULL WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         +' AND TIPO_FALL_ID = ''X LIQ.FALL''';
         xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
         QuotedStr(xSql)+','+
         QuotedStr(DM1.wUsuario)+','+
         QuotedStr('PRE')
         +', ''S'' ); END;';
         DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
      end;
      If DM1.cdsCabLiq.FieldByName('CNTFLAG').AsString = 'S' Then
         xEstid := '04'
      Else
         xEstid := '13';
      // Cabecera de liquidación
      // Inicio  HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
      xSql := 'UPDATE DB2ADMIN.PVS306 SET PVSESTLIQ = ' + QuotedStr(xEstid) + ', PVSFANUL = ' + QuotedStr(mefecanu.Text)
         + ', PVSUSUANUL = ' + QuotedStr(meusuanu.Text) + ', PVSMOTANUL = ' + QuotedStr(meobs.Text)
         + ', NUMOPEBAN = ' + QuotedStr(meNumOpe.Text) + ', FECOPEBAN = ' + QuotedStr(meFecOpe.Text)
         + ', ACCION_ANTERIOR=''ANULADO'' '
         + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      // Fin  HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
      DM1.DCOM1.AppServer.EjecutaSql(xSql);

      // Inicio: PRE_202211_HPC
      // Actualizando en cabecera el estado del expediente virtual.
      xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''5'' WHERE CODSOL = '+QuotedStr(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      // Fin: PRE_202211_HPC
      // Anulando los creditos pendiente
      xSql := 'SELECT ASOID, CREDID, CREDOCPAG, CREFPAG, FORPAGID FROM CRE310 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND CREESTID NOT IN (''04'',''13'', ''99'') AND CREDOCPAG = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         + ' GROUP BY ASOID, CREDID, CREDOCPAG, CREFPAG, FORPAGID';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      DM1.cdsQry.First;
      While Not DM1.cdsQry.Eof Do
      Begin
         xAsoId := DM1.cdsQry.FieldByName('ASOID').AsString;
         xCredId := DM1.cdsQry.FieldByName('CREDID').AsString;
         xDocPag := DM1.cdsQry.FieldByName('CREDOCPAG').AsString;
         xCrefPag := DM1.cdsQry.FieldByName('CREFPAG').AsString;
         xFrmPag := DM1.cdsQry.FieldByName('FORPAGID').AsString;
         AnulaPagos(xAsoId, xCreDid, xDocPag, xFrmPag, xCrefPag);
         AplicaSaldoPre(xAsoId, xCredId);
         DM1.cdsQry.Next;
      End;
     // Anulando devolución de fondo solidario
     xsql := 'SELECT NUM_DEU, SUM(NVL(IMP_COB_DEU,0)) IMP_COB_DEU  FROM DB2ADMIN.COB_FSC_PAGOS_AL_FSC WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
     +' AND NROOPE = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)+' AND EST_COB_COD NOT IN (''04'',''13'') GROUP BY NUM_DEU';
     DM1.cdsQry.Close;
     DM1.cdsQry.DataRequest(xSql);
     DM1.cdsQry.Open;
     While Not DM1.cdsQry.Eof Do
     Begin
      // Actualizando la tabla de pagos al estado de anulado
      xSql := 'UPDATE COB_FSC_PAGOS_AL_FSC SET EST_COB_COD = ''13'', EST_COB_DES = ''ANULADO'', USU_ANU = '+QuotedStr(DM1.wUsuario)
      +', FEC_HOR_ANU = SYSDATE WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND NROOPE = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      +' AND EST_COB_COD NOT IN (''04'',''13'')';
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Se verifica si existen pagos todavia para ese numero de deuda y se captura la ultima fecha de cobranza
      xSql := 'SELECT MAX(FEC_COB_DEU) FEC_COB_DEU FROM COB_FSC_PAGOS_AL_FSC WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      +' AND NUM_DEU = '+QuotedStr(DM1.cdsQry.FieldByName('NUM_DEU').AsString)+' AND EST_COB_COD NOT IN (''04'',''13'')';
      DM1.cdsQry1.Close;
      DM1.cdsQry1.DataRequest(xSql);
      DM1.cdsQry1.Open;
      // Actualizando la cabecera
      If DM1.cdsQry1.FieldByName('FEC_COB_DEU').AsString = '' Then xestfon := '02' Else xestfon := '27';
        xSql := 'UPDATE COB_FSC_DEUDA_FSC_CAB SET'
        +' IMP_COB_FSC = IMP_COB_FSC - '+FloatToStr(DM1.cdsQry.FieldByName('IMP_COB_DEU').AsFloat)
        +',IMP_SAL_FSC = NVL(IMP_SAL_FSC,0) + '+FloatToStr(DM1.cdsQry.FieldByName('IMP_COB_DEU').AsFloat)
        +', ULT_FEC_COB = '+QuotedStr(DM1.cdsQry1.FieldByName('FEC_COB_DEU').AsString)+', ID_EST_FSC = '+QuotedStr(xestfon)
        +' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND NUM_DEU = '+QuotedStr(DM1.cdsQry.FieldByName('NUM_DEU').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      DM1.cdsQry.Next;
    End;

    // Cartas de designación
      xSql := 'UPDATE PVS302 SET PVSLBENNR = NULL WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      xSql := 'UPDATE PVS303 SET PVSLBENNR = NULL WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Retenciones judiciales
      xSql := 'UPDATE PVS304 SET PVSLBENNR = NULL WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      xSql := 'UPDATE PVS305 SET PVSLBENNR = NULL WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Familiares
      xSql := 'UPDATE APO203 SET PVSLBENNR = NULL WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         + ' AND NVL(ANULADO,''N'')<>''S'' ';
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Eliminando las libretas en el PVS308
      xSql := 'DELETE PVS308 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Anulando aportes registrados por nivelaciones
      // Tomando los registros del apo301 para pasarlos al apo313
      xSql := 'INSERT INTO APO313 (ASOID, TRANSID , USEID , USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, TMONID, BANCOID, CCBCOID, TRANSNOPE, TRANSFOPE,'
         + ' TRANSFFCIND, TRANSANO, TRANSMES, TRANSMTO, TRANSMTODEV, SALDOANT, INTERESMTO, SALDO, SALDOBONUS, BONUSMTO, INTERESPORC, BONUSPORC, TRANSINTID, USUARIO,'
         + ' APOFRECL, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, TRANSPRV, APOFNP, FECCTAIND , APOFDEV, DEVANO, DEVMES, FORPAGOABR, DPTOID, DPTOABR , CIUDID, FREG,'
         + ' HREG, TRANSAAMM, TRANSAATRI, TRANSTRIM, TRANSSEM, TRANSAASEM, APOFCNT, APOSEC, CIAID, TIPDESEID, TIPDESEABR, BCOGIRO, DPTOGIRO, AGENBANCOID, NRONABO,'
         + ' NROFICIO, DETRCOBID, USERCOBID, RCOBID, BANCOIDG, AGENCIDG, FILLER, FCIERRE, CNTCONTA, DOCID, PVSLBENNR, FLGNIV, APOSECID, APO301ID, FLGRECIBO, CNTANOMM, CNTFLAG)'
         + ' SELECT ASOID, TRANSID , USEID , USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, TMONID, BANCOID, CCBCOID, TRANSNOPE, TRANSFOPE,'
         + ' TRANSFFCIND, TRANSANO, TRANSMES, TRANSMTO, TRANSMTODEV, SALDOANT, INTERESMTO, SALDO, SALDOBONUS, BONUSMTO, INTERESPORC, BONUSPORC, TRANSINTID, USUARIO,'
         + ' APOFRECL, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, TRANSPRV, APOFNP, FECCTAIND , APOFDEV, DEVANO, DEVMES, FORPAGOABR, DPTOID, DPTOABR , CIUDID, FREG, HREG,'
         + ' TRANSAAMM, TRANSAATRI, TRANSTRIM, TRANSSEM, TRANSAASEM, APOFCNT, APOSEC, CIAID, TIPDESEID, TIPDESEABR, BCOGIRO, DPTOGIRO, AGENBANCOID, NRONABO, NROFICIO, DETRCOBID,'
         + ' USERCOBID, RCOBID, BANCOIDG, AGENCIDG, FILLER, FCIERRE, CNTCONTA, DOCID, PVSLBENNR, FLGNIV, APOSECID, APO301ID, FLGRECIBO, CNTANOMM, CNTFLAG FROM APO301 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Eliminando los registros del apo301
      xSql := 'DELETE APO301 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Anulando devoluciones de aportes
      xSql := 'SELECT * FROM APO305 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      While Not DM1.cdsQry.Eof Do
      Begin
         xSql := 'INSERT INTO APO313 (ASOID, TRANSID , USEID , USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, TMONID, BANCOID, CCBCOID, TRANSNOPE, TRANSFOPE,'
            + ' TRANSFFCIND, TRANSANO, TRANSMES, TRANSMTODEV, SALDOANT, INTERESMTO, SALDO, SALDOBONUS, BONUSMTO, INTERESPORC, BONUSPORC, TRANSINTID, USUARIO,'
            + ' APOFRECL, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, TRANSPRV, APOFNP, FECCTAIND , APOFDEV, DEVANO, DEVMES, FORPAGOABR, DPTOID, DPTOABR , CIUDID, FREG,'
            + ' HREG, TRANSAAMM, TRANSAATRI, TRANSTRIM, TRANSSEM, TRANSAASEM, APOFCNT, APOSEC, CIAID, TIPDESEID, TIPDESEABR, BCOGIRO, DPTOGIRO, AGENBANCOID, NRONABO,'
            + ' NROFICIO, DETRCOBID, USERCOBID, RCOBID, BANCOIDG, AGENCIDG, FILLER, FCIERRE, CNTCONTA, DOCID, PVSLBENNR, FLGNIV, APOSECID, APO301ID, FLGRECIBO, CNTANOMM, CNTFLAG)'
            + ' SELECT ASOID, TRANSID , USEID , USEABR, UPAGOID, UPAGOABR, UPROID, UPROABR, TMONID, BANCOID, CCBCOID,' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString)
            + ', TRANSFFCIND, TRANSANO, TRANSMES, TRANSMTODEV, SALDOANT, INTERESMTO, SALDO, SALDOBONUS, BONUSMTO, INTERESPORC, BONUSPORC, TRANSINTID, USUARIO,'
            + ' APOFRECL, ASOCODMOD, ASOCODAUX, FORPAGOID, ASOAPENOM, TRANSPRV, APOFNP, FECCTAIND , APOFDEV, DEVANO, DEVMES, FORPAGOABR, DPTOID, DPTOABR , CIUDID, FREG, HREG,'
            + ' TRANSAAMM, TRANSAATRI, TRANSTRIM, TRANSSEM, TRANSAASEM, APOFCNT, APOSEC, CIAID, TIPDESEID, TIPDESEABR, BCOGIRO, DPTOGIRO, AGENBANCOID, NRONABO, NROFICIO, DETRCOBID,'
            + ' USERCOBID, RCOBID, BANCOIDG, AGENCIDG, FILLER, FCIERRE, CNTCONTA, DOCID, PVSLBENNR, FLGNIV, APOSECID, APO301ID, FLGRECIBO, CNTANOMM, CNTFLAG'
            + ' FROM APO301 WHERE ASOID = ' + QuotedStr(DM1.cdsQry.FieldByName('ASOID').AsString)
            + ' AND TRANSANO = ' + QuotedStr(DM1.cdsQry.FieldByName('APOANO').AsString)
            + ' AND TRANSMES = ' + QuotedStr(DM1.cdsQry.FieldByName('APOMES').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         xSql := 'UPDATE APO305 SET USUANU =' + QuotedStr(DM1.wUsuario)
            + ', FECANU = SYSDATE, OBSANU = ' + QuotedStr('ANULACION DE LA LIQUIDACION DE BENEFICIO Nº ' + DM1.cdsCabLiq.FieldByname('PVSLBENNR').AsString)
            + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry.FieldByName('ASOID').AsString)
            + ' AND APOANO = ' + QuotedStr(DM1.cdsQry.FieldByName('APOANO').AsString)
            + ' AND APOMES = ' + QuotedStr(DM1.cdsQry.FieldByName('APOMES').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         DM1.cdsQry.Next;
      End;
      // Marcando en el apo313
      xSql := 'UPDATE APO313 SET CNTANOMMN = ' + QuotedStr(xcntflg)
         + ', OBSANULA  = ' + QuotedStr('ANULACION DE LA LIQUIDACION DE BENEFICIO Nº ' + DM1.cdsCabLiq.FieldByname('PVSLBENNR').AsString)
         + ', FECANULA  = SYSDATE'
         + ', USUANULA  = ' + QuotedStr(DM1.wUsuario)
         + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Eliminando de la tabla de cheques
      xSql := 'DELETE PVS_CHE_GEN_CAB WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      // Limpiando tabla de aso_resoluciones
      xSql := 'UPDATE ASO_RESOLUCIONES SET LIQUIDADO = NULL, NUMLIQ=NULL, FECLIQ= NULL WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND NUMLIQ = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      xSQL:='Update COB_APLI_CCI_DET '
           +   'SET NUMLIQBEN = null '
           + 'where NUMLIQBEN = '+QuotedStr( DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString );
      DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      meobs.Text := '';
      pnlmenanu.Visible := True;
      pnlanula.Visible := False;
      btnAnulaLiqBen.Enabled := False;
      btnVerObsAnula.Enabled:=true;
      btnModForPagLiqBen.Enabled := False;
      btnmodresnom.Enabled := False;
      xinicio := Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsDateTime), 4, 2);
      xfinal := Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsDateTime), 4, 2);
      DM1.actualizaaportes(DM1.cdsCabLiq.FieldByName('ASOID').AsString, DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString, DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString, xinicio, xfinal, 'A');
      xcodseg := DM1.CodigoSeguimiento(DM1.cdsCabLiq.FieldByName('ASOID').AsString, DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString);
      xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString)
            +', '+QuotedStr('03')+', '+QuotedStr('21') +', TRUNC(SYSDATE), '+QuotedStr(DM1.wUsuario)+', '+QuotedStr(meobs.Text)+','+QuotedStr(xcodseg)+'); End;';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      meobs.Text := '';
      DM1.xSgr := 'G';
      DM1.xanula := 'S';
      DM1.numeroLiquidacion := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;

      If Trim(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then
      Begin
        xSql := 'DELETE FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_ADJ WHERE CODSOL = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString)+' AND CODDOC IN(''16'',''34'',''20'',''27'',''21'')';
        DM1.DCOM1.AppServer.EjecutaSql(xSql);
        btnRegenerarDocumentosClick(Sender);
      End;

      xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO,'
      +' A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI,'
      +' A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID, A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM,'
      +' A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, A.AUTDESAPO,'
      +' A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES,'
      +' TRUNC(A.PVSLFECBE) PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
      +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
      +' WHERE A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = '+QuotedStr('L')
      +' AND A.PVSLBENNR ='+QuotedStr(Trim(DM1.numeroLiquidacion))
      +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+) ORDER BY A.PVSLFECBE DESC';
      DM1.cdsCabLiq.Close;
      DM1.cdsCabLiq.DataRequest(xSql);
      DM1.cdsCabLiq.Open;
      edtMsjMotivoAnula.Text := DM1.cdsCabLiq.Fieldbyname('PVSMOTANUL').AsString;
      MessageDlg('Anulación Ok', mtInformation, [mbOk], 0);
      BotonesEstado(False);
   // BotonesEstado( True );
   // btncerrar.OnClick(btncerrar);
      
   End;
End;

Procedure TFLiquidacionBeneficio.btncerrarClick(Sender: TObject);
Var xSql:String;
Begin
   xSql := 'Begin'
   // +' SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
   +' SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+','
   + quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + '); '
   +'End; ';
   DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
   try
     DM1.numeroLiquidacion :=  DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   Except
      DM1.numeroLiquidacion := DM1.numeroLiquidacion;
   End;
   pnlMsj.Visible := False;
   FLiquidacionBeneficio.Close;
End;

Procedure TFLiquidacionBeneficio.btnAnulaLiqBenClick(Sender: TObject);
Var
   xSql, xtipo: String;
   sMensaje, sDatosBanco : String;
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnAnulaLiqBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   If DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '05' Then
   Begin
      MessageDlg(' No esta permitida la anulación de una re-liquidación ', mtInformation, [mbOk], 0);
      sNuevaLiq := 'N';
      Exit;
   End;
   If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '13') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '04') Then
   Begin
      If DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '13' Then
         xtipo := 'Anulado'
      Else
         xtipo := 'Extornado';
      MessageDlg('Esta Liquidación' + #13 + 'ya se encuentra ' + xtipo, mtCustom, [mbOk], 0);
      sNuevaLiq := 'N';
      Exit;
   End;
   // Inicio: PRE_202211_HPC
   // No procede la anulación, si la liquidación se encuentra en estadio de aprobado.
   If (DM1.cdsCabLiq.FieldByName('APROBADO').AsString = 'S') And (Trim(DM1.cdsCabLiq.FieldByName('CNTFLAG').AsString) = '') Then
   Begin
      MessageDlg('La liquidación no puede ser anulado porque se encuentra en estado de aprobado.' +#13+ 'Proceda a retirar la aprobación antes de su anulación.', mtInformation, [mbOk], 0);
      Exit;
   End;
   // Fin: PRE_202211_HPC
   if DM1.cdsCabLiq.FieldByName('numbenori').AsString<>'' then
   begin
      // chequeando si ya se genero oficios
      xSql:='SELECT PVSLBENNR, PVSFANUL, NUMBENORI FROM PVS306 '
           + 'WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('NUMBENORI').AsString)
           + ' AND PVSESTLIQ IN (''13'',''04'')';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      if DM1.cdsQry.Recordcount>0 then
      begin
          If MessageDlg('Esta liquidación es copia de '+DM1.cdsCabLiq.FieldByName('NUMBENORI').AsString
              +', Extornada el dia '+DM1.cdsQry.FieldByName('PVSFANUL').AsString + #13 + '¿ Seguro de Extornar ? ', mtConfirmation, [mbYes, mbNo], 0) <> mrYes Then
             Exit;
      end
   end;
   sDatosBanco:='N';
   // chequeando si ya se genero oficios
   xSql := 'SELECT * FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID IN (''FPG'', ''RET'') AND NVL(FLGVOUCHER,''X'') = ''N''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   While Not DM1.cdsQry.Eof Do
   Begin
      If (DM1.cdsQry.FieldByName('PVSLNOFC').AsString <> '') Or (DM1.cdsQry.FieldByName('NROCHEQUE').AsString <> '') Then
      Begin
         sDatosBanco:='S';
         if sNuevaLiq = 'S' then
            sMensaje:='¿ Seguro de Copiar Liquidación ? '
         else
            sMensaje:='¿ Seguro de Extornar ? ';
         If MessageDlg('La liquidación ya genero oficio(s) y/o cheque(s)' + #13 + sMensaje, mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
            Break
         else
         begin
            sNuevaLiq := 'N';
            Exit;
         end;
      End;
      DM1.cdsQry.Next;
   End;
   meusuanu.Text := DM1.wUsuario;
   mefecanu.Text := DateToStr(date);
   meobs.Text := '';
   pnlanula.Visible := True;
   btnconfirmaanula.Caption := btnAnulaLiqBen.Caption;
   If DM1.cdsCabLiq.FieldByName('CNTFLAG').AsString = 'S' Then
      gbanula.Caption := ' Extorno de Beneficios '
   Else
      gbanula.Caption := ' Anulación de Beneficios ';
   pnlanula.Top := 210;
   pnlanula.Left := 30;
   if sNuevaLiq = 'S' then
   begin
      btnconfirmaanula.Visible:=False;
      bbtnNueva.Visible:=True;
   end
   else
   begin
      btnconfirmaanula.Visible:=True;
      bbtnNueva.Visible:=False;
   end;
   if sDatosBanco='S' then
   begin
      lblOpe.Visible:=True;
      lblFec.Visible:=True;
      Panel13.Visible:=True;
      Panel12.Visible:=True;
   end
   else
   begin
      lblOpe.Visible:=False;
      lblFec.Visible:=False;
      Panel13.Visible:=False;
      Panel12.Visible:=False;
   end;
   BotonesEstado( False );
   meobs.SetFocus;
End;

Procedure TFLiquidacionBeneficio.BotonesEstado( bEstado : Boolean );
begin
   btnAnulaLiqBen.Enabled          := bEstado;
   btndesdev.Enabled               := bEstado;
   btnModForPagLiqBen.Enabled      := bEstado;
   btnImprimePrevio.Enabled        := True;
   btnmodresnom.Enabled            := bEstado;
   btnAdjLiqben.Enabled            := bEstado;
   btnValidaLiqBen.Enabled         := bEstado;
   btnGrabaCredito.Enabled         := bEstado;
   btngrabFSCDES.Enabled           := bEstado;
end;
// Fin  HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios


Procedure TFLiquidacionBeneficio.btncerraranulacionClick(Sender: TObject);
Begin
   pnlanula.Visible := False;
// Inicio  HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
   BotonesEstado( True );
   sNuevaLiq:='N';
// Fin   HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
End;

Procedure TFLiquidacionBeneficio.btncerrargridClick(Sender: TObject);
Begin
   pnldetalles.Visible := False;
End;

Procedure TFLiquidacionBeneficio.btnModForPagLiqBenClick(Sender: TObject);
Var
   xSql: String;
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnModForPagLiqBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   DM1.numeroLiquidacion := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   If DM1.cdsCabLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
   Begin
      xSql := 'SELECT * FROM PVS307 A WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         + ' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N''';
      DM1.cdsDetLiq.Close;
      DM1.cdsDetLiq.DataRequest(xSql);
      DM1.cdsDetLiq.Open;
      If (DM1.cdsDetLiq.FieldByName('PVSLNOFC').AsString <> '') Or (DM1.cdsDetLiq.FieldByName('NROCHEQUE').AsString <> '') Then
      Begin
         MessageDlg(' Liquidación ya desembolsada.' + #13 + ' No puede ser modificada ', mtCustom, [mbOk], 0);
         Exit;
      End;
      If DM1.cdsDetLiq.FieldByName('PVSLMONTO').AsFloat = 0 Then
      Begin
         MessageDlg(' Monto del beneficio es Cero ', mtCustom, [mbOk], 0);
         Exit;
      End;
      Try
         FModificaformadepago := TFModificaformadepago.Create(Self);
         FModificaformadepago.ShowModal;
      Finally
         FModificaformadepago.Free;
      End;
   End
   Else
  // En caso que sean por deudos
   Begin
      Try
         FModdeudos := TFModdeudos.create(Self);
         FModdeudos.ShowModal;
      Finally
         FModdeudos.Free;
      End;
   End;
   If DM1.xmoddeu = 'S' Then btncerrar.OnClick(btncerrar);
   DM1.totalMontoFormadePago := 0;
   FPrincipal.cargadetalleformadepago;
   TNumericField(DM1.cdsForPag.FieldByName('MONTO')).DisplayFormat := '###,###,##0.00';
   dbgForPag.ColumnByName('DESC').FooterValue := 'TOTAL PAGOS';
   dbgForPag.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.totalMontoFormadePago);
End;

Procedure TFLiquidacionBeneficio.btnmodresnomClick(Sender: TObject);
Var
   xSql: String;
Begin
   xSql := 'SELECT * FROM PVS307 A WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N''';
   DM1.cdsDetLiq.Close;
   DM1.cdsDetLiq.DataRequest(xSql);
   DM1.cdsDetLiq.Open;
   DM1.cdsDetLiq.First;
   While Not DM1.cdsDetLiq.Eof Do
   Begin
      If (DM1.cdsDetLiq.FieldByName('PVSLNOFC').AsString <> '') Or (DM1.cdsDetLiq.FieldByName('NROCHEQUE').AsString <> '') Then
      Begin
         MessageDlg(' Liquidación ya desembolsada.' + #13 + ' No puede ser modificada ', mtCustom, [mbOk], 0);
         Exit;
      End;
      DM1.cdsDetLiq.Next;
   End;
   Try
      Fmodificacionresolucion := TFmodificacionresolucion.Create(Self);
      Fmodificacionresolucion.ShowModal;
   Finally
      Fmodificacionresolucion.Free;
   End;
End;



Procedure TFLiquidacionBeneficio.AnulaPagos(xAsoId, xCreDid, xDocPag, xFrmPag, xFecPag: String);
Var
   xSQL, rSQL, xObs: String;   
   xcreestid, xcreestado: String;
Begin
   xSQL := 'SELECT ASOID,ASOCODMOD,ASOCODAUX,USEID,TIPCREID,CREDID,CRECUOTA,CREFPAG ' +
      ',CREAMORT,CREINTERES,CREFLAT,CREMTOCOB,TMONID,TCAMBIO,USUARIO,FREG,HREG,UPROID,DPTOID,UPAGOID,BANCOID,CCBCOID,ASOAPENOM,ARCHIVOFTP,CREOBS,CREANO,NROOPE,NRONABO,AREAID,CREMES,CREMTODEV,FORPAGOABR,TRANSINTID,CREESTID,CREESTADO,CREMTOCUO ' +
      ',CREDOCPAG,AGENBCOID,FORPAGID,FORPAGABR,NROREFINAN,CREFLAGDEV,CREESTANT,CREESTANTDES,NROOPETMP,FOPERACTMP,ASOSITID,CNTANOMM,TIPOCONT,NVL(CREMTOEXC,0) CREMTOEXC,NVL(CREAPLEXC,0) CREAPLEXC,PERCONTA,TIPNABO,CNTFLAG'
      +',MONCOBDESGRAV, IDEEXT, COBCROCER, CREFLATFSC, CREFLATADM  FROM CRE310'
      +' WHERE ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid)) + ' AND CREDOCPAG=' + QuotedStr(Trim(xDocPag)) + ' AND FORPAGID=' + QuotedStr(Trim(xFrmPag)) + ' AND CREFPAG =To_Date(' + QuotedStr(Trim(xFecPag)) + ',''dd/mm/yyyy'') AND CREESTID NOT IN (''04'',''13'', ''99'') Order By ASOID,CREDID,CRECUOTA';
   DM1.cdsCuotas.Close;
   DM1.cdsCuotas.DataRequest(xSQL);
   DM1.cdsCuotas.Open;
   If DM1.cdsCuotas.RecordCount > 0 Then
   Begin
      If DM1.cdsCuotas.FieldByName('CNTFLAG').AsString = 'S' Then
      Begin
         xcreestid := '04';
         xcreestado := 'EXTORNADO';
         xObs := 'CUOTA EXTORNADA DESDE EL MODULO DE BENEFICIO POR EXTORNO DE LIQUIDACION';
      End
      Else
      Begin
         xcreestid := '13';
         xcreestado := 'ANULADO';
         xObs := 'CUOTA ANULADA DESDE EL MODULO DE BENEFICIO POR ANULACION DE LIQUIDACION';
      End;
      rSQL := 'UPDATE CRE310 '
         + '   SET CREESTID = ' + QuotedStr(xcreestid) + ', CREESTADO = ' + QuotedStr(xcreestado) + ' WHERE'
         + ' ASOID=' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid))
         + ' AND CREDOCPAG=' + QuotedStr(Trim(xDocPag)) + ' AND FORPAGID=' + QuotedStr(Trim(xFrmPag))
         + ' AND CREFPAG =To_Date(' + QuotedStr(Trim(xFecPag)) + ',''dd/mm/yyyy'') ';
      DM1.DCOM1.AppServer.EjecutaSql(rSQL);
      DM1.cdsCuotas.First;
      While Not DM1.cdsCuotas.Eof Do
      Begin
         rSQL:='Begin SP_ACT_CRE302('''+Trim(DM1.cdsCuotas.FieldByName('ASOID').AsString)+''','''+DM1.cdsCuotas.FieldByName('CREDID').AsString+''','+DM1.cdsCuotas.FieldByName('CRECUOTA').AsString+'); End;';
         DM1.DCOM1.AppServer.EjecutaSql(rSQL);
         DM1.cdsCuotas.Next;
      End;
      DM1.cdsCuotas.First;
      While Not DM1.cdsCuotas.Eof Do
      Begin
         rSQL := 'INSERT INTO COB901(ASOID,ASOCODMOD,ASOCODAUX,USEID,TIPCREID,CREDID,CRECUOTA,CREFPAG ' +
            ',CREAMORT , CREINTERES, CREFLAT,CREMTOCOB,TMONID, ' +
            'TCAMBIO,USUARIO,FREG,HREG,UPROID,DPTOID,UPAGOID,BANCOID,CCBCOID,ASOAPENOM,ARCHIVOFTP,CREOBS,CREANO,NROOPE,NRONABO,AREAID, ' +
            'CREMES,CREMTODEV,FORPAGOABR,TRANSINTID,CREESTID,CREESTADO,CREMTOCUO ' +
            ',CREDOCPAG,AGENBCOID,FORPAGID,FORPAGABR,NROREFINAN,CREFLAGDEV,CREESTANT,CREESTANTDES,NROOPETMP,FOPERACTMP,ASOSITID,CNTANOMM,TIPOCONT,CREMTOEXC,CREAPLEXC,PERCONTA,TIPNABO,CNTFLAG'
            +',CREMENANU,USRANULA,FECANULA, MONCOBDESGRAV, IDEEXT, COBCROCER, CREFLATFSC, CREFLATADM)' +
            'VALUES (' + QuotedStr(DM1.cdsCuotas.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('ASOCODMOD').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('ASOCODAUX').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('USEID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('TIPCREID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREDID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CRECUOTA').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREFPAG').AsString) + ',' + DM1.cdsCuotas.FieldByName('CREAMORT').AsString + ',' + DM1.cdsCuotas.FieldByName('CREINTERES').AsString + ',' + DM1.cdsCuotas.FieldByName('CREFLAT').AsString + ',' + DM1.cdsCuotas.FieldByName('CREMTOCOB').AsString + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('TMONID').AsString) + ',' + DM1.cdsCuotas.FieldByName('TCAMBIO').AsString + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('USUARIO').AsString) + ' ' +
            ',' + QuotedStr(DateToStr(DM1.cdsCuotas.FieldByName('FREG').AsDateTime)) + ',' + QuotedStr(DateToStr(DM1.cdsCuotas.FieldByName('HREG').AsDateTime)) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('UPROID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('DPTOID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('UPAGOID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('BANCOID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CCBCOID').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsCuotas.FieldByName('ASOAPENOM').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('ARCHIVOFTP').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREOBS').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREANO').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('NROOPE').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('NRONABO').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('AREAID').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREMES').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREMTODEV').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('FORPAGOABR').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('TRANSINTID').AsString)+
            ',' + QuotedStr(xcreestid) + ',' + QuotedStr(xcreestado) + ',' + DM1.cdsCuotas.FieldByName('CREMTOCUO').AsString + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREDOCPAG').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('AGENBCOID').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsCuotas.FieldByName('FORPAGID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('FORPAGABR').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('NROREFINAN').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREFLAGDEV').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREESTANT').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CREESTANTDES').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('NROOPETMP').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('FOPERACTMP').AsString) + ' ' +
            ',' + QuotedStr(DM1.cdsCuotas.FieldByName('ASOSITID').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CNTANOMM').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('TIPOCONT').AsString) + ',' + DM1.cdsCuotas.FieldByName('CREMTOEXC').AsString + ',' + DM1.cdsCuotas.FieldByName('CREAPLEXC').AsString + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('PERCONTA').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('TIPNABO').AsString) + ',' + QuotedStr(DM1.cdsCuotas.FieldByName('CNTFLAG').AsString) + ',' + QuotedStr(Trim(xobs)) + ' ' +
            ',' + QuotedStr(DM1.wUsuario) + ',SYSDATE'
            +','+ DM1.cdsCuotas.FieldByName('MONCOBDESGRAV').AsString
            +','+ QuotedStr(DM1.cdsCuotas.FieldByName('IDEEXT').AsString)
            +','+ QuotedStr(DM1.cdsCuotas.FieldByName('COBCROCER').AsString)
            +','+ DM1.cdsCuotas.FieldByName('CREFLATFSC').AsString
            +','+ DM1.cdsCuotas.FieldByName('CREFLATADM').AsString
            + ')';
         DM1.DCOM1.AppServer.EjecutaSql(rSQL);
         DM1.cdsCuotas.Next;
      End;
   End;
End;

Procedure TFLiquidacionBeneficio.AplicaSaldoPre(xAsoId, xCreDid: String);
Var
   xSaldoAct: Currency;
   xSql: String;
Begin
   xSaldoAct := DM1.SaldoActual(xAsoId, xCreDid, '0');
   DM1.cdsCreditos.Close;
   xSql := 'SELECT ASOID,CREDID,CREESTID,CREESTADO,CRESDOACT '
      + '  FROM CRE301'
      + ' WHERE ASOID = ' + QuotedStr(Trim(xAsoId)) + ' AND CREDID=' + QuotedStr(Trim(xCreDid))
      + '   AND CREESTID IN (''02'',''21'')';
   DM1.cdsCreditos.DataRequest(xSql);
   DM1.cdsCreditos.Open;
   If xSaldoAct > 0 Then
   Begin
      DM1.cdsCreditos.Edit;
      DM1.cdsCreditos.fieldbyname('CRESDOACT').AsFloat := xSaldoAct;
      DM1.cdsCreditos.fieldbyname('CREESTID').AsString := '02';
      DM1.cdsCreditos.fieldbyname('CREESTADO').AsString := 'POR COBRAR';
      DM1.cdsCreditos.ApplyUpdates(0);
   End
   Else
   Begin
      DM1.cdsCreditos.Edit;
      DM1.cdsCreditos.fieldbyname('CREESTID').AsString := '21';
      DM1.cdsCreditos.fieldbyname('CREESTADO').AsString := 'CANCELADO';
      DM1.cdsCreditos.fieldbyname('CRESDOACT').AsFloat := xSaldoAct;
      DM1.cdsCreditos.ApplyUpdates(0);
   End;
   DM1.cdsCreditos.Close;
End;



procedure TFLiquidacionBeneficio.bbtnCopiarClick(Sender: TObject);
begin
   sNuevaLiq := 'S';
   btnAnulaLiqBenClick(self);
end;
Procedure TFLiquidacionBeneficio.CopiarLiquidacion;
begin
      DM1.totalMontoDescuento:= DM1.montoDescuento;
      DM1.formadepago( DM1.cdsCabLiq.FieldByName('ASOID').AsString );
      DM1.DCOM1.AppServer.SOLStartTransaction;
      Try
         DM1.cntanomm := Copy(DateToStr(DM1.FechaSys), 7, 4) + Copy(DateToStr(DM1.FechaSys), 4, 2);
         DM1.numeroLiquidacion := DM1.Gennumliq;
         CopiaBeneficio;
         GrabaDetFamilia;
         DM1.Grabafamiliares(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         ActualizarDetalleLiquidacion;
         DM1.DCOM1.AppServer.SOLCommit;
         MessageDlg('Liquidación Generada de manera satisfactoria', mtInformation, [mbOk], 0);
         bbtnCopiar.Enabled := False;
         DM1.xSgr := 'G';
         btncerrar.OnClick(btncerrar);
      Except
         MessageDlg('Error al intentar actualizar la Base de datos', mtInformation, [mbOk], 0);
         DM1.DCOM1.AppServer.SOLRollBack;
         bbtnCopiar.Enabled := False;
         DM1.xSgr := 'G';
         btncerrar.OnClick(btncerrar);
         Exit;
      End;
end;

Procedure TFLiquidacionBeneficio.ActualizarDetalleLiquidacion;
Var
   xSql: String;
Begin
   // Pago de Creditos
   xSql:='UPDATE CRE310 '
       +   'SET CREDOCPAG = '''+DM1.numeroLiquidacion+''' '
      + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      + '   AND CREDOCPAG = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + '   AND CREESTID NOT IN (''04'', ''13'')';
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   //  Descuentos por aplicaciones de CCI
   xSql:='update COB_APLI_CCI_DET '
        +  ' SET NUMLIQBEN=' + QuotedStr(DM1.numeroLiquidacion)
        +' WHERE NUMLIQBEN=' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +  ' AND ASOID = '   + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Nivelaciones
   xSql:='UPDATE APO301 '
      + '   SET TRANSNOPE = ' + QuotedStr(DM1.numeroLiquidacion)
      + ' WHERE ASOID = '     + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      + '   AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Devoluciones
   xSql:='UPDATE APO305 '
      + '   SET TRANSNOPE = ' + QuotedStr(DM1.numeroLiquidacion)
      + ' WHERE ASOID     = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      + '   AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + '   AND USUANU IS NULL';
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // cobros realizados al fondo solidario
   xSql:='UPDATE COB_FSC_PAGOS_AL_FSC '
      +  '   SET NROOPE = '+ QuotedStr(DM1.numeroLiquidacion)
      +  ' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      +  '   AND NROOPE = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      +  '   AND EST_COB_COD NOT IN (''04'',''13'')';
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Resoluciones
   xSql:='UPDATE ASO_RESOLUCIONES '
      +  '   SET NUMLIQ = '+ QuotedStr(DM1.numeroLiquidacion)
      +  ' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      +  '   AND NUMLIQ = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Expediente
   xSql:='UPDATE PVS301 '
        +   'SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion)+', '
        +       'PVSLFECBE = TO_DATE(SYSDATE) '
        + 'WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
        +  ' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Cartas de designación
   xSql:='UPDATE PVS302 '
        +   'SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion)
        + 'WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
        +  ' AND ( PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +   ' OR PVSLBENNR IS NULL )';
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Cartas de designación
   xSql:='UPDATE PVS303 '
        +  ' SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + ' '
        + 'WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
        +  ' AND ( PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +   ' OR PVSLBENNR IS NULL )';
   DM1.DCOM1.AppServer.EjecutaSql(xSql);
   // Retenciones judiciales
   xSql:='UPDATE PVS304 '
        +  ' SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + ' '
        + 'WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
         + ' AND ( PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +   ' OR PVSLBENNR IS NULL )';
   DM1.DCOM1.AppServer.EjecutaSql(xSql);
   // Retenciones judiciales
   xSql:='UPDATE PVS305 '
        +  ' SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + ' '
        + 'WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
        +  ' AND ( PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +   ' OR PVSLBENNR IS NULL )';
   DM1.DCOM1.AppServer.EjecutaSql(xSql);
   // Familiares
   xSql:='UPDATE APO203 '
        +  ' SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + ' '
        + 'WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
        +  ' AND ( PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +   ' OR PVSLBENNR IS NULL )';
   DM1.DCOM1.AppServer.EjecutaSql(xSql);
   // Libretas
   xSql:='UPDATE PVS308 '
        +  ' SET PVSLBENNR = ' + QuotedStr(DM1.numeroLiquidacion) + ' '
        + 'WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByname('ASOID').AsString)
        +  ' AND ( PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +   ' OR PVSLBENNR IS NULL )';
   DM1.DCOM1.AppServer.EjecutaSql(xSql);
End;


Procedure TFLiquidacionBeneficio.GrabaDetFamilia;
Var
   item: Integer;
    xValor: Double;
   xSql, xVoucher: String;
begin
   xSql:='delete from PVS307 '
        + 'where pvslbennr='''+DM1.numeroLiquidacion+''' and pvslagrid=''FPG''';
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   // Formas de Pago (PVS307)
   DM1.numeroVoucherLib := '';
   DM1.numeroVoucher := '';
   item := 0;
   DM1.cdsForPag.First;
   While Not DM1.cdsForPag.Eof Do
   Begin
      item := item + 1;
      // Tomando voucher para las libretas de ahorros y otras formas de pago
      If (DM1.cdsForPag.FieldByName('FORPAGID').AsString = '11') And (DM1.numeroVoucherLib = '') Then DM1.numeroVoucherLib := DM1.Gennumvou;
      If (DM1.cdsForPag.FieldByName('FORPAGID').AsString <> '11') Then DM1.numeroVoucher := DM1.Gennumvou;
      If DM1.cdsForPag.FieldByName('FORPAGID').AsString = '11' Then
         xVoucher := DM1.numeroVoucherLib
      Else
         xVoucher := DM1.numeroVoucher;
      If DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat = 0 Then
         xValor := 0
      Else
         xValor := DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat;
      xSql := 'INSERT INTO PVS307 (CIAID, PVSLBENNR, PVSLTIPBE,PVSLAGRID,PVSLSEC,PVSLCONCE,PVSLMONTO,USUARIO,FREG,'
         + ' HREG,PVSLNVOU,BANCOID, FORPAGOID, PVSLSALDO, PVSNOMBRE,FLGVOUCHER, AGENBCOID, PVSLDNIBEN, PVSLNCTA, APENOMTUT,'
         + ' DOCIDETUT, FECNACMEN, PORDES, APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, APECASCOB, APENOMCOB)'
         + ' VALUES (' + QuotedStr('02') + ',' + QuotedStr(DM1.numeroLiquidacion) + ',' + QuotedStr(DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString)
         + ',' + QuotedStr('FPG') + ',' + IntToStr(item) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString) + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
         + ',' + QuotedStr(DM1.wUsuario) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, ' + QuotedStr(xVoucher) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FORPAGID').AsString)
         + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
         + ',' + QuotedStr('S') + ',' + QuotedStr(DM1.cdsForPag.FieldByName('AGENBCOID').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLNCTA').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMTUT').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DOCIDETUT').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FECNACMEN').AsString)
         + ',' + FloatToStr(xValor)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEPATTUT').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEMATTUT').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('NOMTUT').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEPATCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEMATCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('NOMCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CODRELCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CODZIPCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('TELFIJCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('TELMOVCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APECASCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMCOB').AsString)
         + ')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      DM1.cdsForPag.Next;
      item := item + 1;
      If DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat = 0 Then
         xValor := 0
      Else
         xValor := DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat;
      xSql := 'INSERT INTO PVS307 (CIAID, PVSLBENNR, PVSLTIPBE,PVSLAGRID,PVSLSEC,PVSLCONCE,PVSLMONTO,USUARIO,FREG,'
         + ' HREG,PVSLNVOU,BANCOID, FORPAGOID, PVSLSALDO, PVSNOMBRE,FLGVOUCHER, AGENBCOID, PVSLDNIBEN, PVSLNCTA, APENOMTUT, DOCIDETUT, FECNACMEN, PORDES,'
         + ' APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, APECASCOB, APENOMCOB)'
         + ' VALUES (' + QuotedStr('02') + ',' + QuotedStr(DM1.numeroLiquidacion) + ',' + QuotedStr(DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString)
         + ',' + QuotedStr('FPG') + ',' + IntToStr(item) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString) + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
         + ',' + QuotedStr(DM1.wUsuario) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, ' + QuotedStr(xVoucher) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FORPAGID').AsString)
         + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
         + ',' + QuotedStr('N') + ',' + QuotedStr(DM1.cdsForPag.FieldByName('AGENBCOID').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLNCTA').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMTUT').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DOCIDETUT').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FECNACMEN').AsString)
         + ',' + FloatToStr(xValor)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEPATTUT').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEMATTUT').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('NOMTUT').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEPATCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEMATCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('NOMCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CODRELCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CODZIPCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('TELFIJCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('TELMOVCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APECASCOB').AsString)
         + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMCOB').AsString)
         + ')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      // Grabando en tabla de cheques los que son para pagar por cheques
      If (DM1.cdsForPag.FieldByName('MONTO').AsFloat > 0) And (DM1.cdsForPag.FieldByName('FORPAGID').AsString = '01') Then
      Begin
         xSql := 'INSERT INTO PVS_CHE_GEN_CAB(ASOID, PVSLBENNR, APENOMBEN, DOCIDEBEN, MONCHE, ESTCHE, PORDES, PVSNVOU, PVSLTIPBE, PVSLFECBE, BANCOID)'
            + ' VALUES (' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.numeroLiquidacion) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString) + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat) + ',' + QuotedStr('01') + ',' + FloatToStr(xValor)
            + ',' + QuotedStr(DM1.numeroVoucher) + ',' + QuotedStr(DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''),' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString) + ')';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;
      DM1.cdsForPag.Next;
   End;
   DM1.numeroVoucherLib := '';
   DM1.numeroVoucher := '';
   DM1.cdsRetJud.First;
end;

Procedure TFLiquidacionBeneficio.CopiaBeneficio;
Var
   sSql : String;
Begin
  sSql:='Insert into pvs306 (ciaid, pvslbennr, pvsltipbe, pvslfecbe, asoid, asocodmod, asocodaux,  pvslulap, pvsltaap, pvslestad, pvsexpnro,'
  +' usuario, freg, hreg, pvsestliq, pvsfanul, pvsusuanul, pvsmotanul, cntanomm, tipocont, cntflag, pvscobaso, asoapenomdni, tipdoccod, asodocnum,'
  +' useid, upagoid, uproid, asodir, zipid, asodeslab, asodirlab, asodstlabid, asoresnom, asofresnom, asorescese, asofrescese, asoncta, monliqben,'
  +' mondes, mondev, monpag, asodni, asotelf1, codotrdocide, numotrdocide, autdesapo, fecautdesapo, pvstipret, numopeban, fecopeban, numbenori,'
  +' diferido, fecdifliq)'
  +' select ciaid, '+QuotedStr(DM1.numeroLiquidacion)+', pvsltipbe, to_date(sysdate), asoid, asocodmod, asocodaux,  pvslulap, pvsltaap, pvslestad, pvsexpnro,'
  +' usuario, to_date(sysdate), sysdate, '+QuotedStr('02')+', null, null, null, cntanomm, tipocont, cntflag, pvscobaso, asoapenomdni, tipdoccod, asodocnum,'
  +' useid, upagoid, uproid, asodir, zipid, asodeslab, asodirlab, asodstlabid, asoresnom, asofresnom, asorescese, asofrescese, asoncta, monliqben,'
  +' mondes, mondev, monpag, asodni, asotelf1, codotrdocide, numotrdocide, autdesapo, fecautdesapo, pvstipret, numopeban,'
  +' fecopeban,'+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)+', diferido, fecdifliq'
  +' from pvs306 where PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
  DM1.DCOM1.AppServer.EjecutaSQL(sSql);
  sSql:='insert into pvs307 (ciaid, pvslbennr, pvsltipbe, pvslagrid, pvslsec, pvslconce, pvslmonto, usuario, freg, hreg, pvslnvou, credid, bancoid,'
  +' forpagoid, pvslsaldo, pvsnombre, pvspagado, flgvoucher, pvslnofc, agenbcoid, nrocheque, cntflag, pvslncta, pvsldniben, pordes, creamort,'
  +' creinteres, creflat, intncob, tipdes, apenomtut, docidetut, fecnacmen, fecpag, usupag, codrelcob, nomcob, apematcob, apepatcob, nomtut, '
  +' apemattut, apepattut, salcreantliq, numcheger, dniruc, usuimpcheger, fechorimpcheger, codotrdocide, numotrdocide, moncobdesgrav, dirdomcob,'
  +' codzipcob, telfijcob, telmovcob, apecascob, fechoremail, fechormovil, emailcob)'
  +' select ciaid, '+QuotedStr(DM1.numeroLiquidacion)+', pvsltipbe, pvslagrid, pvslsec, pvslconce, pvslmonto, usuario, freg, hreg, pvslnvou, credid, bancoid,'
  +' forpagoid, pvslsaldo, pvsnombre, pvspagado, flgvoucher, null, agenbcoid, nrocheque, cntflag, pvslncta, pvsldniben, pordes, creamort,'
  +' creinteres, creflat, intncob, tipdes, apenomtut, docidetut, fecnacmen, fecpag, usupag, codrelcob, nomcob, apematcob, apepatcob, nomtut,'
  +' apemattut, apepattut, salcreantliq, numcheger, dniruc, usuimpcheger, fechorimpcheger, codotrdocide, numotrdocide, moncobdesgrav, dirdomcob,'
  +' codzipcob, telfijcob, telmovcob, apecascob, fechoremail, fechormovil, emailcob from pvs307 where PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
  DM1.DCOM1.AppServer.EjecutaSQL(sSql);
  // Actualiza
  sSql:='select PVSEXPNRO from PVS306 '
       + 'where ASOID='+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
       +  ' and PVSLBENNR='+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(sSql);
  DM1.cdsQry.Open;
  sSql:='UPDATE PVS301 '
       +  ' SET PVSLBENNR = ''' + DM1.numeroLiquidacion +''' '
       + 'WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
       +  ' AND PVSEXPNRO = '+QuotedStr(DM1.cdsQry.FieldByName('PVSEXPNRO').AsString);
  DM1.DCOM1.AppServer.EjecutaSQL(sSql);
End;


procedure TFLiquidacionBeneficio.bbtnNuevaClick(Sender: TObject);
Var xSql, xEstid, xcntflg, xinicio, xfinal: String;
Begin
   If Length(Trim(meobs.Text)) = 0 Then
   Begin
      MessageDlg('Ingrese motivo de la anulación ', mtInformation, [mbOk], 0);
      meobs.SetFocus;
      Exit;
   End;
   if lblOpe.Visible then
   begin
      If Length(Trim(meNumOpe.Text)) = 0 Then
      Begin
          MessageDlg('Ingrese el Número de Operación ', mtInformation, [mbOk], 0);
          meNumOpe.SetFocus;
          Exit;
      End;
      If Length(Trim(meFecOpe.Text)) = 0 Then
      Begin
          MessageDlg('Ingrese la Fecha de Operación ', mtInformation, [mbOk], 0);
          meFecOpe.SetFocus;
          Exit;
      End;
   end;
   If MessageDlg('¿ Seguro de Extornar y Generar Nueva liquidación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xcntflg := Copy(DateToStr(Date), 7, 4) + Copy(DateToStr(Date), 4, 2);

      If DM1.cdsCabLiq.FieldByName('CNTFLAG').AsString = 'S' Then
         xEstid := '04'
      Else
         xEstid := '13';
      // Cabecera de liquidación
      xSql := 'UPDATE PVS306 SET PVSESTLIQ = ' + QuotedStr(xEstid) + ', PVSFANUL = ' + QuotedStr(mefecanu.Text)
         + ', PVSUSUANUL = ' + QuotedStr(meusuanu.Text) + ', PVSMOTANUL = ' + QuotedStr(meobs.Text)
         + ', NUMOPEBAN = ' + QuotedStr(meNumOpe.Text) + ', FECOPEBAN = ' + QuotedStr(meFecOpe.Text)
         + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         + ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      meobs.Text := '';
      pnlmenanu.Visible := True;
      pnlanula.Visible := False;
      btnAnulaLiqBen.Enabled := False; 
      btnModForPagLiqBen.Enabled := False;
      btnmodresnom.Enabled := False;
      xinicio := Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsDateTime), 4, 2);
      xfinal := Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsDateTime), 4, 2);
      DM1.actualizaaportes(DM1.cdsCabLiq.FieldByName('ASOID').AsString, DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString, DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString, xinicio, xfinal, 'A');
      DM1.xSgr := 'G';
      DM1.xanula := 'S';
      DM1.numeroLiquidacion := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
      BotonesEstado( True );
      btncerrar.OnClick(btncerrar);
      CopiarLiquidacion;
   End;
   sNuevaLiq := 'N';
end;

procedure TFLiquidacionBeneficio.bbtnActFPClick(Sender: TObject);
begin
  DM1.totalMontoDescuento:= DM1.montoDescuento;
  DM1.formadepago( DM1.cdsCabLiq.FieldByName('ASOID').AsString );
  GrabaDetFamilia;
end;

procedure TFLiquidacionBeneficio.bbtnFecDifClick(Sender: TObject);
var
   xSql : String;
begin
   pnlDiferido.Visible := True;
   bbtnCopiar.Enabled  := False;
   bbtnActFP.Enabled   := False;
   bbtnFecDif.Enabled  := False;
   BotonesEstado( False );
   xSql:='select FECDIFLIQ from PVS306 '
       + 'where ASOID='+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
       +  ' and PVSLBENNR='+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   dbdtpFecDif.DataSource := DM1.dsQry;
   dbdtpFecDif.DataField  := 'FECDIFLIQ';
   dbdtpFecDif.setFocus;
end;

procedure TFLiquidacionBeneficio.bbtnCerrarDifClick(Sender: TObject);
begin
   dbdtpFecDif.DataSource:=nil;
   dbdtpFecDif.DataField:='';
   pnlDiferido.Visible := False;
   bbtnCopiar.Enabled  := True;
   bbtnActFP.Enabled   := True;
   bbtnFecDif.Enabled  := True;
   BotonesEstado( True );
end;

procedure TFLiquidacionBeneficio.bbtnConfirmaDifClick(Sender: TObject);
var
  xSql : String;
begin
  If dbdtpFecDif.Text = '' Then
  Begin
    MessageDlg('Ingrese la fecha Diferida', mtCustom, [mbOk], 0);
    dbdtpFecDif.SetFocus;
    Exit;
  End;
  If dbdtpFecDif.Date < Date Then
  Begin
    MessageDlg('La fecha Diferida debe ser mayor o igual a hoy', mtCustom, [mbOk], 0);
    dbdtpFecDif.SetFocus;
    Exit;
  End;

  xSql:='UPDATE PVS306 '
       +  ' SET FECDIFLIQ = ' + QuotedStr(dbdtpFecDif.Text)
       +' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
       +  ' AND PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
  DM1.DCOM1.AppServer.EjecutaSql(xSql);
  MessageDlg('Fecha Diferida Grabada', mtInformation, [mbOk], 0);
  bbtnCerrarDifClick(Self);
end;

{
procedure TFLiquidacionBeneficio.btnchegerClick(Sender: TObject);
Var xSql:String;
    PictureFoto: TPicture;
begin
   DM1.CargaFirmaJefe(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString);

   ppImage3.Picture.Assign(DM1.Jpg);
   pplchegen01.Picture.Assign(DM1.Jpg);
   pplotraforpag06.Picture.Assign(DM1.Jpg);

   If DM1.cdsForPag.FieldByName('FORPAGID').AsString = '16' Then
   Begin
      pprregotros.Visible        := False;
      pprregdepctacajmon.Visible := False;
      pprregcheger.Visible       := True;
      pplchegen05.Caption        := 'BENEFICIARIO: '+DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString;
      pplchegen06.Caption        := 'DNI: '+DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString;
   End
   Else If DM1.CdsForPag.FieldByName('FORPAGID').AsString = '19' Then
   Begin
      pprregotros.Visible        := False;
      pprregdepctacajmon.Visible := True;
      pprregcheger.Visible       := False;
      pplbendepctacajnac.Caption := 'BENEFICIARIO: '+DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString;
      ppldnidepctacajnac.Caption := 'DNI: '+DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString;
   End
   Else
   Begin
      pprregotros.Visible        := True;
      pprregdepctacajmon.Visible := False;
      pprregcheger.Visible       := False;
   End;

   DM1.CargaRENIEC(DM1.cdsCabLiq.FieldByName('ASODNI').AsString, '000437');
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
   pplAsoApeNomDni.Caption := DM1.cdsCabLiq.FieldByname('ASOAPENOMDNI').AsString;
   pplAsoDni.Caption := DM1.cdsCabLiq.FieldByname('ASODNI').AsString;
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
   pplSalDis.Caption := fcSalBen.Caption;
   pplliquidadopor.Caption := UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsCabLiq.FieldByName('USUARIO').AsString));
   pplimppor.Caption := 'IMPRESO POR : ' + UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.wUsuario));
   pprImprimePrevio.Print;
   pprImprimePrevio.Stop;



 xSql := 'SELECT B.PVSLBENNR, B.PVSAPENOM_BEN, B.PVSLDNIBEN, B.HREG, B.NUMCHEGER, B.PVSLMONTO, B.DNIRUC, SYSDATE FECHA_HORA,COBRATUT,  '
 +' APENOMTUT,DNICOB '
 +' FROM PVS306 A, PVS307 B WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
 +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSLAGRID = ''FPG'' AND B.FLGVOUCHER = ''N'' AND B.FORPAGOID = ''16''';
 DM1.cdsQry.Close;
 DM1.cdsQry.DataRequest(xSql);
 DM1.cdsQry.Open;
 If DM1.cdsQry.RecordCount>0 Then
 Begin
   While not DM1.cdsQry.Eof do
   begin
   If DM1.cdsQry.FieldByName('COBRATUT').AsString='S' Then
   Begin
      pplpvsnombre.Caption := DM1.cdsQry.FieldByName('APENOMTUT').AsString;
      ppldni.Caption       := DM1.cdsQry.FieldByName('DNICOB').AsString;
      ppbcDNI.Data         := DM1.cdsQry.FieldByName('DNICOB').AsString;
   End Else
   Begin
      pplpvsnombre.Caption := DM1.cdsQry.FieldByName('PVSAPENOM_BEN').AsString;
      ppldni.Caption       := DM1.cdsQry.FieldByName('PVSLDNIBEN').AsString;
      ppbcDNI.Data         := DM1.cdsQry.FieldByName('PVSLDNIBEN').AsString;
   End;
   pplfecha.Caption     := DM1.cdsQry.FieldByName('FECHA_HORA').AsString;
   ppldes01.Caption     := 'Usted podrá cobrar su liquidación de Previsión Social Nº '+DM1.cdsQry.FieldByName('PVSLBENNR').AsString+' por S/. '+FloatToStrF(DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat, ffNumber,10,2)+' a través de';
   pplfechahora.Caption := 'Impresion: '+Copy(DM1.cdsQry.FieldByName('FECHA_HORA').AsString,1,10)+' Hora:'+Copy(DM1.cdsQry.FieldByName('FECHA_HORA').AsString,12,8)+' / '+DM1.wUsuario;
   DM1.CargaFirmaJefe(Copy(DM1.cdsQry.FieldByName('FECHA_HORA').AsString,1,10));
   ppImage5.Picture.Assign(DM1.Jpg);
     pprcarrec.Print;
     DM1.cdsQry.Next;
   end;
   imprimecargoabono;
 end;
end;
}

// Inicio: PRE_202211_HPC
// Procedimiento para mostrar los documentos del expediente virtual.
procedure TFLiquidacionBeneficio.btndocvirtClick(Sender: TObject);
begin
    ActualizarPreviewDocumentos();
end;

procedure TFLiquidacionBeneficio.btnAdjLiqbenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnAdjLiqben') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   DM1.xFlgGrabDocExpVirt := 'S';
   DM1.xFlgImprimePDF := 'N';
   FPrincipal.imprimeliquidacion;
   FPrincipal.imprimecargoabono;
end;

procedure TFLiquidacionBeneficio.btndesdevClick(Sender: TObject);
begin
   DM1.xFlgGrabDocExpVirt := 'N';
   FPrincipal.imprimecargoabono;
end;

procedure TFLiquidacionBeneficio.btncargoabonoClick(Sender: TObject);
begin
   DM1.xFlgGrabDocExpVirt := 'S';
   FPrincipal.imprimecargoabono;
end;

procedure TFLiquidacionBeneficio.btnValidaLiqBenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnValidaLiqBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   DM1.xFlgValLiq := 'L';
   Try
      Fvalliqben := TFvalliqben.Create(Self);
      Fvalliqben.ShowModal;
   Finally
      Fvalliqben.Free;
   End;
end;

procedure TFLiquidacionBeneficio.btncerrardocClick(Sender: TObject);
begin
   btndocvirt.Enabled := True;
end;

procedure TFLiquidacionBeneficio.btnaprobarClick(Sender: TObject);
Var xSql, xcodseg:String;
begin
   If MessageDlg('¿Seguro de aprobar la liquidación mostrada?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE PVS306 SET APROBADO = ''S'', USR_APRUE = '+QuotedStr(DM1.wUsuario)+', FEC_APRUE = SYSDATE, USR_MOD_APROB = NULL, FEC_MOD_APROB = NULL WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      // SE AÑADE SEGUMIENTO APROBADO
      xcodseg := DM1.CodigoSeguimiento(DM1.cdsAprobLiq.FieldByName('ASOID').AsString, DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString);
      xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString)
      +', ''03'', ''22'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      If DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
      Begin
         xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''6'' WHERE CODSOL = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         DM1.Carga_cdsAsociado(DM1.cdsAprobLiq.FieldByName('ASOID').AsString);
         xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ,'
         +' A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID,'
         +' A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE,'
         +' A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, TRUNC(A.PVSLFECBE) PVSLFECBE,'
         +' B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
         +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
         +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+' AND A.PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
         +' AND A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = ''L'''
         +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+)';
         DM1.cdsCabLiq.Close;
         DM1.cdsCabLiq.DataRequest(xSql);
         DM1.cdsCabLiq.Open;
         DM1.montoDescuento:=0;
         DM1.liquidacionbeneficio:=0;
         DM1.montoDevolucion:=0;
         FPrincipal.cargadetalleliquidacion;
         FPrincipal.cargadetalledevoluciones;
         FPrincipal.cargadetalledescuentos;
         FPrincipal.cargadetalleformadepago;
         FPrincipal.cargadetalleretencionesjudiciales;
         FPrincipal.cargadetalleobservaciones;
         DM1.xFlgImprimePDF := 'N';
         //FPrincipal.imprimeliquidacion;
         btnRegenerarDocumentosClick(Sender);
      End;
   End;
   btncerrar.OnClick(btncerrar);
end;

procedure TFLiquidacionBeneficio.btnquiaproClick(Sender: TObject);
Var xcodseg, xSql:String;
begin
   If MessageDlg('¿Seguro que desea retirar la marca de aprobación?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE PVS306 SET APROBADO = NULL, USR_APRUE = NULL, FEC_APRUE = NULL, USR_MOD_APROB = '+QuotedStr(DM1.wUsuario)+', FEC_MOD_APROB = SYSDATE WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xcodseg := DM1.CodigoSeguimiento(DM1.cdsAprobLiq.FieldByName('ASOID').AsString, DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString);
      xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString)
      +', ''03'', ''23'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      If DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
      Begin
         xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''5'' WHERE CODSOL = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         DM1.Carga_cdsAsociado(DM1.cdsAprobLiq.FieldByName('ASOID').AsString);
         xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ,'
         +' A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID,'
         +' A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE,'
         +' A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, TRUNC(A.PVSLFECBE) PVSLFECBE,'
         +' B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
         +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
         +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+' AND A.PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
         +' AND A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = ''L'''
         +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+)';
         DM1.cdsCabLiq.Close;
         DM1.cdsCabLiq.DataRequest(xSql);
         DM1.cdsCabLiq.Open;
         DM1.montoDescuento:=0;
         DM1.liquidacionbeneficio:=0;
         DM1.montoDevolucion:=0;
         FPrincipal.cargadetalleliquidacion;
         FPrincipal.cargadetalledevoluciones;
         FPrincipal.cargadetalledescuentos;
         FPrincipal.cargadetalleformadepago;
         FPrincipal.cargadetalleretencionesjudiciales;
         FPrincipal.cargadetalleobservaciones;
         DM1.xFlgGrabDocExpVirt := 'S';
         DM1.xFlgImprimePDF := 'N';
         DM1.cdsCabLiq.Edit;
         DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString :='';
         DM1.cdsCabLiq.Post;
         FPrincipal.imprimeliquidacion;
      End;
   End;
   btncerrar.OnClick(btncerrar);   
end;

procedure TFLiquidacionBeneficio.btnGrabaCreditoClick(Sender: TObject);
VAR xsql,NombrePDF,xfCalc,xfVenc: string;
   xSalAnt,xSalVen,xCuoVen,xCuoPen,xSalDif,xCuoDif,xCuoProCob,xSalProCob : Double;
begin
//VER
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

        xSql := 'SELECT A.ASOID, A.CREDID, A.CREFOTORG,B.CREAMORT,B.CREINTERES, B.CREFLAT, B.CREFVEN,B.CREFPAG, A.FORPAGOID, A.CREESTADO ESTA_CRED, A.OFDESID,  A.CREINTERES, A.CREDFLAT, A.ASOTIPID, '
        +' A.TIPDESEID, A.TIPCREID, A.CREMTOOTOR, A.TASFONDES,  B.CRECUOTA, B.CREFVEN, B.CREMTO,B.MONPACDESGRAV,B.CREMTOCOB,B.int_fin_pac_ip,'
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


 {
   xSql := 'SELECT ASOID, ASOCODMOD, ASOCODPAGO, TIPCREID, TMONID, CREANO, CREMES, CRESALDO, CRECUOTA, CREMTO, CREAMORT, CREINTERES, CREFLAT, CREFVEN,'
   +' CREFPAG, USEID, UPROID, DPTOID, UPAGOID, BANCOID, CCBCOID, NROOPE, FOPERAC, TCAMBIO, CREMTOCOB, CREMONLOC, CREMONEXT, USUARIO, FREG,'
   +' HREG, FORPAGOID, CREFDEV, CREFRECL, ASOAPENOM, AGENBCOID, CRECAPITAL, CREMTOINT, CREMTOFLAT, CRENEWID, FNABONO, CREDID, CRETCALID,'
   +' TIPDESEID, TMONABR, CRETCALABR, TIPDESABR, TIPCREABR, FORPAGOABR, LISTAABR, CIAID, CREESTID, CREESTADO, CRECOM, CRESEG, CREPOR, CREGADM,'
   +' CRECOMP, CREMORA, CREMTOCOM, CREMTOSEG, CREMTOPOR, CREMTOGADM, CREMTOCOMP, CREMTOMORA, LISTAID, ASOCODAUX, NRONABO, CIUDID, FLGPAG,'
   +' ARCHIVOFTP, CREBLOQ, CREBLOQFEC, CREBLOQOBS, CREDIDNABO, CREINFO, CREMTOEXC, AREAID, CREDOCPAG, FLAGVAR, CRECAPCRON, CREINTCRON,'
   +' CREFLACRON, CREMTOAN, CREAMORTAN, CREINTERESAN, CREFLATAN, FLAGNVINT, DESBLOFEC, USUBLOQ, USUDESBLOQ, NROREFINAN, CREFLGEXC, CREFECEXC,'
   +' FLGINT, NROOPETMP, FOPERACTMP, FLGDESMAR, USUDESMAR, FECDESMAR, OBSDESMAR, CREMTODEV, CRECAPCON, FLGINCONSIS, CREAPLEXC, TIPNABO,'
   +' PERPROC, FECPROC, FLGPROC, PERCOB, CREESTIDANT, SALDOSBS, CREANOINI, CREMESINI, CRECUOTAINI, CREFVENINI, CRECUOTAINI2, CREFVENINI2,'
   +' CRECUOTAINI3, CREFVENINI3, FLAREP, MONPACDESGRAV, NVL(int_fin_pac_ip,0) int_fin_pac_ip'
   +' FROM CRE302 WHERE ASOID = '+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)+' AND CREDID = '+QuotedStr(DM1.cdsReporte.FieldByName('CREDID').AsString);
   DM1.cdsCuotas.Close;
   DM1.cdsCuotas.DataRequest(xSql);
   DM1.cdsCuotas.Open;
   DM1.cdsCuotas.First;  }


     xSalAnt:= 0; xSalVen := 0; xCuoVen := 0; xCuoPen := 0;
     xSalDif := 0; xCuoDif := 0;
     xCuoProCob := 0;  xSalProCob := 0;
     xfCalc  := Trim(Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2));
     While Not DM1.cdsReporte.Eof Do
     Begin
        If (DM1.cdsReporte.fieldbyname('CREESTID').AsString='02') Or (DM1.cdsReporte.fieldbyname('CREESTID').AsString='11') Or (DM1.cdsReporte.fieldbyname('CREESTID').AsString='27') Then
        Begin
           xfVenc:= Trim(DM1.cdsReporte.fieldbyname('CREANO').AsString + DM1.cdsReporte.fieldbyname('CREMES').AsString);
           If xfVenc > xfCalc Then
           Begin
              If (Trim(DM1.cdsReporte.FieldByName('CREFVENINI').AsString) <> '') And (DM1.cdsReporte.FieldByName('CREFVEN').AsString = DM1.cdsReporte.FieldByName('CREFVENINI').AsString) Then
              Begin
                 xSalAnt := xSalAnt + (DM1.cdsReporte.fieldbyname('CREAMORT').AsCurrency + DM1.cdsReporte.fieldbyname('CREFLAT').AsCurrency
                             + DM1.cdsReporte.fieldbyname('MONPACDESGRAV').AsCurrency + DM1.cdsReporte.fieldbyname('int_fin_pac_ip').AsCurrency )
                             - DM1.cdsReporte.fieldbyname('CREMTOCOB').AsCurrency;
                 xCuoPen := xCuoPen + 1 ;
              End;
           End
           Else
           Begin
              If (Trim(DM1.cdsReporte.FieldByName('CREFVENINI').AsString) <> '') And (DM1.cdsReporte.FieldByName('CREFVEN').AsString = DM1.cdsReporte.FieldByName('CREFVENINI').AsString) Then
              Begin
                 xSalVen := xSalVen + (DM1.cdsReporte.fieldbyname('CREMTO').AsCurrency - DM1.cdsReporte.fieldbyname('CREMTOCOB').AsCurrency);
                 xCuoVen := xCuoVen + 1;
              End;
           End;
        End;
        If (DM1.cdsReporte.FieldByName('CREESTID').AsString = '02') Or (DM1.cdsReporte.FieldByName('CREESTID').AsString = '11')
           Or (DM1.cdsReporte.FieldByName('CREESTID').AsString = '14') Or (DM1.cdsReporte.FieldByName('CREESTID').AsString = '19')
           Or (DM1.cdsReporte.FieldByName('CREESTID').AsString = '27') Then
           If (Trim(DM1.cdsReporte.FieldByName('CREFVENINI').AsString) <> '') And (DM1.cdsReporte.FieldByName('CREFVEN').AsString <> DM1.cdsReporte.FieldByName('CREFVENINI').AsString) Then
           Begin
              xSalDif := xSalDif + (DM1.cdsReporte.fieldbyname('CREMTO').AsCurrency - DM1.cdsReporte.fieldbyname('CREMTOCOB').AsCurrency);
              If DM1.cdsReporte.fieldbyname('CREMTO').AsCurrency - DM1.cdsReporte.fieldbyname('CREMTOCOB').AsCurrency > 0 Then
                 xCuoDif := xCuoDif + 1;
           End;
           If (DM1.cdsReporte.fieldbyname('CREESTID').AsString = '14') Then
           Begin
              xfVenc:= Trim(DM1.cdsReporte.fieldbyname('CREANO').AsString + DM1.cdsReporte.fieldbyname('CREMES').AsString);
              If xfVenc > xfCalc Then
              Begin
                 If (Trim(DM1.cdsReporte.FieldByName('CREFVENINI').AsString) <> '') And (DM1.cdsReporte.FieldByName('CREFVEN').AsString = DM1.cdsReporte.FieldByName('CREFVENINI').AsString) Then
                 Begin
                   xSalProCob := xSalProCob + ( DM1.cdsReporte.fieldbyname('CREAMORT').AsCurrency + DM1.cdsReporte.fieldbyname('CREFLAT').AsCurrency
                                            +   DM1.cdsReporte.fieldbyname('MONPACDESGRAV').AsCurrency+ DM1.cdsReporte.fieldbyname('int_fin_pac_ip').AsCurrency )
                                            -   DM1.cdsReporte.fieldbyname('CREMTOCOB').AsCurrency;
                   xCuoProCob := xCuoProCob + 1 ;
                 End;
              End
              Else
              Begin
                 If (Trim(DM1.cdsReporte.FieldByName('CREFVENINI').AsString) <> '') And (DM1.cdsReporte.FieldByName('CREFVEN').AsString = DM1.cdsReporte.FieldByName('CREFVENINI').AsString) Then
                 Begin
                   xSalProCob := xSalProCob + (DM1.cdsReporte.fieldbyname('CREMTO').AsCurrency - DM1.cdsReporte.fieldbyname('CREMTOCOB').AsCurrency);
                   xCuoProCob := xCuoProCob + 1;
                 End;
              End;
           End;
        DM1.cdsReporte.Next;
     End;
     DM1.cdsReporte.First;

       lblSalTot.Caption:= FormatFloat('###,###.00',DM1.SaldoActual(DM1.cdsReporte.FieldByName('ASOID').AsString,DM1.cdsReporte.FieldByName('CREDID').AsString ,'0'));
       lblVen.Caption:='('+FormatFloat('###,##0',xCuoVen)+')';
       lblDif.Caption:='('+FormatFloat('###,##0',xCuoDif)+')';
       lblPen.Caption:='('+FormatFloat('###,##0',xCuoPen)+')';
       lblProCob.Caption:='('+FormatFloat('###,##0',xCuoProCob)+')';
       lblTot.Caption:='('+FormatFloat('###,##0',xCuoVen+xCuoPen+xCuoDif+xCuoProCob)+')';
       If DM1.cdsReporte.FieldByName('FORPAGOID').AsString = '18' Then ppLNota2.Caption := 'POR EL "BANCO DE LA NACION"' Else ppLNota2.Caption := 'POR "PLANILLA DE HABERES"';
       ppLblCuoVen.Caption:=FormatFloat('###,###.00',xSalVen);
       pplblCuoPen.Caption:=FormatFloat('###,###.00',xSalAnt);
       ppLblCuoDif.Caption:=FormatFloat('###,###.00',xSalDif);
       pplblCuoProCob.Caption:=FormatFloat('###,###.00',xSalProCob);
       pplblMonPag.Caption:=FormatFloat('###,###.00',xSalVen+xSalAnt+xSalDif+xSalProCob);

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

procedure TFLiquidacionBeneficio.btngrabFSCDESClick(Sender: TObject);
VAR xsql,NombrePDF: string;
begin
//VER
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

procedure TFLiquidacionBeneficio.btnMsjMotiSalirClick(Sender: TObject);
begin
pnlMsj.Visible := False;
end;

procedure TFLiquidacionBeneficio.pnlmenanuClick(Sender: TObject);
begin
 pnlMsj.Visible := True;
end;

procedure TFLiquidacionBeneficio.btnVerObsAnulaClick(Sender: TObject);
begin
    pnlMsj.Visible := True;
end;

procedure TFLiquidacionBeneficio.btnVisualizarNavegadorClick(
  Sender: TObject);
var xServerImg,xTexto:String;
begin
   xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
   Try
      xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString;
      DM1.AbreNavegador(xTexto);
   Finally
   End;
end;

procedure TFLiquidacionBeneficio.ActualizarPreviewDocumentos();
var
   xTexto: String;
   xServerImg:String;
Begin
   Try
       xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
       xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString;
       WebBrowser1.Navigate(xTexto);
   Except
      MessageDlg('HAY PROBLEMAS AL CONECTARSE CON EL SERVIDOR', mtWarning, [mbOk], 0);
   End;
End;

procedure TFLiquidacionBeneficio.btnVisualizarLiquiClick(Sender: TObject);
var xServerImg:String;
begin
     Try
        xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
        if DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
        Begin
           xServerImg:=xServerImg+'/SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString+'&CODDOC=27';
        End
        else
        Begin
           xServerImg:=xServerImg+'/SolicitudBeneficio/imprimirHojaLiquidacionBeneficio?PVSLBENNR='+DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString+'&USUARIO='+DM1.wUsuario;
        end;
        FViewDocumento:= TFViewDocumento.Create(Self);
        FViewDocumento.xURL_VIEW_DOCUMENTO:= xServerImg;
        FViewDocumento.Showmodal;
     Finally
        FViewDocumento.free;
     End;
end;

procedure TFLiquidacionBeneficio.btnRegenerarDocumentosClick(
  Sender: TObject);
  var xResultado:Integer;
begin
   xResultado:=DM1.GrabarDocumentosDespues(DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString,DM1.cdsAsociado.FieldByName('ASOID').AsString,DM1.wUsuario,DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString,DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString);
   If xResultado > 0 Then
   Begin
     MessageDlg('Documentos regenerados', mtInformation, [mbOk], 0);
     ActualizarPreviewDocumentos();
   End;
end;

End.

