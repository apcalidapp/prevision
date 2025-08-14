// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FModExpben
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Modificar Expediente de beneficios
// Actualizaciones
// HPP_201005_PRE SAR-2009-0984
// HPC_201202_PRE 10/02/20002 Desactiva lectura de Foto y Firma de FTP, lee de archivo RENIEC
// DPP_201201_PRE   : Se realiza el pase a producción de acuerdo al HPC_201202_PRE
// HPC_201207_PRE   : Verificar si cuenta con registro en la tabla de desgravamen
   // 1. En el caso que ya cuenta permitira cambiar el tipo de liquidación, siempre y cuando el estado "ESTAPRDES" de la tabla ASO_FAC_GES_DET no este "APROBADO".
   // 2. Ejecuta el procedimiento "registrasuceso" para la modificación de los campos OBSMEM, FECFALGES, ESTADO, PVSTIPBEN en las tablas ASO_FAC_GES_DET y ASO_FAC_GES_CAB
// DPP_201207_PRE   : Se realiza el pase a producción a partir del HPC_201207.
// HPC_201209_PRE   : modifica la forma de pago
// SPP_201301_PRE   : El pase se realiza de acuerdo a lo indicado en el HPC_201209_PRE
// HPC_201303_PRE   : Visualizar mensaje si tiene autorización de descuento de aportes, Imprimir hoja de datos RENIEC, Visualizar el regimen de pensión
// SPP_201304_PRE   : Se realiza el pase a produccion a partir del HPC_201303_PRE.
// HPC_201304_PRE   : Anular expediente de liquidación, Se adiciona Datos del solicitante.
//                    Se corrige error al momento de seleccionar el tipo de AFP.
// SPP_201305_PRE   : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201305_PRE   : Se añade selección para determinar el origen de la solicitud, se añade campo FORSOLBEN en Qry para mostrar liquidación.
// SPP_201306_PRE   : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201306_PRE   : Se añade un radio group para Identificar el tipo de liquidación por retiro (1=Cese, 2= Invalidez temporal)
// SPP_201307_PRE   : Se realiza el pase a producción a partir del HPC_201306_PRE.
// HPC_201307_PRE   : Hitos de Segumiento de expediente Web.
// SPP_201401_PRE   : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201601_PRE		: CAMBIAR DE DO A CE AL GRABAR LA LIQUIDACION DE BENEFICIO
// HPC_201509_PRE : Categorizar Causas de Cese
// HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
// HPC_201605_PRE : Se modifica la información ingresada en el origen de expediente.
//                  Debe ser departamento de origen y oficina de origen.
//                  Se quita selección del representante.
//                  Se imprime registro de solicitudes de expedientes
// HPC_201607_PRE  : Se añaden los campos departamento de origen del expediente, oficina de origen del expediente (DEPORIEXP, OFIORIEXP)
//                   Se añade un procedimiento para controlar que la fecha de recepción no sea mayor al dia actual.
// HPC_201609_PRE  : Se modifica la lectura de datos en la tabla de Carta de Designación.
//                   Solo se leee los que tienen con estado "02 = Activos".
// HPC_201610_PRE : CREAR Y MODIFICAR INDICADORES DE CALIDAD
// HPC_201704_PRE : Se añade nuevo formulario "Fnuerepcueind" 
// HPC_201705_PRE : Se asigna numero de liquidación de beneficio a variable.
// HPC_201707_PRE : Validar la Fecha de la Hoja de Cargo
// HPC_201709_PRE : Se deshabilita los botones de actualizar datos cuando el
//                  expediente esta anulado.
// HPC_201802_PRE : Se modifica la forma de pago de la liquidación para el caso
//                  que el expediente sea por Oficio interno
// HPC_201805_PRE : Se asigna por defecto el valor del banco al tipo de desembolso
// HPC_201809_PRE : Se ingresa la opción para el registro de datos del solicitante
// PRE_201812_HPC : Se marca TIPO_FALLECIMIENTO con "X LIQ.FALL"
// PRE_201901_HPC : Se añade la opción para modificar numero de movil, Se añade opción para elejir causa de renuncia de cese por retiro
// PRE_201904_HPC : Se actualiza la foto y firma al salir del mantenimiento del asociado
// PRE_201907_HPC : Se añade información respecto a la autorización ONP
// PRE_201908_HPC : Se añade forma de pago Transferencias Interbancarias
// PRE_202106_HPC : Se añade variable de Canal
// PRE_202207_HPC : Se añade forma de pago 22, Transferencia banco BCP.
// PRE_202211_HPC : Se actualiza el estado del expediente solicitud de beneficio virtual.
//                  Se añade ventana para visualizar los documentos del expediente virtual.
// PRE_202212_HPC : Se añade botón para llamar a la forma de mantenimiento de documentos virtuales.
//                  Se modifican los reportes de solicitudes de beneficios (retiro, fallecimiento e invalidez).
// PRE_202302_HPC : Se captura el ultimo registro migrado de RENIEC.
// PRE_202401_HPC : Se retira grabación en LOG de asociados.
//                  Preguntar si desea salir; siempre y cuando este en estado "EN TRAMITE".
// HPC_202501_PRE : Se valida que la fecha de cese pueda ser hasta el día de hoy.
Unit PRE235;
Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Mask, Buttons, IniFiles, ExtCtrls, ComCtrls, Grids, Wwdbigrd,
   Wwdbgrid, wwdblook, Wwdbdlg, wwdbdatetimepicker, IdBaseComponent,
   IdComponent, IdTCPConnection, IdTCPClient, IdFTP, wwriched, jpeg, db,
  ppBands, ppCtrls, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd,
  ppReport, ppDB, ppDBPipe, ppDBBDE,ShellApi, ppStrtch, ppRichTx, OleCtrls, idHTTP,
  SHDocVw, idMultipartFormData, uLkJSON, SIPSvcUTIL, ppParameter,
   wwdbedit, fcButton, fcImgBtn, fcShapeBtn;
Type
   TFModExpben = Class(TForm)
      Label1: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Panel1: TPanel;
      meAsoApeNomDni: TMaskEdit;
      Panel2: TPanel;
      meAsoDocNum: TMaskEdit;
      Panel3: TPanel;
      meUsenom: TMaskEdit;
      Panel6: TPanel;
      meAsocodmod: TMaskEdit;
      meUseid: TMaskEdit;
      Panel4: TPanel;
      meUpagonom: TMaskEdit;
      meUpagoid: TMaskEdit;
      Panel5: TPanel;
      meUpronom: TMaskEdit;
      meUproid: TMaskEdit;
      Label8: TLabel;
      Panel7: TPanel;
      meAsodir: TMaskEdit;
      Panel8: TPanel;
      meAsozipdes: TMaskEdit;
      Label9: TLabel;
      Label10: TLabel;
      Panel9: TPanel;
      meAsodeslab: TMaskEdit;
      Label11: TLabel;
      Panel10: TPanel;
      meAsodirlab: TMaskEdit;
      Panel11: TPanel;
      meAsozipdeslab: TMaskEdit;
      Label12: TLabel;
      pgmulti: TPageControl;
      tsforpag: TTabSheet;
      tsresoluciones: TTabSheet;
      tsdatper: TTabSheet;
      btnGrabarExpBen: TBitBtn;
      btncerrar: TBitBtn;
      rgCobAso: TRadioGroup;
      GroupBox2: TGroupBox;
      Label18: TLabel;
      Label22: TLabel;
      dbdtpfecces: TwwDBDateTimePicker;
      Label23: TLabel;
      Label24: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
     btnEditarExpBen: TBitBtn;
      btnsegui: TBitBtn;
      pnlnumresnom: TPanel;
      menumresnom: TMaskEdit;
      pnlfecresnom: TPanel;
      mefecresnom: TMaskEdit;
      pnlnumresces: TPanel;
      menumresces: TMaskEdit;
      pnlobservacion: TPanel;
      StaticText1: TStaticText;
      gbtipben: TGroupBox;
      Label17: TLabel;
      lblfacinv: TLabel;
      Panel16: TPanel;
      metipbenef: TMaskEdit;
      dbltipbenef: TwwDBLookupCombo;
      meanoultapo: TMaskEdit;
      memesultapo: TMaskEdit;
      Label2: TLabel;
      Panel14: TPanel;
      measotelef: TMaskEdit;
      timerobsevaciones: TTimer;
      redit: TwwDBRichEdit;
      GroupBox3: TGroupBox;
      ImgFotoConfirme: TImage;
      ImgFirmaConfirme: TImage;
    Label26: TLabel;
    Panel15: TPanel;
    meregpen: TMaskEdit;
    tsdatsol: TTabSheet;
    Label27: TLabel;
    meDNIsol: TMaskEdit;
    Label28: TLabel;
    meapenomsol: TMaskEdit;
    Label29: TLabel;
    mevinparentesco: TMaskEdit;
    rgforsolben: TRadioGroup;  // SPP_201306_PRE Radiogroup para seleccionar la forma de solicitud
    rgtipret: TRadioGroup;
    gborigen: TGroupBox;
    Label20: TLabel;
    Label16: TLabel;
    dblcdptoidori: TwwDBLookupCombo;
    dblccodofi: TwwDBLookupCombo;
    Panel12: TPanel;
    meofides: TMaskEdit;
    Panel13: TPanel;
    medptodesori: TMaskEdit;
    GBfecrec: TGroupBox;
    DBDTPfecrecexp: TwwDBDateTimePicker;
    dbdtpfacinv: TwwDBDateTimePicker;
    pprsolbenefret: TppReport;
    ppDetailBand4: TppDetailBand;
    ppTitleBand1: TppTitleBand;
    ppSummaryBand1: TppSummaryBand;
    ppImage1: TppImage;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados
    // ppShape42: TppShape;
    // ppShape43: TppShape;
    // Fin: PRE_202301_HPC
    ppdiahoysol01: TppLabel;
    pplanohoysol01: TppLabel;
    pplmeshoysol01: TppLabel;
    pplasoapenomdnisol01: TppLabel;
    pplasodnisol01: TppLabel;
    pplasocodmodsol01: TppLabel;
    pplasodirsol01: TppLabel;
    ppldistritosol01: TppLabel;
    pplprovinciasol01: TppLabel;
    ppldepartamentosol01: TppLabel;
    pplasotelfsol01: TppLabel;
    pplasoemail01: TppLabel;
    pplasorescessol01: TppLabel;
    ppldiarescessol01: TppLabel;
    pplmesrescessol01: TppLabel;
    pplanorescessol01: TppLabel;
    pplasocenedusol01: TppLabel;
    ppldiscenedusol01: TppLabel;
    pplprocenedusol01: TppLabel;
    ppldepcenedusol01: TppLabel;
    ppldianomsol01: TppLabel;
    pplmesnomsol01: TppLabel;
    pplanonomsol01: TppLabel;
    pplnumnomsol01: TppLabel;
    pplasodnifirmasol01: TppLabel;
    pplusuariofechasol01: TppLabel;
    pprsolbenefinv: TppReport;
    ppTitleBand2: TppTitleBand;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // ppShape44: TppShape;
    // ppImage5: TppImage;
    // ppImage6: TppImage;
    // Fin: PRE_202301_HPC    
    ppImage7: TppImage;
    ppdiahoysol02: TppLabel;
    pplmeshoysol02: TppLabel;
    pplanohoysol02: TppLabel;
    pplasoapenomdnisol02: TppLabel;
    pplasodnisol02: TppLabel;
    pplasocodmodsol02: TppLabel;
    pplasodirsol02: TppLabel;
    ppldistritosol02: TppLabel;
    pplprovinciasol02: TppLabel;
    ppldepartamentosol02: TppLabel;
    pplasotelfsol02: TppLabel;
    pplasoemail02: TppLabel;
    pplasorescessol02: TppLabel;
    pplanorescessol02: TppLabel;
    pplmesrescessol02: TppLabel;
    ppldiarescessol02: TppLabel;
    pplasocenedusol02: TppLabel;
    pplprocenedusol02: TppLabel;
    pplnumnomsol02: TppLabel;
    ppldiscenedusol02: TppLabel;
    pplanonomsol02: TppLabel;
    ppldepcenedusol02: TppLabel;
    ppldianomsol02: TppLabel;
    pplmesnomsol02: TppLabel;
    pplasodnifirmasol02: TppLabel;
    pplusuariofechasol02: TppLabel;
    ppDetailBand5: TppDetailBand;
    ppSummaryBand2: TppSummaryBand;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // ppShape45: TppShape;
    // Fin: PRE_202301_HPC    
    ppImage8: TppImage;
    pprsolbeneffal: TppReport;
    ppTitleBand3: TppTitleBand;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // ppShape46: TppShape;
    // Fin: PRE_202301_HPC    
    ppImage11: TppImage;
    ppldiahoysolfal: TppLabel;
    pplmeshoysolfal: TppLabel;
    pplanohoysolfal: TppLabel;
    pplapenomsolfal: TppLabel;
    ppldnisolfal: TppLabel;
    ppldirsolfal: TppLabel;
    ppldesdissolfal: TppLabel;
    ppldesdepsolfal: TppLabel;
    pplemailsolfal: TppLabel;
    ppltelsolfal: TppLabel;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // pplasoprosolfal: TppLabel;
    // Fin: PRE_202301_HPC    
    pplasoapenomdnisolfal: TppLabel;
    pplasodnisolfal: TppLabel;
    pplanocesesolfal: TppLabel;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // pplasocodmodsolfal: TppLabel;
    // Fin: PRE_202301_HPC    
    pplanonomfalsol: TppLabel;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // pplasodirsolfal: TppLabel;
    // pplasodissolfal: TppLabel;
    // Fin: PRE_202301_HPC    
    pplmesnomfalsol: TppLabel;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados
    // pplasodepsolfal: TppLabel;
    // Fin: PRE_202301_HPC    
    ppldiacesesolfal: TppLabel;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // pplasorescesesolfal: TppLabel;
    // Fin: PRE_202301_HPC    
    pplmescesesolfal: TppLabel;
    ppldianomfalsol: TppLabel;
    ppldnidirmasolfal: TppLabel;
    pplimpresoporsolfal: TppLabel;
    ppDetailBand6: TppDetailBand;
    ppSummaryBand3: TppSummaryBand;
    // Inicio: PRE_202301_HPC: Se retiran componentes no usados    
    // ppShape47: TppShape;
    // Fin: PRE_202301_HPC    
    ppImage12: TppImage;
    Label19: TLabel;
    metelsol: TMaskEdit;
    medirsol: TMaskEdit;
    meemailsol: TMaskEdit;
    Label21: TLabel;
    Label25: TLabel;
    ppldesprosolfal: TppLabel;
    Label30: TLabel;
    dblcddptoidsol: TwwDBLookupComboDlg;
    Panel17: TPanel;
    medptosol: TMaskEdit;
    Label34: TLabel;
    dblcdProvinciasol: TwwDBLookupComboDlg;
    Panel18: TPanel;
    meprovinciasol: TMaskEdit;
    Label35: TLabel;
    dblcddistritosol: TwwDBLookupComboDlg;
    Panel19: TPanel;
    medistritosol: TMaskEdit;
    pplresnomsolfal: TppLabel;
    gbCausaCese: TGroupBox;
    btnbuscacausa: TButton;
    mebuscacausa: TMaskEdit;
    ppImage2: TppImage;
    BitBtn1: TBitBtn;
    gbcauren: TGroupBox;
    dblcdcauren: TwwDBLookupComboDlg;
    medescaurem: TMaskEdit;
    gbautdesonp: TGroupBox;
    Label32: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    chkImpreso: TCheckBox;
    menumonp: TMaskEdit;
    meofiautonp: TMaskEdit;
    meusuautonp: TMaskEdit;
    mefecautonp: TMaskEdit;
    gbforpag: TGroupBox;
    lblforpag: TLabel;
    lblbanco: TLabel;
    lblagegir: TLabel;
    lblasoncta: TLabel;
    lbldospuncueaho: TLabel;
    lbldospunagegir: TLabel;
    lbldospunbanco: TLabel;
    lbldospunforpag: TLabel;
 // lblctaahocci: TLabel;
 // lbldospuncci: TLabel;
    dblcforpag: TwwDBLookupCombo;
    dblcBanco: TwwDBLookupCombo;
    dblcagegir: TwwDBLookupComboDlg;
    pnlforpag: TPanel;
    meforpagodes: TMaskEdit;
    pnlbanco: TPanel;
    mebancodes: TMaskEdit;
    pnlagegir: TPanel;
    meagengir: TMaskEdit;
    pnlasoncta: TPanel;
    meAsoncta: TMaskEdit;
 // pnlcci: TPanel;
 // mepre1ctaahocci: TMaskEdit;
 // ctacci: TMaskEdit;
 // gbcci: TGroupBox;
 // lblCCI: TLabel;
    pnlpanelWeb: TPanel;
    WebBrowser1: TWebBrowser;
    StaticText2: TStaticText;
    btncerrardoc: TBitBtn;
    // PRE_202211_HPC: Grabación de reporte información RENIEC.
    btnGrabaRENIEC: TBitBtn;
    btnImprimeRENIEC: TBitBtn;
    // Inicio: PRE_202301_HPC: Se añaden nuevos componentes para los reportes de solicitud de beneficio
    pplchkcci: TppLabel;
    pplchkordpag: TppLabel;
    pplchkbcp: TppLabel;
    pplnumbncci: TppLabel;
    pplnumcuebcp: TppLabel;
    ppldirsolfal_02: TppLabel;
    pplchkbnccifal: TppLabel;
    pplchkordpagfal: TppLabel;
    pplchkbcpfal: TppLabel;
    pplbnccifal: TppLabel;
    pplcuebcpfal: TppLabel;
    pplmotfal: TppLabel;
    pplchkbncciinv: TppLabel;
    pplordpaginv: TppLabel;
    pplchkcuebcpinv: TppLabel;
    pplbncciinv: TppLabel;
    pplcuebcpinv: TppLabel;
    btncancela: TBitBtn;
    btnaportes: TBitBtn;
    btnMuestraCreditos: TBitBtn;
    btnfamiliar: TBitBtn;
    btnfonsol: TBitBtn;
    btnliqben: TBitBtn;
    btnseguimiento: TBitBtn;
    btnmoviles: TBitBtn;
    btnfotofirma: TBitBtn;
    btnfeccargo: TBitBtn;
    btndescuentoaporte: TBitBtn;
    btnautonp: TBitBtn;
    btnsolbenef: TBitBtn;
    btnAnulaExpBen: TBitBtn;
    btnAceptaExpBen: TBitBtn;
    btninsdocvirt: TBitBtn;
    btnverdocumentosvirtuales: TBitBtn;
    btnVisualizarNavegador: TBitBtn;
    gbctacci: TGroupBox;
    Label38: TLabel;
    lblCCIVal: TLabel;
    bbtnCCI: TBitBtn;
    dbeTmpCCI: TwwDBEdit;
    bbtnValidar: TBitBtn;
    Panel20: TPanel;
    edtCCI: TEdit;
    pnlCaptcha: TPanel;
    Shape2: TShape;
    Label39: TLabel;
    Label40: TLabel;
    imgCaptcha: TImage;
    Button2: TButton;
    fcShapeBtn3: TfcShapeBtn;
    edtCaptcha: TEdit;
    btnValidarCaptcha: TBitBtn;
    btnRegenerarDocumentos: TBitBtn;
    pnlsitcta: TPanel;
    mesitcta: TMaskEdit;
    // Fin: PRE_202301_HPC
      Procedure FormActivate(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      Procedure rgCobAsoClick(Sender: TObject);
      Procedure dblcdBancoidChange(Sender: TObject);
      Procedure dblcdreporiExit(Sender: TObject);
      Procedure dbltipbenefChange(Sender: TObject);
      Procedure dblcDeporiChange(Sender: TObject);
      Procedure dblcBancoChange(Sender: TObject);
      Procedure dblcagegirChange(Sender: TObject);
      Procedure dblcagegirExit(Sender: TObject);
      Procedure btnGrabarExpBenClick(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      Procedure btnMuestraCreditosClick(Sender: TObject);
      Procedure btnEditarExpBenClick(Sender: TObject);
      Procedure btnaportesClick(Sender: TObject);
      Procedure btnprocobClick(Sender: TObject);
      Procedure btnseguiClick(Sender: TObject);
      Procedure dblcdptoidoriChange(Sender: TObject);
      Procedure dbdtpfacinvExit(Sender: TObject);
      Procedure btnliqbenClick(Sender: TObject);
      Procedure btnfamiliarClick(Sender: TObject);
      Procedure dbdtpfeccesExit(Sender: TObject);
      Procedure dbltipbenefExit(Sender: TObject);
      Procedure dblcBancoExit(Sender: TObject);
      Procedure Timer1Timer(Sender: TObject);
      Procedure timerobsevacionesTimer(Sender: TObject);
      Procedure btnfotfirClick(Sender: TObject);
      // PRE_202211_HPC
      // Procedure ImgFotoConfirmeDblClick(Sender: TObject);
      Procedure btnfonsolClick(Sender: TObject);
//      Procedure dblcforpagExit(Sender: TObject);
    procedure btnDesApoClick(Sender: TObject); // SPP_201304_PRE Procedimiento muestra mensaje de autorización de descuento de aportes
    procedure btnAnulaExpBenClick(Sender: TObject);  // SPP_201305_PRE Boton para la anulación de expediente en tramite
    procedure btnnuesegClick(Sender: TObject);  // SPP_201401_PRE
    procedure dblccodofiChange(Sender: TObject);
    procedure DBDTPfecrecexpExit(Sender: TObject);
    procedure btnfeccargoClick(Sender: TObject);
    procedure rgforsolbenClick(Sender: TObject);
    procedure btnsolbenefClick(Sender: TObject);
    procedure meemailsolExit(Sender: TObject);
    procedure meDNIsolExit(Sender: TObject);
    procedure dblcddptoidsolChange(Sender: TObject);
    procedure dblcddptoidsolExit(Sender: TObject);
    procedure dblcdProvinciasolExit(Sender: TObject);
    procedure dblcddistritosolExit(Sender: TObject);
    procedure dblcdProvinciasolChange(Sender: TObject);
    procedure btnbuscacausaClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure actualiza();
    procedure mebuscacausaExit(Sender: TObject);
    procedure dblcddistritosolChange(Sender: TObject);
    procedure btnmovilesClick(Sender: TObject);
    procedure dblcdcaurenExit(Sender: TObject);
    procedure dblcdcaurenKeyPress(Sender: TObject; var Key: Char);
    // Inicio: PRE_201907_HPC
    // Nuevos procedimientos para el control de autorizaciones ONP
    procedure btnautonpClick(Sender: TObject);
    // Inicio: PRE_201908_HPC
    // Procedimiento que valida el ingreso de solo numero en la cuenta CCI
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
 // procedure ctacciExit(Sender: TObject);
    procedure meAsonctaKeyPress(Sender: TObject; var Key: Char);
    procedure meAsonctaExit(Sender: TObject);
    // Inicio: PRE_202211_HPC
    // Procedimiento para abrir formulario de los documentos de expedientes virtuales.
    procedure btndocvirtClick(Sender: TObject);
    procedure btncerrardocClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
//    procedure dblcforpagChange(Sender: TObject);
//    procedure ImprimeRENIEC;
    procedure btnImprimeRENIECClick(Sender: TObject);
    procedure btnGrabaRENIECClick(Sender: TObject);
    // PRE_202212_HPC: Procedimiento para dar mantenimiento a los documentos
    procedure btndocvirtualClick(Sender: TObject);
    procedure btnAceptaExpBenClick(Sender: TObject);
    // Fin: PRE_202211_HPC
    procedure btncancelaClick(Sender: TObject);
    procedure metelsolKeyPress(Sender: TObject; var Key: Char);
    procedure metelsolExit(Sender: TObject);
    procedure btnVisualizarNavegadorClick(Sender: TObject);
    procedure ActualizarPreviewDocumentos();
    procedure btnValidarCaptchaClick(Sender: TObject);
    procedure bbtnCCIClick(Sender: TObject);
    procedure bbtnValidarClick(Sender: TObject);
    procedure btnRegenerarDocumentosClick(Sender: TObject);
    procedure dblcforpagChange(Sender: TObject);
    procedure dblcforpagExit(Sender: TObject);
    // HPC_202501_PRE: Nuevos procedimientos para validar el ingreso de información.
    procedure dblcdptoidoriExit(Sender: TObject);
    procedure dblccodofiExit(Sender: TObject);

   Private
    uuidRPA:String;   
    { Private declarations }
      Procedure habilitaModFam;

   Public
      // HPC_202501_PRE: Nuevas variables para controlar el ingresar de datos
      xDpto : String;
      xOfici : String;
      Reg : TlkJSONobject;
      sModExpR : String;
      xCodCauCes:String;
      xCtaAhoBCP:String;
      xCAURENOTR: String;
      xfecinval:String;
      xtipret:String;
      xfecfalle:String;
      xforsolben:String;
      // Inicio: PRE_202301_HPC: Se añaden varuiables para guardar datos de contactabilidad
      xtelefonocontactabilidad, xemailcontactabilidad, xcelularcontactabilidad:String;
      // Fin: PRE_202301_HPC
      Procedure llena;
      Procedure deshabilita;
      Procedure habilita;
      Function chksolicitud: Boolean;
      Procedure llenaredit;
      Procedure ActDatOnp;
   End;
Var
   FModExpben: TFModExpben;
Implementation

Uses PREDM, PRE236, PRE253, PRE256, PRE241, PRE239, PRE283,
   PRE284, PRE276, PRE233, PRE277, PRE278, PRE213, PRE232, PRE292, PRE295CI,
   PRE299, PRE901, PRE201, PRE001,PREDMCI, PRE309, PRE231;
{$R *.dfm}




Procedure TFModExpben.FormActivate(Sender: TObject);
Var
   xSql: String;
Begin
  xSql := 'SELECT A.ASOID,A.NUM_DEU,A.NRO_REF_FSC,A.FEC_REF_FSC,B.FORPAGODES,A.FEC_APL_FSC,A.IMP_APL_FSC,C.ESTDES,'
  +' A.USU_APL_FSC,A.IMP_COB_FSC,A.ULT_FEC_COB,A.IMP_SAL_FSC,FORPAGID,A.ID_EST_FSC,A.OBS_FSC,A.FREG_ANULA,A.USER_ANULA,OBS_ANULA, A.OFI_CREACION'
  +' FROM COB_FSC_DEUDA_FSC_CAB A,COB101 B, CRE113 C'
  +' WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.Fieldbyname('ASOID').AsString)
  +' AND A.ID_EST_FSC NOT IN (''04'',''13'') AND A.FORPAGID = B.FORPAGOID(+) AND A.ID_EST_FSC = C.ESTID(+)';
  DM1.cdsFonSolCab.Close;
  DM1.cdsFonSolCab.DataRequest(XSQL);
  DM1.cdsFonSolCab.Open;
   // Inicio: PRE_202401_HPC
   // Se controla botones para imprimir o guardar reporte información RECNIEC.
   If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then
   Begin
      If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Then
      Begin
         DM1.xFlgGrabDocExpVirt := 'N';
         // btninsertadocumentosvirtuales.Enabled := False;
         btnGrabaRENIEC.Visible := False;
      End
      Else
      Begin
         DM1.xFlgGrabDocExpVirt := 'S';
         btnverdocumentosvirtuales.Enabled := True;
         // btninsertadocumentosvirtuales.Enabled := True;
         btnGrabaRENIEC.Visible := True;
      End;
   End
   Else
   Begin
      DM1.xFlgGrabDocExpVirt := 'N';
      btnverdocumentosvirtuales.Visible := False;
      btninsdocvirt.Visible := False;
      btnGrabaRENIEC.Visible := False;
      btnVisualizarNavegador.Visible:=false;
      btnRegenerarDocumentos.Visible:=false;
   End;

   //FModExpben.ClientHeight := 687;
   //FModExpben.ClientWidth  := 798;


   btnfonsol.Enabled := False;
   pgmulti.TabIndex := 0;
   rgCobAso.ItemIndex := -1;
   If DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '01' Then
      xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 A WHERE NVL(FLAHISPRE, ''X'') = ''S'' ORDER BY TIPDESEID'
   Else
      xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 A WHERE NVL(FLAVIGPRE, ''X'') = ''S'' ORDER BY TIPDESEID';
   DM1.cdsFPago.Close;
   DM1.cdsFPago.DataRequest(xSql);
   DM1.cdsFPago.Open;
   xSql := 'SELECT DPTOID, DPTODES FROM APO158 ORDER BY DPTOID';
   DM1.cdsDpto1.Close;
   DM1.cdsDpto1.DataRequest(xSql);
   DM1.cdsDpto1.Open;
   dblcddptoidsol.Selected.Clear;
   dblcddptoidsol.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
   dblcddptoidsol.Selected.Add('DPTODES'#9'25'#9'Descripción'#9#9);
   xSql := 'SELECT CODCAUREN, DESCAUREN FROM PRE_CAUSA_RENUNCIA ORDER BY CODCAUREN';
   DM1.cdsCauRen.Close;
   DM1.cdsCauRen.DataRequest(xSql);
   DM1.cdsCauRen.Open;
   dblcdcauren.Selected.Add('CODCAUREN'#9'2'#9'Código'#9#9);
   dblcdcauren.Selected.Add('DESCAUREN'#9'30'#9'Descripción'#9#9);

   llena;
   deshabilita;
   btnGrabarExpBen.Enabled := False;

   btnaportes.Enabled     := True;
   btnMuestraCreditos.Enabled    := True;
   
   btnfamiliar.Enabled    := True;
   If DM1.cdsFonSolCab.RecordCount > 0 Then btnfonsol.Enabled := True
   Else btnfonsol.Enabled := False;   

   If (Trim(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString) <> '') Then btnliqben.Enabled := True
   Else btnliqben.Enabled := False;   
  
   btnfotofirma.Enabled   := True;
   btnseguimiento.Enabled := True;
   btnsegui.Enabled := True;
   btndescuentoaporte.Enabled := True;
   btnsolbenef.Enabled    := True;
   btninsdocvirt.Enabled := True;
   btnverdocumentosvirtuales.Enabled := True;

   // 02	LIQUIDADO, 06 REING/LIQ
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Then
   Begin
      btnAceptaExpBen.Enabled  := True;
      btnEditarExpBen.Enabled  := False;      
      btnGrabarExpBen.Enabled  := False;      
      btnAnulaExpBen.Enabled   := False;
      btnMoviles.Enabled  := True;
      btncancela.Enabled := False;
      tsforpag.Enabled   := False; // Las formas de pago
      btnfeccargo.Enabled := True;
   End;

   // 01 EN TRAMITE, 05 REING/TRA
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
   Begin
      btnEditarExpBen.Enabled    := True;
      btnGrabarExpBen.Enabled    := False;
      btncancela.Enabled  := False;
      btnAnulaExpBen.Enabled   := True;
      btnfeccargo.Enabled := True;
      btnMoviles.Enabled  := False;
      btnAceptaExpBen.Enabled  := True;
   End;

   // 13 ANULADA
   If DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '13' Then
   Begin
      btnEditarExpBen.Enabled := False;
      btnGrabarExpBen.Enabled := False;
      btnaportes.Enabled := False;
      btnMuestraCreditos.Enabled := False;
      btnfamiliar.Enabled := False;
      btnfonsol.Enabled := False;
      btnliqben.Enabled := False;
      btnseguimiento.Enabled := False;
      btnsegui.Enabled := False;
      btnmoviles.Enabled := False;
      btnfotofirma.Enabled := False;
      btnfeccargo.Enabled := False;
      btndescuentoaporte.Enabled := False;
      btnsolbenef.Enabled := False;
      btnAnulaExpBen.Enabled := False;
      btnAceptaExpBen.Enabled := False;
      btninsdocvirt.Enabled := False;
      btnverdocumentosvirtuales.Enabled := False;
      btncancela.Enabled := False;
   End;

   xSql:='SELECT a.pvslbennr, '
       +   'nvl((select max(case when pvslnofc is not null then ''S'' else ''N'' end) '
       +         ' from PVS307 b '
       +        ' where a.pvslbennr = b.pvslbennr and pvslnofc is not null ),''N'') tiene_num_ofi '
       + ' FROM PVS306 a '
       + 'WHERE ASOID = '''+DM1.cdsExpLiq.FieldByName('ASOID').AsString+''' '
       +  ' and a.pvslbennr='''+DM1.cdsExpLiq.FieldByname('pvslbennr').AsString+''' and numbenori is not null ';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   sModExpR := 'N';
   if (DM1.cdsQry.RecordCount=1) and (DM1.cdsQry.FieldByname('tiene_num_ofi').AsString='N') then
   begin
      tsforpag.Enabled := True;
      btnGrabarExpBen.Enabled := True;
      habilitaModFam;
      sModExpR := 'S';
   end;
   btnGrabaRENIEC.Visible:=false;
   If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then
   Begin
     ActualizarPreviewDocumentos();
   End;
End;

Procedure TFModExpben.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
End;

Procedure TFModExpben.llena;
Var
   xSql, xDNI: String;
Begin
   If DM1.cdsExpLiq.FieldByName('PVSTIPRET').AsString <> '' Then
      rgtipret.ItemIndex := DM1.cdsExpLiq.FieldByName('PVSTIPRET').AsInteger;

   DM1.Carga_cdsAsociado(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
   ActDatOnp;
   meregpen.Text := DM1.DevuelveValor('APO105', 'REGPENABR', 'REGPENID', Copy(DM1.cdsAsociado.FieldByName('REGPENID').AsString,1,2));
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03' Then
   Begin
      xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A'' AND SUBSTR(PROV,4,2) = '+QuotedStr(DM1.cdsAsociado.FieldByName('CODAFP').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meregpen.Text := meregpen.Text + ' - ' + DM1.cdsQry.FieldByName('DESAFP').AsString;
   End;
   DM1.CargaRENIEC(DM1.cdsAsociado.FieldByName('ASODNI').AsString, '000437');
   If DM1.Reg = Nil Then Exit;
   // presentar FOTO
   If(DM1.Reg.Field['FOTO'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImgFotoConfirme);
   	  Except
      End;
   End;
   // presentar FIRMA
   If(DM1.Reg.Field['FIRMA'].Value <> '') Then
   Begin
      Try
      //carga imagenes del response del json
      ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, ImgFirmaConfirme);
      Except
      End;
   End;
   ImgFotoConfirme.Visible  := True;
   ImgFirmaConfirme.Visible := True;
   llenaredit;
   xSql := 'SELECT DPTOID, DPTODES FROM APO158 ORDER BY DPTOID';
   DM1.cdsDptooriexp.Close;
   DM1.cdsDptooriexp.DataRequest(xSql);
   DM1.cdsDptooriexp.Open;
   dblcdptoidori.Selected.Clear;
   dblcdptoidori.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
   dblcdptoidori.Selected.Add('DPTODES'#9'25'#9'Departamento'#9#9);

   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '13') Then
   Begin
      xSql := 'SELECT * FROM TGE186 WHERE TIPBENEF IN (''01'',''02'',''03'')';
      DM1.cdsTipBenef.Close;
      DM1.cdsTipBenef.DataRequest(xSql);
      DM1.cdsTipBenef.Open;
      dblcdptoidori.Text := DM1.cdsExpLiq.FieldByName('DEPORIEXP').AsString;
      dblccodofi.Text := DM1.cdsExpLiq.FieldByName('OFIORIEXP').AsString;
      dbltipbenef.Text := DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString;
      meAsozipdes.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString) + '/'
         + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 4)) + '/'
         + DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 2));
      meAsozipdeslab.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString) + '/'
         + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString, 1, 4)) + '/'
         + DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString, 1, 2));
      measotelef.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
      menumresnom.Text := DM1.cdsAsociado.FieldByName('ASORESNOM').AsString;
      dbdtpfecces.Date := DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsDateTime;
      menumresces.Text := DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString;
      mefecresnom.Text := DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString;

      // meAsoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      meAsoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
      mesitcta.Text  := DM1.cdsAsociado.FieldByName('SITCTA').AsString;

      If Trim(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString) <> '' Then
         dbeTmpCCI.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,1,3)+'-'+
                           Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,3)+'-'+
                           Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,7,12)+'-'+
                           Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,19,2);
      edtCCI.Text    := DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString;
      meUpagoid.Text := DM1.cdsAsociado.FieldByName('UPAGOID').AsString;
      meUproid.Text := DM1.cdsAsociado.FieldByName('UPROID').AsString;
      meUseid.Text := DM1.cdsAsociado.FieldByName('USEID').AsString;
      meAsodir.Text := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
      meAsodeslab.Text := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
      meAsodirlab.Text := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
      meAsocodmod.Text := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
      meAsoApeNomDni.Text := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
      meUpagoid.Text := DM1.cdsAsociado.FieldByName('UPAGOID').AsString;
      meUproid.Text := DM1.cdsAsociado.FieldByName('UPROID').AsString;
      meUseid.Text := DM1.cdsAsociado.FieldByName('USEID').AsString;
      meAsodir.Text := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
      meAsodeslab.Text := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
      meAsodirlab.Text := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
      If DM1.cdsAsociado.FieldByName('ASODNI').AsString = '' Then
      Begin
         xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = ' + QuotedStr(DM1.cdsAsociado.FieldByName('TIPDOCCOD').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         meAsoDocNum.Text := DM1.cdsQry.FieldByName('TIPDOCABR').AsString + '-' + DM1.cdsAsociado.FieldByName('ASODOCNUM').AsString;
      End
      Else
      Begin
         xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = ' + QuotedStr('10');
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         meAsoDocNum.Text := DM1.cdsQry.FieldByName('TIPDOCABR').AsString + '-' + DM1.cdsAsociado.FieldByName('ASODNI').AsString;
      End;
      xSql := 'SELECT USENOM FROM APO101 WHERE USEID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('USEID').AsString) + ' AND UPAGOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString) + ' AND UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUsenom.Text := DM1.cdsQry.FieldByName('USENOM').AsString;
      xSql := 'SELECT UPAGONOM FROM APO103 WHERE UPAGOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString) + ' AND UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUpagonom.Text := DM1.cdsQry.FieldByName('UPAGONOM').AsString;
      xSql := 'SELECT UPRONOM FROM APO102 WHERE UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUpronom.Text := DM1.cdsQry.FieldByName('UPRONOM').AsString;
      meanoultapo.Text := Copy(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString, 1, 4);
      memesultapo.Text := Copy(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString, 6, 2);
      If dbltipbenef.Text = '01' Then
      Begin
         rgtipret.Visible := True;
         dbdtpfacinv.Visible := False;
         dbdtpfacinv.text := '';
      End;
      If dbltipbenef.Text = '02' Then
      Begin
         rgtipret.Visible := False;
         dbdtpfacinv.Visible := True;
         dbdtpfacinv.Date := DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime;
      End;
      If dbltipbenef.Text = '03' Then
      Begin
         rgtipret.Visible := False;
         dbdtpfacinv.Visible := True;
         dbdtpfacinv.Date := DM1.cdsExpLiq.FieldByName('ASOFECINV').AsDateTime;
      End;
      pgmulti.TabIndex := 0;
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
      Begin
         rgCobAso.ItemIndex := 0;
         If Trim(DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString) <> '' Then
         Begin
            dblcforpag.Text := DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString;
            DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []);
            meforpagodes.Text :=  DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
         End;

         If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
            xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
         Else
            xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
         DM1.cdsBanco.Close;
         DM1.cdsBanco.DataRequest(xSql);
         DM1.cdsBanco.Open;

         dblcBanco.Text       := DM1.cdsExpLiq.FieldByName('BANCOID').AsString;
         dblcagegir.Text      := DM1.cdsExpLiq.FieldByName('AGENBCOID').AsString;

         // Se controla el edit meAsoncta. Actualiza segun la forma de pago
         If dblcforpag.Text = '20' Then
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
         If dblcforpag.Text = '22' Then
            measoncta.Text := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
         dblcforpag.Text := DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString;

      End
      Else
      Begin
         rgCobAso.ItemIndex := 1;
      End;
   End;

   btnRegenerarDocumentos.Enabled := false;

   If (DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString<> '') And ((DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05')) Then
   Begin
     btnRegenerarDocumentos.Enabled:=true;
   End;

   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Then
   Begin
      xSql := 'SELECT * FROM PVS306 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsCabLiq.Close;
      DM1.cdsCabLiq.DataRequest(xSql);
      DM1.cdsCabLiq.Open;
      xSql := 'SELECT DPTOID, DPTODES FROM APO158';
      DM1.cdsDpto.Close;
      DM1.cdsDpto.DataRequest(xSql);
      DM1.cdsDpto.Open;
      dblcdptoidori.Text := DM1.cdsExpLiq.FieldByName('DEPORIEXP').AsString;
      dblccodofi.Text    := DM1.cdsExpLiq.FieldByName('OFIORIEXP').AsString;

      xSql := 'SELECT * FROM TGE186 WHERE TIPBENEF IN (''01'',''02'',''03'')';
      DM1.cdsTipBenef.Close;
      DM1.cdsTipBenef.DataRequest(xSql);
      DM1.cdsTipBenef.Open;

      dbltipbenef.Text := DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString;
      menumresnom.Text := DM1.cdsCabLiq.FieldByName('ASORESNOM').AsString;
      mefecresnom.Text := DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsString;
      menumresces.Text := DM1.cdsCabLiq.FieldByName('ASORESCESE').AsString;
      dbdtpfecces.Date := DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsDateTime;
      meAsoncta.Text   := DM1.cdsCabLiq.FieldByName('ASONCTA').AsString;
      meUproid.Text    := DM1.cdsCabLiq.FieldByName('UPROID').AsString;

      xSql := 'SELECT UPRONOM FROM APO102 WHERE UPROID = ' + QuotedStr(meUproid.Text);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUpronom.Text := DM1.cdsQry.FieldByName('UPRONOM').AsString;
      meUpagoid.Text := DM1.cdsCabLiq.FieldByName('UPAGOID').AsString;

      xSql := 'SELECT UPAGONOM FROM APO103 WHERE UPAGOID = ' + QuotedStr(meUpagoid.Text) + ' AND UPROID = ' + QuotedStr(meUproid.Text);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUpagonom.Text := DM1.cdsQry.FieldByName('UPAGONOM').AsString;
      meUseid.Text    := DM1.cdsCabLiq.FieldByName('USEID').AsString;
      xSql := 'SELECT USENOM FROM APO101 WHERE USEID = ' + QuotedStr(meUseid.Text) + ' AND UPAGOID = ' + QuotedStr(meUpagoid.Text) + ' AND UPROID = ' + QuotedStr(meUproid.Text);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUsenom.Text := DM1.cdsQry.FieldByName('USENOM').AsString;
      meAsodir.Text := DM1.cdsCabLiq.FieldByName('ASODIR').AsString;
      meAsodeslab.Text := DM1.cdsCabLiq.FieldByName('ASODESLAB').AsString;
      meAsodirlab.Text := DM1.cdsCabLiq.FieldByName('ASODIRLAB').AsString;
      meAsocodmod.Text := DM1.cdsCabLiq.FieldByName('ASOCODMOD').AsString;
      meAsoApeNomDni.Text := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
      If DM1.cdsCabLiq.FieldByName('ASODNI').AsString = '' Then
      Begin
         xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('TIPDOCCOD').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         meAsoDocNum.Text := DM1.cdsQry.FieldByName('TIPDOCABR').AsString + '-' + DM1.cdsCabLiq.FieldByName('ASODOCNUM').AsString;
      End
      Else
      Begin
         xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = ' + QuotedStr('10');
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         meAsoDocNum.Text := DM1.cdsQry.FieldByName('TIPDOCABR').AsString + '-' + DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
      End;
      meAsozipdes.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsCabLiq.FieldByName('ZIPID').AsString) + '/'
         + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsCabLiq.FieldByName('ZIPID').AsString, 1, 4)) + '/'
         + DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsCabLiq.FieldByName('ZIPID').AsString, 1, 2));
      meAsozipdeslab.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString) + '/'
         + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString, 1, 4)) + '/'
         + DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsCabLiq.FieldByName('ASODSTLABID').AsString, 1, 2));
      meanoultapo.Text := Copy(DM1.cdsCabLiq.FieldByName('PVSLULAP').AsString, 1, 4);
      memesultapo.Text := Copy(DM1.cdsCabLiq.FieldByName('PVSLULAP').AsString, 6, 2);
      If dbltipbenef.Text = '01' Then
      Begin
         rgtipret.Visible := True;
         rgtipret.ItemIndex := StrToInt(DM1.cdsExpLiq.FieldByName('PVSTIPRET').AsString);
         dbdtpfacinv.Visible := False;
         dbdtpfacinv.text := '';
      End;
      If dbltipbenef.Text = '02' Then
      Begin
         rgtipret.Visible := False;
         dbdtpfacinv.Visible := True;
         dbdtpfacinv.Date := DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime;
      End;
      If dbltipbenef.Text = '03' Then
      Begin
         rgtipret.Visible := False;
         dbdtpfacinv.Visible := True;
         dbdtpfacinv.Date := DM1.cdsExpLiq.FieldByName('ASOFECINV').AsDateTime;
      End;

      If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'S' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
         Begin
            rgCobAso.ItemIndex := 0;
            dblcforpag.Text := DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString;
            DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []);
            meforpagodes.Text :=  DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
            If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
               xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
            Else
               xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
            DM1.cdsBanco.Close;
            DM1.cdsBanco.DataRequest(xSql);
            DM1.cdsBanco.Open;
            dblcBanco.Text       := DM1.cdsExpLiq.FieldByName('BANCOID').AsString;
            dblcagegir.Text      := DM1.cdsExpLiq.FieldByName('AGENBCOID').AsString;

            // Datos del expediente de beneficios. Ya liquidado.


            If  DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '20' Then
                meAsoncta.Text  := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
            If  DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '22' Then
                meAsoncta.Text  := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;

            mesitcta.Text   := 'A';
            dbeTmpCCI.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,1,3)+'-'+
                           Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,3)+'-'+
                           Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,7,12)+'-'+
                           Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,19,2);
            edtCCI.Text     := DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString;
            dblcforpag.Text := DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString;

         End
         Else
         Begin
            rgCobAso.ItemIndex := 1;
         End;
      End;

   End;

   If dbltipbenef.Text = '01' Then
   Begin
      lblfacinv.Visible := False;
      dbdtpfacinv.Visible := False;
      dbdtpfacinv.Text := '';
      meAsocodmod.SetFocus;
   End;

   If dbltipbenef.Text = '02' Then
   Begin
      lblfacinv.Visible := True;
      lblfacinv.Caption := 'Fecha de fallecimiento :';
      dbdtpfacinv.Visible := True;
      rgCobAso.ItemIndex := 1;
      rgCobAso.Enabled := False;
   End;

   If dbltipbenef.Text = '03' Then
   Begin
      lblfacinv.Visible := True;
      lblfacinv.Caption := 'Fecha de invalidez :';
      dbdtpfacinv.Visible := True;
      dbdtpfacinv.SetFocus;
   End;

   If dbltipbenef.Text <> '02' Then
   Begin
      pgmulti.TabIndex := 0;
      rgCobAso.SetFocus;
   End;

   If DM1.cdsFonSolCab.RecordCount > 0 Then btnfonsol.Enabled := True
   Else btnfonsol.Enabled := False;

   meapenomsol.Text     := DM1.cdsExpLiq.FieldByName('APENOMSOL').AsString;
   meDNIsol.Text        := DM1.cdsExpLiq.FieldByName('DNISOL').AsString;
   mevinparentesco.Text := DM1.cdsExpLiq.FieldByName('VINPARSOL').AsString;
   // Se asigna los valores a las variable de datos del solicitante
   metelsol.Text        := DM1.cdsExpLiq.FieldByName('TELEFONOSOL').AsString;
   medirsol.Text        := DM1.cdsExpLiq.FieldByName('DIRSOL').AsString;
   meemailsol.Text      := DM1.cdsExpLiq.FieldByName('EMAILSOL').AsString;
   dblcddptoidsol.Text     := Copy(DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString,1,2);
   xSql := 'SELECT CIUDID, CIUDDES FROM APO123 WHERE DPTOID = '+QuotedStr(dblcddptoidsol.Text)+' ORDER BY CIUDID';
   DM1.cdsProvincia1.Close;
   DM1.cdsProvincia1.DataRequest(xSql);
   DM1.cdsProvincia1.Open;
   dblcdProvinciasol.Selected.Clear;
   dblcdProvinciasol.Selected.Add('CIUDID'#9'4'#9'Ubigeo'#9#9);
   dblcdProvinciasol.Selected.Add('CIUDDES'#9'23'#9'Provincia'#9#9);
   dblcdProvinciasol.Text  := Copy(DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString,1,4);
   xSql := 'SELECT ZIPID, ZIPDES FROM APO122 WHERE CIUDID = '+QuotedStr(dblcdProvinciasol.Text)+' ORDER BY ZIPID';
   DM1.cdsDist2.Close;
   DM1.cdsDist2.DataRequest(xSql);
   DM1.cdsDist2.Open;
   dblcddistritosol.Selected.Clear;
   dblcddistritosol.Selected.Add('ZIPID'#9'6'#9'Ubigeo'#9#9);
   dblcddistritosol.Selected.Add('ZIPDES'#9'23'#9'Distrito'#9#9);
   dblcddistritosol.Text   := DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString;
   medptosol.Text       := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString,1,2));
   meprovinciasol.Text  := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString,1,4));
   medistritosol.Text   := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString);
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'S' Then rgforsolben.ItemIndex := 0;
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'O' Then rgforsolben.ItemIndex := 1;
   DBDTPfecrecexp.Date := DM1.cdsExpLiq.FieldByName('FECRECEXP').AsDateTime;
   // Se asigna los valores del motivo de la causa de cese
   xCodCauCes := DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString;
   mebuscacausa.Text := DM1.cdsExpLiq.FieldByName('PVSCAUSA').AsString;
   // Inicio: PRE_201901_HPC
   // Se controla la visualización del botón causa de renuncia
   dblcdcauren.Text := DM1.cdsExpLiq.FieldByName('CODCAUREN').AsString;
   If DM1.cdsExpLiq.FieldByName('CODCAUREN').AsString='999' Then
      medescaurem.Text  :=  DM1.cdsExpLiq.FieldByName('CAURENOTR').AsString
   Else
      medescaurem.Text  := DM1.DevuelveValor('PRE_CAUSA_RENUNCIA', 'DESCAUREN', 'CODCAUREN', DM1.cdsExpLiq.FieldByName('CODCAUREN').AsString);
   // SELECT CODCAUREN, DESCAUREN FROM PRE_CAUSA_RENUNCIA ORDER BY CODCAUREN
   // Fin: HPC_201809_PRE
   If (xCodCauCes = '0001') And (dbltipbenef.Text = '01') Then
   Begin
      gbcauren.Visible := True
   End
   Else
      gbcauren.Visible := False;

   {
   If dblcforpag.Text = '22' Then
   Begin
      dblcBanco.Enabled := False;
      meAsoncta.Text := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
   End
   Else meAsoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
   }



End;

Procedure TFModExpben.rgCobAsoClick(Sender: TObject);
Begin
   If rgCobAso.ItemIndex = 0 Then
   Begin
      gbforpag.Visible := True;
      btnfamiliar.Enabled := false;
      dblcBanco.Visible := true;
      lbldospunbanco.Visible := True;
      lblbanco.Visible := true;
      pnlbanco.Visible := true;
      lblforpag.Visible := true;
      dblcforpag.Visible := true;
      pnlforpag.Visible := true;
      If dblcforpag.Text = '06' Then
      Begin
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
      End;
      dblcforpag.Setfocus;
   End
   Else
   Begin
      lbldospunforpag.Visible := False;
      lbldospunbanco.Visible := False;
      lbldospuncueaho.Visible := False;
   // lbldospuncci.Visible := False;
      dblcBanco.Visible := false;
      lblbanco.Visible := false;
      pnlbanco.Visible := false;
      lblforpag.Visible := false;
      dblcforpag.Visible := false;
      pnlforpag.Visible := false;
      lblagegir.Visible := false;
      dblcagegir.Visible := false;
      pnlagegir.Visible := false;
      lblasoncta.Visible := false;
      pnlasoncta.Visible := false;
      pnlsitcta.Visible := False;
      btnfamiliar.Enabled := True;
      gbforpag.Visible := False;
   End;
End;



Procedure TFModExpben.dblcdBancoidChange(Sender: TObject);
Begin
   If DM1.cdsTipBenef.Locate('TIPBENEF', dbltipbenef.Text, []) Then
      metipbenef.Text := DM1.cdsTipBenef.FieldByName('BENEFDES').AsString
   Else
   Begin
      If Length(dbltipbenef.Text) <> 2 Then
      Begin
         Beep;
         dbltipbenef.Text := '';
      End;
   End;
End;

Procedure TFModExpben.dblcdreporiExit(Sender: TObject);
Begin
   meAsocodmod.SetFocus;
End;

Procedure TFModExpben.dbltipbenefChange(Sender: TObject);
Begin
   mebuscacausa.Text := '';
   If DM1.cdsTipBenef.Active = False Then Exit;
   If Length(dbltipbenef.Text) = 2 Then
   Begin
      If DM1.cdsTipBenef.Locate('TIPBENEF', dbltipbenef.Text, []) Then
      Begin
         metipbenef.Text := DM1.cdsTipBenef.FieldByName('BENEFDES').AsString;
      End
      Else
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         dbltipbenef.Text := '';
         metipbenef.Text := '';
         dbltipbenef.SetFocus;
      End;
   End;

   If (dbltipbenef.Text = '01') Or (dbltipbenef.Text = '03') Then
   Begin
      rgCobAso.Enabled := True;
      rgtipret.Visible := True;
   End
   Else
   Begin
      rgCobAso.Enabled := False;
      rgtipret.Visible := False;
   End;

   If dbltipbenef.Text = '01' Then
   Begin
      lblfacinv.Visible := False;
      dbdtpfacinv.Visible := False;
      dbdtpfacinv.Text := '';
   End;
   If dbltipbenef.Text = '02' Then
   Begin
      lblfacinv.Visible := True;
      lblfacinv.Caption := 'Fecha de fallecimiento :';
      dbdtpfacinv.Visible := True;
      dbdtpfacinv.Enabled := False;
      // dbdtpfacinv.SetFocus;
      Exit;
   End;
   If dbltipbenef.Text = '03' Then
   Begin
      lblfacinv.Visible := True;
      lblfacinv.Caption := 'Fecha de invalidez :';
      dbdtpfacinv.Visible := True;
      dbdtpfacinv.SetFocus;
      Exit;
   End;
End;

Procedure TFModExpben.dblcDeporiChange(Sender: TObject);
Var
   xSql: String;
Begin
   If dblcdptoidori.Text = '' Then
   Begin
      medptodesori.Text := '';
      dblccodofi.Text := '';
      meofides.Text := '';
   End;
   If Length(dblcdptoidori.Text) = 2 Then
   Begin
      dblccodofi.LookupField := 'OFDESID';
      If DM1.cdsDptooriexp.Locate('DPTOID', dblcdptoidori.Text, []) Then
      Begin
         medptodesori.Text := DM1.cdsDptooriexp.FieldByName('DPTODES').AsString;
         xSql := 'SELECT OFDESID, OFDESNOM FROM APO110 WHERE DPTOID = '+QuotedStr(dblcdptoidori.Text)+' ORDER BY OFDESID';
         DM1.cdsOfDes.Close;
         DM1.cdsOfDes.DataRequest(xSql);
         DM1.cdsOfDes.Open;
         dblccodofi.Selected.Clear;
         dblccodofi.Selected.Add('OFDESID'#9'2'#9'Código'#9#9);
         dblccodofi.Selected.Add('OFDESNOM'#9'35'#9'Oficina'#9#9);
      End
      Else
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         dblcdptoidori.Text := '';
         medptodesori.Text := '';
         dblccodofi.Text := '';
         meofides.Text := '';
         Exit;
      End;
   End;
End;

Procedure TFModExpben.dblcBancoChange(Sender: TObject);
Begin
   If Length(Trim(dblcBanco.Text)) <> 2 Then Exit;
   If DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text, []) Then
      mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString
   Else
   Begin
      MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
      dblcBanco.Text := '';
      mebancodes.Text := '';
   End;
End;

Procedure TFModExpben.dblcagegirChange(Sender: TObject);
Begin
   If dblcforpag.Text = '05' Then
   Begin
      If dblcagegir.Text = '' Then meagengir.Text := '';
      If Length(dblcagegir.Text) = 8 Then
      Begin
         If DM1.cdsAgBco.Locate('AGENBCOID', dblcagegir.Text, []) Then
         Begin
            meagengir.Text := DM1.cdsAgBco.FieldByName('AGENBCODES').AsString;
         End
         Else
         Begin
            MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
            dblcagegir.Text := '';
            meagengir.Text := '';
         End;
      End;
   End;
End;

Procedure TFModExpben.dblcagegirExit(Sender: TObject);
Var
   xSql: String;
Begin
   If Trim(dblcagegir.Text) <> '' Then
   Begin
      xSql := 'SELECT * FROM COB102 WHERE AGENBCOID = ' + QuotedStr(dblcagegir.Text);
      If DM1.verificaexiste(xSql) = False Then
      Begin
         MessageDlg('Código de agencia no valida', mtInformation, [mbOk], 0);
         dblcagegir.Text := '';
         dblcagegir.SetFocus;
         Exit;
      End;
   End;
   btnGrabarExpBen.SetFocus;
End;

Procedure TFModExpben.btnGrabarExpBenClick(Sender: TObject);
Var
   xCtaAhoBN, xReg, xSql, xCobAso, xultapo: String;
   xsCODCAREXP : String;
   xApo201log, xcodseg,vnrocta: String;
Begin

   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnGrabarExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;

   If dblcforpag.Text = '22' Then
   Begin
      If Length(Trim(meAsoncta.Text)) <> 14 Then
      Begin
         MessageDlg('Cuenta de ahorros BCP debe ser de 14 digitos.', mtError, [mbOk], 0);
         Exit;
      End;
      xCtaAhoBCP := meAsoncta.Text;
   End
   Else xCtaAhoBCP := '';

   // Validar cuenta CCI
   If dblcforpag.Text = '20' Then
   Begin

      If DM1.cdsAsociado.FieldByName('SITCTA').AsString <> 'A' Then
      Begin
        MessageDlg('Cuenta de ahorros cancelada. Por favor actualice cuenta.', mtError, [mbOk], 0);
        Exit;
      End;

      If Trim(dbeTmpCCI.Text) = '' Then
      Begin
         MessageDlg('Debe proceder a validar la cuenta CCI.', mtError, [mbOk], 0);
         dbeTmpCCI.Text := '';
         edtCCI.Text := '';
         Exit;
      End;

      If Copy (dbeTmpCCI.Text,11,10) <> DM1.cdsAsociado.FieldByName('ASONCTA').AsString Then
      Begin
         MessageDlg('Cuenta de ahorros BN ha cambiado. Volver a validad CCI.', mtError, [mbOk], 0);
         dbeTmpCCI.Text := '';
         edtCCI.Text := '';
         Exit;
      End;

   End;

   If (Trim(mebuscacausa.Text)='RENUNCIA') and
      (Length(Trim(dblcdcauren.Text))=0)  Then
   Begin
      ShowMessage('Debe seleccionar causa de renuncia');
      dblcdcauren.SetFocus;
      exit;
   End;
   If dblcdcauren.Text='999' Then
   Begin
     If Length(trim(medescaurem.Text))=0 Then
     Begin
       ShowMessage('Debe ingresar causa de renuncia.');
       medescaurem.SetFocus;
       exit;
     End;
      xCAURENOTR:=',CAURENOTR = ' + QuotedStr(medescaurem.Text)
   end
   Else xCAURENOTR:= ',CAURENOTR = NULL ';
   DM1.bmk := DM1.cdsExpLiq.GetBookmark;
   If dbltipbenef.Text = '01' Then
      If rgtipret.ItemIndex = -1 Then
         xtipret := '0'
      Else
         xtipret := IntToStr(rgtipret.ItemIndex)
   Else
      xtipret := '';

   xSql:='SELECT A.CODCAREXP, TRUNC(B.FECHA) FECHA_HOJA_CARGO'
   +' FROM DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV A,'
   +' DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV B'
   +' WHERE A.CODCAREXP = B.CODCAREXP'
   +' AND B.CODCAREXPEST = ''PENDIENTE'''
   +' AND A.ASOID = '''+DM1.cdsAsociado.FieldByName('ASOID').AsString + '''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount<=0 Then
   Begin
      If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then
      Begin
         // Graba hoja de cargo
         xSql := 'SELECT DB2ADMIN.PCK_PRE_CARGO_EXPEDIENTE.SF_PRE_OBTIENE_CODIGO_PENDIENT'
         +'('+QuotedStr(DM1.wofides)
         +','+QuotedStr(DM1.wUsuario)
         +','+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
         +', TRUNC(SYSDATE)) CODCAREXP FROM DUAL';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xsCODCAREXP := DM1.cdsQry.FieldByName('CODCAREXP').AsString;
         xSql := 'UPDATE DB2ADMIN.PVS301 SET CODCAREXP = '+QuotedStr(xsCODCAREXP)
         +' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
         +' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End
      Else
      Begin
         MessageDlg('No existe hoja de cargo.', mtError, [mbOk], 0);
         Exit;
      End;
   End
   Else
   Begin
      xsCODCAREXP := DM1.cdsQry.FieldByName('CODCAREXP').AsString;
   End;

   If chksolicitud = True Then
   Begin
      xfecinval := '';
      xfecfalle := '';
      If dbltipbenef.Text = '02' Then
      Begin
         xfecinval := '';
         xfecfalle := dbdtpfacinv.Text;
      End;
      If dbltipbenef.Text = '03' Then
      Begin
         xfecinval := dbdtpfacinv.Text;
         xfecfalle := '';
      End;
      If rgforsolben.ItemIndex = 0 then xforsolben := 'S';
      If rgforsolben.ItemIndex = 1 then xforsolben := 'O';
      If dbltipbenef.Text = '01' Then
      Begin
         xSql := 'SELECT B.ESTAPRDES FROM ASO_FAC_GES_CAB A, ASO_FAC_GES_DET B WHERE A.NUMMEM = '+QuotedStr('EXP'+DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
         +' AND A.IDEGESFAL = B.IDEGESFAL AND B.ASOID =  '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If (DM1.cdsQry.RecordCount > 0) And (DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'APLICADO') Then
         Begin
            MessageDlg('El cambio no procede ya que el asociado tiene créditos cancelados por desgravamen', mtError, [mbOk],0);
            Exit;
         End;
      End;
      If MessageDlg('¿ Seguro de modificar el expediente de liquidación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         If rgCobAso.ItemIndex = 0 Then
            xCobAso := 'S'
         Else
            xCobAso := 'N';
         xultapo := trim(meanoultapo.Text) + '/' + Trim(memesultapo.Text);
         If rgforsolben.ItemIndex = 1 Then
         Begin
            xCobAso := '';
            dblcforpag.Text    := '';
            dblcBanco.Text     := '';
            dblcagegir.Text    := '';
            meAsoncta.Text     := '';
         End;

         If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
         Begin
            xCtaAhoBCP := '';
            xCtaAhoBN  := '';
         End;

         // cci banco de la nacion
         If dblcforpag.Text = '20' Then
         Begin
            // Inicio: PRE_202302_HPC
            // Controla que se haya cargado en número de cuenta BN.
            If Trim(meAsoncta.Text) = '' Then
            Begin
               MessageDlg('Debe registrar número de cuenta BN.', mtError, [mbOk], 0);
               Exit;
            End;
            If Length(Trim(edtCCI.Text)) <> 20 Then
            Begin
               MessageDlg('CCI no valido. Debe proceder a validad.', mtError, [mbOk], 0);
               Exit;
            End;
            // Fin: PRE_202302_HPC
            xCtaAhoBCP := '';
            xCtaAhoBN := Trim(meAsoncta.Text);
         End;

         // cuenta bcp
         If dblcforpag.Text = '22' Then
         Begin
            If Trim(meAsoncta.Text) = '' Then
            Begin
               MessageDlg('Debe registrar número de cuenta BCP.', mtError, [mbOk], 0);
               Exit;
            End;
            xCtaAhoBCP  := Trim(measoncta.Text);
            xCtaAhoBN   := '';
            edtCCI.Text := '';
         End;

         // Fin: PRE_202211_HPC
         xSql := 'UPDATE PVS301 SET '
            + '  PVSTIPBEN = ' + QuotedStr(dbltipbenef.Text)
            + ', ASORESNOM = ' + QuotedStr(menumresnom.Text)
            + ', ASOFRESNOM = ' + QuotedStr(mefecresnom.Text)
            + ', ASORESCESE = ' + QuotedStr(menumresces.Text)
            + ', ASOFRESCESE = ' + QuotedStr(dbdtpfecces.Text)
            + ', FORPAGOID = ' + QuotedStr(dblcforpag.Text)
            + ', BANCOID = ' + QuotedStr(dblcBanco.Text)
            + ', AGENBCOID = ' + QuotedStr(dblcagegir.Text)
            + ', ASONCTA = ' + QuotedStr(xCtaAhoBN)
            + ', CTAAHO_BCP = ' + QuotedStr(xCtaAhoBCP)
            + ', PVSULTAPO = ' + QuotedStr(xultapo)
            + ', PVSCOBASO = ' + QuotedStr(xCobAso)
            + ', ASOFECINV = ' + QuotedStr(xfecinval)
            + ', ASOFECFAL = ' + QuotedStr(xfecfalle)
            + ', PVSCAUSA =  SUBSTR(' + QuotedStr(mebuscacausa.Text)+',1,50)'
            + ', ASOAPENOMDNI = ' + QuotedStr(meAsoApeNomDni.Text)
            + ', ASOFECNAC = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOFECNAC').AsString)
            + ', TIPDOCCOD = ' + QuotedStr(DM1.cdsAsociado.FieldByName('TIPDOCCOD').AsString)
            + ', ASODOCNUM = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASODOCNUM').AsString)
            + ', ASODNI = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASODNI').AsString)
            + ', USUARIO = ' + QuotedStr(DM1.wUsuario) + ', FREG = TO_DATE(SYSDATE), HREG = SYSDATE'
            + ', FORSOLBEN = ' + QuotedStr(xforsolben)
            + ', APENOMSOL = ' + QuotedStr(meapenomsol.Text)
            + ', DNISOL = ' + QuotedStr(meDNIsol.Text)
            + ', VINPARSOL = ' + QuotedStr(mevinparentesco.Text)
            + ', PVSTIPRET = ' + QuotedStr(xtipret)
            + ', TIPBENEF = ' + QuotedStr(dbltipbenef.Text)
            + ', CODCAUCES = ' + QuotedStr(xCodCauCes)
            + ', DEPORIEXP = ' + QuotedStr(dblcdptoidori.Text)
            + ', OFIORIEXP = ' + QuotedStr(dblccodofi.Text)
            + ', FECRECEXP = ' + QuotedStr(DBDTPfecrecexp.Text)
            + ', TELEFONOSOL = ' + QuotedStr(metelsol.Text)
            + ', DIRSOL = ' + QuotedStr(medirsol.Text)
            + ', EMAILSOL = ' + QuotedStr(meemailsol.Text)
            + ', ZIPIDSOL = ' + QuotedStr(dblcddistritosol.Text)
            + ', CODCAUREN = ' + QuotedStr(dblcdcauren.Text)
            + xCAURENOTR
            + ', CTAAHOCCI = ' + QuotedStr(edtCCI.Text)
            + ', USR_VERI_ACEPTA = NULL, FEC_VERI_ACEPTA = NULL, USR_VALI_LIQUID = NULL, FEC_VALI_LIQUID = NULL'
            + ' WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
            + ' AND PVSEXPNRO = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);

         // Actualiza expediente de beneficio virtual.
         If DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
            DM1.registrasuceso(DM1.cdsAsociado.FieldByName('ASOID').AsString, dbltipbenef.Text, mebuscacausa.Text, dbdtpfacinv.Text);

         xSql := 'SELECT A.*, TRIM(B.PVSESTDES)||CASE WHEN A.PVSESTADO IN (''01'',''05'') AND A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO'
         +' FROM PVS301 A, PVS102 B WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
         +' AND A.PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+' AND A.PVSESTADO = B.PVSESTDSG AND B.PVSDOC = ''E''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;

         DM1.cdsExpLiq.Edit;
         DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString    := DM1.cdsQry.FieldByName('PVSTIPBEN').AsString;
         DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString    := DM1.cdsQry.FieldByName('ASORESNOM').AsString;
         DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString   := DM1.cdsQry.FieldByName('ASOFRESNOM').AsString;
         DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString   := DM1.cdsQry.FieldByName('ASORESCESE').AsString;
         DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString  := DM1.cdsQry.FieldByName('ASOFRESCESE').AsString;
         DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString    := DM1.cdsQry.FieldByName('FORPAGOID').AsString;
         DM1.cdsExpLiq.FieldByName('BANCOID').AsString      := DM1.cdsQry.FieldByName('BANCOID').AsString;
         DM1.cdsExpLiq.FieldByName('AGENBCOID').AsString    := DM1.cdsQry.FieldByName('AGENBCOID').AsString;
         DM1.cdsExpLiq.FieldByName('ASONCTA').AsString      := DM1.cdsQry.FieldByName('ASONCTA').AsString;
         DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString   := DM1.cdsQry.FieldByName('CTAAHO_BCP').AsString;
         DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString    := DM1.cdsQry.FieldByName('PVSULTAPO').AsString;
         DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString    := DM1.cdsQry.FieldByName('PVSCOBASO').AsString;
         DM1.cdsExpLiq.FieldByName('ASOFECINV').AsString    := DM1.cdsQry.FieldByName('ASOFECINV').AsString;
         DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsString    := DM1.cdsQry.FieldByName('ASOFECFAL').AsString;
         DM1.cdsExpLiq.FieldByName('PVSCAUSA').AsString     := DM1.cdsQry.FieldByName('PVSCAUSA').AsString;
         DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString := DM1.cdsQry.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsExpLiq.FieldByName('ASOFECNAC').AsString    := DM1.cdsQry.FieldByName('ASOFECNAC').AsString;
         DM1.cdsExpLiq.FieldByName('TIPDOCCOD').AsString    := DM1.cdsQry.FieldByName('TIPDOCCOD').AsString;
         DM1.cdsExpLiq.FieldByName('ASODOCNUM').AsString    := DM1.cdsQry.FieldByName('ASODOCNUM').AsString;
         DM1.cdsExpLiq.FieldByName('ASODNI').AsString       := DM1.cdsQry.FieldByName('ASODNI').AsString;
         DM1.cdsExpLiq.FieldByName('USUARIO').AsString      := DM1.cdsQry.FieldByName('USUARIO').AsString;;
         DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString    := DM1.cdsQry.FieldByName('FORSOLBEN').AsString;
         DM1.cdsExpLiq.FieldByName('APENOMSOL').AsString    := DM1.cdsQry.FieldByName('APENOMSOL').AsString;
         DM1.cdsExpLiq.FieldByName('DNISOL').AsString       := DM1.cdsQry.FieldByName('DNISOL').AsString;
         DM1.cdsExpLiq.FieldByName('VINPARSOL').AsString    := DM1.cdsQry.FieldByName('VINPARSOL').AsString;
         DM1.cdsExpLiq.FieldByName('PVSTIPRET').AsString    := DM1.cdsQry.FieldByName('PVSTIPRET').AsString;
         DM1.cdsExpLiq.FieldByName('TIPBENEF').AsString     := DM1.cdsQry.FieldByName('TIPBENEF').AsString;
         DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString    := DM1.cdsQry.FieldByName('CODCAUCES').AsString;
         DM1.cdsExpLiq.FieldByName('DEPORIEXP').AsString    := DM1.cdsQry.FieldByName('DEPORIEXP').AsString;
         DM1.cdsExpLiq.FieldByName('OFIORIEXP').AsString    := DM1.cdsQry.FieldByName('OFIORIEXP').AsString;
         DM1.cdsExpLiq.FieldByName('FECRECEXP').AsString    := DM1.cdsQry.FieldByName('FECRECEXP').AsString;
         DM1.cdsExpLiq.FieldByName('TELEFONOSOL').AsString  := DM1.cdsQry.FieldByName('TELEFONOSOL').AsString;
         DM1.cdsExpLiq.FieldByName('DIRSOL').AsString       := DM1.cdsQry.FieldByName('DIRSOL').AsString;
         DM1.cdsExpLiq.FieldByName('EMAILSOL').AsString     := DM1.cdsQry.FieldByName('EMAILSOL').AsString;
         DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString     := DM1.cdsQry.FieldByName('ZIPIDSOL').AsString;
         DM1.cdsExpLiq.FieldByName('CODCAUREN').AsString    := DM1.cdsQry.FieldByName('CODCAUREN').AsString;
         DM1.cdsExpLiq.FieldByName('CAURENOTR').AsString    := DM1.cdsQry.FieldByName('CAURENOTR').AsString;
         DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString    := DM1.cdsQry.FieldByName('CTAAHOCCI').AsString;
         DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString := DM1.cdsQry.FieldByName('USR_VERI_ACEPTA').AsString;
         DM1.cdsExpLiq.FieldByName('FEC_VERI_ACEPTA').AsString := DM1.cdsQry.FieldByName('FEC_VERI_ACEPTA').AsString;
         DM1.cdsExpLiq.FieldByName('USR_VALI_LIQUID').AsString := DM1.cdsQry.FieldByName('USR_VALI_LIQUID').AsString;
         DM1.cdsExpLiq.FieldByName('FEC_VALI_LIQUID').AsString := DM1.cdsQry.FieldByName('FEC_VALI_LIQUID').AsString;
         DM1.cdsExpLiq.FieldByName('FREG').AsString     := DM1.cdsQry.FieldByName('FREG').AsString;
         DM1.cdsExpLiq.FieldByName('HREG').AsString     := DM1.cdsQry.FieldByName('HREG').AsString;
         DM1.cdsExpLiq.FieldByName('ESTADO').AsString     := DM1.cdsQry.FieldByName('ESTADO').AsString;
         DM1.cdsExpLiq.Post;

         // Fin: PRE_202211_HPC
         // Actualizar Liquidación
         xSql:='UPDATE PVS306 SET PVSCOBASO = ' + QuotedStr(xCobAso)
              + ' WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
              +   ' AND pvslbennr = '+ QuotedStr(DM1.cdsExpLiq.FieldByName('pvslbennr').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         // Insertando Resolución de nombramiento si es que se modifico
         If (DM1.cdsAsociado.FieldByName('ASORESNOM').AsString <> menumresnom.text) Or (DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString <> mefecresnom.text) Then
         Begin
            xSql := 'UPDATE APO205 SET RESFVIG = ''N'' WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ' AND RESID = ''01'' ';
            xSql := 'INSERT INTO APO205 (ASOID, ASOCODMOD, ASOCODAUX, ASONRES, ASOFRES, RESID, RESFVIG, USUARIO, FREG, HREG)'
               + ' VALUES (' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString)
               + ',' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODAUX').AsString) + ',' + QuotedStr(menumresnom.Text) + ',' + QuotedStr(mefecresnom.Text) + ', ''01'', ''S'', '
               + QuotedStr(DM1.wUsuario) + ',' + 'TO_DATE(SYSDATE), SYSDATE )';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
         // Insertando Resolución de cese si es que se modifico
         If (DM1.cdsAsociado.FieldByName('ASORESCESE').AsString <> menumresces.text) Or (DM1.cdsAsociado.FieldByName('ASOFRESCESE').AsString <> dbdtpfecces.text) Then
         Begin
            xSql := 'UPDATE APO205 SET RESFVIG = ''N'' WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ' AND RESID = ''04'' ';
            xSql := 'INSERT INTO APO205 (ASOID, ASOCODMOD, ASOCODAUX, ASONRES, ASOFRES, RESID, RESFVIG, USUARIO, FREG, HREG)'
               + ' VALUES (' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString)
               + ',' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODAUX').AsString) + ',' + QuotedStr(menumresces.Text) + ',' + QuotedStr(dbdtpfecces.text) + ', ''04'', ''S'', '
               + QuotedStr(DM1.wUsuario) + ',' + 'TO_DATE(SYSDATE), SYSDATE )';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
         If (DM1.cdsAsociado.FieldByName('ASORESNOM').AsString <> menumresnom.text) Or (DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString <> mefecresnom.text)
            Or (DM1.cdsAsociado.FieldByName('ASORESCESE').AsString <> menumresces.text) Or (DM1.cdsAsociado.FieldByName('ASOFRESCESE').AsString <> dbdtpfecces.text)
            Or (dbltipbenef.Text <> DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString) Then
         Begin
            xSql :='UPDATE DB2ADMIN.APO201'
                  +' SET ASORESNOM = ' + QuotedStr(menumresnom.Text)+','
                  +' ASOFRESNOM = ' + QuotedStr(mefecresnom.Text)+','
                  +' ASORESCESE = ' + QuotedStr(menumresces.Text)+','
                  +' ASOFRESCESE = ' + QuotedStr(dbdtpfecces.text);
            If dbltipbenef.Text = '02' Then
               xSql := xSql + ', FALLECIDO = ''S'', TIPO_FALL_ID=''X LIQ.FALL''';
            xSql := xSql + 'WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
            QuotedStr(xSql)+','+
            QuotedStr(DM1.wUsuario)+','+
            QuotedStr('PRE')
            +', ''S'' ); END;';
            DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
         End;
         // Si el registro fue ingresado por la Web se procede a cesar al asociado
         If DM1.cdsExpLiq.FieldByName('GENPORWEB').AsString = 'S' Then
         Begin
            xSql := 'UPDATE PVS301 SET VERSEDE = ''S'' WHERE ASOID = '
            +QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            // VERIFICADO
            xcodseg := DM1.CodigoSeguimiento(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
            xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
            +', ''02'', ''01'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
         // Inicio: PRE_202211_HPC
         // Actualizando en cabecera el estado del expediente virtual.
         //RMZ
         vnrocta:='';
         If Length(trim(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString))>0 Then
               vnrocta:= DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString
         Else  vnrocta:= DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
        //FIN
         xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''5'',NROCTA='+QuotedStr(vnrocta)+' WHERE CODSOL = '+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         // Fin: PRE_202211_HPC

         If Not DM1.inserta_aso_resolucion(DM1.cdsExpLiq.FieldByName('ASOID').AsString) Then
            MessageDlg('El expediente fue registrado con errores en la tabla de resoluciones', mtInformation, [mbOk], 0)
         Else
            MessageDlg('Grabación Ok', mtInformation, [mbOk], 0);
         If DM1.numeroexpediente = '' Then DM1.numeroexpediente := DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
         deshabilita;
         DM1.cdsExpLiq.GotoBookmark(DM1.bmk);
         btnGrabarExpBen.Enabled := False;
         btnEditarExpBen.Enabled := True;
      End;
   End;
End;

Procedure TFModExpben.btncerrarClick(Sender: TObject);
Begin
   If btnGrabarExpBen.Enabled = True Then
   Begin
      If MessageDlg('¿Seguro que desea salir?', mtConfirmation, [mbYes, mbNo], 0) = mrNo Then
         Exit;
   End;
   DM1.xCnd := 'M';
   FModExpben.Close;
End;

Procedure TFModExpben.btnMuestraCreditosClick(Sender: TObject);
Var
   xSql: String;
Begin
   If DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString = '' Then
      DM1.xFlgCreAnteLiq := 'S'
   Else
      DM1.xFlgCreAnteLiq := 'N';



   If DM1.xFlgCreAnteLiq = 'S' Then
      xSql := 'SELECT ASOID, CREDID, CREINTERES, CREDFLAT, ASOTIPID, SUBSTR(CREDID,10,6) NUMERO, CREFOTORG, TMONABR, CREMTOOTOR, CREESTID,'
      +' CRENUMCUO, CRESDOACT, TIPCREDES, CREESTADO, TIPDESEID, TIPCREID, USUARIO, FORPAGOID, TASFONDES, OFDESID FROM CRE301'
      +' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND CREESTID = ''02'' ORDER BY CREFOTORG DESC';
   If DM1.xFlgCreAnteLiq = 'N' Then
      xSql := 'SELECT A.ASOID, A.CREDID, A.CREINTERES, A.CREDFLAT, A.ASOTIPID, SUBSTR(A.CREDID,10,6) NUMERO, A.CREFOTORG, A.TMONABR, A.CREMTOOTOR, A.CRENUMCUO, A.CRESDOACT,'
      +' A.TIPCREDES, A.CREESTID, A.CREESTADO, A.TIPDESEID, A.TIPCREID, A.USUARIO, A.FORPAGOID, A.TASFONDES, A.OFDESID'
      +' FROM CRE301 A, CRE310 B WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND A.CREESTID NOT IN (''04'',''13'')'
      +' AND B.CREESTID NOT IN (''04'',''13'',''99'') AND B.NUMDEV IS NULL AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID AND B.NROOPE = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString)
      +' GROUP BY A.ASOID, A.CREDID, A.CREINTERES, A.CREDFLAT, A.ASOTIPID, SUBSTR(A.CREDID,10,6),            A.CREFOTORG, A.TMONABR, A.CREMTOOTOR, A.CRENUMCUO, A.CRESDOACT,'
      +' A.TIPCREDES, A.CREESTID, A.CREESTADO, A.TIPDESEID, A.TIPCREID, A.USUARIO, A.FORPAGOID, A.TASFONDES, A.OFDESID';
   DM1.cdsCreditos.Close;
   DM1.cdsCreditos.DataRequest(xSql);
   DM1.cdsCreditos.Open;

   Try
      fMstCre := TfMstCre.create(Self);
      fMstCre.ShowModal;
   Finally
      fMstCre.Free;
   End;
End;

Procedure TFModExpben.deshabilita;
Begin
   // Inicio: PRE_202211_HPC
   // Se habilita o deshabilita boton para documentos de expedientes virtuales,
   If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) = '' Then
      btnverdocumentosvirtuales.Enabled := False
   Else
      btnverdocumentosvirtuales.Enabled := True;


   // Fin: PRE_202211_HPC
   btnbuscacausa.Enabled := False;
   If (DM1.wofides = '01') And  (dblccodofi.Text = '01') Then
      btnsolbenef.Enabled := True
   Else
      btnsolbenef.Enabled := False;
   rgtipret.Enabled := False;
   meAsocodmod.Enabled := False;
   meAsoDocNum.Enabled := False;
   meAsoApeNomDni.Enabled := False;
   meUseid.Enabled := False;
   meUsenom.Enabled := False;
   meUpagoid.Enabled := False;
   meUpagonom.Enabled := False;
   meUproid.Enabled := False;
   meUpronom.Enabled := False;
   meAsodir.Enabled := False;
   meAsozipdes.Enabled := False;
   meAsodeslab.Enabled := False;
   meAsodirlab.Enabled := False;
   meAsozipdeslab.Enabled := False;
   dbltipbenef.Enabled := False;
   dblcdptoidori.Enabled := False;
   rgCobAso.Enabled := False;
   dblcforpag.Enabled := False;
   dblcBanco.Enabled := False;
   dblcagegir.Enabled := False;
   measoncta.Enabled := False;
   menumresces.Enabled := False;
   dbdtpfecces.Enabled := False;
   meanoultapo.Enabled := False;
   memesultapo.Enabled := False;
   dbdtpfacinv.Enabled := False;
   meapenomsol.Enabled     := False;
   meDNIsol.Enabled        := False;
   mevinparentesco.Enabled := False;
   metelsol.Enabled := False;
   medirsol.Enabled := False;
   dblcddptoidsol.Enabled := False;
   dblcdProvinciasol.Enabled := False;
   dblcddistritosol.Enabled := False;
   meemailsol.Enabled := False;
   rgforsolben.Enabled := False;
   DBDTPfecrecexp.Enabled := False;
   dblccodofi.Enabled := False;
   mebuscacausa.Enabled := False;
   dblcdcauren.Enabled := False;
   btnMoviles.Enabled := False;
// pnlcci.Enabled := False;
   gbctacci.Enabled := False;
End;

Procedure TFModExpben.habilita;
Begin
   gbctacci.Enabled := True;
   btnbuscacausa.Enabled := True;
   mebuscacausa.Enabled := True;
   rgtipret.Enabled    := True;
   dbltipbenef.Enabled := True;
   dblcdptoidori.Enabled := True;
   If (dbltipbenef.Text = '01') Or (dbltipbenef.Text = '03') Then
   Begin
      rgCobAso.Enabled := True;
     dbdtpfacinv.Enabled := true;
   End
   Else
   Begin
      rgCobAso.Enabled := False;
      dbdtpfacinv.Enabled := False;
   End;
   dblcforpag.Enabled := true;
   dblcBanco.Enabled := true;
   dblcagegir.Enabled := true;
   measoncta.Enabled := true;
// pnlcci.Enabled := True;
   menumresces.Enabled := true;
   dbdtpfecces.Enabled := true;
   meanoultapo.Enabled := true;
   memesultapo.Enabled := true;
   meapenomsol.Enabled     := True;
   meDNIsol.Enabled        := True;
   mevinparentesco.Enabled := True;
   metelsol.Enabled := true;
   medirsol.Enabled := true;
   dblcddptoidsol.Enabled := true;
   dblcdProvinciasol.Enabled := true;
   dblcddistritosol.Enabled := true;
   meemailsol.Enabled := true;
   rgforsolben.Enabled := True;
   DBDTPfecrecexp.Enabled := True;
   dblccodofi.Enabled := True;
   dblcdcauren.Enabled := True;
   If dblcforpag.Text = '22' Then dblcBanco.Enabled := False;
End;


// Inicio HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
Procedure TFModExpben.habilitaModFam;
Begin
   rgtipret.Enabled    := False;
   meAsocodmod.Enabled := False;
   meAsoDocNum.Enabled := False;
   meAsoApeNomDni.Enabled := False;
   meUseid.Enabled    := False;
   meUsenom.Enabled   := False;
   meUpagoid.Enabled  := False;
   meUpagonom.Enabled := False;
   meUproid.Enabled   := False;
   meUpronom.Enabled  := False;
   meAsodir.Enabled   := False;
   meAsozipdes.Enabled := False;
   meAsodeslab.Enabled := False;
   meAsodirlab.Enabled := False;
   meAsozipdeslab.Enabled := False;
   dbltipbenef.Enabled := False;
   // Inicio: HPC_201809:PRE
   // Se modifica nombre del componente
   // dblcdptoid.Enabled := False;
   dblcdptoidori.Enabled := False;
   // Fin: HPC_201809:PRE
   // Inicio: HPC_201605_PRE --Se retira
   // dblcprovid.Enabled := False;
   // dblcdistid.Enabled := False;
   // dblcRepori.Enabled := False;
   // Fin: HPC_201605_PRE

   rgCobAso.Enabled   := True;
   dblcforpag.Enabled := True;
   dblcBanco.Enabled  := True;

   dblcagegir.Enabled := False;
   measoncta.Enabled := False;
   menumresces.Enabled := False;
   dbdtpfecces.Enabled := False;
   meanoultapo.Enabled := False;
   memesultapo.Enabled := False;
   dbdtpfacinv.Enabled := False;
   meapenomsol.Enabled     := False;
   meDNIsol.Enabled        := False;
   mevinparentesco.Enabled := False;

   // Inicio: HPC_201809_PRE
   // Se deshabilita datos del solicitante
   metelsol.Enabled := False;
   medirsol.Enabled := False;
   dblcddptoidsol.Enabled := False;
   dblcdProvinciasol.Enabled := False;
   meemailsol.Enabled := False;
   // Fin: HPC_201809_PRE






   rgforsolben.Enabled := False;    // SPP_201306_PRE Deshabilita radiogroup de origen de la solicitud
End;
// Fin   HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios

Procedure TFModExpben.btnEditarExpBenClick(Sender: TObject);
Begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnEditarExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit; 
   End;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06')  Then
   Begin
      MessageDlg('Expediente no puede ser modificado. Ya fue liquidado.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '13' Then
   Begin
      MessageDlg('Expediente no puede ser modificado. Se encuentra anulado.', mtInformation, [mbOk], 0);
      Exit;
   End;
   habilita;
   btnGrabarExpBen.Enabled   := True;
   btnEditarExpBen.Enabled   := False;
   btncancela.Enabled := True;
   dblcdptoidori.SetFocus;
End;

//Inicio PRE_201908_HPC
//Cuenta individual
Procedure TFModExpben.btnaportesClick(Sender: TObject);
var xSql:String;
Begin
   FPrincipal.CreaDM_CtaInd;
   xSql := 'SELECT A.*, C.ASOTIPDES, C.ASOTIPABR, B.USENOM FROM APO201 A, APO101 B, APO107 C'
   + ' WHERE A.ASOID = ' + DM1.cdsAsociado.FieldByName('ASOID').AsString
   + ' AND A.USEID = B.USEID'
   + ' AND A.UPAGOID = B.UPAGOID AND A.UPROID = B.UPROID AND A.ASOTIPID = C.ASOTIPID';
   DMCI.cdsAsociado.Close;
   DMCI.cdsAsociado.DataRequest(xSql);
   DMCI.cdsAsociado.Open;

   If (DMCI.cdsAsociado.FieldByName('ASOTIPID').AsString <> 'DO') And (DMCI.cdsAsociado.FieldByName('ASOTIPID').AsString <> 'CE') Then
   Begin
      MessageDlg('No es un Asociado Activo O Cesante', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DMCI.cdsAsociado.FieldByName('ASOFRESNOM').AsString = '' Then
   Begin
      MessageDlg('Asociado no cuenta con resolución de nombramiento', mtInformation, [mbOk], 0);
      Exit;
   End;
   xSql := 'SELECT TO_CHAR(SYSDATE, ''YYYYMM'') ANOMESACT FROM DUAL';
   DMCI.cdsQry.Close;
   DMCI.cdsQry.DataRequest(xSql);
   DMCI.cdsQry.Open;
   DMCI.xanomesact := DMCI.cdsQry.FieldByName('ANOMESACT').AsString;

    If (DMCI.cdsAsociado.FieldByName('ASOTIPID').AsString <> 'DO') and
       (DMCI.cdsAsociado.FieldByName('ASOTIPID').AsString <> 'CE') Then
   Begin
      MessageDlg('No es un Asociado Activo', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DMCI.cdsAsociado.FieldByName('ASOFRESNOM').AsString = '' Then
   Begin
      MessageDlg('Asociado no cuenta con resolución de nombramiento', mtInformation, [mbOk], 0);
      Exit;
   End;
   DMCI.asoresnom := DMCI.cdsAsociado.FieldByName('ASORESNOM').AsString;
   DMCI.asorescese := DMCI.cdsAsociado.FieldByName('ASORESCESE').AsString;
   DMCI.asofresnom := DMCI.cdsAsociado.FieldByName('ASOFRESNOM').AsString;
   DMCI.tipben := '01';
   xSql := 'SELECT MAX(APOSEC) APOSEC FROM APO301 WHERE ASOID = ' + QuotedStr(DMCI.cdsAsociado.FieldByName('ASOID').AsString);
   DMCI.cdsQry.Close;
   DMCI.cdsQry.DataRequest(xSql);
   DMCI.cdsQry.Open;
   if DMCI.cdsQry.FieldByName('APOSEC').AsString = '' then
   begin
     MessageDlg('El docente no tiene aportes', mtInformation, [mbOk], 0);
     Exit;
   end;
   DMCI.anoultapo := Copy(DMCI.cdsQry.FieldByName('APOSEC').AsString, 1, 4);
   DMCI.mesultapo := Copy(DMCI.cdsQry.FieldByName('APOSEC').AsString, 5, 2);
   DMCI.xanomesultapo := DMCI.cdsQry.FieldByName('APOSEC').AsString;
   DMCI.xanomestop := inttostr(StrToInt(DMCI.anoultapo) + 2) + DMCI.mesultapo;

   If DMCI.xanomestop > DMCI.xanomesact Then
      DMCI.asofrescese := '28/' + Copy(DMCI.xanomesact, 5, 2) + '/' + Copy(DMCI.xanomesact, 1, 4)
   Else
      DMCI.asofrescese := '28/' + Copy(DMCI.xanomestop, 5, 2) + '/' + Copy(DMCI.xanomestop, 1, 4);

   If DMCI.asofrescese = '' Then
   Begin
      MessageDlg('Ingrese fecha de resolución de cese para esa opción', mtInformation, [mbOk], 0);
      Exit;
   End;
   If Copy(DMCI.asofrescese, 7, 4) + Copy(DMCI.asofrescese, 4, 2) < '199912' Then
   Begin
      If DMCI.tipben = '' Then
      Begin
         MessageDlg('Ingrese el tipo de beneficio para procesar esta opción', mtInformation, [mbOk], 0);
         Exit;
      End;
   End;
   If (DMCI.tipben = '03') And (Copy(DMCI.asofrescese, 7, 4) < '1997') And (DMCI.cdsAsociado.FieldByName('ASOFECNAC').AsString = '') Then
   Begin
      MessageDlg('Ingrese la fecha de nacimiento del asociado para procesar esta opción', mtInformation, [mbOk], 0);
      Exit;
   End;
   DMCI.xSgr := 'R';
   DMCI.xpvslbennr := DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString;
   DMCI.xidtravirtual := DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString;
   Try
      Fnuerepcueind2 := TFnuerepcueind2.create(Self);
      Fnuerepcueind2.ShowModal;
   Finally
      Fnuerepcueind2.Free;
   End;
End;

Function TFModExpben.chksolicitud: Boolean;
Begin
  //Primeros datos de la liquidación
  // Tipo de beneficio
   If dbltipbenef.Text = '' Then
   Begin
      MessageDlg('Ingrese el tipo de beneficio.', mtInformation, [mbOk], 0);
      // dbltipbenef.SetFocus;
      Result := False;
      Exit;
   End;
   If dblcdptoidori.Text = '' Then
   Begin
      MessageDlg('Ingrese el departamento de origen del expediente.', mtInformation, [mbOk], 0);
      // dblcdptoidori.SetFocus;
      Result := False;
      Exit;
   End;
   // Si es por retiro se limpia las cajas de texto dbdtpfacinv, mefallecimiento
   If dbltipbenef.Text = '01' Then
   Begin
      dbdtpfacinv.Text := '';
   End;
   //Verificar en el caso que sea por fallecimiento
   If dbltipbenef.Text = '02' Then
   Begin
      If dbdtpfacinv.Text = '' Then
      Begin
         MessageDlg('Ingrese la fecha de fallecimiento.', mtInformation, [mbOk], 0);
         // dbdtpfacinv.SetFocus;
         Result := False;
         Exit;
      End;
   End;
   //Verificar en el caso que sea por invalidez
   If dbltipbenef.Text = '03' Then
   Begin
      If dbdtpfacinv.Text = '' Then
      Begin
         MessageDlg('Ingrese la fecha de invalidez.', mtInformation, [mbOk], 0);
         // dbdtpfacinv.SetFocus;
         Result := false;
         Exit;
      End;
   End;
   //Datos personales del asociado
   //Verificando si se ha seleccionado al asociado
   If meAsocodmod.Text = '' Then
   Begin
      MessageDlg('Seleccione el asociado.', mtInformation, [mbOk], 0);
      // meAsocodmod.SetFocus;
      Result := False;
      Exit;
   End;
   //Verificando datos del asociado
   If meAsoApeNomDni.Text = '' Then
   Begin
      MessageDlg('Ingrese los apellidos y nombre(s) del cesante.', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando DNI
   If meAsoDocNum.Text = '' Then
   Begin
      MessageDlg('Ingrese el número de DNI del cesante.', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando UGEL
   If meUseid.Text = '' Then
   Begin
      MessageDlg('Ingrese los datos de la UGEL del asociado.', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando UPAGOID
   If meUpagoid.Text = '' Then
   Begin
      MessageDlg('Ingrese los datos de la unidad de pago del asociado.', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando UPROID
   If meUproid.Text = '' Then
   Begin
      MessageDlg('Ingrese los datos de la unidad de proceso del asociado.', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   // Dirección domiciliaria
   If meAsodir.Text = '' Then
   Begin
      MessageDlg('Actualice la dirección del asociado.', mtInformation, [mbOk], 0);
      btncerrar.SetFocus;
      Result := False;
      Exit;
   End;
   // Ubigeo de la dirección del asociado
   If meAsozipdes.Text = '' Then
   Begin
      MessageDlg('Actualice el ubigeo de la dirección del asociado.', mtInformation, [mbOk], 0);
      btncerrar.SetFocus;
      Result := False;
      Exit;
   End;
   // Resoluciones del asociado
   //Verifica el numero de resolución de nombramiento
   If menumresnom.Text = '' Then
   Begin
      MessageDlg('Ingrese el número de resolución de nombramiento.', mtInformation, [mbOk], 0);
      // pgmulti.TabIndex := 1;
      // menumresnom.SetFocus;
      Result := False;
      Exit;
   End;
   //Verifica fecha de resolución de nombramiento
   If mefecresnom.Text = '' Then
   Begin
      MessageDlg('Ingrese la fecha de resolución de nombramiento.', mtInformation, [mbOk], 0);
      // pgmulti.TabIndex := 1;
      // mefecresnom.SetFocus;
      Result := False;
      Exit;
   End;
   //Verifica numero de resolución de cese
   If menumresces.Text = '' Then
   Begin
      MessageDlg('Ingrese el número de resolución de cese.', mtInformation, [mbOk], 0);
      // pgmulti.TabIndex := 1;
      // menumresces.SetFocus;
      Result := False;
      Exit;
   End;
   //Verifica fecha de resolución de cese
   If dbdtpfecces.Text = '' Then
   Begin
      MessageDlg('Ingrese la fecha de resolución de cese.', mtInformation, [mbOk], 0);
      // pgmulti.TabIndex := 1;
      // dbdtpfecces.SetFocus;
      Result := False;
      Exit;
   End;
   //verifica si fecha de cese es menor a la fecha de nombramiento
   If dbdtpfecces.Date < StrToDate(mefecresnom.Text) Then
   Begin
      MessageDlg('Fecha de resolución de cese es menor a la fecha de resolución de nombramiento.', mtInformation, [mbOk], 0);
      // pgmulti.TabIndex := 1;
      // dbdtpfecces.SetFocus;
      Result := False;
      Exit;
   End;
   //Verificando si cobra el asociado
   // pgmulti.TabIndex := 0;
   If rgCobAso.ItemIndex = 0 Then
   Begin
   //Verificando si ingreso la forma de pago
      If dblcforpag.text = '' Then
      Begin
         MessageDlg('Ingrese la forma de pago.', mtInformation, [mbOk], 0);
         // dblcforpag.SetFocus;
         Result := false;
         Exit;
      End;
      //Si es cheque
      If dblcforpag.text = '01' Then
      Begin
         If dblcBanco.Text = '' Then
         Begin
            MessageDlg('Ingrese el banco.', mtInformation, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
         dblcagegir.Text := '';
         meagengir.Text := '';
         measoncta.Text := '';
      End;
      //Si es giros a agencias
      If dblcforpag.text = '05' Then
      Begin
         If dblcBanco.Text = '' Then
         Begin
            MessageDlg('Ingrese el banco.', mtInformation, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
         If dblcagegir.Text = '' Then
         Begin
            MessageDlg('Ingrese la agencia del banco.', mtInformation, [mbOk], 0);
            // dblcagegir.SetFocus;
            Result := False;
            Exit;
         End;
         measoncta.Text := '';
      End;
      //Si es abono en cuenta
      If dblcforpag.text = '06' Then
      Begin
      // Verificando si se ingreo el banco
         If dblcBanco.Text = '' Then
         Begin
            MessageDlg('Ingrese el banco.', mtInformation, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
         // verificando que exista cuenta
         If meAsoncta.Text = '' Then
         Begin
            MessageDlg('Ingrese el número de la cuenta del banco.', mtInformation, [mbOk], 0);
            // meAsoncta.SetFocus;
            Result := False;
            Exit;
         End;
         dblcagegir.Text := '';
         meagengir.Text := '';
      End;
      // Si es abono en cuenta de ahorros
      If dblcforpag.text = '11' Then
      Begin
         If dblcBanco.Text = '' Then
         Begin
            MessageDlg('Ingrese el banco.', mtInformation, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
         dblcagegir.Text := '';
         meagengir.Text := '';
         measoncta.Text := '';
      // xctaahocci := '';
         edtCCI.Text := '';
         dbeTmpCCI.Text := '';

      End;
      If dblcforpag.Text = '20' Then
      Begin
      // xctaahocci := Trim(mepre1ctaahocci.Text)+Trim(ctacci.Text);
         dblcagegir.Text := '';
         meagengir.Text  := '';
      // If Length(Trim(xctaahocci)) <> 20 Then
         If Length(Trim(edtCCI.Text)) <> 20 Then
         Begin
            MessageDlg('Debe registrar correctamente la cuenta CCI.', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End;
      If dblcforpag.Text = '22' Then
      Begin
         If Length(Trim(meAsoncta.Text)) <> 14 Then
         Begin
            MessageDlg('Debe registrar correctamente la cuenta de ahorros BCP.', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End;
      // Inicio: PRE_202401_HPC
      // Se añade control de forma de pago 22 y 16.
      // 22	TRANSFERENCIA BANCARIA BANCO DE CRÉDITO
      If dblcforpag.Text = '22' Then
      Begin
         If dblcBanco.Text = '' Then
         Begin
            MessageDlg('Ingrese el banco.', mtInformation, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
         If dblcBanco.Text = '03' Then
         Begin
            If (Length(trim(meAsoncta.Text))>0)  AND (Length(trim(meAsoncta.Text))<>14) Then
            Begin
               MessageDlg('La cuenta del BCP debe ser de 14 caracteres(numéricos).', mtInformation, [mbOk], 0);
               Result := False;
               // meAsoncta.SelectAll;
               // meAsoncta.SetFocus;
               exit;
            End;
         End;
         If dblcBanco.Text <> '03' Then
         Begin
            MessageDlg('Banco no valido para esta forma de pago.', mtError, [mbOk], 0);
            Result := False;
            // dblcBanco.SetFocus;
            Exit;
         End;
      End;
      // 16	ORDEN DE PAGO BANCO DE CRÉDITO
      If dblcforpag.Text = '16' Then
      Begin
         If dblcBanco.Text = '' Then
         Begin
            MessageDlg('Ingrese el banco.', mtInformation, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
         If dblcBanco.Text <> '03' Then
         Begin
            MessageDlg('Banco no valido para esta forma de pago.', mtError, [mbOk], 0);
            // dblcBanco.SetFocus;
            Result := False;
            Exit;
         End;
      End;
      // Fin: PRE_202401_HPC
   End;
  // Revisando ultimos aportes
   If Copy(dbdtpfecces.Text, 7, 4) + Copy(dbdtpfecces.Text, 4, 2) < '199701' Then
   Begin
      meanoultapo.Text := Copy(dbdtpfecces.Text, 7, 4);
      memesultapo.Text := Copy(dbdtpfecces.Text, 4, 2);
   End
   Else
   Begin
      If Length(trim(meanoultapo.Text)) <> 4 Then
      Begin
         MessageDlg('Existe una inconsistencia en el año del ultimo aporte.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 2;
         // meanoultapo.SetFocus;
         Result := False;
         Exit;
      End;
      If StrToInt(meanoultapo.Text) > StrToInt(Copy(DateToStr(Date), 7, 4)) Then
      Begin
         MessageDlg('Existe una inconsistencia en el año del ultimo aporte.' + #13 + 'Año del ultimo aporte mayor al año actual', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 2;
         // meanoultapo.SetFocus;
         Result := False;
         Exit;
      End;
      If Length(trim(memesultapo.Text)) <> 2 Then
      Begin
         MessageDlg('Existe una inconsistencia en el mes del ultimo aporte.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 2;
         // memesultapo.SetFocus;
         Result := False;
         Exit;
      End;
      If (StrToInt(memesultapo.Text) < 1) Or (StrToInt(memesultapo.Text) > 12) Then
      Begin
         MessageDlg('El rango de los meses deben estar entre 1 y 12.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 2;
         // memesultapo.SetFocus;
         Result := False;
         Exit;
      End;
   End;
   // Inicio: HPC_201809_PRE
   // Validar solicitud (para el caso de retiro e invalidez si ingresa DNI debe ingresar minimo apellidos y nombres
   // para fallecimiento es obligatorio todos los datos
   If (dbltipbenef.Text = '01') Or (dbltipbenef.Text = '03')  Then
   Begin
      If (Trim(meDNIsol.Text) <> '') Or (Trim(meapenomsol.Text) <> '') Then
      Begin
         If Trim(meDNIsol.Text) = '' Then
         Begin
            MessageDlg('Debe registrar DNI del solicitante.', mtInformation, [mbOk], 0);
            // pgmulti.TabIndex := 3;
            // meDNIsol.SetFocus;
            Result := False;
            Exit;
         End;
         If Trim(meapenomsol.Text) = '' Then
         Begin
            MessageDlg('Debe registrar apellidos y nombres del solicitante.', mtInformation, [mbOk], 0);
            // pgmulti.TabIndex := 3;
            // meapenomsol.SetFocus;
            Result := False;
            Exit;
         End;
      End;
   End;
   If (dbltipbenef.Text = '02') Then
   Begin
      If Trim(meDNIsol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar DNI del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // meDNIsol.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(meapenomsol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar apellidos y nombres del solicitante', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // meapenomsol.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(mevinparentesco.Text) = '' Then
      Begin
         MessageDlg('Debe registrar el parentesco con el asociado.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // mevinparentesco.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(metelsol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar como mínimo un número de teléfono del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // metelsol.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(medirsol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar la dirección del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // medirsol.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(dblcddptoidsol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar el código de departamento del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // dblcddptoidsol.SetFocus;
         Result := False;
         Exit;
      End;

      If Trim(dblcdProvinciasol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar el código de provincia del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // dblcdProvinciasol.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(dblcddistritosol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar el código de distrito del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // dblcddistritosol.SetFocus;
         Result := False;
         Exit;
      End;
      If Trim(meemailsol.Text) = '' Then
      Begin
         MessageDlg('Debe registrar el correo electronico del solicitante.', mtInformation, [mbOk], 0);
         // pgmulti.TabIndex := 3;
         // meemailsol.SetFocus;
         Result := False;
         Exit;
      End;
   End;
   // Fin: HPC_201809_PRE
   // Se verifica que existe valor en causa de cese
   If Trim(mebuscacausa.Text) = '' Then
   Begin
      MessageDlg('Debe registrar el motivo de la causa de cese.', mtInformation, [mbOk], 0);
      // mebuscacausa.SetFocus;
      Result := False;
      Exit;
   End;
   // Fin: HPC_201809_PRE
   Result := True;
End;

Procedure TFModExpben.btnprocobClick(Sender: TObject);
Var
   xFecVen, xFecHoy: String;
   xSql, limpiar: String;
Begin
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '' Then
   Begin
      MessageDlg('Registre regimen de pensión', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '' Then
   Begin
      MessageDlg('Ingrese el tipo de beneficio', mtInformation, [mbOk], 0);
      Exit;
   End;
  // Verificando si existen cuotas a limpiar
   limpiar := 'N';
   xSql := 'SELECT ASOID, CREDID, CRECUOTA, CREFVEN, CREESTID, CREESTADO FROM CRE302'
      + ' WHERE ASOID =' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ' AND CREESTID IN (''14'', ''19'')';
   DM1.cdsQry15.Close;
   DM1.cdsQry15.DataRequest(xSql);
   DM1.cdsQry15.Open;
   DM1.cdsQry15.First;
   While Not DM1.cdsQry15.EOF Do
   Begin
      xFecHoy := Copy(DateToStr(Date), 7, 4) + Copy(DateToStr(Date), 4, 2);
      xFecVen := Copy(DateToStr(DM1.cdsQry15.FieldByName('CREFVEN').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsQry15.FieldByName('CREFVEN').AsDateTime), 4, 2);
      If (DM1.cdsAsociado.FieldByName('REGPENID').AsString = '02') Or
         (DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03') Or
         (DM1.cdsAsociado.FieldByName('REGPENID').AsString = '99') Then
         limpiar := 'S'
      Else
      Begin
         If ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '01') Or
            (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '03')) And
            (xFecVen <> xFecHoy) Then
            limpiar := 'S';
         If (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') Then
            limpiar := 'S';
      End;
      DM1.cdsQry15.Next;
   End;
   If limpiar = 'N' Then
   Begin
      MessageDlg('No existen cuotas por limpiar', mtInformation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('¿ Esta seguro de limpiar cuotas ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'SELECT ASOID, CREDID, CRECUOTA, CREFVEN, CREESTID, CREESTADO FROM CRE302'
         + ' WHERE ASOID =' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ' AND CREESTID IN (''14'', ''19'')';
      DM1.cdsQry15.Close;
      DM1.cdsQry15.DataRequest(xSql);
      DM1.cdsQry15.Open;
      DM1.cdsQry15.First;
    // Actualizando Cuotas Bloqueadas o En Proceso de Cobranza
      While Not DM1.cdsQry15.EOF Do
      Begin
         xFecHoy := Copy(DateToStr(Date), 7, 4) + Copy(DateToStr(Date), 4, 2);
         xFecVen := Copy(DateToStr(DM1.cdsQry15.FieldByName('CREFVEN').AsDateTime), 7, 4) + Copy(DateToStr(DM1.cdsQry15.FieldByName('CREFVEN').AsDateTime), 4, 2);
         If (DM1.cdsAsociado.FieldByName('REGPENID').AsString = '02') Or (DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03') Or (DM1.cdsAsociado.FieldByName('REGPENID').AsString = '99') Then
      // Si es de la 19990 se desbloqueran todas las cuotas y todos los procesos de Cobranzas;
         Begin
            If xFecVen > xFecHoy Then
            Begin
               xSql := ' UPDATE CRE302 SET CREESTID = ' + QuotedStr('02') + ' ,CREESTADO = ' + QuotedStr('POR COBRAR')
                  + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry15.FieldByName('ASOID').AsString)
                  + ' AND CREDID = ' + QuotedStr(DM1.cdsQry15.FieldByName('CREDID').AsString)
                  + ' AND CRECUOTA = ' + QuotedStr(DM1.cdsQry15.FieldByName('CRECUOTA').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
            End
            Else
            Begin
               xSql := ' UPDATE CRE302 SET CREESTID = ' + QuotedStr('11') + ' ,CREESTADO = ' + QuotedStr('NO PAGADO')
                  + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry15.FieldByName('ASOID').AsString)
                  + ' AND CREDID = ' + QuotedStr(DM1.cdsQry15.FieldByName('CREDID').AsString)
                  + ' AND CRECUOTA = ' + QuotedStr(DM1.cdsQry15.FieldByName('CRECUOTA').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
            End;
         End
         Else
         Begin
        // Si es Retiro o Invalidez y las Cuotas no son del Mes
            If ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '03')) And (xFecVen <> xFecHoy) Then
            Begin
               If xFecVen > xFecHoy Then
               Begin
                  xSql := ' UPDATE CRE302 SET CREESTID = ' + QuotedStr('02') + ' ,CREESTADO = ' + QuotedStr('POR COBRAR')
                     + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry15.FieldByName('ASOID').AsString) + ' AND CREDID = ' + QuotedStr(DM1.cdsQry15.FieldByName('CREDID').AsString)
                     + ' AND CRECUOTA = ' + QuotedStr(DM1.cdsQry15.FieldByName('CRECUOTA').AsString);
                  DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
               End
               Else
               Begin
                  xSql := ' UPDATE CRE302 SET CREESTID = ' + QuotedStr('11') + ' ,CREESTADO = ' + QuotedStr('NO PAGADO')
                     + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry15.FieldByName('ASOID').AsString) + ' AND CREDID = ' + QuotedStr(DM1.cdsQry15.FieldByName('CREDID').AsString)
                     + ' AND CRECUOTA = ' + QuotedStr(DM1.cdsQry15.FieldByName('CRECUOTA').AsString);
                  DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
               End;
            End;
            If (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') Then
            Begin
               If xFecVen > xFecHoy Then
               Begin
                  xSql := 'UPDATE CRE302 SET CREESTID = ' + QuotedStr('02') + ' ,CREESTADO = ' + QuotedStr('POR COBRAR')
                     + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry15.FieldByName('ASOID').AsString)
                     + ' AND CREDID = ' + QuotedStr(DM1.cdsQry15.FieldByName('CREDID').AsString)
                     + ' AND CRECUOTA = ' + QuotedStr(DM1.cdsQry15.FieldByName('CRECUOTA').AsString);
                  DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
               End
               Else
               Begin
                  xSql := 'UPDATE CRE302 SET CREESTID = ' + QuotedStr('11') + ' ,CREESTADO = ' + QuotedStr('NO PAGADO')
                     + ' WHERE ASOID = ' + QuotedStr(DM1.cdsQry15.FieldByName('ASOID').AsString)
                     + ' AND CREDID = ' + QuotedStr(DM1.cdsQry15.FieldByName('CREDID').AsString)
                     + ' AND CRECUOTA = ' + QuotedStr(DM1.cdsQry15.FieldByName('CRECUOTA').AsString);
                  DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
               End;
            End;
         End;
         DM1.cdsQry15.Next;
      End;
      MessageDlg('Proceso concluido', mtInformation, [mbOk], 0);
   End;
End;

Procedure TFModExpben.btnseguiClick(Sender: TObject);
Begin
   DM1.xFlgSeguimiento := '0';
   Try
      FSeguimiento := TFSeguimiento.create(Self);
      FSeguimiento.ShowModal;
   Finally
      FSeguimiento.Free;
   End;
End;

Procedure TFModExpben.llenaredit;
Var
   xtexto, xSql: String;
Begin
   redit.Lines.Clear;
   // Verificando si expediente esta anulado.
   xSql := 'SELECT ASOID, ASODNI, PVSEXPNRO, USU_ANU, FEC_ANU, COM_ANU FROM PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+' AND PVSESTADO = ''13''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      xtexto := 'ANULADO'+chr(13);
      xtexto := xTexto + 'FECHA: '+DM1.cdsQry.FieldByName('FEC_ANU').AsString+chr(13);
      xtexto := xTexto + 'USUARIO: '+DM1.cdsQry.FieldByName('USU_ANU').AsString+chr(13);
      xtexto := xTexto + 'MOTIVO: '+DM1.cdsQry.FieldByName('COM_ANU').AsString+chr(13);
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      redit.Lines.Text := xtexto;
      pnlobservacion.Visible := True;
      Exit;
   End;

   xSql := 'SELECT A.*, TRIM(B.PVSESTDES)||CASE WHEN A.PVSESTADO IN (''01'',''05'') AND A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO'
   +' FROM PVS301 A, PVS102 B WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
   +' AND A.PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+' AND A.PVSESTADO = B.PVSESTDSG AND B.PVSDOC = ''E''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsExpLiq.Edit;
   DM1.cdsExpLiq.FieldByName('ESTADO').AsString := DM1.cdsQry.FieldByName('ESTADO').AsString;
   DM1.cdsExpLiq.Post;

   // Fin: PRE_202401_HPC
   // Mensaje para las observaciones. Revisando si ya fue liquidado
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Then
   Begin
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      redit.Lines.Text := 'Expediente ya cuenta con liquidación.';
      pnlobservacion.Visible := True;
      Exit;
   End;
   xSql := 'SELECT B.ESTAPRDES FROM ASO_FAC_GES_CAB A, ASO_FAC_GES_DET B WHERE SUBSTR(A.NUMMEM,4,11) = '+QuotedStr('EXP'+DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
   +' AND A.IDEGESFAL = B.IDEGESFAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xtexto := '';
   If DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'POR APLICAR' Then xtexto := xtexto + 'Los créditos han sido transferidos al área de cobranzas para la evaluación de la aplicación del FDD.'+chr(13);
   If DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'APLICADO'    Then xtexto := xtexto + 'Los créditos han sido aplicados al FDD.'+chr(13);
   If DM1.cdsQry.FieldByName('ESTAPRDES').AsString = 'NO APLICA'   Then xtexto := xtexto + 'Los créditos no pueden ser aplicados al FDD.'+chr(13);
   If xtexto <> '' Then
   Begin
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      redit.Lines.Text := xtexto;
   End;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Then
   Begin
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      If Trim(DM1.cdsExpLiq.FieldByName('USR_VALI_LIQUID').AsString) <> '' Then
         redit.Lines.Text := redit.Lines.Text + 'Expediente: VALIDADO'+chr(13)
      Else
         If Trim(DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString) <> '' Then
            redit.Lines.Text := redit.Lines.Text + 'Expediente: ACEPTADO'+chr(13)
         Else
            redit.Lines.Text := redit.Lines.Text + 'Expediente: TRÁMITE'+chr(13);
   End;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
   Begin
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      If Trim(DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString) <> '' Then
         redit.Lines.Text := redit.Lines.Text + 'Exp.reing.: ACEPTADO'+chr(13)
      Else
         redit.Lines.Text := redit.Lines.Text + 'Exp.reing.: TRÁMITE'+chr(13);
   End;
   xSql := 'SELECT ASOID, COUNT(1) CUENTA FROM PVS302 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND DSGESTAD NOT IN ''13'' GROUP BY ASOID';
   // Fin: HPC_201609_PRE
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      redit.Lines.Text := redit.Lines.Text + 'Asociado cuenta con ' + DM1.cdsQry.FieldByName('CUENTA').AsString + ' carta(s) de designación'+chr(13)+chr(13);
   End;
   // revisando si tiene retención judicial
   xSql := 'SELECT * FROM PVS305 WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      redit.Color := clMoneyGreen;
      redit.Font.Style := [fsbold];
      redit.Lines.Text := redit.Lines.Text + 'Asociado cuenta con retención judicial.'+chr(13)+chr(13);
   End;
   If Length(Trim(redit.Lines.Text)) > 0 Then
   Begin
      pnlobservacion.Visible := True;
   End;
End;

// Inicio: HPC_201809_PRE
// Se modifica el nombre del procedimiento
// Procedure TFModExpben.dblcdptoidChange(Sender: TObject);
Procedure TFModExpben.dblcdptoidoriChange(Sender: TObject);
Var
   xSql: String;
Begin
   // If dblcdptoid.Text = '' Then
   If dblcdptoidori.Text = '' Then
   Begin
      // medptodes.Text := '';
      medptodesori.Text := '';
      dblccodofi.Text := '';
      meofides.Text := '';
   End;
   // If Length(dblcdptoid.Text) = 2 Then
   If Length(dblcdptoidori.Text) = 2 Then
   Begin
      // If DM1.cdsDpto.Locate('DPTOID', dblcdptoid.Text, []) Then
      dblccodofi.LookupField := 'OFDESID'; 
      If DM1.cdsDptooriexp.Locate('DPTOID', dblcdptoidori.Text, []) Then
      Begin
         // medptodes.Text := DM1.cdsDpto.FieldByName('DPTODES').AsString;
         medptodesori.Text := DM1.cdsDptooriexp.FieldByName('DPTODES').AsString;
         xSql := 'SELECT OFDESID, OFDESNOM FROM APO110 WHERE DPTOID = '+QuotedStr(dblcdptoidori.Text);
         DM1.cdsOfDes.Close;
         DM1.cdsOfDes.DataRequest(xSql);
         DM1.cdsOfDes.Open;
         dblccodofi.Selected.Clear;
         dblccodofi.Selected.Add('OFDESID'#9'2'#9'Código'#9#9);
         dblccodofi.Selected.Add('OFDESNOM'#9'35'#9'Oficina'#9#9);
      End
      Else
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         dblcdptoidori.Text := '';
         medptodesori.Text := '';
         Exit;
      End;
   End;
End;
// Fin: HPC_201809_PRE
Procedure TFModExpben.dbdtpfacinvExit(Sender: TObject);
Begin
   If dbdtpfacinv.Enabled = True Then
   Begin
      If dbltipbenef.Text = '02' Then
      Begin
         If dbdtpfacinv.Text = '' Then
         Begin
            MessageDlg('Ingrese la fecha de fallecimiento', mtInformation, [mbOk], 0);
            dbdtpfacinv.SetFocus;
            Exit;
         End
         Else
         Begin
            Exit;
         End;
      End;
      If dbltipbenef.Text = '03' Then
      Begin
         If dbdtpfacinv.Text = '' Then
         Begin
            MessageDlg('Ingrese la fecha de invalidez', mtInformation, [mbOk], 0);
            dbdtpfacinv.SetFocus;
            Exit;
         End;
      End;
      pgmulti.TabIndex := 0;
      rgCobAso.SetFocus;
      Exit;
   End;
End;

// Inicio: HPC_201809_PRE
// Se retira procedimiento
// Procedure TFModExpben.dblcdptoidExit(Sender: TObject);
// Var
//    xSql: String;
// Begin
//    If Trim(dblcdptoid.Text) <> '' Then
//    Begin
//       xSql := 'SELECT * FROM TGE158 WHERE DPTOID = ' + QuotedStr(dblcdptoid.Text);
//       If DM1.verificaexiste(xSql) = False Then
//       Begin
//          MessageDlg('Código de departamento no valida', mtInformation, [mbOk], 0);
//          dblcdptoid.Text := '';
//          dblcdptoid.SetFocus;
//          Exit;
//       End;
//    End;
//    // Inicio: HPC_201605_PRE --Se retira
//    // If (dblcdptoid.Text <> '07') And (dblcdptoid.Text <> '15') Then
//    // Begin
//    //    pnlubirep.Visible := True;
//    //    lbltitrep.Visible := True;
//    //    dblcRepori.Visible := True;
//    //    pnlapenomrep.Visible := True;
//    // End
//    // Else
//    // Begin
//    //    dblcRepori.Text := '';
//    //    merepder.Text := '';
//    //    meubigeorep.Text := '';
//    //    lbltitrep.Visible := False;
//    //    dblcRepori.Visible := False;
//    //    pnlapenomrep.Visible := False;
//    //    pnlubirep.Visible := False;
//    // End;
//    // Fin: HPC_201605_PRE
// End;
// Fin: HPC_201809_PRE

Procedure TFModExpben.btnliqbenClick(Sender: TObject);
Var
   xSql: String;
Begin
   xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG,'
   +' A.HREG, A.PVSESTLIQ, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID,'
   +' A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID, A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID,A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN,'
   +' A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI,'
   +' A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, B.FORSOLBEN, B.OFIORIEXP, B.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
   +' FROM PVS306 A, PVS301 B WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = B.PVSLBENNR(+)';
   DM1.cdsCabLiq.Close;
   DM1.cdsCabLiq.DataRequest(xSql);
   DM1.cdsCabLiq.Open;
   DM1.xFlgAprobar := 'N';
   Try
      FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
      FLiquidacionBeneficio.ShowModal;
   Finally
      FLiquidacionBeneficio.Free;
   End;
End;

Procedure TFModExpben.btnfamiliarClick(Sender: TObject);
Var
   xSql: String;
Begin
   xSql := 'SELECT DSGNRO, DSGFREC, DSGESTAD, DSGFAPER, DSGVIG, ASOID, DSGOBS, DSGNOMBR, DSGAPEPAT, DSGAPEMAT, DSGNOMBRT, USUARIO, FREG, HREG, FECAPER, PVSEXPNRO, PVSNROLIQ, PVSFANUL, ANULADO, USUANU, FECANU,'
   +' PVSLBENNR, ASODNI, ASOAPENOMDNI, ASOCODMOD, USUAPE, CODOTRDOCIDE, NUMOTRDOCIDE, MOTANUCAR FROM PVS302 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND DSGESTAD NOT IN ''13''';
   DM1.cdsAportes.Close;
   DM1.cdsAportes.DataRequest(xSql);
   DM1.cdsAportes.Open;
   If DM1.cdsAportes.RecordCount > 0 Then
   Begin
      MessageDlg('¡¡ Este asociado cuenta con carta de designación !!', mtError, [mbOk], 0);
      Exit;
   End;
   DM1.xFlg := 'E';
   Try
      DM1.xCanal:='';
      FDatFam := TFDatFam.create(Self);
      FDatFam.ShowModal;
   Finally
      FDatFam.Free;
      dblcdptoidori.Text := DM1.cdsExpLiq.FieldByName('DEPORIEXP').AsString;
      dblccodofi.Text := DM1.cdsExpLiq.FieldByName('OFIORIEXP').AsString;
   End;
End;

// HPC_202501_PRE: Se controla el ingreso de fecha de cese hasta el dia de hoy.
Procedure TFModExpben.dbdtpfeccesExit(Sender: TObject);
Begin

   If  DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsDateTime > dbdtpfecces.Date Then
   Begin
      MessageDlg('La fecha de cese debe ser mayor a la fecha de nombramiento.', mtError, [mbOk], 0);
      dbdtpfecces.Text := '';
      dbdtpfecces.SetFocus;
      Exit;
   End;

   If (dbdtpfecces.Date > date) Then
   Begin
      MessageDlg('Fecha de cese no puede ser mayor a la fecha actual.', mtError, [mbOk], 0);
      dbdtpfecces.Text := '';
      dbdtpfecces.SetFocus;
      Exit;
   End;

End;
// HPC_202501_PRE: Fin

Procedure TFModExpben.dbltipbenefExit(Sender: TObject);
Var
   xSql: String;
Begin
   If Trim(dbltipbenef.Text) <> '' Then
   Begin
      xSql := 'SELECT  * FROM TGE186 WHERE TIPBENEF = ' + QuotedStr(dbltipbenef.Text);
      If DM1.verificaexiste(xSql) = False Then
      Begin
         MessageDlg('Tipo de beneficio no valido', mtInformation, [mbOk], 0);
         dbltipbenef.Text := '';
         dbltipbenef.SetFocus;
         Exit;
      End;
   End;
   If dbltipbenef.Enabled = True Then
   Begin
      If dbltipbenef.Text = '01' Then
      Begin
         rgtipret.Visible := True; // SPP_201307_PRE
         lblfacinv.Visible := False;
         dbdtpfacinv.Visible := False;
         dbdtpfacinv.Text := '';
         If rgCobAso.ItemIndex = -1 Then
         Begin
            pgmulti.TabIndex := 0;
            rgCobAso.ItemIndex := 0;
            rgCobAso.SetFocus;
         End;
         Exit;
      End;

      If dbltipbenef.Text = '02' Then
      Begin
         If DM1.VerificaSolFall(DM1.cdsAsociado.FieldByName('ASOID').AsString) <> '1' Then
         Begin
            MessageDlg('Debe registrar y/o confirmar la solicitud de fallecimiento antes de modificar tipo de liquidación.', mtInformation, [mbOk], 0);
            Exit;
         End;
         lblfacinv.Visible := True;
         lblfacinv.Caption := 'Fecha de fallecimiento :';
         dbdtpfacinv.Visible := True;
         dbdtpfacinv.Date := DM1.cdsQry.FieldByName('FECFALGES').AsDateTime;
         dbdtpfacinv.Enabled := False;         
         rgtipret.Visible := False;
         pgmulti.TabIndex := 0;
         rgCobAso.ItemIndex := 1;
         rgCobAso.Enabled := False;
      End;

      If dbltipbenef.Text = '03' Then
      Begin
         rgtipret.Visible := False;
         lblfacinv.Visible := True;
         lblfacinv.Caption := 'Fecha de invalidez :';
         dbdtpfacinv.Visible := True;
         dbdtpfacinv.SetFocus;
         pgmulti.TabIndex := 0;
         rgCobAso.Enabled := True;
         Exit;
      End;
   End;
End;

Procedure TFModExpben.dblcBancoExit(Sender: TObject);
Var
   xSql: String;
Begin
   {
   If Trim(dblcBanco.Text) <> '' Then
   Begin
      xSql := 'SELECT * FROM TGE105 WHERE BANCOID = ' + QuotedStr(dblcBanco.Text);
      If DM1.verificaexiste(xSql) = False Then
      Begin
         MessageDlg('Código de banco no valido', mtInformation, [mbOk], 0);
         dblcBanco.Text := '';
         dblcBanco.SetFocus;
         Exit;
      End;
   End;
   }

   If Not DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text, []) Then
   Begin
      MessageDlg('Banco no válido.', mtInformation, [mbOk], 0);
      dblcBanco.SetFocus;
      Exit;
   End;


End;

Procedure TFModExpben.Timer1Timer(Sender: TObject);
Begin
   If redit.Visible = True Then
      redit.Visible := False
   Else
      redit.Visible := True;
End;

Procedure TFModExpben.timerobsevacionesTimer(Sender: TObject);
Begin
   If redit.Visible = True Then
      redit.Visible := False
   Else
      redit.Visible := True;
End;

Procedure TFModExpben.btnfotfirClick(Sender: TObject);
Begin
   Try
      Fmstfotder := TFmstfotder.create(Self);
      Fmstfotder.ShowModal;
   Finally
      Fmstfotder.Free;
   End;
End;


Procedure TFModExpben.btnfonsolClick(Sender: TObject);
//Var
   //xSql: String;
Begin
  {
  	xSql := 'SELECT A.ASOID,A.NUM_DEU,A.NRO_REF_FSC,A.FEC_REF_FSC,B.FORPAGODES,A.FEC_APL_FSC,A.IMP_APL_FSC,C.ESTDES,'
  +' A.USU_APL_FSC,A.IMP_COB_FSC,A.ULT_FEC_COB,A.IMP_SAL_FSC,FORPAGID,A.ID_EST_FSC,A.OBS_FSC,A.FREG_ANULA,A.USER_ANULA,OBS_ANULA, A.OFI_CREACION'
  +' FROM COB_FSC_DEUDA_FSC_CAB A,COB101 B, CRE113 C'
  +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.Fieldbyname('ASOID').AsString)
  +' AND A.ID_EST_FSC NOT IN (''04'',''13'') AND A.FORPAGID = B.FORPAGOID(+) AND A.ID_EST_FSC = C.ESTID(+)';
  DM1.cdsFonSolCab.Close;
  DM1.cdsFonSolCab.DataRequest(XSQL);
  DM1.cdsFonSolCab.Open;
}
  If DM1.cdsFonSolCab.RecordCount > 0 Then
  Begin
    Try
      Fcuocanfonsol := TFcuocanfonsol.create(Self);
      Fcuocanfonsol.ShowModal;
    Finally
      Fcuocanfonsol.Free;
    End;
  End
  Else
     MessageDlg('No existe información de fondo solidario para mostrar', mtCustom, [mbOk], 0);
End;

// Inicio: HPC_201802_PRE
// Se modifica procedimiento de forma de pago para controlar la forma
// de pago caja interna

// Inicio: PRE_201908_HPC
// Se añade forma de pago cuenta interbancaria
{
Procedure TFModExpben.dblcforpagExit(Sender: TObject);
Var
   xSql: String;
Begin
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'O' Then Exit;
   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
      If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
      Else
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
      DM1.cdsBanco.Close;
      DM1.cdsBanco.DataRequest(xSql);
      DM1.cdsBanco.Open;
      // 01	CHEQUE CONVENIOS (BCO.CREDITO), 11	LIBRETA DE AHORRO, 16	CHEQUE DE GERENCIA
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
         lblasoncta.Visible := False;
         lbldospuncueaho.Visible := False;
         pnlasoncta.Visible := False;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         meAsoncta.Text := '';
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         gbctacci.Visible := False;
      End;
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '16') Then
      Begin
         dblcBanco.Enabled := False;
         gbctacci.Visible := False;
      End;
      // 18	DEPOSITO EN CUENTA
      // 19 BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.)
      If (dblcforpag.Text = '18') Or (dblcforpag.Text = '19') Then
      Begin
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         lbldospuncueaho.Visible := True;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         // PRE_202211_HPC
         If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
            measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         gbctacci.Visible := False;
      End;
      If dblcforpag.Text = '05' Then
      Begin
         dblcBanco.Text := '04';
         dblcagegir.Selected.Clear;
         dblcagegir.Selected.Add('AGENBCOID'#9'8'#9'Código'#9#9);
         dblcagegir.Selected.Add('AGENBCODES'#9'25'#9'Nombre de Agencia'#9#9);
         dblcagegir.Selected.Add('DPTODES'#9'20'#9'Departamento de Agencia'#9#9);
         xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = '+QuotedStr(dblcBanco.Text)
         +' ORDER BY DPTODES, AGENBCODES';
         DM1.cdsAgBco.Close;
         DM1.cdsAgBco.DataRequest(xSql);
         DM1.cdsAgBco.Open;
         lblagegir.Visible   := True;
         dblcagegir.Visible  := True;
         pnlagegir.Visible   := True;
         lbldospunagegir.Visible := True;
         dblcagegir.Text     := '';
         meagengir.Text      := '';
         lblagegir.Left  := 110;
         lblagegir.Top   := 57;
         dblcagegir.Left := 193;
         dblcagegir.Top  := 57;
         pnlagegir.Left  := 274;
         pnlagegir.Top   := 57;
         lblasoncta.Visible := False;
         lbldospuncueaho.Visible := False;
         pnlasoncta.Visible := False;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         meAsoncta.Text := '';
      // ctacci.Text := '';
      // mepre1ctaahocci.Text := '';
         gbctacci.Visible := False;
      End;
      If dblcforpag.Text = '06' Then
      Begin
         lblagegir.Visible   := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Text     := '';
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := False;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblasoncta.Left := 110;
         lblasoncta.Top  := 57;
         pnlasoncta.Left := 274;
         pnlasoncta.Top  := 57;
         gbctacci.Visible := False;
      End;
      // Inicio: PRE_202211_HPC
      // Se valida´datos para cuenta de ahorro BCP
      If dblcforpag.Text = '20' Then
      Begin
         dblcBanco.Text := '04';
      // mepre1ctaahocci.Text := '018';
         dblcBanco.Enabled := False;
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := True;
      // lblctaahocci.Visible := True;
      // lbldospuncci.Visible := True;
      // pnlcci.Visible := True;
      // gbcci.Visible := True;
         lblagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         dblcagegir.Text := '';
         If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
            measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      // lblctaahocci.Top := 96;
      // lblctaahocci.Left := 5;
      // ctacci.MaxLength := 17;


         // If Trim(ctacci.Text) = '' Then
         //   ctacci.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         //Else
         //   If Trim(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString) <> '' Then
         //   Begin
         //      ctacci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
         //      lblCCI.Caption := DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString;
         //   End;

         //If Trim(mepre1ctaahocci.Text) = '' Then
         //Begin
         //   DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text,[]);
         //   mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
         //End;


      // ctacci.SetFocus;
         gbctacci.Visible := True;
      End;
      // Fin: PRE_202211_HPC
      If dblcforpag.Text = '22' Then
      Begin
         meAsoncta.MaxLength := 14;
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         pnlasoncta.Enabled := True;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := False;
         meAsoncta.SetFocus;
         meAsoncta.Text := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
         gbctacci.Visible := False;
      End;
   End
   Else
   Begin
      MessageDlg('Forma de pago no válida', mtInformation, [mbOk], 0);
      dblcforpag.Text := '';
      dblcforpag.SetFocus;
      Exit;
   End;
End;
}
//Fin PRE_201908_HPC




// Inicio: SPP_201304_PRE - Procedimiento que invoca a los formularios que muestra la autorización
// de descuento de aportes y el formulario de no autorización de descuento de aportes
procedure TFModExpben.btnDesApoClick(Sender: TObject);
Var xSql:String;
begin
   {
   xSql := 'SELECT ASOID, ASODNI, UPROID, UPAGOID, USEID, AUTDESAPO, USUREGAUTDESAPO, FECAUTDESAPO, FECREGAUTDESAPO, OFIREGAUTDESAPO, ASOAPENOMDNI, ASOCODMOD FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
   }
   DM1.Carga_cdsAsociado(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
   If DM1.cdsAsociado.FieldByName('AUTDESAPO').AsString = 'S' Then
   Begin
      Try
         Fmueautdesapo := TFmueautdesapo.Create(Self);
         Fmueautdesapo.ShowModal;
      Finally
         Fmueautdesapo.Free;
      End;
   End
   Else
   Begin
      Try
         FMueNoTieAutDesApo := TFMueNoTieAutDesApo.Create(Self);
         FMueNoTieAutDesApo.ShowModal;
      Finally
         FMueNoTieAutDesApo.Free;
      End;
   End;
end;
// Fin: SPP_201304_PRE


// Inicio: SPP_201305_PRE
procedure TFModExpben.btnAnulaExpBenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnAnulaExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   Try
      Fanulacionexpediente := TFanulacionexpediente.create(Self);
      Fanulacionexpediente.ShowModal;
   Finally
      Fanulacionexpediente.Free;
   End;
   If DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '13' Then btncerrar.OnClick(btncerrar);
end;
// Fin: SPP_201305_PRE

procedure TFModExpben.btnnuesegClick(Sender: TObject);
Var xSql:String;
begin
//Inicio: SPP_201401_PRE
   If (DM1.cdsExpLiq.FieldByName('GENPORWEB').AsString = 'S')  And (DM1.cdsExpLiq.FieldByName('VERSEDE').AsString <> 'S') Then
   Begin
      MessageDlg('Expediente generado por Web. Debe tener flag de verificado por Sede Central.', mtInformation, [mbOk], 0);
      Exit;
   End;
   Try
      FNueSegExp := TFNueSegExp.Create(Self);
      FNueSegExp.ShowModal;
   Finally
      FNueSegExp.Free;
   End;
   llenaredit;

//Fin: SPP_201401_PRE
End;

// Inicio: HPC_201605_PRE --Impresion
procedure TFModExpben.dblccodofiChange(Sender: TObject);
begin




  If dblccodofi.Text = '' Then
  Begin
     dblccodofi.Text := '';
     meofides.Text := '';
  End
  Else
     If Length(dblccodofi.Text) = 2 then
        If DM1.cdsOfDes.Locate('OFDESID', dblccodofi.Text , []) Then
           meofides.Text   := DM1.cdsOfDes.FieldByName('OFDESNOM').AsString
        Else
        Begin
           MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
           dblccodofi.Text := '';
           meofides.Text := '';
        End;
end;


// Fin: HPC_201605_PRE

// Inicio: HPC_201607_PRE
// Se valida que la fecha de recepción del expediente no sea mayor a la fecha actual
procedure TFModExpben.DBDTPfecrecexpExit(Sender: TObject);
begin
   If DBDTPfecrecexp.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha de recepción no puede ser mayor al día de hoy.', mtInformation, [mbOk], 0);
      DBDTPfecrecexp.Text := '';
      DBDTPfecrecexp.SetFocus;
   End;
end;
// Fin: HPC_201607_PRE

// Inicio HPC_201707_PRE : Validar la Fecha de la Hoja de Cargo
procedure TFModExpben.btnfeccargoClick(Sender: TObject);
begin
   FFecCargo := TFFecCargo.Create(self);
   FFecCargo.sExpedienteBen:=DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
   FFecCargo.dFechaExp := DBDTPfecrecexp.Date;
   FFecCargo.Flag_Anular:='S';
   FFecCargo.ShowModal;
   FFecCargo.Free;
end;
// Fin   HPC_201707_PRE : Validar la Fecha de la Hoja de Cargo

// Inicio: HPC_201802_PRE
// Se añade procedimiento de forma de solicitud del expediente
procedure TFModExpben.rgforsolbenClick(Sender: TObject);
begin
   If rgforsolben.ItemIndex = 0 Then
   Begin
      rgCobAso.Visible := True;
      If rgCobAso.ItemIndex = 0 Then gbforpag.Visible := True
      Else gbforpag.Visible := False;
   End
   Else
   Begin
      rgCobAso.Visible := False;
      gbforpag.Visible := False;
   End;
end;
// Fin: HPC_201802_PRE

// Inicio: HPC_201809_PRE
// Procedimiento para validar las solicitudes de beneficios
procedure TFModExpben.btnsolbenefClick(Sender: TObject);
Var  xAno, xMes, xDia: Word;
xSql, xFechaHora:String;
begin
   xSql := 'SELECT DB2ADMIN.SF_SIO_CONTACTO_CORREO('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+') CORREO,'
   +' DB2ADMIN.SF_SIO_CONTACTO_CELULAR('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+') CELULAR,'
   +' DB2ADMIN.SF_SIO_CONTACTO_TELEFONO('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+') TELEFONO'
   +' FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xtelefonocontactabilidad := DM1.cdsQry.FieldByName('TELEFONO').AsString;
   xemailcontactabilidad := DM1.cdsQry.FieldByName('CORREO').AsString;
   xcelularcontactabilidad := DM1.cdsQry.FieldByName('CELULAR').AsString;
   DecodeDate(Date, xAno, xMes, xDia);
   xSql := 'SELECT TO_CHAR(SYSDATE,''DD/MM/YYYY HH12:MI:SS AM'') HORA_FECHA FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   xFechaHora := DM1.cdsQry.FieldByName('HORA_FECHA').AsString;
   If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '01' Then
   Begin
      ppdiahoysol01.Caption := DM1.StrZero(CurrToStr(xDia),2);
      pplmeshoysol01.Caption := DM1.NombreMes(CurrToStr(xMes));
      pplanohoysol01.Caption := Copy(CurrToStr(xAno),3,2);
      pplasoapenomdnisol01.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
      pplasodnisol01.Caption := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
      pplasocodmodsol01.Caption := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
      pplasodirsol01.Caption := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
      ppldistritosol01.Caption := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString);
      pplprovinciasol01.Caption := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 4));
      ppldepartamentosol01.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 2));
      pplasotelfsol01.Caption    := xcelularcontactabilidad;
      pplasoemail01.Caption      := xemailcontactabilidad;
      pplasorescessol01.Caption    := DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString;
      ppldiarescessol01.Caption    := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,1,2);
      pplmesrescessol01.Caption    := DM1.NombreMes(Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,4,2));
      pplanorescessol01.Caption    := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,7,4);
      xSql := 'SELECT A.NOMCENEDU NOMCENEDU, B.DPTODES DPTO, C.CIUDDES PROV, D.ZIPDES DIST'
      +' FROM ASO_CEN_EDU A, APO158 B, APO123 C, APO122 D WHERE A.CENEDUID = '+QuotedStr(DM1.cdsAsociado.FieldByName('CENEDUID').AsString)
      +' AND SUBSTR(A.UBIGEO_DIR,1,2) = B.DPTOID(+) AND SUBSTR(A.UBIGEO_DIR,1,4) = C.CIUDID(+) AND A.UBIGEO_DIR = D.ZIPID(+)';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      pplasocenedusol01.Caption := DM1.cdsQry.FieldByName('NOMCENEDU').AsString;
      ppldiscenedusol01.Caption := DM1.cdsQry.FieldByName('DIST').AsString;
      pplprocenedusol01.Caption := DM1.cdsQry.FieldByName('PROV').AsString;
      ppldepcenedusol01.Caption := DM1.cdsQry.FieldByName('DPTO').AsString;
      ppldianomsol01.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,1,2);
      pplmesnomsol01.Caption := DM1.NombreMes(Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,4,2));
      pplanonomsol01.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,7,4);
      pplnumnomsol01.Caption := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
      If Trim(DM1.cdsExpLiq.FieldByName('DNISOL').AsString) = '' Then
         pplasodnifirmasol01.Caption := DM1.cdsAsociado.FieldByName('ASODNI').AsString
      Else
         pplasodnifirmasol01.Caption := DM1.cdsExpLiq.FieldByName('DNISOL').AsString;
      pplusuariofechasol01.Caption := DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario)+' / '+Trim(xFechaHora);
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '16' Then
         Begin
            pplchkordpag.Visible := True;
            pplchkcci.Visible := False;
            pplchkbcp.Visible := False;
            pplnumbncci.Visible := False;
            pplnumcuebcp.Visible := False;
         End;
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '20' Then
         Begin
            pplchkcci.Visible := True;
            pplnumbncci.Visible := True;
            pplnumbncci.Caption := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
            pplchkordpag.Visible := False;
            pplchkbcp.Visible := False;
            pplnumcuebcp.Visible := False;
         End;
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '22' Then
         Begin
            pplchkbcp.Visible := True;
            pplnumcuebcp.Visible := True;
            pplnumcuebcp.Caption := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
            pplchkcci.Visible := False;
            pplnumbncci.Visible := False;
            pplchkordpag.Visible := False;
         End;
      End
      Else
      Begin
         pplchkbcp.Visible    := False;
         pplnumcuebcp.Visible := False;
         pplchkcci.Visible    := False;
         pplnumbncci.Visible  := False;
         pplchkordpag.Visible := False;
      End;
      pprsolbenefret.Print;
   End;
   If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02' Then
   Begin
   ppldiahoysolfal.Caption := DM1.StrZero(CurrToStr(xDia),2);
      pplmeshoysolfal.Caption := DM1.NombreMes(CurrToStr(xMes));
      pplanohoysolfal.Caption := Copy(CurrToStr(xAno),3,2);
      pplapenomsolfal.Caption := DM1.cdsExpLiq.FieldByName('APENOMSOL').AsString;
      ppldnisolfal.Caption    := DM1.cdsExpLiq.FieldByName('DNISOL').AsString;
      ppldirsolfal.Caption    := Copy(DM1.cdsExpLiq.FieldByName('DIRSOL').AsString,1,31);
      ppldirsolfal_02.Caption := Copy(DM1.cdsExpLiq.FieldByName('DIRSOL').AsString,32,25);
      ppldesdissolfal.Caption := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString);
      ppldesprosolfal.Caption := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString, 1, 4));
      ppldesdepsolfal.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsExpLiq.FieldByName('ZIPIDSOL').AsString, 1, 2));
      ppltelsolfal.Caption    := DM1.cdsExpLiq.FieldByName('TELEFONOSOL').AsString;
      pplemailsolfal.Caption  := DM1.cdsExpLiq.FieldByName('EMAILSOL').AsString;
      pplasoapenomdnisolfal.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
      pplasodnisolfal.Caption       := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
      ppldiacesesolfal.Caption      := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,1,2);
      pplmescesesolfal.Caption      := DM1.NombreMes( Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,4,2));
      pplanocesesolfal.Caption      := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,7,4);
      ppldianomfalsol.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,1,2);
      pplmesnomfalsol.Caption := DM1.NombreMes( Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,4,2));
      pplanonomfalsol.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,7,4);
      pplresnomsolfal.Caption := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
      ppldnidirmasolfal.Caption := DM1.cdsExpLiq.FieldByName('DNISOL').AsString;
      pplmotfal.Caption := DM1.cdsExpLiq.FieldByName('PVSCAUSA').AsString;
      pplimpresoporsolfal.Caption := DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario)+' / '+Trim(xFechaHora);
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '16' Then
         Begin
            pplchkordpagfal.Visible := True;
            pplchkbnccifal.Visible  := False;
            pplchkbcpfal.Visible    := False;
            pplbnccifal.Visible     := False;
            pplcuebcpfal.Visible    := False;
         End;
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '20' Then
         Begin
            pplchkbnccifal.Visible  := True;
            pplbnccifal.Visible     := True;
            pplbnccifal.Caption     := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
            pplchkordpagfal.Visible := False;
            pplchkbcpfal.Visible    := False;
            pplcuebcpfal.Visible    := False;
         End;
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '22' Then
         Begin
            pplchkbcpfal.Visible    := True;
            pplcuebcpfal.Visible    := True;
            pplcuebcpfal.Caption := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
            pplchkbnccifal.Visible  := False;
            pplbnccifal.Visible     := False;
            pplchkordpagfal.Visible := False;
         End;
      End
      Else
      Begin
         pplchkbnccifal.Visible    := False;
         pplchkordpagfal.Visible    := False;
         pplchkbcpfal.Visible    := False;
         pplbnccifal.Visible    := False;
         pplcuebcpfal.Visible    := False;
      End;
      pprsolbeneffal.Print;
   End;
   If DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '03' Then
   Begin
      ppdiahoysol02.Caption := DM1.StrZero(CurrToStr(xDia),2);
      pplmeshoysol02.Caption := DM1.NombreMes(CurrToStr(xMes));
      pplanohoysol02.Caption := Copy(CurrToStr(xAno),3,2);
      pplasoapenomdnisol02.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
      pplasodnisol02.Caption := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
      pplasocodmodsol02.Caption := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
      pplasodirsol02.Caption := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
      ppldistritosol02.Caption := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString);
      pplprovinciasol02.Caption := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 4));
      ppldepartamentosol02.Caption := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 2));
      pplasotelfsol02.Caption := xtelefonocontactabilidad;
      pplasoemail02.Caption := xemailcontactabilidad;
      pplasorescessol02.Caption := DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString;
      ppldiarescessol02.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,1,2);
      pplmesrescessol02.Caption := DM1.NombreMes(Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,4,2));
      pplanorescessol02.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString,7,4);
      xSql := 'SELECT A.NOMCENEDU NOMCENEDU, B.DPTODES DPTO, C.CIUDDES PROV, D.ZIPDES DIST'
      +' FROM ASO_CEN_EDU A, APO158 B, APO123 C, APO122 D WHERE A.CENEDUID = '+QuotedStr(DM1.cdsAsociado.FieldByName('CENEDUID').AsString)
      +' AND SUBSTR(A.UBIGEO_DIR,1,2) = B.DPTOID(+) AND SUBSTR(A.UBIGEO_DIR,1,4) = C.CIUDID(+) AND A.UBIGEO_DIR = D.ZIPID(+)';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      pplasocenedusol02.Caption := DM1.cdsQry.FieldByName('NOMCENEDU').AsString;
      ppldiscenedusol02.Caption := DM1.cdsQry.FieldByName('DIST').AsString;
      pplprocenedusol02.Caption := DM1.cdsQry.FieldByName('PROV').AsString;
      ppldepcenedusol02.Caption := DM1.cdsQry.FieldByName('DPTO').AsString;
      ppldianomsol02.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,1,2);
      pplmesnomsol02.Caption := DM1.NombreMes(Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,4,2));
      pplanonomsol02.Caption := Copy(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString,7,4);
      pplnumnomsol02.Caption := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
      If Trim(DM1.cdsExpLiq.FieldByName('DNISOL').AsString) = '' Then
         pplasodnifirmasol02.Caption := DM1.cdsAsociado.FieldByName('ASODNI').AsString
      Else
         pplasodnifirmasol02.Caption := DM1.cdsExpLiq.FieldByName('DNISOL').AsString;
      pplusuariofechasol02.Caption := DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario)+' / '+Trim(xFechaHora);
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '16' Then
         Begin
            pplordpaginv.Visible := True;
            pplchkbncciinv.Visible := False;
            pplbncciinv.Visible := False;
            pplchkcuebcpinv.Visible := False;
            pplcuebcpinv.Visible := False;
         End;
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '20' Then
         Begin
            pplchkbncciinv.Visible  := True;
            pplbncciinv.Visible     := True;
            pplbncciinv.Caption     := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
            pplordpaginv.Visible    := False;
            pplchkcuebcpinv.Visible := False;
            pplcuebcpinv.Visible    := False;
         End;
         If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '22' Then
         Begin
            pplchkcuebcpinv.Visible := True;
            pplcuebcpinv.Visible    := True;
            pplcuebcpinv.Caption := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
            pplordpaginv.Visible := False;
            pplchkbncciinv.Visible := False;
            pplbncciinv.Visible := False;
         End;
      End
      Else
      Begin
         pplchkbncciinv.Visible := False;
         pplbncciinv.Visible := False;
         pplordpaginv.Visible := False;
         pplchkcuebcpinv.Visible := False;
         pplcuebcpinv.Visible := False;
      End;
      pprsolbenefinv.Print;
   End;
end;

procedure TFModExpben.meemailsolExit(Sender: TObject);
Var xSql:String;
begin
   If Trim(meemailsol.Text) <> '' Then
   Begin
      xSql := 'SELECT SF_ASO_VALIDA_DIR_CORREO('+QuotedStr(Trim(meemailsol.Text))+') VALOR FROM DUAL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.FieldByName('VALOR').AsInteger <> 0 Then
      Begin
         MessageDlg('Email no valido, o debe dejar en blanco', mtInformation, [mbOk], 0);
         meemailsol.SetFocus;
      End;
   End;
end;

procedure TFModExpben.meDNIsolExit(Sender: TObject);
begin
    If Trim(meDNIsol.Text) = '' Then Exit;
    // Inicio: PRE_202303_HPC
    // Se añade zeros al inicio del DNI para los casos de DNI que inicien con Zeros.
    // meDNIsol.Text :=  DM1.FormatoEntero(meDNIsol.Text);
    meDNIsol.Text :=  DM1.strzero(DM1.FormatoEntero(meDNIsol.Text),8);
    // Fin: PRE_202303_HPC
    If ((Trim(meDNIsol.Text) = '') Or  (Length(Trim(meDNIsol.Text)) <> 8)) Then
    Begin
        MessageDlg('Debe ingresar un número de DNI valido', mtError, [mbAbort], 0);
        meDNIsol.SetFocus;
        Exit;
    End;
end;


// Inicio: HPC_201809_PRE
// Se modifica procedimiento para controlar el departamento,
// provincia y distrito del solicitante
procedure TFModExpben.dblcddptoidsolChange(Sender: TObject);
begin
  medptosol.Text         := '';
  dblcdProvinciasol.Text := '';
  meprovinciasol.Text := '';
  dblcddistritosol.Text  := '';
  medistritosol.Text  := '';
end;

procedure TFModExpben.dblcddptoidsolExit(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsDpto1.Locate('DPTOID',VarArrayof([dblcddptoidsol.text]),[]) Then
   Begin
      medptosol.Text := DM1.cdsDpto1.FieldByName('DPTODES').AsString;
      xSql := 'SELECT CIUDID, CIUDDES FROM APO123 WHERE DPTOID = '+QuotedStr(dblcddptoidsol.Text)+' ORDER BY CIUDID';
      DM1.cdsProvincia1.Close;
      DM1.cdsProvincia1.DataRequest(xSql);
      DM1.cdsProvincia1.Open;
      dblcdProvinciasol.Selected.Clear;
      dblcdProvinciasol.Selected.Add('CIUDID'#9'4'#9'Ubigeo'#9#9);
      dblcdProvinciasol.Selected.Add('CIUDDES'#9'23'#9'Provincia'#9#9);
      dblcdProvinciasol.Enabled := True;
      dblcddistritosol.Enabled  := False;
      dblcdProvinciasol.SetFocus;
   End
   Else
   Begin
      If Trim(dblcddptoidsol.Text) = '' Then
      Begin
         dblcdProvinciasol.Enabled := False;
         dblcddistritosol.Enabled  := False;
      End;
      dblcddptoidsol.Text    := '';
      medptodesori.Text      := '';
      dblcdProvinciasol.Text := '';
      meprovinciasol.Text := '';
      dblcddistritosol.Text  := '';
      medistritosol.Text  := '';
      dblcdProvinciasol.Enabled := False;
      dblcddistritosol.Enabled  := False;
      MessageDlg('Código errado', mtError, [mbOk], 0);
      dblcddptoidsol.SetFocus;
   End;
End;

procedure TFModExpben.dblcdProvinciasolExit(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsProvincia1.Locate('CIUDID',VarArrayof([dblcdProvinciasol.text]),[]) Then
   Begin
      meprovinciasol.Text := DM1.cdsProvincia1.FieldByName('CIUDDES').AsString;
      xSql := 'SELECT ZIPID, ZIPDES FROM APO122 WHERE CIUDID = '+QuotedStr(dblcdProvinciasol.Text)+' ORDER BY ZIPID';
      DM1.cdsDist2.Close;
      DM1.cdsDist2.DataRequest(xSql);
      DM1.cdsDist2.Open;
      dblcddistritosol.Selected.Clear;
      dblcddistritosol.Selected.Add('ZIPID'#9'6'#9'Ubigeo'#9#9);
      dblcddistritosol.Selected.Add('ZIPDES'#9'23'#9'Distrito'#9#9);
      dblcddistritosol.Enabled := True;
      dblcddistritosol.SetFocus;
   End
   Else
   Begin
      If Trim(dblcdProvinciasol.Text) = '' Then
      Begin
         dblcddistritosol.Enabled  := False;
      End;
      dblcdProvinciasol.Text := '';
      meprovinciasol.Text := '';
      dblcddistritosol.Text := '';
      medistritosol.Text := '';
      dblcdProvinciasol.Enabled := True;
      dblcddistritosol.Enabled  := False;
      MessageDlg('Código errado', mtError, [mbOk], 0);
      dblcdProvinciasol.SetFocus;
  End;
end;

procedure TFModExpben.dblcddistritosolExit(Sender: TObject);
begin
   If DM1.cdsDist2.Locate('ZIPID',VarArrayof([dblcddistritosol.text]),[]) Then
   Begin
      medistritosol.Text := DM1.cdsDist2.FieldByName('ZIPDES').AsString;
      meemailsol.SetFocus;
   End
   Else
   Begin
      If Trim(dblcddistritosol.Text) = '' Then Exit;   
      medistritosol.Text    := '';
      dblcddistritosol.Text := '';
      MessageDlg('Código errado', mtError, [mbOk], 0);
      dblcddistritosol.SetFocus;
   End;
end;

procedure TFModExpben.dblcdProvinciasolChange(Sender: TObject);
begin
  meprovinciasol.Text   := '';
  dblcddistritosol.Text := '';
  medistritosol.Text    := '';
end;
// Fin: HPC_201809_PRE

procedure TFModExpben.btnbuscacausaClick(Sender: TObject);
begin
   DM1.xTipLiq := dbltipbenef.Text;
   If Trim(dbltipbenef.Text) = '' Then
   Begin
      MessageDlg('Debe seleccionar el tipo de beneficio antes de seleccionar la causa de cese.', mtError, [mbOk], 0);
      dbltipbenef.SetFocus;
      Exit;
   End;
   Try
      FCboCausaCese := TFCboCausaCese.create(Self);
      FCboCausaCese.Top  := FModExpben.Top+133;
      FCboCausaCese.Left := FModExpben.Left+375;
      FCboCausaCese.ShowModal;
   Finally
      FCboCausaCese.Free;
   End;
   // Inicio: PRE_201901_HPC
   // Se habilita control para seleccionar motivo de causa de renuncia
   If DM1.cdsQry22.Active = True Then
   Begin
      xCodCauCes        := DM1.cdsQry22.FieldByName('CODCAUCES').AsString;
      mebuscacausa.Text := DM1.cdsQry22.FieldByName('DESCAUCES').AsString;
      dblcdcauren.Text  := '';
      medescaurem.Text  := '';
      If (xCodCauCes = '0001') And (dbltipbenef.Text = '01') Then
         gbcauren.Visible := True
      Else
         gbcauren.Visible := False;
   End;
   // Fin: PRE_201901_HPC

end;
// Fin: HPC_201809_PRE

procedure TFModExpben.BitBtn1Click(Sender: TObject);
// , ParamString PRE_202303_HPC - Se retira variable no usada.
VAR DATOS  : sTRING ;
   SEInfo  : TShellExecuteInfo;
   ExitCode: DWORD;
   ExecuteFile, StartInString: string;
begin
   Try
      If (Length(trim(meAsocodmod.Text))=0) Then
      Begin
         ShowMessage('Debe seleccionar un asociado');
         exit;
      End;
      DATOS :=  DM1.wUsuario+' '+dm1.WdbePassword+' '+DM1.cdsAsociado.FieldByName('ASOID').AsString;
   Except
      ShowMessage('Debe seleccionar un asociado');
      exit;
   End;

   ExecuteFile:='C:\SOLEXES\MANASO.exe';
   FillChar(SEInfo, SizeOf(SEInfo), 0) ;
   FModExpben.Enabled := False;

   with SEInfo do begin
     cbSize       := SizeOf(TShellExecuteInfo) ;
     fMask        := SEE_MASK_NOCLOSEPROCESS;
     Wnd          := Application.Handle;
     lpFile       := PChar(ExecuteFile) ;
     lpParameters := PChar(DATOS);
     nShow        := SW_SHOWNORMAL;

If ShellExecuteEx(@SEInfo) Then
begin
  repeat
       Application.ProcessMessages;
       GetExitCodeProcess(SEInfo.hProcess, ExitCode) ;
       until (ExitCode <> STILL_ACTIVE) or
Application.Terminated;
     FModExpben.Enabled := True;
     actualiza;
//Inicio PRE_201904_HPC : Se actualiza la foto y firma al salir del mantenimiento del asociado
     // DM1.CargaImagenes(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
     ImgFotoConfirme.Visible  := True;
     ImgFirmaConfirme.Visible := True;
     // ImgFotoConfirme.Picture.Assign(DM1.Jpg);
     // ImgFirmaConfirme.Picture.Assign(DM1.jpgFirma);
//Fin PRE_201904_HPC
 end;
end;
end;

procedure TFModExpben.actualiza;
var xsql,xsql2:String;
begin
     {xsql2:='Select '
              +'asoid, asocodmod, asocodaux, asocodpago, asoapepat, asoapemat, asonombres, asoapenom, useid, uproid, upagoid,'
              +'asoresnom, asofresnom, resid, regpenid, asositid, asofact, asotipid, viaid, vianombre, asonumdir, asofdpto,'
              +'asodpto, zonaid, zonanomb, ubigeoid, dptoid, paisid, refdom, asofecnac, asotelf1, asotelf2, tipdoccod, asodocnum,'
              +'asolibmil, asoruc, estcivid, asosexo, asoemail, bancoid, asoncta, sitcta, asodni, graacid, grainsid, profid, asofmov,'
              +'asofluging, asodir, usuario, hreg, freg, asolugest, fecterest, tiempoest, asolnacid, asorescese, asofrescese, fgarante,'
              +'zipid, ciudid, archivoftp, ciaid, flagvar, asoapncre, flgfsol, estclf, observa, usr_crea, fec_crea, usr_ben, fec_ben,'
              +'ctaser, cargo, variascuot, crencuota, nfusion, idimage, fsinliq, asodescol, asodircol, asozipcol, asoapepatdni,'
              +'asoapematdni, asonomdni, asoapenomdni, asodeslab, asodirlab, asodptlabid, asoprvlabid, asodstlabid, asotellab,'
              +'dptnacid, prvnacid, dstnacid, vialabid, zonalabid, fecact, indicador, ccosid, password, codafp, deshabilitado,'
              +'valida_ci, tcreacion, regverif, codmodant, valcodmoddni, actarcrenant, actarcren, reingreso, autdesapo, fecautdesapo,'
              +'usuregautdesapo, ofiregautdesapo, codmodautdesapo, codarchivo, gencodbar, envautdes, corenvautdes, codtiplug, numdirviv,'
              +'nummanviv, numlotviv, desintviv, desrefviv, codurbviv, desurbviv, numetaviv, desetaviv, numintviv, nomdirviv, anoenv,'
              +'envio, codotrdocide, numotrdocide, codmotdestapo, autdescuo, fecautdescuo, usuregautdescuo, ofiregautdescuo, codmodautdescuo,'
              +'mdfasodir, mdfzipid, mdfcntreg, mdfusrmod, mdffecmod, emicarta, desmanviv, codmotdestcuo, fecactpad, ceneduid, fallecido,'
              +'tipo_fall_id, en_actualiz, codtiptel1, codreftel1, codtiptel2, codreftel2, codpension, fecregautdesapo, codleypen, numautonp,'
              +'codblocharen, numblocharen, coddepintren, desdepintren, asoapecasdni, invalidez, tipo_inva_id, fecautonp, asoaptser, fecactsit,'
              +'codreglab, usuautonp, oriopeonp, codciutelfij1, codciutelfij2, fecreccadaps, usureccadaps, codmotautcadaps, codpre, asocci,'
              +'latitud_dir, longitud_dir '
              + ' From apo201 where asoid='+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
              DM1.cdsAsociado.Close;
              DM1.cdsAsociado.DataRequest(xsql2);
              DM1.cdsAsociado.Open;
            }
            
   DM1.Carga_cdsAsociado(DM1.cdsExpLiq.FieldByName('ASOID').AsString);

   meregpen.Text := DM1.DevuelveValor('APO105', 'REGPENABR', 'REGPENID', Copy(DM1.cdsAsociado.FieldByName('REGPENID').AsString,1,2));
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03' Then
   Begin
      xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A'' AND SUBSTR(PROV,4,2) = '+QuotedStr(DM1.cdsAsociado.FieldByName('CODAFP').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meregpen.Text := meregpen.Text + ' - ' + DM1.cdsQry.FieldByName('DESAFP').AsString;
   End;
   // PRE_202401_HPC: Nueva carga de RENIEC      
   // DM1.CargaImagenes(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
   // ImgFotoConfirme.Picture.Assign(DM1.Jpg);
   // ImgFirmaConfirme.Picture.Assign(DM1.jpgFirma);
   DM1.CargaRENIEC(DM1.cdsAsociado.FieldByName('ASODNI').AsString, '000437');
   If DM1.Reg = Nil Then Exit;
   // presentar FOTO
   If(DM1.Reg.Field['FOTO'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImgFotoConfirme);
   	  Except
      End;
   End;
   // presentar FIRMA
   If(DM1.Reg.Field['FIRMA'].Value <> '') Then
   Begin
   Try
      //carga imagenes del response del json
      ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, ImgFirmaConfirme);
   Except
   End;
   End;
     meAsozipdes.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString) + '/'
         + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 4)) + '/'
         + DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString, 1, 2));
      meAsozipdeslab.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString) + '/'
         + DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString, 1, 4)) + '/'
         + DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString, 1, 2));
      measotelef.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
      menumresnom.Text := DM1.cdsAsociado.FieldByName('ASORESNOM').AsString;
      mefecresnom.Text := DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString;
      // Inicio: PRE_202211_HPC
      // Se modifica asignación de cuenta de ahorros BN
      // meAsoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
      //RMZ
      If dblcforpag.Text = '22' Then
      Begin
         dblcBanco.Enabled := False;
         meAsoncta.Text := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
      End
      Else meAsoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      //RMZ meAsoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      meUpagoid.Text := DM1.cdsAsociado.FieldByName('UPAGOID').AsString;
      meUproid.Text := DM1.cdsAsociado.FieldByName('UPROID').AsString;
      meUseid.Text := DM1.cdsAsociado.FieldByName('USEID').AsString;
      meAsodir.Text := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
      meAsodeslab.Text := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
      meAsodirlab.Text := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
      meAsocodmod.Text := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
      meAsoApeNomDni.Text := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
      meUpagoid.Text := DM1.cdsAsociado.FieldByName('UPAGOID').AsString;
      meUproid.Text := DM1.cdsAsociado.FieldByName('UPROID').AsString;
      meUseid.Text := DM1.cdsAsociado.FieldByName('USEID').AsString;
      meAsodir.Text := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
      meAsodeslab.Text := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
      meAsodirlab.Text := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
      If DM1.cdsAsociado.FieldByName('ASODNI').AsString = '' Then
      Begin
         xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = ' + QuotedStr(DM1.cdsAsociado.FieldByName('TIPDOCCOD').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         meAsoDocNum.Text := DM1.cdsQry.FieldByName('TIPDOCABR').AsString + '-' + DM1.cdsAsociado.FieldByName('ASODOCNUM').AsString;
      End
      Else
      Begin
         xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = ' + QuotedStr('10');
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         meAsoDocNum.Text := DM1.cdsQry.FieldByName('TIPDOCABR').AsString + '-' + DM1.cdsAsociado.FieldByName('ASODNI').AsString;
      End;
      xSql := 'SELECT USENOM FROM APO101 WHERE USEID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('USEID').AsString) + ' AND UPAGOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString) + ' AND UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUsenom.Text := DM1.cdsQry.FieldByName('USENOM').AsString;
      xSql := 'SELECT UPAGONOM FROM APO103 WHERE UPAGOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString) + ' AND UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUpagonom.Text := DM1.cdsQry.FieldByName('UPAGONOM').AsString;
      xSql := 'SELECT UPRONOM FROM APO102 WHERE UPROID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meUpronom.Text := DM1.cdsQry.FieldByName('UPRONOM').AsString;
end;

// Inicio: HPC_201809_PRE
// Se valida el ingreso de la causa de cese
procedure TFModExpben.mebuscacausaExit(Sender: TObject);
Var xSql:String;
begin
   If Trim(mebuscacausa.Text) = '' Then
      Exit;
   xSql := 'SELECT TIPBENEF, CODCAUCES, DESCAUCES FROM PRE_CAUSA_CESE_CAB WHERE TIPBENEF = '+QuotedStr(dbltipbenef.Text)
   +' AND DESCAUCES = '+QuotedStr(Trim(mebuscacausa.Text));
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then
   Begin
      MessageDlg('Descripción de causa de cese no existe, seleccione o registro uno valido.', mtError, [mbOk], 0);
      mebuscacausa.Text := '';
      mebuscacausa.SetFocus;
      Exit;
   End;
end;


procedure TFModExpben.dblcddistritosolChange(Sender: TObject);
begin
   medistritosol.Text := '';
end;
// Fin: HPC_201809_PRE

// Inicio: PRE_201901_HPC
// Procedimiento para llamar a la forma de modificación de moviles
procedure TFModExpben.btnmovilesClick(Sender: TObject);
begin
 If rgCobAso.ItemIndex = 1 Then
 Begin
   Try
      FModMoviles := TFModMoviles.create(Self);
      FModMoviles.ShowModal;
   Finally
      FModMoviles.Free;
   End
 End
 Else
 Begin
   ShowMessage('Cobra el Asociado, si desea modificar el número teléf. móvil debe ir al Mant. Asociado');
   exit;
 End;

end;
// Procedimiento que controla codigo de cauda de renuncia 
procedure TFModExpben.dblcdcaurenExit(Sender: TObject);
begin
   If  dblcdcauren.Text='999' Then
   Begin
     gbcauren.Caption:='Causa de renuncia (máx.35 Caracteres)';
     medescaurem.Text    := '';
     medescaurem.Enabled := True;
     medescaurem.Color   := clSkyBlue;
     medescaurem.MaxLength:= 35;
     medescaurem.SetFocus;
   end
   Else
   Begin
     gbcauren.Caption:='Causa de renuncia';
     medescaurem.Enabled := False;
     medescaurem.Color   := clWindow;
     medescaurem.MaxLength:= 35;
     If DM1.cdsCauRen.Locate('CODCAUREN',VarArrayof([dblcdcauren.text]),[]) Then
        medescaurem.Text := Trim(DM1.cdsCauRen.FieldByName('DESCAUREN').AsString)
     Else
     Begin
        MessageDlg('Código errado', mtError, [mbOk], 0);
        medescaurem.Text := '';
        dblcdcauren.SetFocus;
     End;
   End;
end;


procedure TFModExpben.dblcdcaurenKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
end;
// Fin: PRE_201901_HPC

// Inicio: PRE_201907_HPC
// Nuevos procedimientos para actualización de autorización ONP
procedure TFModExpben.btnautonpClick(Sender: TObject);
Var xApo201log, xSql, xNumAutOnp:String;
xImpreso:Boolean;
begin

   {
   xSql := 'SELECT ASOID, UPROID, UPAGOID, USEID, ASODNI, ASOAPENOMDNI, NUMAUTONP, FECAUTONP, CODPENSION, ASOCODMOD FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
  }
   DM1.Carga_cdsAsociado(DM1.cdsExpLiq.FieldByName('ASOID').AsString);  

   If MessageDlg('¿Desea autorizar su descuento por ONP?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      Fprincipal.pplnumautonp.Caption    := DM1.cdsAsociado.FieldByName('NUMAUTONP').AsString;
      Fprincipal.pplfecautonp.Caption    := DM1.cdsAsociado.FieldByName('FECAUTONP').AsString;
      Fprincipal.pplcodpen.Caption       := DM1.cdsAsociado.FieldByName('CODPENSION').AsString;
      Fprincipal.pplasoapenomdni.Caption := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
      Fprincipal.pplasodni.Caption       := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
      xImpreso := False;
      While Not xImpreso Do
      Begin
         Fprincipal.pprautdesonp.Print;
         Fprincipal.pprautdesonp.Stop;
         If MessageDlg('¿Impresión correcta?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then xImpreso := True
         Else xImpreso := False;
      End;
      If xImpreso Then
      Begin
         If DM1.cdsAsociado.FieldByName('NUMAUTONP').AsString = '' Then
         Begin
            xSql := 'SELECT LPAD(MAX(NUMAUTONP+1),6,''0'') NUMAUTONP FROM APO201';
            DM1.cdsQry.Close;
            DM1.cdsQry.DataRequest(xSql);
            DM1.cdsQry.Open;
            xNumAutOnp := DM1.cdsQry.FieldByName('NUMAUTONP').AsString;
         End
         Else
            xNumAutOnp := DM1.cdsAsociado.FieldByName('NUMAUTONP').AsString;
         xSql := 'UPDATE CRE301 SET IMPCARONP = ''S'', NROAUTONP = '+QuotedStr(xNumAutOnp)+' WHERE ASOID = '
         +QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND CREESTID = ''02''';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         If DM1.cdsAsociado.FieldByName('NUMAUTONP').AsString = '' Then
         Begin
            xSql := 'UPDATE DB2ADMIN.APO201 SET USUAUTONP = '+QuotedStr(DM1.wUsuario)+', ORIOPEONP = '+QuotedStr(DM1.xOfiDes)
            +', FECAUTONP = SYSDATE, NUMAUTONP = '+QuotedStr(xNumAutOnp)+' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
            QuotedStr(xSql)+','+
            QuotedStr(DM1.wUsuario)+','+
            QuotedStr('PRE')
            +', ''S'' ); END;';
            DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
         End;
         MessageDlg('Se ha actualizado la autorización ONP', mtInformation, [mbOk], 0);
         btnautonp.Enabled := False;
      End;
   End;
end;


procedure TFModExpben.ActDatOnp;
Var xSql:String;
begin
   xSql := 'SELECT NUMAUTONP, FECAUTONP, ORIOPEONP, USUAUTONP FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   menumonp.Text := DM1.cdsQry2.FieldByName('NUMAUTONP').AsString;
   mefecautonp.Text := DM1.cdsQry2.FieldByName('FECAUTONP').AsString;
   meofiautonp.Text := DM1.DevuelveValor('APO110', 'OFDESNOM', 'OFDESID', DM1.cdsQry2.FieldByName('ORIOPEONP').AsString);
   meusuautonp.Text := DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.cdsQry2.FieldByName('USUAUTONP').AsString);
   xSql := 'SELECT MAX(IMPCARONP) IMPCARONP FROM CRE301 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
   +' AND CREFOTORG IN (SELECT MAX(CREFOTORG) FROM CRE301 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND CREESTID = ''02'')'
   +' AND CREESTID = ''02''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('IMPCARONP').AsString = 'S' Then
      chkImpreso.Checked := True
   Else
      chkImpreso.Checked := False;
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '02' Then
   Begin
      xSql := 'SELECT CREDID FROM CRE301 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND CREESTID = ''02''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         xSql := 'SELECT CREDID FROM CRE301 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
         +' AND CREESTID = ''02'' AND NVL(IMPCARONP, ''N'') = ''N''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If DM1.cdsQry.RecordCount > 0 Then btnautonp.Enabled := True
         Else btnautonp.Enabled := False;
      End
      Else btnautonp.Enabled := False;
   End
   Else btnautonp.Enabled := False;
end;
// Fin: PRE_201907_HPC

procedure TFModExpben.ctacciKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

{
procedure TFModExpben.ctacciExit(Sender: TObject);
VAR xSql, xAsoCta: STRING;
begin
   If dblcforpag.Text <> '20' Then Exit;
   If Length(Trim(ctacci.Text)) <> 17 Then
   Begin
      If DM1.cdsExpLiq.FieldByName('ASONCTA').AsString = '' Then
         meAsoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
      Else
         meAsoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      If Trim(Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,1,3)) = '' Then
         mepre1ctaahocci.Text := '018'
      Else
         mepre1ctaahocci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,1,3);
      If Trim(Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17)) = '' Then
         ctacci.Text := meAsoncta.Text
      Else
         mepre1ctaahocci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
   End;
   lblCCI.Caption := mepre1ctaahocci.Text + ctacci.Text;
   If Length(trim(lblCCI.Caption))<>20 Then
   Begin
      ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
      exit;
   End;
   xAsoCta := copy(TRIM(ctacci.Text),6,10);
   If xAsoCta <> Trim(meAsoncta.Text) then
   Begin
      ShowMessage('La cuenta CCI no coincide con la cta. de ahorros del asociado registrado en el MMA o el formato es diferente' );
      ctacci.Text := '';
      lblCCI.Caption:= '';
      Exit;
   End;
   gbcci.Visible := True;
   lblCCI.Visible:= True;
end;
}

procedure TFModExpben.meAsonctaKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (key in ['0'..'9','.',#8]) Then
   Begin
      key:=#0;
      Showmessage('Por favor introduzca numeros.');
   End;
end;

procedure TFModExpben.meAsonctaExit(Sender: TObject);
begin
   If dblcBanco.Text = '04' Then
      If (Length(trim(meAsoncta.Text))>0)  AND (Length(trim(meAsoncta.Text))<>10) Then
      Begin
         ShowMessage('La cuenta del BN debe ser de 10 caracteres.(numéricos)');
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         exit;
      End;
   If dblcBanco.Text = '03' Then
      If (Length(trim(meAsoncta.Text))>0)  AND (Length(trim(meAsoncta.Text))<>14) Then
      Begin
         // PRE_202211_HPC: Se modifica mensaje
         // ShowMessage('La cuenta del BCP debe ser de 10 caracteres.(numéricos)');
         ShowMessage('La cuenta del BCP debe ser de 14 caracteres.(numéricos)');
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         exit;
      End;
End;

// Inicio: PRE_202211_HPC
// Visualiza los documentos en caso que el expediente sea virtual
procedure TFModExpben.btndocvirtClick(Sender: TObject);
Begin
   ActualizarPreviewDocumentos();
End;

procedure TFModExpben.ActualizarPreviewDocumentos();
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

procedure TFModExpben.btncerrardocClick(Sender: TObject);
begin

   FModExpben.Height := 753;
   FModExpben.Top := trunc((1080 - FModExpben.Height)/2);
   FModExpben.Width  := 804;
   FModExpben.Left :=  trunc((1920 - FModExpben.Width)/2);
   btnverdocumentosvirtuales.Enabled := True;
end;

procedure TFModExpben.BitBtn2Click(Sender: TObject);
begin
   Try
      Finsdocvirt := TFinsdocvirt.create(Self);
      Finsdocvirt.ShowModal;
   Finally
      Finsdocvirt.Free;
   End;
end;
// Fin: PRE_202211_HPC

{
procedure TFModExpben.dblcforpagChange(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
      If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
      Else
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
      DM1.cdsBanco.Close;
      DM1.cdsBanco.DataRequest(xSql);
      DM1.cdsBanco.Open;
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
         lblasoncta.Visible := False;
         pnlasoncta.Visible := False;
         pnlsitcta.Visible := False;
         lbldospuncueaho.Visible := False;
      // lblctaahocci.Visible := False;
      // pnlcci.Visible := False;
      // lbldospuncci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         meAsoncta.Text := '';
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
      End;
      If (dblcforpag.Text = '18') Or (dblcforpag.Text = '19') Then
      Begin
         lblasoncta.Visible := True;
         meAsoncta.Enabled := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         lbldospuncueaho.Visible := True;
      // lblctaahocci.Visible := False;
      // pnlcci.Visible := False;
      // lbldospuncci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15' Else dblcBanco.Text := '04';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         // measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
         If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
            measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
      End;
      If dblcforpag.Text = '05' Then
      Begin
         dblcBanco.Text := '04';
         dblcagegir.Selected.Clear;
         dblcagegir.Selected.Add('AGENBCOID'#9'8'#9'Código'#9#9);
         dblcagegir.Selected.Add('AGENBCODES'#9'25'#9'Nombre de Agencia'#9#9);
         dblcagegir.Selected.Add('DPTODES'#9'20'#9'Departamento de Agencia'#9#9);
         xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = '+QuotedStr(dblcBanco.Text)
         +' ORDER BY DPTODES, AGENBCODES';
         DM1.cdsAgBco.Close;
         DM1.cdsAgBco.DataRequest(xSql);
         DM1.cdsAgBco.Open;
         lblagegir.Visible   := True;
         dblcagegir.Visible  := True;
         pnlagegir.Visible   := True;
         lbldospunagegir.Visible := True;
         dblcagegir.Text     := '';
         meagengir.Text      := '';
         lblagegir.Left  := 110;
         lblagegir.Top   := 57;
         dblcagegir.Left := 193;
         dblcagegir.Top  := 57;
         pnlagegir.Left  := 274;
         pnlagegir.Top   := 57;
         lblasoncta.Visible := False;
         pnlasoncta.Visible := False;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // pnlcci.Visible := False;
         meAsoncta.Text := '';
      // ctacci.Text := '';
      // mepre1ctaahocci.Text := '';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         lblagegir.Visible   := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Text     := '';
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         lbldospuncueaho.Visible := False;
         lblasoncta.Left := 110;
         lblasoncta.Top  := 57;
         pnlasoncta.Left := 274;
         pnlasoncta.Top  := 57;
      End;
      If dblcforpag.Text = '20' Then
      Begin
         dblcBanco.Text := '04';
         dblcBanco.Enabled := False;
         lblasoncta.Visible := True;
         meAsoncta.Enabled := False;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := True;
         lbldospuncueaho.Visible := True;
      // lblctaahocci.Visible := True;
      // lbldospuncci.Visible := True;
      // pnlcci.Visible := True;
      // gbcci.Visible := True;
         lblagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         dblcBanco.Enabled := False;
         dblcagegir.Text := '';
      // lblctaahocci.Top := 96;
      // lblctaahocci.Left := 5;
      // ctacci.MaxLength := 17;
         If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
            measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      // mepre1ctaahocci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,1,3);
      // ctacci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
      // lblCCI.Caption := DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString;

         // If Trim(ctacci.Text) = '' Then
         //   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
         //      ctacci.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         //   Else
         //   Begin
         //      ctacci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
         //      lblCCI.Caption := DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString;
         //   End;
         //If Trim(mepre1ctaahocci.Text) = '' Then
         //Begin
         //   DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text,[]);
         //   mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
         //End;

      End;
      // Inicio: PRE_202207_HPC
      If dblcforpag.Text = '22' Then
      Begin
         lblasoncta.Visible := True;
         meAsoncta.MaxLength := 14;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         meAsoncta.Enabled := True;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := False;
         meAsoncta.Text := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
      End;
      // Fin: PRE_202207_HPC
   End;
end;
}


procedure TFModExpben.btnImprimeRENIECClick(Sender: TObject);
begin
   Dm1.xFlgGrabDocExpVirt := 'N';
   // ImprimeRENIEC;
   Fprincipal.ImprimeRENIEC(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
end;

procedure TFModExpben.btnGrabaRENIECClick(Sender: TObject);
begin
   Dm1.xFlgGrabDocExpVirt := 'S';
   // ImprimeRENIEC;
   Fprincipal.ImprimeRENIEC(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
end;

// Inicio: PRE_202212_HPC
// Llama a forma para mantenimiento de documentos virtuales
procedure TFModExpben.btndocvirtualClick(Sender: TObject);
begin
   Try
      Finsdocvirt := TFinsdocvirt.create(Self);
      Finsdocvirt.ShowModal;
   Finally
      Finsdocvirt.Free;
      ActualizarPreviewDocumentos();
   End;
end;
// Fin: PRE_202212_HPC

procedure TFModExpben.btnAceptaExpBenClick(Sender: TObject);
Var xSql, xtexto: String;
begin
   If btnGrabarExpBen.Enabled = True Then
   Begin
      MessageDlg('Antes de Aceptar, debe grabar el expediente.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
   Begin
      If chksolicitud <> True Then Exit;
      // Se verifica si el expediente cuenta con observaciones en el seguimiento
      // 05=OBSERVADO RECEPCIÓN DE EXPEDIENTE, 06=OBSERVADO REGISTRO DE EXPEDIENTE, 07=SOLICITUD CARTA DE BENEFICIARIO, 08=EVALUACIÓN FDP, 09=VALIDACIÓN DICTAMEN MEDICO
      xSql := 'SELECT CODESTEXP, CODSITEXP FROM PVSSEGEXPCAB WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND NUMEXP = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If (DM1.cdsQry.FieldByName('CODESTEXP').AsString = '05') Or (DM1.cdsQry.FieldByName('CODESTEXP').AsString = '06') Then
      Begin
         xTexto := 'Primero debe regulariza la observación: '+Trim(DM1.DevuelveValor('PVSSEGESTREF', 'DESESTEXP', 'CODESTEXP', DM1.cdsQry.FieldByName('CODESTEXP').AsString));
         MessageDlg(xtexto, mtCustom, [mbOk], 0);
         Exit;
      End;
      xSql:='SELECT A.CODCAREXP, TRUNC(B.FECHA) FECHA_HOJA_CARGO'
      +' FROM DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV A,'
      +' DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV B'
      +' WHERE A.CODCAREXP = B.CODCAREXP'
      +' AND B.CODCAREXPEST = ''PENDIENTE'''
      +' AND A.ASOID = '''+DM1.cdsAsociado.FieldByName('ASOID').AsString + '''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount<=0 Then
      Begin
         MessageDlg('Debe generar la hoja de cargo.', mtInformation, [mbOk], 0);
         Exit;
      End;
   End;

   Try
      FmanProAceExp := TFmanProAceExp.create(Self);
      FmanProAceExp.xPVSEXPNRO:= trim(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      FmanProAceExp.xASOID:=DM1.cdsExpLiq.FieldByName('ASOID').AsString;
      FmanProAceExp.ShowModal;
   Finally
      FmanProAceExp.Free;
   End;
   llenaredit;
   ActualizarPreviewDocumentos();
end;


procedure TFModExpben.btncancelaClick(Sender: TObject);
begin
   btnEditarExpBen.Enabled := True;
   btnGrabarExpBen.Enabled := False;
   btncancela.Enabled := False;
end;

procedure TFModExpben.metelsolKeyPress(Sender: TObject; var Key: Char);
begin
   if not (key in ['0'..'9']) then
   begin
      key:=#0;
      showmessage('Por favor introduzca numeros.')
   end;
end;

procedure TFModExpben.metelsolExit(Sender: TObject);
begin
   If Length(Trim(metelsol.Text)) < 9 Then
   Begin
      showmessage('Debe contener 9 digitos');
      metelsol.SetFocus;
      Exit;
   End;

   If Copy(Trim(metelsol.Text),1,1) <> '9' Then
   Begin
      showmessage('Primer digito debe ser 9.');
      metelsol.SetFocus;
      Exit;
   End;

end;

procedure TFModExpben.btnVisualizarNavegadorClick(Sender: TObject);
   var xServerImg,xTexto:String;
begin
   xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
   Try
      xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString;
      DM1.AbreNavegador(xTexto);
   Finally
   End;
end;

procedure TFModExpben.btnValidarCaptchaClick(Sender: TObject);
Var
  HTTPClient: TidHTTP;
  xNumCuenta: String;
  xCaptcha: String;
  xUrlService: String;
  Response: String;
  jsonBase:TlkJSONbase;
  obj:TlkJSONobject;
  Json: string;
  JsonToSend: TStringStream;
begin
  try
  Screen.Cursor := crHourGlass;
  try
    // if DM1.cdsGradoACta.fieldbyname('ASONCTA').AsString='' then
    If DM1.cdsAsociado.FieldByName('ASONCTA').AsString = '' Then
    begin
      raise Exception.Create('Debe seleccionar un número de cuenta');
    end;

    xNumCuenta:=DM1.cdsAsociado.fieldbyname('ASONCTA').AsString;

    if uuidRPA = '' then
    begin
      raise Exception.Create('No fue posible obtener la uuid');
    end;

    If Length(trim(edtCaptcha.Text)) = 0 then
    Begin
      MessageDlg('Debe Ingresar el texto del Captcha', mtError, [mbOk], 0);
      // memObsCancelacion.SetFocus;
      exit;
    End;

    xCaptcha := trim(edtCaptcha.Text);

    xUrlService:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SERVICE_GENERAL');
    xUrlService:=xUrlService+'/CCI/GetCci';

    HTTPClient := TidHTTP.Create(self);
    Json:='{'
              +  '"TipoCuenta":"'+'2'+'","NumeroCuenta":"'+xNumCuenta+'",'
              +  '"Uuid":"'+uuidRPA+'","Captcha":"'+xCaptcha+'"'
              +'}';
    JsonToSend := TStringStream.Create(Utf8Encode(Json));
    HTTPClient.Request.ContentType := 'application/json';
    Response := HTTPClient.Post(xUrlService, JsonToSend);
    jsonBase := TlkJSON.ParseText(response);
    TlkJSONBase(obj) := TlkJSONobject(jsonBase);

    if Assigned(obj) Then
    begin
      if obj.Field['ICONO'].Value = 1 Then
      begin
        dbeTmpCCI.Text := obj.Field['CCI'].Value;
        dbeTmpCCI.Enabled := False;
        edtCaptcha.Text := '';
      end
      else
        Begin
           MessageDlg(obj.Field['MENSAJE'].Value, mtError, [mbOk], 0);
           dbeTmpCCI.Enabled := True;
        End;
      end
    else
      MessageDlg('OCURRIÓ UN PROBLEMA CON EL SERVICIO DE OBTENER EL CCI.', mtError, [mbOk], 0);
  except
    on E: Exception do
    begin
      MessageDlg('OCURRIÓ UN PROBLEMA EN LA OBTENCIÓN DEL CCI.', mtError, [mbOk], 0);
    end;
  end;
  finally
    HTTPClient.Free;
    pnlCaptcha.Visible  := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TFModExpben.bbtnCCIClick(Sender: TObject);
Var
  HTTPClient: TidHTTP;
  xUrlService: String;
  Response: String;
  jsonBase:TlkJSONbase;
  obj:TlkJSONobject;
  outputPath : String;
  captchaBase64: String;
  Json: string;
  JsonToSend: TStringStream;
begin

  If DM1.cdsAsociado.FieldByName('SITCTA').AsString <> 'A' Then
  Begin
     MessageDlg('Cuenta de ahorros cancelada. Por favor actualice cuenta.', mtError, [mbOk], 0);
     Exit;
  End;

  Screen.Cursor := crHourGlass;
  try
    xUrlService:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SERVICE_GENERAL');
    xUrlService:=xUrlService+'/CCI/GetImageCaptchaInBase64';
    //xUrlService:='http://localhost:10081//CCI/GetImageCaptchaInBase64';
    try
    HTTPClient := TidHTTP.Create(self);
    Json:='{}';
    JsonToSend := TStringStream.Create(Utf8Encode(Json));
    HTTPClient.Request.ContentType := 'application/json';
    Response := HTTPClient.Post(xUrlService, JsonToSend);
    jsonBase := TlkJSON.ParseText(response);
    TlkJSONBase(obj) := TlkJSONobject(jsonBase);

    if Assigned(obj) Then
    begin
      if obj.Field['ICONO'].Value = 1 Then
      begin
        uuidRPA := obj.Field['Uuid'].Value;
        captchaBase64 := obj.Field['CaptchaBase64String'].Value;
        outputPath := 'C:\SOLEXES\temp_image.jpg';

        if DM1.Base64ToPNG(captchaBase64, outputPath) then
          begin
            imgCaptcha.Picture.LoadFromFile(outputPath);

            //sNumCuenta:=DM1.cdsAso.fieldbyname('ASONCTA').AsString;
            pnlCaptcha.Left     := 208;
            pnlCaptcha.Top      := 56;
            pnlCaptcha.Visible  := True;
            // grpCuentas.Enabled := False;
            //grpDatos.Enabled   := False;
            edtCaptcha.SetFocus;
          end
        else
          begin
            ShowMessage('No se ha podido cargar el código Captcha.');
            pnlCaptcha.Visible  := False;
          end;
      end
      else
        begin
          MessageDlg(obj.Field['MENSAJE'].Value, mtError, [mbOk], 0);
          pnlCaptcha.Visible  := False;
          dbeTmpCCI.Enabled := True;
          dbeTmpCCI.SetFocus;
        end;
    end
    else
      begin
        MessageDlg('OCURRIÓ UN PROBLEMA CON EL SERVICIO DE DESCARGA DEL CAPTCHA.', mtError, [mbOk], 0);
        pnlCaptcha.Visible  := False;
        dbeTmpCCI.Enabled := True;
        dbeTmpCCI.SetFocus;
      end;
  except
    on E: Exception do
    begin
      Screen.Cursor := crDefault;
      MessageDlg('OCURRIÓ UN PROBLEMA EN LA DESCARGA DEL CAPTCHA.', mtError, [mbOk], 0);
      pnlCaptcha.Visible  := False;
      dbeTmpCCI.Enabled := True;
      dbeTmpCCI.SetFocus;
    end;
  end;
  finally
    HTTPClient.Free;
    // grpCuentas.Enabled := True;
    // grpDatos.Enabled   := True;
    edtCaptcha.Text := '';
    Screen.Cursor := crDefault;
  end; // El bloque 'finally' está correctamente anidado dentro del bloque 'try...except'
end;

procedure TFModExpben.bbtnValidarClick(Sender: TObject);
Var
   sCCI, sCCI_T : String;
begin
   If Length(Trim(meAsoncta.Text))=0 Then
   Begin
      MessageDlg('DEBE REGISTRAR LA CUENTA DE AHORROS', mtError,[mbOk],0);
      edtCCI.Text:='';
      Exit;
   End;
   If Length(Trim(dbeTmpCCI.Text))=0 Then
   Begin
      MessageDlg('DEBE OBTENER EL CÓDIGO DE CUENTA INTERBANCARIO (CCI)', mtError,[mbOk],0);
      edtCCI.Text:='';
      Exit;
   End;
   sCCI_T:=dbeTmpCCI.Text;
   sCCI_T:=stringreplace(sCCI_T, 'N', '',[rfReplaceAll, rfIgnoreCase]);
   sCCI_T:=stringreplace(sCCI_T, '°', '',[rfReplaceAll, rfIgnoreCase]);
   sCCI_T:=stringreplace(sCCI_T, ' ', '',[rfReplaceAll, rfIgnoreCase]);
   sCCI_T:=stringreplace(sCCI_T, 'C', '',[rfReplaceAll, rfIgnoreCase]);
   sCCI_T:=stringreplace(sCCI_T, 'I', '',[rfReplaceAll, rfIgnoreCase]);
   sCCI_T:=stringreplace(sCCI_T, ':', '',[rfReplaceAll, rfIgnoreCase]);
   sCCI_T:=stringreplace(sCCI_T, '-', '',[rfReplaceAll, rfIgnoreCase]);
   edtCCI.Text:=sCCI_T;
   If Length(Trim(sCCI_T))<>20 Then
   Begin
      MessageDlg('EL CÓDIGO DE CUENTA INTERBANCARIO (CCI), DEBE TENER 20 CARACTERES', mtError,[mbOk],0);
      edtCCI.Text:='';
      dbeTmpCCI.Text:='';
      Exit;
   End;
   sCCI := copy(edtCCI.Text,9,10);
   If meAsoncta.Text<>sCCI Then
   Begin
      MessageDlg('EL CÓDIGO DE CUENTA INTERBANCARIO (CCI) NO ES VÁLIDO', mtError,[mbOk],0);
      edtCCI.Text:='';
      dbeTmpCCI.Text:='';
      Exit;
   End;

end;

procedure TFModExpben.btnRegenerarDocumentosClick(Sender: TObject);
var xResultado:Integer;
  xPVSEXPNRO,xASOID,xPERIODO:String;
begin
     xPVSEXPNRO:= trim(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
     xASOID:=DM1.cdsExpLiq.FieldByName('ASOID').AsString;

     xResultado:= DM1.GrabarDocumentosAntes(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString,xASOID,DM1.wUsuario,xPVSEXPNRO);
     If xResultado > 0 Then
     Begin
       MessageDlg('Documentos regenerados', mtInformation, [mbOk], 0);
       ActualizarPreviewDocumentos();
     End;
end;


procedure TFModExpben.dblcforpagChange(Sender: TObject);
Var
   xSql: String;
begin
   If Length(Trim(dblcforpag.Text)) <> 2 Then Exit;
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'O' Then Exit;
   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
      If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
      Else
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
      DM1.cdsBanco.Close;
      DM1.cdsBanco.DataRequest(xSql);
      DM1.cdsBanco.Open;
      // 01	CHEQUE CONVENIOS (BCO.CREDITO), 11	LIBRETA DE AHORRO, 16	CHEQUE DE GERENCIA
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
         lblasoncta.Visible := False;
         lbldospuncueaho.Visible := False;
         pnlasoncta.Visible := False;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         meAsoncta.Text := '';
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         gbctacci.Visible := False;
      End;
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '16') Then
      Begin
         dblcBanco.Enabled := False;
         gbctacci.Visible := False;
      End;
      // 18	DEPOSITO EN CUENTA
      // 19 BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.)
      If (dblcforpag.Text = '18') Or (dblcforpag.Text = '19') Then
      Begin
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         lbldospuncueaho.Visible := True;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         // PRE_202211_HPC
         If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
            measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         gbctacci.Visible := False;
      End;
      If dblcforpag.Text = '05' Then
      Begin
         dblcBanco.Text := '04';
         dblcagegir.Selected.Clear;
         dblcagegir.Selected.Add('AGENBCOID'#9'8'#9'Código'#9#9);
         dblcagegir.Selected.Add('AGENBCODES'#9'25'#9'Nombre de Agencia'#9#9);
         dblcagegir.Selected.Add('DPTODES'#9'20'#9'Departamento de Agencia'#9#9);
         xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = '+QuotedStr(dblcBanco.Text)
         +' ORDER BY DPTODES, AGENBCODES';
         DM1.cdsAgBco.Close;
         DM1.cdsAgBco.DataRequest(xSql);
         DM1.cdsAgBco.Open;
         lblagegir.Visible   := True;
         dblcagegir.Visible  := True;
         pnlagegir.Visible   := True;
         lbldospunagegir.Visible := True;
         dblcagegir.Text     := '';
         meagengir.Text      := '';
         lblagegir.Left  := 110;
         lblagegir.Top   := 57;
         dblcagegir.Left := 193;
         dblcagegir.Top  := 57;
         pnlagegir.Left  := 274;
         pnlagegir.Top   := 57;
         lblasoncta.Visible := False;
         lbldospuncueaho.Visible := False;
         pnlasoncta.Visible := False;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         meAsoncta.Text := '';
      // ctacci.Text := '';
      // mepre1ctaahocci.Text := '';
         gbctacci.Visible := False;
      End;
      If dblcforpag.Text = '06' Then
      Begin
         lblagegir.Visible   := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Text     := '';
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := False;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblasoncta.Left := 110;
         lblasoncta.Top  := 57;
         pnlasoncta.Left := 274;
         pnlasoncta.Top  := 57;
         gbctacci.Visible := False;
      End;
      // Inicio: PRE_202211_HPC
      // Se valida´datos para cuenta de ahorro BCP
      If dblcforpag.Text = '20' Then
      Begin
         dblcBanco.Text := '04';
      // mepre1ctaahocci.Text := '018';
         dblcBanco.Enabled := False;
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := True;
      // lblctaahocci.Visible := True;
      // lbldospuncci.Visible := True;
      // pnlcci.Visible := True;
      // gbcci.Visible := True;
         lblagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         dblcagegir.Text := '';
         If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
            measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            measoncta.Text := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
      // lblctaahocci.Top := 96;
      // lblctaahocci.Left := 5;
      // ctacci.MaxLength := 17;

        {
         If Trim(ctacci.Text) = '' Then
            ctacci.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString
         Else
            If Trim(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString) <> '' Then
            Begin
               ctacci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
               lblCCI.Caption := DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString;
            End;
            
         If Trim(mepre1ctaahocci.Text) = '' Then
         Begin
            DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text,[]);
            mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
         End;
        }

      // ctacci.SetFocus;
         gbctacci.Visible := True;
      End;
      // Fin: PRE_202211_HPC
      If dblcforpag.Text = '22' Then
      Begin
         meAsoncta.MaxLength := 14;
         lblasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlsitcta.Visible := False;
         pnlasoncta.Enabled := True;
      // lblctaahocci.Visible := False;
      // lbldospuncci.Visible := False;
      // pnlcci.Visible := False;
      // gbcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := False;
         meAsoncta.SetFocus;
         meAsoncta.Text := DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString;
         gbctacci.Visible := False;         
      End;
   End
   Else
   Begin
      MessageDlg('Forma de pago no válida', mtInformation, [mbOk], 0);
      dblcforpag.Text := '';
      dblcforpag.SetFocus;
      Exit;
   End;
end;

procedure TFModExpben.dblcforpagExit(Sender: TObject);
begin
   If Not DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      MessageDlg('Forma de pago no válida', mtInformation, [mbOk], 0);
      dblcforpag.SetFocus;
      Exit;
   End;
end;

// HPC_202501_PRE: Controla el registro de las variables
procedure TFModExpben.dblcdptoidoriExit(Sender: TObject);
begin
   If Not DM1.cdsDptooriexp.Locate('DPTOID', dblcdptoidori.Text, []) Then
   Begin
      MessageDlg('Departamento del origen de expediente no valido.', mtInformation, [mbOk], 0);
      dblcdptoidori.SetFocus;
      Exit;
   End;
   xDpto := dblcdptoidori.Text;
   xOfici:= dblccodofi.Text;
end;

procedure TFModExpben.dblccodofiExit(Sender: TObject);
begin
   If Not DM1.cdsOfDes.Locate('OFDESID', dblccodofi.Text , []) Then
   Begin
      MessageDlg('Oficina del origen de expediente no valido.', mtInformation, [mbOk], 0);
      dblccodofi.SetFocus;
      Exit;
   End;
   xDpto := dblcdptoidori.Text;
   xOfici:= dblccodofi.Text;
end;
// HPC_202501_PRE: Fin



End.

