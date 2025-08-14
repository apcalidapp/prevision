// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Fenviomasivoliq
// Fecha de Creación : 19/05/2021
// Autor : TI RMZ
// Objetivo : Envio de email con adjunto
// Actualizaciones
// PRE_202205_HPC  : Se adiciona variable de Host y Port para envio de emails
// PRE_202211_HPC : Se añade etriqueta de aprobado por al reporte de liquidaciones de beneficios.
// PRE_202302_HPC : Se modifica filtros envio masivo de liquidaciones de beneficios.
//                  Se envian solo liquidaciones con aprobación.

unit PRE965;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls, StdCtrls,
  wwdbdatetimepicker, Buttons, DBCtrls, wwdblook, ppBands, ppClass,
  ppParameter, ppVar, ppRegion, ppCtrls, ppReport, ppStrtch, ppSubRpt,
  jpeg, ppPrnabl, ppCache, ppProd, ppDB, ppComm, ppRelatv, ppDBPipe,
  ppDBBDE, ppBarCod,txcomp,IdSMTP, IdMessage,DB, DBGrids, SIPSvcUTIL, uLkJSON;

type
  TFenviomasivoliq = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbtFecini: TwwDBDateTimePicker;
    dbtFecfin: TwwDBDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    rdgSaldos: TRadioGroup;
    grbAsociados: TGroupBox;
    EdtCodMod: TEdit;
    BitBuscar: TBitBtn;
    Panel3: TPanel;
    edtNomGen: TEdit;
    pnlSeleccion: TPanel;
    Shape1: TShape;
    Label7: TLabel;
    GbAsociados: TGroupBox;
    BitMostrar: TBitBtn;
    gbBuscar: TGroupBox;
    edtBuscar: TEdit;
    dtgAsociado: TwwDBGrid;
    BitSalir: TBitBtn;
    rbtApeNom: TRadioButton;
    rbtDni: TRadioButton;
    rbtCuenta: TRadioButton;
    rbtCodMod: TRadioButton;
    Button1: TButton;
    btnFiltrar: TBitBtn;
    DBLTipoBeneficio: TwwDBLookupCombo;
    Panel1: TPanel;
    edtdesbeneficio: TEdit;
    chkemail: TCheckBox;
    btncerrar: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlCorreo: TPanel;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    MemAsunto: TMemo;
    MemSaludo: TMemo;
    BDEPDetDev: TppBDEPipeline;
    BDEPForPag: TppBDEPipeline;
    BDEPObs: TppBDEPipeline;
    BDEPRetJud: TppBDEPipeline;
    BDEPDetDes: TppBDEPipeline;
    BDEPDetCalLiq: TppBDEPipeline;
    pprImprimePrevio: TppReport;
    ppHeaderBand1: TppHeaderBand;
    pplblLiqBen: TppLabel;
    ppldesben: TppLabel;
    pplfecliq: TppLabel;
    ppLine1: TppLine;
    ppLabel7: TppLabel;
    pplAsoApeNomDni: TppLabel;
    pplAsoDni: TppLabel;
    pplZipDes: TppLabel;
    pplAsoDir: TppLabel;
    pplAsoCodMod: TppLabel;
    pplCentroEducativo: TppLabel;
    pplUse: TppLabel;
    pplUseZip: TppLabel;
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
    ppLine2: TppLine;
    ppLabel17: TppLabel;
    ppShape4: TppShape;
    ppShape7: TppShape;
    pplasotelef: TppLabel;
    ImagAso: TppImage;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel90: TppLabel;
    pplregpen: TppLabel;
    pploriexp: TppLabel;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppShape6: TppShape;
    ppShape5: TppShape;
    ppLine36: TppLine;
    ppSummaryBand1: TppSummaryBand;
    ppLine3: TppLine;
    ppLabel18: TppLabel;
    ppShape9: TppShape;
    ppShape8: TppShape;
    ppSRDevoluciones: TppSubReport;
    ppChildRDevolucion: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppLine4: TppLine;
    ppLabel19: TppLabel;
    ppShape10: TppShape;
    ppShape11: TppShape;
    ppDetailBand2: TppDetailBand;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppShape14: TppShape;
    ppShape15: TppShape;
    ppSummaryBand2: TppSummaryBand;
    ppLine5: TppLine;
    ppLabel20: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppShape12: TppShape;
    ppShape13: TppShape;
    ppLabel5: TppLabel;
    ppLabel4: TppLabel;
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
    pprregotros: TppRegion;
    pplotraforpag06: TppImage;
    pplotraforpag02: TppLabel;
    pplliquidadopor: TppLabel;
    pplotraforpag01: TppLine;
    pplotraforpag05: TppLabel;
    pplotraforpag04: TppLine;
    pplotraforpag08: TppLabel;
    pplotraforpag07: TppLine;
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
    ppLabel30: TppLabel;
    pplbendepctacajnac: TppLabel;
    ppLine14: TppLine;
    ppldnidepctacajnac: TppLabel;
    ppLabel132: TppLabel;
    ppLabel134: TppLabel;
    ppLabel135: TppLabel;
    ppLine12: TppLine;
    ppShape39: TppShape;
    ppShape40: TppShape;
    ppLabel29: TppLabel;
    ppanula: TppLabel;
    pplimppor: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel37: TppLabel;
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
    ppLabel33: TppLabel;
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
    ppLabel32: TppLabel;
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
    ppLabel6: TppLabel;
    ppLabel31: TppLabel;
    ppTotbenAsi: TppLabel;
    ppParameterList1: TppParameterList;
    dbeCCI: TppBDEPipeline;
    dbeCCIppField1: TppField;
    dbeCCIppField2: TppField;
    dbeCCIppField3: TppField;
    dbeCCIppField4: TppField;
    dbeCCIppField5: TppField;
    dbeCCIppField6: TppField;
    ppbdepdevapo: TppBDEPipeline;
    ppbdepnivapo: TppBDEPipeline;
    ppbdepnivapoppField1: TppField;
    ppbdepnivapoppField2: TppField;
    ppbdepnivapoppField3: TppField;
    ppbdepnivapoppField4: TppField;
    ppbdepnivapoppField5: TppField;
    ppbdepnivapoppField6: TppField;
    ppbdepcreditos: TppBDEPipeline;
    ppbdepfonsol: TppBDEPipeline;
    pprdesdev: TppReport;
    ppHeaderBand4: TppHeaderBand;
    ppSystemVariable3: TppSystemVariable;
    ppLabel63: TppLabel;
    ppLabel64: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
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
    ppLabel47: TppLabel;
    ppLabel48: TppLabel;
    ppLabel50: TppLabel;
    ppLine28: TppLine;
    ppImage2: TppImage;
    ppDetailBand7: TppDetailBand;
    ppsrdevapo: TppSubReport;
    ppChildReport6: TppChildReport;
    ppTitleBand6: TppTitleBand;
    ppLabel86: TppLabel;
    ppShape63: TppShape;
    ppLabel87: TppLabel;
    ppLabel89: TppLabel;
    ppLabel91: TppLabel;
    ppLine19: TppLine;
    ppLine21: TppLine;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppLabel45: TppLabel;
    ppLabel46: TppLabel;
    ppLabel49: TppLabel;
    ppLabel51: TppLabel;
    ppDetailBand13: TppDetailBand;
    ppDBText21: TppDBText;
    ppDBTmes: TppDBText;
    ppDBText23: TppDBText;
    ppSummaryBand13: TppSummaryBand;
    ppLine25: TppLine;
    ppLabel93: TppLabel;
    ppDBCalc17: TppDBCalc;
    ppLine30: TppLine;
    ppLine26: TppLine;
    ppsrnivapo: TppSubReport;
    ppChildReport5: TppChildReport;
    ppTitleBand7: TppTitleBand;
    ppLabel78: TppLabel;
    ppShape60: TppShape;
    ppShape61: TppShape;
    ppLabel79: TppLabel;
    ppShape62: TppShape;
    ppLabel81: TppLabel;
    ppLabel83: TppLabel;
    ppLabel58: TppLabel;
    ppLabel59: TppLabel;
    ppLabel60: TppLabel;
    ppLabel74: TppLabel;
    ppLabel77: TppLabel;
    ppDetailBand9: TppDetailBand;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText20: TppDBText;
    ppSummaryBand9: TppSummaryBand;
    ppLine23: TppLine;
    ppLine24: TppLine;
    ppLabel85: TppLabel;
    ppDBCalc16: TppDBCalc;
    ppLine31: TppLine;
    srcreditos: TppSubReport;
    ppChildReport9: TppChildReport;
    ppTitleBand9: TppTitleBand;
    ppShape54: TppShape;
    ppLabel68: TppLabel;
    ppLabel69: TppLabel;
    ppLabel70: TppLabel;
    ppLabel71: TppLabel;
    ppLabel72: TppLabel;
    ppLabel73: TppLabel;
    ppLabel76: TppLabel;
    ppLabel99: TppLabel;
    ppLabel41: TppLabel;
    ppLabel42: TppLabel;
    ppLabel88: TppLabel;
    ppLabel104: TppLabel;
    ppLabel105: TppLabel;
    ppLine38: TppLine;
    ppLine39: TppLine;
    ppLine40: TppLine;
    ppLine41: TppLine;
    ppLine42: TppLine;
    ppLine43: TppLine;
    ppLine44: TppLine;
    ppLine45: TppLine;
    ppLine46: TppLine;
    ppLabel67: TppLabel;
    ppLine47: TppLine;
    ppLabel129: TppLabel;
    ppLabel136: TppLabel;
    ppLabel137: TppLabel;
    ppLabel138: TppLabel;
    ppDetailBand8: TppDetailBand;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText36: TppDBText;
    ppLabel39: TppLabel;
    ppDBText22: TppDBText;
    ppDBText24: TppDBText;
    ppDBText34: TppDBText;
    ppDBText35: TppDBText;
    ppSummaryBand7: TppSummaryBand;
    ppLabel75: TppLabel;
    ppDBCalc12: TppDBCalc;
    ppDBCalc13: TppDBCalc;
    ppDBCalc14: TppDBCalc;
    ppLine22: TppLine;
    ppDBCalc15: TppDBCalc;
    ppLabel40: TppLabel;
    ppLine20: TppLine;
    ppLine29: TppLine;
    ppDBCalc18: TppDBCalc;
    ppDBCalc1: TppDBCalc;
    ppDBCalc22: TppDBCalc;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText13: TppDBText;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLabel38: TppLabel;
    ppLine15: TppLine;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppLine16: TppLine;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppDBCalc20: TppDBCalc;
    ppDBCalc21: TppDBCalc;
    srFonSol: TppSubReport;
    ppChildReport8: TppChildReport;
    ppTitleBand10: TppTitleBand;
    ppShape45: TppShape;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppShape46: TppShape;
    ppLabel54: TppLabel;
    ppShape47: TppShape;
    ppLabel55: TppLabel;
    ppShape48: TppShape;
    ppLabel56: TppLabel;
    ppLabel80: TppLabel;
    ppLabel82: TppLabel;
    ppLabel84: TppLabel;
    ppDetailBand11: TppDetailBand;
    ppDBText29: TppDBText;
    ppDBText30: TppDBText;
    ppDBText31: TppDBText;
    ppDBText32: TppDBText;
    ppDBText33: TppDBText;
    ppSummaryBand8: TppSummaryBand;
    ppLabel57: TppLabel;
    ppLine33: TppLine;
    ppLine34: TppLine;
    ppLine35: TppLine;
    ppDBCalc11: TppDBCalc;
    srCCI: TppSubReport;
    ppChildReport7: TppChildReport;
    ppTitleBand8: TppTitleBand;
    ppShape43: TppShape;
    ppShape49: TppShape;
    ppShape42: TppShape;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppShape44: TppShape;
    ppLabel61: TppLabel;
    ppLabel92: TppLabel;
    ppLabel100: TppLabel;
    ppLabel102: TppLabel;
    ppLabel3: TppLabel;
    ppLabel62: TppLabel;
    ppLabel103: TppLabel;
    ppDetailBand10: TppDetailBand;
    ppDBText25: TppDBText;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppDBText28: TppDBText;
    ppSummaryBand10: TppSummaryBand;
    ppDBCalc19: TppDBCalc;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppLine32: TppLine;
    ppLabel101: TppLabel;
    ppFooterBand1: TppFooterBand;
    ppSystemVariable2: TppSystemVariable;
    pprcarrec: TppReport;
    ppDetailBand12: TppDetailBand;
    ppImage5: TppImage;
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
    dblUsuario: TwwDBLookupCombo;
    Label5: TLabel;
    GroupBox5: TGroupBox;
    edtemail: TEdit;
    BitBtn3: TBitBtn;
    Shape2: TShape;
    Button2: TButton;
    rdgEnviados: TRadioGroup;
    GroupBox6: TGroupBox;
    MemMensaje: TMemo;
    GroupBox7: TGroupBox;
    MemDespedida: TMemo;
    GroupBox8: TGroupBox;
    MemFirma: TMemo;
    BitBtn5: TBitBtn;
    dtgData: TDBGrid;
    Label6: TLabel;
    lblregistros: TLabel;
    GroupBox2: TGroupBox;
    dbgenviapdf: TwwDBGrid;
    // Inicio: PRE_202209
    // Etiqueta de aprobado por
    pplaprobadopor: TppLabel;
    ImagenFoto: TImage;
    // Fin: PRE_202209
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBLTipoBeneficioChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBuscarClick(Sender: TObject);
    procedure rbtApeNomClick(Sender: TObject);
    procedure rbtDniClick(Sender: TObject);
    procedure rbtCuentaClick(Sender: TObject);
    procedure rbtCodModClick(Sender: TObject);
    procedure BitMostrarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure dbgenviapdfDblClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure dtgAsociadoDblClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure dbgenviapdfCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure BitBtn5Click(Sender: TObject);
    procedure EdtCodModExit(Sender: TObject);
    procedure EdtCodModKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure EdtCodModChange(Sender: TObject);
    procedure MemSaludoKeyPress(Sender: TObject; var Key: Char);
    procedure MemMensajeKeyPress(Sender: TObject; var Key: Char);
    procedure MemDespedidaKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    function reemplazarTexto (cadena, textoAReemplazar, textoNuevo : string) : string;
  public
    numarchivosimpresos : integer;
    NombrePDF_LIQ,NombrePDF_CAR,XFILTRE : sTRING;
    XWHERE,XWHERE2,XWHERE3,XWHERE4,XWHERE5,XWHERE6 : String;
    procedure ImprliqPDF();
    procedure RepcaraboPDF();
    procedure EnviaEmailPDF();
    procedure GuardaregistroPDF();
    { Public declarations }
  end;

var
  Fenviomasivoliq: TFenviomasivoliq;

implementation

uses PREDM, StrUtils;

{$R *.dfm}

procedure TFenviomasivoliq.btnFiltrarClick(Sender: TObject);
VAR XSQL:String;
begin
  XFILTRE:='S';
  XWHERE2:='';
  XWHERE3:='';
  XWHERE4:='';
  XWHERE5:='';
  XWHERE6:='';
  EdtCodMod.Text:='';
  edtNomGen.Text:='';

  If chkemail.Checked Then
  Begin
    XWHERE2:='Where  SF_ASO_VALIDA_DIR_CORREO(Z.EMAILS) = 0 ';
  End;

  If DBLTipoBeneficio.Text='00' Then
    XWHERE3:=''
  Else
    XWHERE3:= ' and A.PVSLTIPBE='''+DBLTipoBeneficio.Text+''' ';

  If rdgSaldos.ItemIndex=0 Then
    If Length(trim(XWHERE2))= 0 then XWHERE4:='Where NVL(PVSLMONTO,0)>0 '
    else                             XWHERE4:='AND NVL(PVSLMONTO,0)>0 ';
  If rdgSaldos.ItemIndex=1 Then
    If Length(trim(XWHERE2))= 0 then XWHERE4:='Where NVL(PVSLMONTO,0)=0 '
    else                             XWHERE4:='AND NVL(PVSLMONTO,0)=0 ';

  If rdgSaldos.ItemIndex=2 Then
    XWHERE4:='';

  if dblUsuario.Text='A TODOS' Then XWHERE5:=''
  Else
  If (Length(trim(XWHERE2))= 0)  and (Length(trim(XWHERE4))= 0) Then
       XWHERE5:=' WHERE Z.USUARIO='''+dblUsuario.Text+''' '
  Else XWHERE5:=' AND Z.USUARIO='''+dblUsuario.Text+''' ';

  if  rdgEnviados.ItemIndex = 2 then XWHERE6:=''
  Else
  If (Length(trim(XWHERE2))= 0)  and (Length(trim(XWHERE4))= 0) and (Length(trim(XWHERE5))= 0) Then
  begin
  if  rdgEnviados.ItemIndex = 0 then XWHERE6:=' where ENVIADO = ''NO ENVIADO'' ';
  if  rdgEnviados.ItemIndex = 1 then XWHERE6:=' where ENVIADO = ''ENVIADO'' ';
  end
  else
  begin
   if  rdgEnviados.ItemIndex = 0 then XWHERE6:=' AND ENVIADO = ''NO ENVIADO'' ';
   if  rdgEnviados.ItemIndex = 1 then XWHERE6:=' AND ENVIADO = ''ENVIADO'' ';
  end;

  xwhere:='((TO_DATE(A.PVSLFECBE) >= '''+dbtFecini.Text+''' AND TO_DATE(A.PVSLFECBE) <= '''+dbtFecfin.Text+''' AND  NVL(DIFERIDO, ''N'') = ''N'') OR '
         +' (TO_DATE(A.FECDIFLIQ) >= '''+dbtFecini.Text+''' AND TO_DATE(A.FECDIFLIQ) <= '''+dbtFecfin.Text+''' AND NVL(DIFERIDO, ''N'') = ''S'')) ';

  XSQL:='SELECT '' '' FLAG, ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,MAX(FAMAPENOM)FAMAPENOM ,SUM(NVL(PVSLMONTO, 0)) PVSLMONTO,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE, '
       +' MAX(ASUNTO)ASUNTO,MAX(SALUDO)SALUDO,MAX(MENSAJE)MENSAJE,MAX(DESPEDIDA)DESPEDIDA,MAX(FIRMA)FIRMA,MAX(ENVIADO)ESTADO, '
       +' MAX(USUARIO) USUARIO,MAX(USUENVIO) USUENVIO,MAX(FECENVIO) FECENVIO,MAX(USUREENVIO) USUREENVIO,MAX(FECREENVIO) FECREENVIO '
       +'   FROM (SELECT A.ASOID,A.ASOCODMOD,E.ASODNI,E.ASOAPENOM,b.PVSLBENNR,'
       +' ( CASE WHEN H.EMAILS IS NOT NULL THEN TRIM(H.EMAILS) ELSE  TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'')=''S'' THEN  /*E.ASOEMAIL*/ '
       +'  DB2ADMIN.sf_sio_contacto_correo(A.ASOID) '
       +'  ELSE '
//Inicio PRE_202106_HPC
       +' ( SELECT DISTINCT EMAILFAM FROM APO203 WHERE ASOID=A.ASOID AND  NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1) /* B.EMAILCOB */ END) END) EMAILS, '
       +'( SELECT FAMAPENOM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1 )  FAMAPENOM, '
//Fin PRE_202106_HPC
       +' ( CASE WHEN TRIM(H.ASUNTO)  IS NULL THEN F.ASUNTO_REMITENTE  ELSE H.ASUNTO  END) ASUNTO,'
       +' ( CASE WHEN TRIM(H.SALUDO) IS NULL THEN F.SALUDO_REMITENTE ELSE H.SALUDO END) SALUDO,'
       +' ( CASE WHEN TRIM(H.MENSAJE) IS NULL THEN F.MENSAJE_REMITENTE ELSE H.MENSAJE END) MENSAJE,'
       +' ( CASE WHEN TRIM(H.DESPEDIDA) IS NULL THEN F.DESPEDIDA_REMITENTE ELSE H.DESPEDIDA END) DESPEDIDA,'
       +' ( CASE WHEN TRIM(H.FIRMA) IS NULL THEN F.FIRMA_REMITENTE ELSE H.FIRMA END) FIRMA,'
       +'  B.PVSLMONTO, B.PVSLDNIBEN,b.PVSLTIPBE, G.BENEFDES,A.PVSLFECBE, B.NOMCOB , B.APEPATCOB ,B.APEMATCOB , F.CORREO_REMITENTE, F.NOMBRE_REMITENTE, F.ASUNTO_REMITENTE,B.USUARIO, '
       +' (CASE WHEN H.USUENVIO IS NOT NULL THEN ''ENVIADO'' ELSE ''NO ENVIADO'' END) ENVIADO, '
       +' H.USUENVIO,H.FECENVIO,H.USUREENVIO,H.FECREENVIO '
       +'FROM PVS306 A, PVS307 B, COB102  C, APO158 D, APO201  E, PRE_PAR_GENERALES F, '
       +'     TGE186  G, DB2ADMIN.PVS_ENV_LIQ_PDF H, PVS203 I '
       +'   WHERE ' + xwhere
       // +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'', ''04'') '
       +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') '
       +'      AND NVL(A.APROBADO,''X'') = ''S'''
       +'      AND A.PVSLBENNR = B.PVSLBENNR '
       +'      AND NVL(B.FLGVOUCHER, ''X'') = ''N'' '
       +'      AND ((NVL(B.PVSLMONTO, 0) > 0 AND (B.PVSLNOFC IS NOT NULL OR B.NROCHEQUE IS NOT NULL) AND B.PVSLNOFC = I.NOFID AND I.FLGDESOFI IS NOT NULL)'
       +'      OR NVL(B.PVSLMONTO, 0) = 0)'
       +'      AND B.AGENBCOID = C.AGENBCOID(+) '
       +'      AND C.DPTOID = D.DPTOID(+) '
       +'      AND A.ASOID = E.ASOID  '
       +       XWHERE3
       +'      AND G.CIAID=''02'' AND A.PVSLTIPBE=G.TIPBENEF '
       +'      AND H.ASOID(+) = A.ASOID AND H.PVSLBENNR(+) = A.PVSLBENNR ) Z '
       + XWHERE2 + XWHERE4 + XWHERE5 +XWHERE6
       +' GROUP BY ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,ASUNTO_REMITENTE,USUARIO '
       +' ORDER BY ASOAPENOM ';
  DM1.cdsDetLiq.Close;
  DM1.cdsDetLiq.DataRequest(XSQL);
  DM1.cdsDetLiq.Open;
  dbgenviapdf.DataSource := dm1.dsDetLiq;
  lblregistros.Caption := IntToStr(DM1.cdsDetLiq.RecordCount);
end;

procedure TFenviomasivoliq.FormActivate(Sender: TObject);
VAR XSQL:STRING;
begin
  XFILTRE:='N';
  XSQL:='SELECT DISTINCT B.USUARIO '
       +'FROM PVS306  A, PVS307  B '
       +'WHERE PVSLFECBE>=''01/01/2018'' AND A.PVSLBENNR=B.PVSLBENNR AND B.FLGVOUCHER=''N'' '
       +' UNION ALL '
       +' SELECT ''A TODOS'' USUARIO FROM DUAL '
       +' ORDER BY USUARIO ';
   DM1.cdsTRelacion.Close;
   DM1.cdsTRelacion.DataRequest(XSQL);
   DM1.cdsTRelacion.Open;
   dblUsuario.LookupTable := dm1.cdsTRelacion;
   dblUsuario.Text := 'A TODOS';

  XSQL:='Select TIPBENEF,BENEFDES from TGE186 WHERE TIPBENEF IN (''01'',''02'',''03'') '
       + ' UNION ALL '
       + ' Select ''00'',''TODOS'' from DUAL '
       + ' ORDER BY TIPBENEF ';
  DM1.cdsTipBenef.Close;
  DM1.cdsTipBenef.DataRequest(xsql);
  DM1.cdsTipBenef.Open;
  DBLTipoBeneficio.LookupTable := dm1.cdsTipBenef;
  DBLTipoBeneficio.Text:='00';
  rdgSaldos.ItemIndex   := 2;
  rdgEnviados.ItemIndex := 0;
  chkemail.Checked      := True;

  XSQL:='Select ''01/''||+substr(to_char(sysdate,''dd/mm/yyyy''),4,2)||''/''||substr(to_char(sysdate,''dd/mm/yyyy''),7,4) fechaini,to_char(sysdate,''dd/mm/yyyy'') fechafin  from dual ';
  DM1.cdsQry2.Close;
  DM1.cdsQry2.DataRequest(XSQL);
  DM1.cdsQry2.Open;
  dbtFecini.Date :=dm1.cdsQry2.fieldbyname('fechaini').AsDateTime;
  dbtFecfin.Date:=dm1.cdsQry2.fieldbyname('fechafin').AsDateTime;

  XSQL:='SELECT '' '' FLAG,'' ''ASOID,'' ''ASOCODMOD,'' ''ASODNI,'' ''ASOAPENOM,'' ''EMAILS,'' '' PVSLMONTO,'' ''PVSLBENNR,'' ''PVSLFECBE,'' ''PVSLTIPBE,'' ''BENEFDES,'' ''CORREO_REMITENTE,'' ''NOMBRE_REMITENTE,'' ''ASUNTO_REMITENTE,'' ''ESTADO,'' ''USUARIO, '
       +' '' '' USUENVIO, '' '' FECENVIO,'' '' USUREENVIO,'' ''FECREENVIO,'' ''FAMAPENOM '
       +'From Dual ';
  DM1.cdsDetLiq.Close;
  DM1.cdsDetLiq.DataRequest(XSQL);
  DM1.cdsDetLiq.Open;
  dbgenviapdf.DataSource := DM1.dsDetLiq;

  dbgenviapdf.Selected.clear;
  dbgenviapdf.ControlType.Add('FLAG;CheckBox;S;N');
  dbgenviapdf.Selected.Add('FLAG'#9'2'#9' ');
//dbgenviapdf.Selected.Add('ASOCODMOD'#9'10'#9'Cod.Modular'#9#9);
  dbgenviapdf.Selected.Add('ASOAPENOM'#9'35'#9'Apellidos y Nombres de Docente'#9#9);
  dbgenviapdf.Selected.Add('PVSLBENNR'#9'12'#9'Núm.Liquid.'#9#9);
  dbgenviapdf.Selected.Add('ASODNI'#9'08'#9'Dni'#9#9);
  dbgenviapdf.Selected.Add('EMAILS'#9'30'#9'Email'#9#9);
  dbgenviapdf.Selected.Add('BENEFDES'#9'20'#9'Tipo Liquid.'#9#9);
  dbgenviapdf.Selected.Add('USUARIO'#9'10'#9'Usuario'#9#9);
  dbgenviapdf.Selected.Add('PVSLMONTO'#9'13'#9'Importe'#9#9);
  dbgenviapdf.Selected.Add('ESTADO'#9'13'#9'Estado'#9#9);
  dbgenviapdf.Selected.Add('PVSLFECBE'#9'10'#9'Fec.Liqui'#9#9);
  dbgenviapdf.Selected.Add('USUENVIO'#9'10'#9'Usu.Envia'#9#9);
  dbgenviapdf.Selected.Add('FECENVIO'#9'10'#9'Fec.Envia'#9#9);
  dbgenviapdf.Selected.Add('USUREENVIO'#9'10'#9'Usu.Reenvia'#9#9);
  dbgenviapdf.Selected.Add('FECREENVIO'#9'10'#9'Fec.Reenvia'#9#9);
  dbgenviapdf.Selected.Add('FAMAPENOM'#9'30'#9'Familiar'#9#9);

  dbgenviapdf.DataSource := Dm1.dsDetLiq;


  XSQL := 'SELECT '' ''ASOID,'' ''ASOCODMOD,'' ''ASOAPENOM,'' ''SITCTA,'' ''ASONCTA FROM DUAL ';
  DM1.cdsAsociado .Close;
  DM1.cdsAsociado.DataRequest(xSQL);
  DM1.cdsAsociado.Open;

  dtgAsociado.Selected.clear;
  dtgAsociado.Selected.Add('ASOID'#9'10'#9'Cod.Derrama'#9#9);
  dtgAsociado.Selected.Add('ASOCODMOD'#9'10'#9'Cod.Mod.'#9#9);
  dtgAsociado.Selected.Add('ASOAPENOM'#9'50'#9'Aplellidos y Nombres'#9#9);
  dtgAsociado.Selected.Add('SITCTA'#9'04'#9'Sit.'#9#9);
  dtgAsociado.Selected.Add('ASONCTA'#9'15'#9'Cuenta'#9#9);
  dtgAsociado.DataSource := Dm1.dsAsociado;

end;

procedure TFenviomasivoliq.DBLTipoBeneficioChange(Sender: TObject);
begin
 If DM1.cdsTipBenef.Locate('TIPBENEF', DBLTipoBeneficio.Text, []) Then
      Begin
         edtdesbeneficio.Text := DM1.cdsTipBenef.FieldByName('BENEFDES').AsString;
      End
      Else
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         DBLTipoBeneficio.Text := '';
         edtdesbeneficio.Text := '';
         DBLTipoBeneficio.SetFocus;
      End;
 end;

procedure TFenviomasivoliq.ImprliqPDF;
Var
   xSql: String;
   xfcSalBen,sNombrePdf,sRuta,NombrePDF: String;
   PictureFoto: TPicture;
begin

//Datos de la cabecera de la liquidación
   xSql := 'SELECT '
   +'       A.ciaid, A.pvslbennr, A.pvsltipbe, A.pvslfecbe, A.asoid, A.asocodmod, A.asocodaux, A.pvslapnom_xx, A.pvsldni_xx, A.pvsldir_xx, A.pvsldpto_xx, A.pvslprov_xx, A.pvsldist_xx,'
   +'       A.pvslceed_xx, A.pvslcedp_xx, A.pvslcepr_xx, A.pvslcedi_xx, A.pvslupri_xx, A.pvsluprn_xx, A.pvslupai_xx, A.pvslupan_xx, A.pvslusei_xx, A.pvslusen_xx, A.pvslnres_xx, A.pvslfres_xx,'
   +'       A.pvslnces_xx, A.pvslfces_xx, A.pvslulap, A.pvsltaap, A.pvslnvou_xx, A.pvslestad, A.forpagoid_xx, A.bancoid_xx, A.pvslncta_xx, A.pvsexpnro, A.pvsldesnm_xx, A.pvsltben_xx, A.pvsltdev_xx,'
   +'       A.pvsltdsc_xx, A.pvslsald_xx, A.pvsltpre_xx, A.pvslsldp_xx, A.pvstinnc_xx, A.pvstpran_xx, A.pvslobs_xx, A.usuario, A.freg, A.hreg, A.pvslnofc_xx, A.pvsestliq, A.pvslfpago_xx, A.agenbcoid_xx,'
   +'       A.pvsltcre_xx, A.pvsfanul, A.pvsusuanul, A.pvsmotanul, A.cntanomm, A.tipocont, A.cntflag, A.pvslliqant_xx, A.pvscobaso, A.asoapenomdni, A.tipdoccod, A.asodocnum, A.useid, A.upagoid, A.uproid,'
   +'       A.asodir, A.zipid, A.asodeslab, A.asodirlab, A.asodstlabid, A.asoresnom, A.asofresnom, A.asorescese, A.asofrescese, A.pvsultapo_xx, A.asoncta, A.monliqben, A.mondes, A.mondev, A.monpag, A.asodni,'
   +'       A.asotelf1, A.codotrdocide, A.numotrdocide, A.autdesapo, A.fecautdesapo, A.pvstipret, A.numopeban, A.fecopeban, A.numbenori, A.diferido, A.fecdifliq, A.forsolben, A.flades, A.usudes, A.fecdes,'
   // Inicio: PRE_202211_HPC
   // Se añade campos APROBADO, USR_APRUE
   // +'       TO_CHAR(A.PVSLFECBE, ''DD/MM/YYYY'') PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL'
   +'       TO_CHAR(A.PVSLFECBE, ''DD/MM/YYYY'') PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
   // Fin: PRE_202211_HPC
   +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
   +' WHERE A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = '+QuotedStr('L')
   +'  AND A.PVSLBENNR = '+QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString)
   +'  AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+) ORDER BY A.PVSLFECBE DESC';
   DM1.cdsCabLiq.Close;
   DM1.cdsCabLiq.DataRequest(xSql);
   DM1.cdsCabLiq.Open;

   If DM1.cdsCabLiq.RecordCount=0 Then Exit ;

   If DM1.cdsCabLiq.FieldByName('FORSOLBEN').AsString = 'O' Then pploriexp.Caption := 'ORIGEN : OFICIO INTERNO';
   If DM1.cdsCabLiq.FieldByName('FORSOLBEN').AsString = 'S' Then pploriexp.Caption := 'ORIGEN : SOLICITUD DEL BENEFICIARIO';
   DM1.liquidacionbeneficio := 0;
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

   // Detalle de Devoluciones
   DM1.montoDevolucion := 0;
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

  // Detalle de Descuentos
   DM1.montoDescuento := 0;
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
   xfcSalBen := FloatToStrF((DM1.liquidacionbeneficio + DM1.montoDevolucion - DM1.montoDescuento), ffNumber, 10, 2);

  // Formas de Pago
   DM1.totalMontoFormadePago := 0;
   xSql := 'SELECT PVSLCONCE, PVSLMONTO, PVSLNOFC, NROCHEQUE, PVSLNVOU, PVSLDNIBEN, PVSNOMBRE, FORPAGOID FROM PVS307 WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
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
            DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString + '  [OFC:' + DM1.cdsQry.FieldByName('PVSLNOFC').AsString + ']'
         Else
            If DM1.cdsQry.FieldByName('NROCHEQUE').AsString <> '' Then
               DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString + '  [CHQ:' + DM1.cdsQry.FieldByName('NROCHEQUE').AsString + ']'
            Else
               DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      End
      Else DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString + '  [VOUCHER N° ' + DM1.cdsQry.FieldByName('PVSLNVOU').AsString + ']';
      DM1.cdsForPag.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsQry.FieldByName('PVSLDNIBEN').AsString;
      DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString := DM1.cdsQry.FieldByName('PVSNOMBRE').AsString;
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

  //Retenciones judiciales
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
  // Observaciones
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

   DM1.CargaFirmaJefe(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString);
   ppImage3.Picture.Assign(DM1.Jpg);
   pplchegen01.Picture.Assign(DM1.Jpg);
   pplotraforpag06.Picture.Assign(DM1.Jpg);
   ppImage5.Picture.Assign(DM1.Jpg);

   pprregotros.Visible        := True;
   pprregdepctacajmon.Visible := False;
   pprregcheger.Visible       := False;

   {
   xSql := 'SELECT * FROM APO201 WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
   }
   DM1.Carga_cdsAsociado(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   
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
   pplSalDis.Caption := xfcSalBen;
   pplliquidadopor.Caption := UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsCabLiq.FieldByName('USUARIO').AsString));
   pplimppor.Caption := 'IMPRESO POR : ' + UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.wUsuario));
   // Inicio: PRE_202211_HPC
   // Se coloca etiqueta de aprobado por en el reporte de liquidaciones de beneficios
   If Trim(DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString) <> '' Then
      pplaprobadopor.Caption := 'APROBADO POR: '+UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString));
   // Fin: PRE_202211_HPC      
    sNombrePdf:= 'LIQBEN'+DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
    sRuta:='D:\LIQ_PDF\';
    NombrePDF_LIQ:=sNombrePdf+'.pdf';
    try
      numarchivosimpresos:=numarchivosimpresos +1 ;
      pprImprimePrevio.ShowPrintDialog := False;
      pprImprimePrevio.AllowPrintToFile:= True;
      pprImprimePrevio.DeviceType      := 'PDFFile';
      pprImprimePrevio.TextFileName    := sRuta + NombrePDF_LIQ;
      pprImprimePrevio.Print;
      pprImprimePrevio.Stop;
    finally
      pprImprimePrevio.AllowPrintToFile:=False;
      pprImprimePrevio.DeviceType      :='Screen';
      pprImprimePrevio.TextFileName    :='';
      pprImprimePrevio.ShowPrintDialog :=True;
    End;
end;

procedure TFenviomasivoliq.BitBtn1Click(Sender: TObject);
VAR xsql:String;
    mcuentas:Integer;
begin

  If MessageDlg('¿Seguro(a) de enviar emails marcados?', mtConfirmation, [mbNo,mbYes], 0) = mrNo Then Exit;

  DM1.cdsDetLiq.First;
  mcuentas:=0;
  While Not DM1.cdsDetLiq.Eof Do
  Begin
    If DM1.cdsDetLiq.FieldByName('FLAG').AsString ='S' then
    Begin
       mcuentas:=mcuentas+1;
       numarchivosimpresos := 0;
       NombrePDF_CAR := '';
       NombrePDF_LIQ := '';
     //Genera PDF
       ImprliqPDF;
       RepcaraboPDF;
     //Insert registro
       GuardaregistroPDF;
     //Envia email
       EnviaEmailPDF;
    End;
    DM1.cdsDetLiq.Next;
  end;

  If mcuentas=0 Then
  begin
    ShowMessage('No existe ningún registro marcado para enviar emails');
    exit;
  end;
  ShowMessage('Se envió los Emails con exito');

end;


procedure TFenviomasivoliq.RepcaraboPDF;
Var
   xSql,sNombrePdf,sRuta: String;
Begin

  //Creditos
  xSql := 'SELECT A.CREDID, A.CRECUOTA, A.CREAMORT, A.CREINTERES, A.MONCOBDESGRAV, A.CREFLAT, A.CREMTOCOB, B.CREFVEN, B.CREFVENINI'
       +  ', NVL(A.INT_FIN_PAG_IP,0) INT_FIN_PAG_IP, NVL(A.CREINTERES,0)-NVL(A.INT_FIN_PAG_IP,0) INT_COMP '
       + '  FROM CRE310 A, CRE302 B '
       + ' WHERE A.ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
       + '   AND A.CREDOCPAG = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND A.CREESTID NOT IN (''04'', ''13'')'
       + '   AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID AND A.CRECUOTA = B.CRECUOTA'
       + ' ORDER BY A.CREDID, A.CRECUOTA';
   DM1.cdsQry20.Close;
   DM1.cdsQry20.DataRequest(xSql);
   DM1.cdsQry20.Open;

  // Descuentos por aplicaciones de CCI
   xSql:='select A.CODAPLICA, A.CREDID, A.MONAPL, A.PERAPL, B.FECOPERA, B.NUMOPERA'
        + ' FROM COB_APLI_CCI_DET A, COB_APLI_CCI_CAB B'
        +' WHERE NUMLIQBEN=' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
        +  ' AND A.CODAPLICA=B.CODAPLICA '
        +' ORDER BY A.CREDID';
   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;

  //Nivelaciones
   xSql := 'SELECT TRANSANO, B.MESDESL, TRANSMTO '
      + '  FROM APO301 A, TGE181 B '
      + ' WHERE ASOID = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      + '   AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + '   AND A.TRANSMES = B.MESIDR ORDER BY TRANSANO, TRANSMES';
   DM1.cdsQry21.Close;
   DM1.cdsQry21.DataRequest(xSql);
   DM1.cdsQry21.Open;
  //Devoluciones
   xSql := 'SELECT APOANO, B.MESDESL, DEVMTO '
      + '  FROM APO305 A, TGE181 B '
      + ' WHERE ASOID     = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      + '   AND TRANSNOPE = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + '   AND A.APOMES  = B.MESIDR '
      + '   AND USUANU    IS NULL ORDER BY APOANO, APOMES';
   DM1.cdsQry22.Close;
   DM1.cdsQry22.DataRequest(xSql);
   DM1.cdsQry22.Open;
   // Se añade en el reporte de abonos y cargos cobrados por beneficios los cobros realizados al fondo solidario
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
      numarchivosimpresos:=numarchivosimpresos+1;
      sNombrePdf:= 'ABONO_CARGO_'+DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
      sRuta:='D:\LIQ_PDF\';
      NombrePDF_CAR:=sNombrePdf+'.pdf';
      try
        pprdesdev.ShowPrintDialog := False;
        pprdesdev.AllowPrintToFile:= True;
        pprdesdev.DeviceType      := 'PDFFile';
        pprdesdev.TextFileName    := sRuta + NombrePDF_CAR;
        pprdesdev.Print;
        pprdesdev.Stop;
      finally
        pprdesdev.AllowPrintToFile:=False;
        pprdesdev.DeviceType      :='Screen';
        pprdesdev.TextFileName    :='';
        pprdesdev.ShowPrintDialog :=True;
      End;
   End;


end;

procedure TFenviomasivoliq.EnviaEmailPDF;

var
   smtp: TIdSMTP;
   mail: TIdMessage;
   XSQL : sTRING;
 begin
 
   xsql:='SELECT * FROM DB2ADMIN.PVS_ENV_LIQ_PDF WHERE  ASOID='''+DM1.cdsDetLiq.FieldByName('ASOID').AsString+''' AND  EMAILS IS NOT NULL '; //( USUENVIO IS NULL OR USUREENVIO IS NULL) AND
   DM1.cdsExpLiq .Close;
   DM1.cdsExpLiq.DataRequest(XSQL);
   DM1.cdsExpLiq.Open;

  If DM1.cdsExpLiq.RecordCount>0 then
  Begin

   While NOT DM1.cdsExpLiq.Eof DO
   BEGIN
     smtp := TIdSMTP.Create(Self);
     mail := TIdMessage.Create(Self);

     with smtp do
     begin
//Inicio PRE_202205_HPC
    // Port := 25;
    // Host := 'DEMAMAIL01.DERRAMA.ORG.PE';
       Port := DM1.sPort;
       Host := DM1.sHost;
//Final PRE_202205_HPC
       Username := '';
       Password := '';
     end;

     with mail do
     begin
       Recipients.Add;
       //Destino
       Recipients[0].Name    := DM1.cdsExpLiq.FieldByName('ASOAPENOM').AsString;
       Recipients[0].Address := DM1.cdsExpLiq.FieldByName('EMAILS').AsString;

       From.Name    := DM1.cdsExpLiq.FieldByName('NOMBRE_REMITENTE').AsString;
       From.Address := DM1.cdsExpLiq.FieldByName('CORREO_REMITENTE').AsString;
       Subject      := Trim(DM1.cdsExpLiq.FieldByName('ASUNTO').AsString)+' '+trim(DM1.cdsExpLiq.FieldByName('ASOAPENOM').AsString);
       Body.Text    := TRIM(DM1.cdsExpLiq.FieldByName('SALUDO').AsString)+CHR(13)+CHR(13)+
                       TRIM(DM1.cdsExpLiq.FieldByName('MENSAJE').AsString)+CHR(13)+CHR(13)+
                       TRIM(DM1.cdsExpLiq.FieldByName('DESPEDIDA').AsString)+CHR(13)+CHR(13)+
                       TRIM(DM1.cdsExpLiq.FieldByName('FIRMA').AsString);
     end;
     If Length(trim(DM1.cdsExpLiq.FieldByName('ARCHPDF_LIQ').AsString))>0 Then
     TIdAttachment.Create(mail.MessageParts, 'D:\LIQ_PDF\'+DM1.cdsExpLiq.FieldByName('ARCHPDF_LIQ').AsString );
     If Length(trim(DM1.cdsExpLiq.FieldByName('ARCHPDF_CAR').AsString))>0 Then
     TIdAttachment.Create(mail.MessageParts, 'D:\LIQ_PDF\'+DM1.cdsExpLiq.FieldByName('ARCHPDF_CAR').AsString );
     smtp.Connect(30000);
     try
       try
         smtp.Send(mail);
       except
         on E: Exception do
           ShowMessage(E.Message);
       end;
     finally
       if smtp.Connected then
         smtp.Disconnect;
     end;
     mail.Free;
     smtp.Free;

    //Actualiza envio 
    If Length(Trim(DM1.cdsExpLiq.FieldByName('USUENVIO').AsString))=0 Then
     xsql:=' Update DB2ADMIN.PVS_ENV_LIQ_PDF '
           +'   Set USUENVIO='''+DM1.wUsuario+''',FECENVIO=SYSDATE '
           +' where    ASOID='''+DM1.cdsExpLiq.Fieldbyname('ASOID').AsString+''' '
           +'   And PVSLBENNR='''+DM1.cdsExpLiq.Fieldbyname('PVSLBENNR').AsString+''' '
     Else
      xsql:=' Update DB2ADMIN.PVS_ENV_LIQ_PDF '
           +'   Set USUREENVIO='''+DM1.wUsuario+''',FECREENVIO=SYSDATE '
           +' where    ASOID='''+DM1.cdsExpLiq.Fieldbyname('ASOID').AsString+''' '
           +'   And PVSLBENNR='''+DM1.cdsExpLiq.Fieldbyname('PVSLBENNR').AsString+''' ';
      DM1.DCOM1.AppServer.EjecutaSql(XSQL);

      DM1.cdsExpLiq.Next;

   END;
 end;

end;



procedure TFenviomasivoliq.BitBuscarClick(Sender: TObject);
begin
   pnlSeleccion.Visible := True;
   pnlSeleccion.Top := 144;
   pnlSeleccion.Left := 38;
//   grbAsociados.Enabled := False;
   rbtApeNomClick(SELF);
end;

procedure TFenviomasivoliq.rbtApeNomClick(Sender: TObject);
begin
   edtBuscar.Text := '';
   Dm1.cdsAsociado.EmptyDataSet;
   gbbuscar.Width := 430;
   gbbuscar.Height := 40;
   edtBuscar.Width := 407;
   edtBuscar.Height := 28;
   GbAsociados.Caption := 'Buscar Por ' + rbtApeNom.Caption;
   edtBuscar.SetFocus;
end;

procedure TFenviomasivoliq.rbtDniClick(Sender: TObject);
begin
   edtBuscar.Text := '';
   Dm1.cdsAsociado.EmptyDataSet;
   gbbuscar.Width := 137;
   gbbuscar.Height := 40;
   edtBuscar.Width := 114;
   edtBuscar.Height := 24;
   GbAsociados.Caption := 'Buscar Por ' + rbtDni.Caption;
   edtBuscar.SetFocus;
end;

procedure TFenviomasivoliq.rbtCuentaClick(Sender: TObject);
begin
   edtBuscar.Text := '';
   Dm1.cdsAsociado.EmptyDataSet;
   gbbuscar.Width := 137;
   gbbuscar.Height := 40;
   edtBuscar.Width := 114;
   edtBuscar.Height := 24;
   GbAsociados.Caption := 'Buscar Por ' + rbtCuenta.Caption;
   edtBuscar.SetFocus;
end;

procedure TFenviomasivoliq.rbtCodModClick(Sender: TObject);
begin
   edtBuscar.Text := '';
   Dm1.cdsAsociado.EmptyDataSet;
   gbbuscar.Width := 137;
   gbbuscar.Height := 40;
   edtBuscar.Width := 114;
   edtBuscar.Height := 24;
   GbAsociados.Caption := 'Buscar Por ' + rbtCodMod.Caption;
   edtBuscar.SetFocus;
end;

procedure TFenviomasivoliq.BitMostrarClick(Sender: TObject);
Var
   xSQL: String;
Begin
   If Length(Trim(edtBuscar.Text)) > 0 Then
   Begin
      If rbtApeNom.Checked Then
         xSQL := 'SELECT ASOID, ASOCODMOD, ASOAPENOM, SITCTA, ASONCTA,ASOTIPID,UPROID,UPAGOID, '
                +'       USEID,ASODNI,DPTOID,ASOCODPAGO '
                +'FROM APO201 '
                +'WHERE ASOAPENOMDNI LIKE ' + QuotedStr(Trim(edtBuscar.Text) + '%');
      If rbtDni.Checked Then
         xSQL := 'SELECT ASOID, ASOCODMOD, ASOAPENOM, SITCTA, ASONCTA,ASOTIPID,UPROID,UPAGOID, '
                +'       USEID,ASODNI,DPTOID,ASOCODPAGO '
                +'FROM APO201  '
                +'WHERE ASODNI LIKE ' + QuotedStr(Trim(edtBuscar.Text) + '%');
      If rbtCuenta.Checked Then
         xSQL := 'SELECT ASOID, ASOCODMOD, ASOAPENOM, SITCTA, ASONCTA,ASOTIPID,UPROID,UPAGOID, '
                +'       USEID,ASODNI,DPTOID,ASOCODPAGO '
                +'FROM APO201 '
                +'WHERE ASONCTA LIKE ' + QuotedStr(Trim(edtBuscar.Text) + '%');
      If rbtCodMod.Checked Then
         xSQL := 'SELECT ASOID, ASOCODMOD, ASOAPENOM, SITCTA, ASONCTA,ASOTIPID,UPROID,UPAGOID, '
                +'       USEID,ASODNI,DPTOID,ASOCODPAGO '
                + 'FROM APO201 '
                + 'WHERE ASOCODMOD LIKE ' + QuotedStr(Trim(edtBuscar.Text) + '%');
      DM1.cdsAsociado.Close;
      DM1.cdsAsociado.DataRequest(xSQL);
      DM1.cdsAsociado.Open;
   End
   Else
   Begin
      MessageDlg('Debe ingresar un criterio para la búsqueda', mtError, [mbOk], 0);
      edtBuscar.SetFocus;
   End;

end;

procedure TFenviomasivoliq.Button1Click(Sender: TObject);
begin
   pnlSeleccion.Visible := False;
   pnlSeleccion.Top := 449;
   pnlSeleccion.Left := 8;
   grbAsociados.Enabled := True;
end;

procedure TFenviomasivoliq.Button2Click(Sender: TObject);
begin
pnlCorreo.Visible:=False;
end;

procedure TFenviomasivoliq.dbgenviapdfDblClick(Sender: TObject);
begin
  edtemail.Text     := DM1.cdsDetLiq.FieldByname('EMAILS').AsString;
  MemAsunto.Text    := TRIM(DM1.cdsDetLiq.FieldByname('ASUNTO').AsString);
  MemSaludo.Text    := DM1.cdsDetLiq.FieldByname('SALUDO').AsString;
  MemMensaje.Text   := DM1.cdsDetLiq.FieldByname('MENSAJE').AsString;
  MemDespedida.Text := DM1.cdsDetLiq.FieldByname('DESPEDIDA').AsString;
  MemFirma.Text     := DM1.cdsDetLiq.FieldByname('FIRMA').AsString;

  pnlCorreo.Top := 0;
  pnlCorreo.Left := 96;
  pnlCorreo.Visible := True;
end;

procedure TFenviomasivoliq.BitBtn3Click(Sender: TObject);
begin
 DM1.cdsDetLiq.Edit;
 DM1.cdsDetLiq.FieldByname('EMAILS').AsString    := edtemail.text;
 DM1.cdsDetLiq.FieldByname('ASUNTO').AsString    := MemAsunto.Text;
 DM1.cdsDetLiq.FieldByname('SALUDO').AsString    := MemSaludo.text;
 DM1.cdsDetLiq.FieldByname('MENSAJE').AsString   := MemMensaje.text;
 DM1.cdsDetLiq.FieldByname('DESPEDIDA').AsString := MemDespedida.text;
 DM1.cdsDetLiq.FieldByname('FIRMA').AsString     := MemFirma.text;
 DM1.cdsDetLiq.Post;
 dbgenviapdf.Refresh;
 ShowMessage('Se actualizó la información');
end;

procedure TFenviomasivoliq.GuardaregistroPDF;
VAR XSQL:String;
begin

   If numarchivosimpresos >0 Then
   Begin
      XSQL:='SELECT ASOID,PVSLBENNR FROM DB2ADMIN.PVS_ENV_LIQ_PDF  WHERE ASOID='''+DM1.cdsDetLiq.FieldByName('ASOID').AsString+''' '
           +' AND PVSLBENNR='''+DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString+''' ';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(XSQL);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount=0 Then
     XSQL:='Insert into DB2ADMIN.PVS_ENV_LIQ_PDF(ASOID,ASOCODMOD,ASODNI,ASOAPENOM,PVSLBENNR,EMAILS,PVSLFECBE,PVSLTIPBE,BENEFDES,ASUNTO,SALUDO,MENSAJE,'
           +'DESPEDIDA,FIRMA,CORREO_REMITENTE,NOMBRE_REMITENTE,ARCHPDF_LIQ,ARCHPDF_CAR) '
           +'VALUES( '
           +QuotedStr(DM1.cdsDetLiq.FieldByName('ASOID').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('ASOCODMOD').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('ASODNI').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('ASOAPENOM').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('EMAILS').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLFECBE').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLTIPBE').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('BENEFDES').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('ASUNTO').AsString)+','
           +QuotedStr(trim(DM1.cdsDetLiq.FieldByName('SALUDO').AsString))+','
           +QuotedStr(trim(DM1.cdsDetLiq.FieldByName('MENSAJE').AsString))+','
           +QuotedStr(trim(DM1.cdsDetLiq.FieldByName('DESPEDIDA').AsString))+','
           +QuotedStr(trim(DM1.cdsDetLiq.FieldByName('FIRMA').AsString))+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('CORREO_REMITENTE').AsString)+','
           +QuotedStr(DM1.cdsDetLiq.FieldByName('NOMBRE_REMITENTE').AsString)+','
           +QuotedStr(NombrePDF_LIQ)+','
           +QuotedStr(NombrePDF_CAR)+')'
      Else
        XSQL:='UPDATE DB2ADMIN.PVS_ENV_LIQ_PDF SET '
             +' EMAILS='+QuotedStr(DM1.cdsDetLiq.FieldByName('EMAILS').AsString)+','
             +' PVSLFECBE='+QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLFECBE').AsString)+','
             +' PVSLTIPBE='+QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLTIPBE').AsString)+','
             +' BENEFDES='+QuotedStr(DM1.cdsDetLiq.FieldByName('BENEFDES').AsString)+','
             +' ASUNTO='+QuotedStr(DM1.cdsDetLiq.FieldByName('ASUNTO').AsString)+','
             +' SALUDO='+QuotedStr(trim(DM1.cdsDetLiq.FieldByName('SALUDO').AsString))+','
             +' MENSAJE='+QuotedStr(trim(DM1.cdsDetLiq.FieldByName('MENSAJE').AsString))+','
             +' DESPEDIDA='+QuotedStr(trim(DM1.cdsDetLiq.FieldByName('DESPEDIDA').AsString))+','
             +' FIRMA='+QuotedStr(trim(DM1.cdsDetLiq.FieldByName('FIRMA').AsString))+','
             +' CORREO_REMITENTE='+QuotedStr(DM1.cdsDetLiq.FieldByName('CORREO_REMITENTE').AsString)+','
             +' NOMBRE_REMITENTE='+QuotedStr(DM1.cdsDetLiq.FieldByName('NOMBRE_REMITENTE').AsString)+','
             +' ARCHPDF_LIQ='+QuotedStr(NombrePDF_LIQ)+','
             +' ARCHPDF_CAR='+QuotedStr(NombrePDF_CAR)+' '
             +' WHERE ASOID='''+DM1.cdsDetLiq.FieldByName('ASOID').AsString+''' '
             +' AND PVSLBENNR='''+DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString+''' ';

       DM1.DCOM1.AppServer.EjecutaSql(XSQL);
   End;
end;

procedure TFenviomasivoliq.dtgAsociadoDblClick(Sender: TObject);
VAR XSQL:String;
begin
  XSQL:='SELECT '' '' FLAG, ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,MAX(FAMAPENOM)FAMAPENOM,SUM(NVL(PVSLMONTO, 0)) PVSLMONTO,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,'
       +' MAX(ASUNTO)ASUNTO,MAX(SALUDO)SALUDO,MAX(MENSAJE)MENSAJE,MAX(DESPEDIDA)DESPEDIDA,MAX(FIRMA)FIRMA,MAX(ENVIADO)ESTADO, '
       +' USUARIO,MAX(USUENVIO) USUENVIO,MAX(FECENVIO) FECENVIO,MAX(USUREENVIO) USUREENVIO,MAX(FECREENVIO) FECREENVIO '
       +'   FROM (SELECT A.ASOID,A.ASOCODMOD,E.ASODNI,E.ASOAPENOM,b.PVSLBENNR,'
       +' ( CASE WHEN H.EMAILS IS NOT NULL THEN TRIM(H.EMAILS) ELSE  TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'')=''S'' THEN /* E.ASOEMAIL */ '
       +' DB2ADMIN.sf_sio_contacto_correo(A.ASOID) '
       +' ELSE '
//Inicio PRE_202106_HPC
       +' ( SELECT DISTINCT EMAILFAM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1) /* B.EMAILCOB */ END) END) EMAILS, '
       +'( SELECT FAMAPENOM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1 )  FAMAPENOM, '
//Fin PRE_202106_HPC
       +' ( CASE WHEN TRIM(H.ASUNTO)  IS NULL THEN F.ASUNTO_REMITENTE  ELSE H.ASUNTO  END) ASUNTO,'
       +' ( CASE WHEN TRIM(H.SALUDO) IS NULL THEN F.SALUDO_REMITENTE ELSE H.SALUDO END) SALUDO,'
       +' ( CASE WHEN TRIM(H.MENSAJE) IS NULL THEN F.MENSAJE_REMITENTE ELSE H.MENSAJE END) MENSAJE,'
       +' ( CASE WHEN TRIM(H.DESPEDIDA) IS NULL THEN F.DESPEDIDA_REMITENTE ELSE H.DESPEDIDA END) DESPEDIDA,'
       +' ( CASE WHEN TRIM(H.FIRMA) IS NULL THEN F.FIRMA_REMITENTE ELSE H.FIRMA END) FIRMA,'
       +'  B.PVSLMONTO, B.PVSLDNIBEN,b.PVSLTIPBE, G.BENEFDES,A.PVSLFECBE, B.NOMCOB , B.APEPATCOB ,B.APEMATCOB , F.CORREO_REMITENTE, F.NOMBRE_REMITENTE, F.ASUNTO_REMITENTE,B.USUARIO, '
       +' (CASE WHEN H.USUENVIO IS NOT NULL THEN ''ENVIADO'' ELSE ''NO ENVIADO'' END) ENVIADO , '
       +' H.USUENVIO,H.FECENVIO,H.USUREENVIO,H.FECREENVIO '
       +'FROM PVS306  A, PVS307  B, COB102  C, APO158  D, APO201  E, PRE_PAR_GENERALES F, '
       +'     TGE186  G, DB2ADMIN.PVS_ENV_LIQ_PDF H, PVS203 I '
       +'   WHERE A.ASOID='''+DM1.cdsAsociado.fieldbyname('ASOID').AsString+''' '
       // +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'', ''04'') '
       +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') '

       +' AND NVL(A.APROBADO,''X'') = ''S'''
       +'      AND A.PVSLBENNR = B.PVSLBENNR '
       +'      AND NVL(B.FLGVOUCHER, ''X'') = ''N'' '
       +'      AND ((NVL(B.PVSLMONTO, 0) > 0 AND (B.PVSLNOFC IS NOT NULL OR B.NROCHEQUE IS NOT NULL) AND B.PVSLNOFC = I.NOFID AND I.FLGDESOFI IS NOT NULL)'
       +'      OR NVL(B.PVSLMONTO, 0) = 0)'
       +'      AND B.AGENBCOID = C.AGENBCOID(+) '
       +'      AND C.DPTOID = D.DPTOID(+) '
       +'      AND A.ASOID = E.ASOID  '
       +'      AND G.CIAID=''02'' AND A.PVSLTIPBE=G.TIPBENEF '
       +'      AND H.ASOID(+) = A.ASOID AND H.PVSLBENNR(+) = A.PVSLBENNR ) Z '
       +' GROUP BY ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,ASUNTO_REMITENTE,USUARIO '
       +' ORDER BY ASOAPENOM ';       
  DM1.cdsDetLiq.Close;
  DM1.cdsDetLiq.DataRequest(XSQL);
  DM1.cdsDetLiq.Open;
  dbgenviapdf.DataSource := dm1.dsDetLiq;
  dbgenviapdf.Refresh;
  lblregistros.Caption := IntToStr(DM1.cdsDetLiq.RecordCount);
  
  If DM1.cdsDetLiq.RecordCount=0 then
  Begin
    ShowMessage('No existe infomación para mostrar');
    EdtCodMod.Text := '';
    EdtNomGen.Text := '';
    exit;
  End;
  EdtCodMod.Text := DM1.cdsDetLiq.FieldByname('ASOCODMOD').AsString;
  edtNomGen.Text := DM1.cdsAsociado.fieldbyname('ASOAPENOM').AsString;
  pnlSeleccion.Visible := fALSE;

end;

function TFenviomasivoliq.reemplazarTexto(cadena, textoAReemplazar,textoNuevo: string): string;
var
  aPos : Integer;
begin
  aPos := Pos(textoAReemplazar, Cadena);
  ShowMessage(IntToStr(Pos(textoAReemplazar, Cadena)));
  Result := '';
  while (aPos <> 0) do begin
    Result := Result + Copy(Cadena, 1, aPos - 1) + textoNuevo;
    Delete(Cadena, 1, aPos + Length(textoAReemplazar) - 1);
    aPos := Pos(textoAReemplazar, Cadena);
  end;
  Result := Result + Cadena;
end;

procedure TFenviomasivoliq.btncerrarClick(Sender: TObject);
begin
close;
end;

procedure TFenviomasivoliq.BitBtn2Click(Sender: TObject);
VAR xsql:String;
begin
  If MessageDlg('¿Seguro(a) de enviar emails masivos?', mtConfirmation, [mbNo,mbYes], 0) = mrNo Then Exit;
  DM1.cdsDetLiq.First;
  While Not DM1.cdsDetLiq.Eof Do
  Begin
       numarchivosimpresos := 0;
       NombrePDF_CAR := '';
       NombrePDF_LIQ := '';
     //Genera PDF
       ImprliqPDF;
       RepcaraboPDF;
     //Insert registro
       GuardaregistroPDF;
     //Envia email
       EnviaEmailPDF;
    DM1.cdsDetLiq.Next;
  end;
  ShowMessage('Se envió los Emails con exito');
end;

procedure TFenviomasivoliq.dbgenviapdfCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);

begin
     If  TRIM(DM1.cdsDetLiq.FieldByName('ESTADO').AsString)='ENVIADO'  Then
  Begin
    AFont.Color :=  clBlack;
    ABrush.Color := $00C1FFFF;
  End;
end;

procedure TFenviomasivoliq.BitBtn5Click(Sender: TObject);
VAR XSQL:String ;
begin
  If XFILTRE='N' Then
  Begin
    ShowMessage('Primero debe digitar los parámetros del filtro');
    Exit;
  End;

If Length(trim(EdtCodMod.Text))=0 Then
begin
  XSQL:='SELECT  ASODNI,ASOAPENOM,EMAILS,MAX(FAMAPENOM)FAMAPENOM,SUM(NVL(PVSLMONTO, 0)) PVSLMONTO,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE, '
       +' MAX(ENVIADO)ESTADO, USUARIO,MAX(USUENVIO) USUENVIO,MAX(FECENVIO) FECENVIO,MAX(USUREENVIO) USUREENVIO,MAX(FECREENVIO) FECREENVIO '
       +'   FROM (SELECT A.ASOID,A.ASOCODMOD,E.ASODNI,E.ASOAPENOM,b.PVSLBENNR,'
       +' ( CASE WHEN H.EMAILS IS NOT NULL THEN TRIM(H.EMAILS) ELSE '
       +'        TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'')=''S'' THEN /*E.ASOEMAIL*/ DB2ADMIN.sf_sio_contacto_correo(A.ASOID) ELSE '
//Inicio PRE_202106_HPC
       +'              (SELECT DISTINCT EMAILFAM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1) /* B.EMAILCOB */ END) END) EMAILS, '
       +'( SELECT FAMAPENOM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1 )  FAMAPENOM, '
//Fin PRE_202106_HPC
       +' ( CASE WHEN TRIM(H.ASUNTO)  IS NULL THEN F.ASUNTO_REMITENTE  ELSE H.ASUNTO  END) ASUNTO,'
       +' ( CASE WHEN TRIM(H.SALUDO) IS NULL THEN F.SALUDO_REMITENTE ELSE H.SALUDO END) SALUDO,'
       +' ( CASE WHEN TRIM(H.MENSAJE) IS NULL THEN F.MENSAJE_REMITENTE ELSE H.MENSAJE END) MENSAJE,'
       +' ( CASE WHEN TRIM(H.DESPEDIDA) IS NULL THEN F.DESPEDIDA_REMITENTE ELSE H.DESPEDIDA END) DESPEDIDA,'
       +' ( CASE WHEN TRIM(H.FIRMA) IS NULL THEN F.FIRMA_REMITENTE ELSE H.FIRMA END) FIRMA,'
       +'  B.PVSLMONTO, B.PVSLDNIBEN,b.PVSLTIPBE, G.BENEFDES,A.PVSLFECBE, B.NOMCOB , B.APEPATCOB ,B.APEMATCOB , F.CORREO_REMITENTE, F.NOMBRE_REMITENTE, F.ASUNTO_REMITENTE,B.USUARIO, '
       +' (CASE WHEN H.USUENVIO IS NOT NULL THEN ''ENVIADO'' ELSE ''NO ENVIADO'' END) ENVIADO, '
       +'  H.USUENVIO,H.FECENVIO,H.USUREENVIO,H.FECREENVIO '
       +'FROM PVS306 A, PVS307  B, COB102  C, APO158  D, APO201  E, PRE_PAR_GENERALES F, '
       +'     TGE186  G, DB2ADMIN.PVS_ENV_LIQ_PDF H, PVS203 I '
       +'   WHERE ' + xwhere
       // +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'', ''04'') '
       +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') '

       +'      AND NVL(A.APROBADO,''X'') = ''S'''
       +'      AND A.PVSLBENNR = B.PVSLBENNR '
       +'      AND NVL(B.FLGVOUCHER, ''X'') = ''N'' '
       +'      AND ((NVL(B.PVSLMONTO, 0) > 0 AND (B.PVSLNOFC IS NOT NULL OR B.NROCHEQUE IS NOT NULL) AND B.PVSLNOFC = I.NOFID AND I.FLGDESOFI IS NOT NULL)'
       +'      OR NVL(B.PVSLMONTO, 0) = 0)'
       +'      AND B.AGENBCOID = C.AGENBCOID(+) '
       +'      AND C.DPTOID = D.DPTOID(+) '
       +'      AND A.ASOID = E.ASOID  '
       +       XWHERE3
       +'      AND G.CIAID=''02'' AND A.PVSLTIPBE=G.TIPBENEF '
       +'      AND H.ASOID(+) = A.ASOID AND H.PVSLBENNR(+) = A.PVSLBENNR ) Z '
       + XWHERE2 + XWHERE4 + XWHERE5 +XWHERE6
       +' GROUP BY ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,ASUNTO_REMITENTE,USUARIO '
       +' ORDER BY ASOAPENOM ';
End
Else
Begin
  If DM1.cdsAsociado.RecordCount>0 Then
  XSQL:='SELECT  ASODNI,ASOAPENOM,EMAILS,MAX(FAMAPENOM)FAMAPENOM,SUM(NVL(PVSLMONTO, 0)) PVSLMONTO,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE, '
       +' MAX(ENVIADO)ESTADO, USUARIO,MAX(USUENVIO) USUENVIO,MAX(FECENVIO) FECENVIO,MAX(USUREENVIO) USUREENVIO,MAX(FECREENVIO) FECREENVIO '
       +'   FROM (SELECT A.ASOID,A.ASOCODMOD,E.ASODNI,E.ASOAPENOM,b.PVSLBENNR,'
       +' ( CASE WHEN H.EMAILS IS NOT NULL THEN TRIM(H.EMAILS) ELSE '
       +'        TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'')=''S'' THEN /*E.ASOEMAIL*/ DB2ADMIN.sf_sio_contacto_correo(A.ASOID) ELSE '
//Inicio PRE_202106_HPC
       +'              (SELECT DISTINCT EMAILFAM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1) /* B.EMAILCOB */ END) END) EMAILS, '
       +'( SELECT FAMAPENOM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND ROWNUM=1 )  FAMAPENOM, '
//Fin PRE_202106_HPC
       +' ( CASE WHEN TRIM(H.ASUNTO)  IS NULL THEN F.ASUNTO_REMITENTE  ELSE H.ASUNTO  END) ASUNTO,'
       +' ( CASE WHEN TRIM(H.SALUDO) IS NULL THEN F.SALUDO_REMITENTE ELSE H.SALUDO END) SALUDO,'
       +' ( CASE WHEN TRIM(H.MENSAJE) IS NULL THEN F.MENSAJE_REMITENTE ELSE H.MENSAJE END) MENSAJE,'
       +' ( CASE WHEN TRIM(H.DESPEDIDA) IS NULL THEN F.DESPEDIDA_REMITENTE ELSE H.DESPEDIDA END) DESPEDIDA,'
       +' ( CASE WHEN TRIM(H.FIRMA) IS NULL THEN F.FIRMA_REMITENTE ELSE H.FIRMA END) FIRMA,'
       +'  B.PVSLMONTO, B.PVSLDNIBEN,b.PVSLTIPBE, G.BENEFDES,A.PVSLFECBE, B.NOMCOB , B.APEPATCOB ,B.APEMATCOB , F.CORREO_REMITENTE, F.NOMBRE_REMITENTE, F.ASUNTO_REMITENTE,B.USUARIO, '
       +' (CASE WHEN H.USUENVIO IS NOT NULL THEN ''ENVIADO'' ELSE ''NO ENVIADO'' END) ENVIADO, '
       +'  H.USUENVIO,H.FECENVIO,H.USUREENVIO,H.FECREENVIO '
       +'FROM PVS306  A, PVS307  B, COB102  C, APO158  D, APO201  E, PRE_PAR_GENERALES F, '
       +'     TGE186  G, DB2ADMIN.PVS_ENV_LIQ_PDF H, PVS203 I '
       +'   WHERE A.ASOID='''+DM1.cdsAsociado.fieldbyname('ASOID').AsString+''' '
       //+'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'', ''04'') '
       +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') '

       +'      AND NVL(A.APROBADO,''X'') = ''S'''
       +'      AND A.PVSLBENNR = B.PVSLBENNR '
       +'      AND NVL(B.FLGVOUCHER, ''X'') = ''N'' '
       +'      AND ((NVL(B.PVSLMONTO, 0) > 0 AND (B.PVSLNOFC IS NOT NULL OR B.NROCHEQUE IS NOT NULL) AND B.PVSLNOFC = I.NOFID AND I.FLGDESOFI IS NOT NULL)'
       +'      OR NVL(B.PVSLMONTO, 0) = 0)'
       +'      AND B.AGENBCOID = C.AGENBCOID(+) '
       +'      AND C.DPTOID = D.DPTOID(+) '
       +'      AND A.ASOID = E.ASOID  '
       +'      AND G.CIAID=''02'' AND A.PVSLTIPBE=G.TIPBENEF '
       +'      AND H.ASOID(+) = A.ASOID AND H.PVSLBENNR(+) = A.PVSLBENNR ) Z '
       +' GROUP BY ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,ASUNTO_REMITENTE,USUARIO '
       +' ORDER BY ASOAPENOM '
   Else Exit;
End;
  DM1.cdsQry27.Close;
  DM1.cdsQry27.DataRequest(XSQL);
  DM1.cdsQry27.Open;
  If DM1.cdsQry27.RecordCount=0 Then
  Begin
    ShowMessage('No existen datos para exportar');
    exit;
  End;
  dtgData.DataSource     := dm1.dsQry27;
  DM1.HojaExcel('ENVIA_EMAIL',dtgData.DataSource,dtgData);
end;

procedure TFenviomasivoliq.EdtCodModExit(Sender: TObject);
VAR XSQL:String;
begin

  If Length(Trim(EdtCodMod.Text))=0 Then
  Begin
    EdtCodMod.Text := '';
    EdtNomGen.Text := '';
    XFILTRE:='N';
     exit;
  End;
  If (Length(Trim(EdtCodMod.Text))>0)and (Length(Trim(EdtCodMod.Text))<10) Then
  Begin
    EdtCodMod.Text := '';
    EdtNomGen.Text := '';
    ShowMessage('Código modular incorrecto');
    exit;
  End;

  xSQL := 'SELECT ASOID, ASOCODMOD, ASOAPENOM, SITCTA, ASONCTA,ASOTIPID,UPROID,UPAGOID, '
         +'       USEID,ASODNI,DPTOID,ASOCODPAGO '
         + 'FROM APO201 '
         + 'WHERE ASOCODMOD LIKE ' + QuotedStr(Trim(EdtCodMod.Text) + '%');
  DM1.cdsAsociado.Close;
  DM1.cdsAsociado.DataRequest(xSQL);
  DM1.cdsAsociado.Open;

  If DM1.cdsAsociado.RecordCount=1 THEN
  BEGIN
  XFILTRE:='S';
   XSQL:='SELECT '' '' FLAG, ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,MAX(FAMAPENOM)FAMAPENOM,SUM(NVL(PVSLMONTO, 0)) PVSLMONTO,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,'
       +' MAX(ASUNTO)ASUNTO,MAX(SALUDO)SALUDO,MAX(MENSAJE)MENSAJE,MAX(DESPEDIDA)DESPEDIDA,MAX(FIRMA)FIRMA,MAX(ENVIADO)ESTADO, '
       +' MAX(USUARIO)USUARIO,MAX(USUENVIO) USUENVIO,MAX(FECENVIO) FECENVIO,MAX(USUREENVIO) USUREENVIO,MAX(FECREENVIO) FECREENVIO '
       +'   FROM (SELECT A.ASOID,A.ASOCODMOD,E.ASODNI,E.ASOAPENOM,b.PVSLBENNR,'
       +' ( CASE WHEN H.EMAILS IS NOT NULL THEN TRIM(H.EMAILS) ELSE  TRIM(CASE WHEN NVL(A.PVSCOBASO,''X'')=''S'' THEN /*E.ASOEMAIL*/ '
       +'  DB2ADMIN.sf_sio_contacto_correo(A.ASOID) '
       +' ELSE '
//Inicio PRE_202106_HPC
       +' (SELECT DISTINCT EMAILFAM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND ROWNUM=1) /* B.EMAILCOB */ END) END) EMAILS, '
       +'( SELECT FAMAPENOM FROM APO203 WHERE ASOID=A.ASOID AND NVL(ANULADO,''N'')<>''S'' AND EMAILFAM IS NOT NULL AND EMAILFAM IS NOT NULL AND ROWNUM=1 )  FAMAPENOM, '
//Fin PRE_202106_HPC
       +' ( CASE WHEN TRIM(H.ASUNTO)  IS NULL THEN F.ASUNTO_REMITENTE  ELSE H.ASUNTO  END) ASUNTO,'
       +' ( CASE WHEN TRIM(H.SALUDO) IS NULL THEN F.SALUDO_REMITENTE ELSE H.SALUDO END) SALUDO,'
       +' ( CASE WHEN TRIM(H.MENSAJE) IS NULL THEN F.MENSAJE_REMITENTE ELSE H.MENSAJE END) MENSAJE,'
       +' ( CASE WHEN TRIM(H.DESPEDIDA) IS NULL THEN F.DESPEDIDA_REMITENTE ELSE H.DESPEDIDA END) DESPEDIDA,'
       +' ( CASE WHEN TRIM(H.FIRMA) IS NULL THEN F.FIRMA_REMITENTE ELSE H.FIRMA END) FIRMA,'
       +'  B.PVSLMONTO, B.PVSLDNIBEN,b.PVSLTIPBE, G.BENEFDES,A.PVSLFECBE, B.NOMCOB , B.APEPATCOB ,B.APEMATCOB , F.CORREO_REMITENTE, F.NOMBRE_REMITENTE, F.ASUNTO_REMITENTE,B.USUARIO, '
       +' (CASE WHEN H.USUENVIO IS NOT NULL THEN ''ENVIADO'' ELSE ''NO ENVIADO'' END) ENVIADO , '
       +' H.USUENVIO,H.FECENVIO,H.USUREENVIO,H.FECREENVIO '
       +'FROM PVS306  A, PVS307  B, COB102  C, APO158  D, APO201  E, PRE_PAR_GENERALES F, '
       +'     TGE186  G, DB2ADMIN.PVS_ENV_LIQ_PDF H, PVS203 I '
       +'   WHERE A.ASOID='''+DM1.cdsAsociado.fieldbyname('ASOID').AsString+''' '
       // +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'', ''04'')'
       +'      AND A.PVSESTLIQ IN (''02'', ''05'', ''06'')'
       +'      AND NVL(A.APROBADO,''X'') = ''S'''
       +'      AND A.PVSLBENNR = B.PVSLBENNR '
       +'      AND NVL(B.FLGVOUCHER, ''X'') = ''N'' '
       +'      AND ((NVL(B.PVSLMONTO, 0) > 0 AND (B.PVSLNOFC IS NOT NULL OR B.NROCHEQUE IS NOT NULL) AND B.PVSLNOFC = I.NOFID AND I.FLGDESOFI IS NOT NULL)'
       +'      OR NVL(B.PVSLMONTO, 0) = 0)'
       +'      AND B.AGENBCOID = C.AGENBCOID(+) '
       +'      AND C.DPTOID = D.DPTOID(+) '
       +'      AND A.ASOID = E.ASOID  '
       +'      AND G.CIAID=''02'' AND A.PVSLTIPBE=G.TIPBENEF '
       +'      AND H.ASOID(+) = A.ASOID AND H.PVSLBENNR(+) = A.PVSLBENNR ) Z '
       +' GROUP BY ASOID,ASOCODMOD,ASODNI,ASOAPENOM,EMAILS,PVSLBENNR,PVSLFECBE,PVSLTIPBE,BENEFDES,CORREO_REMITENTE,NOMBRE_REMITENTE,ASUNTO_REMITENTE,USUARIO '
       +' ORDER BY ASOAPENOM ';
  DM1.cdsDetLiq.Close;
  DM1.cdsDetLiq.DataRequest(XSQL);
  DM1.cdsDetLiq.Open;
  dbgenviapdf.DataSource := dm1.dsDetLiq;
  dbgenviapdf.Refresh;
  lblregistros.Caption := IntToStr(DM1.cdsDetLiq.RecordCount);
   edtNomGen.Text := DM1.cdsAsociado.fieldbyname('ASOAPENOM').AsString;

  If DM1.cdsDetLiq.RecordCount=0 then
  Begin
    ShowMessage('No existe infomación para mostrar');
    EdtCodMod.Text := '';
    EdtNomGen.Text := '';
    exit;
  End;

  END
  Else
  Begin
   ShowMessage('Código Modular no existe en la BD');
    EdtCodMod.Text := '';
    EdtNomGen.Text := '';
   exit;
  End;

end;

procedure TFenviomasivoliq.EdtCodModKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Key In [' ', 'A'..'Z', 'a'..'z', '°', '|', '!', '"', '#', '$', '%', '&', '/', '(', ')', '=', '?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
end;

procedure TFenviomasivoliq.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
   End
end;

procedure TFenviomasivoliq.EdtCodModChange(Sender: TObject);
begin
 edtNomGen.Text := DM1.cdsAsociado.fieldbyname('ASOAPENOM').AsString;
end;

procedure TFenviomasivoliq.MemSaludoKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key In [Chr(13),Chr(34),Chr(39),'°', '|', '!', '"', '#', '$', '%', '&', '/','?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
end;

procedure TFenviomasivoliq.MemMensajeKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key In [Chr(13),Chr(34),Chr(39),'°', '|', '!', '"', '#', '$', '%', '&', '/','?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
end;

procedure TFenviomasivoliq.MemDespedidaKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key In [Chr(13),Chr(34),Chr(39),'°', '|', '!', '"', '#', '$', '%', '&', '/','?', '\', '¡', '¿', '@', '¨', '´', '*', '+', '~', '~', '[', ']', '{', '}', '^', '`', '<', '>', ';', ',', ':', '''', '-', '_'] Then
      Key := #0;
end;

end.



