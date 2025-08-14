// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FNueExpben
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Nuevo Expediente de beneficios
// Actualizaciones
// HPP_200903_PRE  Se modifica el "dblcforpag". Se envia el procedimiento al evento exit.
// HPC_200906_PRE  Memorándum 063-2009-DM-EPS, SE MODIFICA EL sql para el update en el apo201, Si el tipo de beneficio es 02 = FALLECIMIENTO se marca el campo FALLECIDO en el APO201 con "S"
// HPP_200908_PRE  SAR2009-0652 - DAD-IR-2009-0142, se cambia el clientdataset del campo asoid. Dicho campo de encontraba vacio en el client que se quita, por lo tanto nunca registraba en la auditoria (APO201_LOG)
// HPC_201005_PRE  Manejo de control de actualizaciones del asociado. Controla que otro modulo no use ese registro
// HPP_201006_PRE  Manejo de control de actualizaciones del asociado. Controla que otro modulo no use ese registro
// HPC_201202_PRE 10/02/20002 Desactiva lectura de Foto y Firma de FTP, lee de archivo RENIEC
// DPP_201201_PRE : Se realiza el pase a producción de acuerdo al HPC_201202_PRE
// HPC_201207_PRE : Ejecuta el procedimiento "registrasuceso" para Fondo de Desgravamen
// DPP_201207_PRE : Se realiza el pase a producción a partir del HPC_201207.
// HPC_201209_PRE : modifica la forma de pago
// SPP_201301_PRE : El pase se realiza de acuerdo a lo indicado en el HPC_201209_PRE
// HPC_201303_PRE : Visualización de Aportes Registrados, Visualizar mensaje si tiene autorización de descuento de aportes
//                  Imprimir hoja de datos RENIEC, Visualizar el regimen de pensión,
//                  Visualizar fondo solidario de contingencia.
// SPP_201304_PRE : Se realiza el pase a produccion a partir del HPC_201303_PRE
// HPC_201304_PRE : Se añade datos del solicitante de la solicitud
//                  Se corrige error al momento de seleccionar el tipo de AFP.
// SPP_201305_PRE : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201305_PRE : Actualización del campo FORMA DE SOLICITUD DE BENEFICIO
// SPP_201306_PRE : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201306_PRE : Se añade un radio group para Identificar el tipo de liquidación por retiro (1=Cese, 2= Invalidez temporal)
// SPP_201307_PRE : Se realiza el pase a producción a partir del HPC_201306_PRE.
// HPC_201307_PRE : Se añade procedimiento para el seguimiento de expediente
// SPP_201401_PRE : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201509_PRE : Categorizar Causas de Cese
// HPC_201601_PRE	    : CAMBIAR DE DO A CE AL GRABAR LA LIQUIDACION DE BENEFICIO
// HPC_201605_PRE : Se modifica la información ingresada en el origen de expediente.
//                  Debe ser departamento de origen y oficina de origen. 
//                  Se quita selección del representante.
// HPC_201609_PRE  : Se modifica la lectura de datos en la tabla de Carta de Designación.
//                   Solo se leee los que tienen con estado "02 = Activos".
// HPC_201610_PRE : CREAR Y MODIFICAR INDICADORES DE CALIDAD
// HPC_201704_PRE : Se retira unidad PRE237 y se añade PRE295
// HPC_201707_PRE : Validar la Fecha de la Hoja de Cargo
// HPC_201802_PRE : Se modifica el ingreso de nuevo expediente de beneficio
// HPC_201805_PRE : Se asigna por defecto el valor del banco al tipo de desembolso
// HPC_201809_PRE : Se modifica el ingreso de datos para el solicitante
// HPC_201810_PRE : Se modifica la opción que graba la hoja de cargo del expediente
// PRE_201901_HPC : Se añade opción para elejir causa de renuncia de cese por retiro
// PRE_201904_HPC : Se actualiza la foto y firma al salir del mantenimiento del asociado
// PRE_201907_HPC : Se añade boton y grupo para controlar Autorización ONP.
// PRE_201908_HPC : Se añade  cuenta de ahorros intervabcaria
// PRE_202106_HPC : Se añade la Key pres la tecla de borrado con la flecha atras.
// PRE_202207_HPC : Se añade busqueda de liquidaciones antiguas antes de generar el expediente
// PRE_202211_HPC : Se añaden nuevas etiquetas para mostrar celular, telefono y correo.
// PRE_202301_HPC : Se modifica rurina de grabación. Se añade Rollback.
// PRE_202404_HPC : Se añade forma para mostrar liquidaciones anteriores del asociado al momento de generar un nuevo expediente.
//                  Restringir en el canal presencial el registro de un nuevo expediente de beneficio que ya existe en el canal virtual; siempre y cuando
//                  este en estado "1=INGRESADO", "3=OBSERVADO", "2=ACEPTADO" o "6=LIQUIDADO".
//                  Permitir su registro como "REINGRESANTE" si en el expediente virtual ya ha sido "APROBADO" o "7=DESEMBOLSADO".
//                  Permitit su registro en el expediente virtual si ha sido "4=RECHAZADO".
// HPC_202501_PRE : Se modifica el procedimiento para generar el número de expediente.
//                  Se controla que la fecha de cese pueda ser hasta el día de hoy.
unit PRE233;
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls, Grids, Wwdbigrd,
  Wwdbgrid, wwdblook, Wwdbdlg, wwdbdatetimepicker, wwriched, fcButton,
  fcImgBtn, fcShapeBtn, DBGrids,  IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdFTP, Msgdlgs, ppDB, ppDBPipe, ppDBBDE,
  ppBands, ppCtrls, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd,
  ppReport, PRE901,ShellApi, SIPSvcUTIL, wwdbedit, Wwdbspin, Db, ppStrtch, ppMemo,
  jpeg,IniFiles,DateUtils, IdHTTP,EncdDecd, uLkJSON;


type
  TFNueExpben = class(TForm)
    Label1: TLabel;
    sbBuscar: TSpeedButton;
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
    pnlasocodmod: TPanel;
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
    gborigen: TGroupBox;
    Label20: TLabel;
    tsdatper: TTabSheet;
    btngrasol: TBitBtn;
    dblcdptoid: TwwDBLookupCombo;
    rgCobAso: TRadioGroup;
    GroupBox2: TGroupBox;
    Label18: TLabel;
    Label22: TLabel;
    dbdtpfecces: TwwDBDateTimePicker;
    Label23: TLabel;
    Label24: TLabel;
    btncerrar: TBitBtn;
    Label13: TLabel;
    meanoultapo: TMaskEdit;
    Label14: TLabel;
    Label15: TLabel;
    memesultapo: TMaskEdit;
    btncreditos: TBitBtn;
    btnaportes: TBitBtn;
    pnlnumresnom: TPanel;
    menumresnom: TMaskEdit;
    pnlfecresnom: TPanel;
    mefecresnom: TMaskEdit;
    pnlnumresces: TPanel;
    menumresces: TMaskEdit;
    pnlobservacion: TPanel;
    StaticText1: TStaticText;
    redit: TRichEdit;
    Label16: TLabel;
    dblccodofi: TwwDBLookupCombo;
    meofides: TMaskEdit;
    Panel12: TPanel;
    Panel13: TPanel;
    medptodes: TMaskEdit;
    gbtipben: TGroupBox;
    Label17: TLabel;
    lblfacinv: TLabel;
    pnltipobeneficio: TPanel;
    metipbenef: TMaskEdit;
    dbdtpfacinv: TwwDBDateTimePicker;
    dbltipbenef: TwwDBLookupCombo;
    pnlalerta: TPanel;
    mealterta: TMaskEdit;
    timeralerta: TTimer;
    timerobservacion: TTimer;
    btnfotfir: TBitBtn;
    gbfotoreniec: TGroupBox;
    ImgFotoConfirme: TImage;
    ImgFirmaConfirme: TImage;
    gbforpag: TGroupBox;
    lblforpag: TLabel;
    lblbanco: TLabel;
    lblagegir: TLabel;
    lblasoncta: TLabel;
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
    lbldospuncueaho: TLabel;
    lbldospunagegir: TLabel;
    lbldospunbanco: TLabel;
    lbldospunforpag: TLabel;
    btnfonsol: TBitBtn;
    btnDesApo: TBitBtn;
    Label19: TLabel;
    Panel14: TPanel;
    meregpen: TMaskEdit;
    TabSheet1: TTabSheet;
    rgforsolben: TRadioGroup;
    rgtipret: TRadioGroup;
    GBfecrec: TGroupBox;
    DBDTPfecrecexp: TwwDBDateTimePicker;
    btnFecCargo: TBitBtn;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label21: TLabel;
    Label25: TLabel;
    meDNIsol: TMaskEdit;
    meapenomsol: TMaskEdit;
    mevinparentesco: TMaskEdit;
    medirsol: TMaskEdit;
    meemailsol: TMaskEdit;
    Label26: TLabel;
    metelsol: TMaskEdit;
    dblcddptoidsol: TwwDBLookupComboDlg;
    Panel17: TPanel;
    medptosol: TMaskEdit;
    Label34: TLabel;
    Label30: TLabel;
    dblcdProvinciasol: TwwDBLookupComboDlg;
    Panel18: TPanel;
    meprovinciasol: TMaskEdit;
    Label35: TLabel;
    dblcddistritosol: TwwDBLookupComboDlg;
    Panel19: TPanel;
    medistritosol: TMaskEdit;
    gbCausaCese: TGroupBox;
    btnbuscacausa: TButton;
    mebuscacausa: TMaskEdit;
    BitBtn1: TBitBtn;
    gbcauren: TGroupBox;
    dblcdcauren: TwwDBLookupComboDlg;
    medescaurem: TMaskEdit;
    gbautdesonp: TGroupBox;
    Label32: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    Label36: TLabel;
    chkImpreso: TCheckBox;
    Label37: TLabel;
    menumonp: TMaskEdit;
    meofiautonp: TMaskEdit;
    meusuautonp: TMaskEdit;
    mefecautonp: TMaskEdit;
    btnautonp: TBitBtn;
 // lblctaahocci: TLabel;
 // pnlcci: TPanel;
 // mepre1ctaahocci: TMaskEdit;
 // ctacci: TMaskEdit;
 // lbldospuncci: TLabel;
    lblcelular: TLabel;
    pnlcelular: TPanel;
    mecelular: TMaskEdit;
    lblcorreo: TLabel;
    pnlcorreo: TPanel;
    mecorreo: TMaskEdit;
    lbltelefono: TLabel;
    pnltelefono: TPanel;
    metelefono: TMaskEdit;
 // gbcci: TGroupBox;
 // lblCCI: TLabel;    
    pnlCaptcha: TPanel;
    Shape2: TShape;
    Label38: TLabel;
    Label39: TLabel;
    imgCaptcha: TImage;
    Button2: TButton;
    fcShapeBtn3: TfcShapeBtn;
    edtCaptcha: TEdit;
    btnValidarCaptcha: TBitBtn;
    gbctacci: TGroupBox;
    bbtnCCI: TBitBtn;
    Label2: TLabel;
    dbeTmpCCI: TwwDBEdit;
    bbtnValidar: TBitBtn;
    lblCCIVal: TLabel;
    Panel6: TPanel;
    edtCCI: TEdit;
    pnlsitcta: TPanel;
    mesitcta: TMaskEdit;
    procedure sbBuscarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rgCobAsoClick(Sender: TObject);
    procedure dblcdBancoidChange(Sender: TObject);
    procedure dbdtpfacinvExit(Sender: TObject);
    procedure mefallecimientoExit(Sender: TObject);
    procedure dblcdreporiExit(Sender: TObject);
    procedure dbltipbenefChange(Sender: TObject);
    procedure dbltipbenefExit(Sender: TObject);
    procedure dblcdptoidChange(Sender: TObject);
    procedure dblcRepori1Exit(Sender: TObject);
    procedure dblcBancoChange(Sender: TObject);
    procedure dblcagegir1Change(Sender: TObject);
    procedure btngrasolClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure btncreditosClick(Sender: TObject);
    procedure btnaportesClick(Sender: TObject);
    procedure dbdtpfeccesExit(Sender: TObject);
    procedure dblcagegirChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure timeralertaTimer(Sender: TObject);
//    procedure dblcforpagExit(Sender: TObject);
    procedure dblcBancoExit(Sender: TObject);
    procedure dblcagegirExit(Sender: TObject);
    procedure timerobservacionTimer(Sender: TObject);
    procedure btnfotfirClick(Sender: TObject);
    procedure ImgFotoConfirmeDblClick(Sender: TObject);
    procedure meAsocodmodKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure meAsocodmodChange(Sender: TObject);
    procedure gbfotoreniecClick(Sender: TObject);   // Procedimiento muestra foto RENIEC
    procedure btnDesApoClick(Sender: TObject);      // Procedimiento muestra mensaje de autorización de descuento de aportes
    procedure btnfonsolClick(Sender: TObject);      // Procedimiento muestra formulario de fondo solidario de contingencia
    procedure dblccodofiChange(Sender: TObject);
    procedure DBDTPfecrecexpExit(Sender: TObject);
    procedure btnFecCargoClick(Sender: TObject);
    procedure rgforsolbenClick(Sender: TObject);
    procedure meDNIsolExit(Sender: TObject);
    procedure meemailsolExit(Sender: TObject);
    procedure dblcddptoidsolChange(Sender: TObject);
    procedure dblcddptoidsolExit(Sender: TObject);
    procedure dblcdProvinciasolExit(Sender: TObject);
    procedure dblcddistritosolExit(Sender: TObject);
    procedure dblcdProvinciasolChange(Sender: TObject);
    procedure btnbuscacausaClick(Sender: TObject);
    procedure mebuscacausaExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure actualiza();
    procedure dblcdptoidExit(Sender: TObject);
    procedure dblccodofiExit(Sender: TObject);
    procedure dblcddistritosolChange(Sender: TObject);
    procedure dblcdcaurenExit(Sender: TObject);
    procedure dblcdcaurenKeyPress(Sender: TObject; var Key: Char);
    procedure btnautonpClick(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
//  procedure ctacciExit(Sender: TObject);
    procedure meAsonctaKeyPress(Sender: TObject; var Key: Char);
    procedure meAsonctaExit(Sender: TObject);
    procedure bbtnCCIClick(Sender: TObject);
    procedure btnValidarCaptchaClick(Sender: TObject);
    procedure bbtnValidarClick(Sender: TObject);
    procedure dblcforpagChange(Sender: TObject);
    procedure dblcforpagExit(Sender: TObject);

  private
    { Private declarations }
    uuidRPA:String;    
  public
    xpuedeingresarmantenimiento:String;
    xDpto : String;
    xOfici : String;
    xreingresante:String;
    xCodCauCes:String;
//  xctaahocci:String;

    procedure limpia;
    procedure llena;
    procedure mueautdesapo;
    function chksolicitud:Boolean;
    procedure actoriexp;
    procedure actdatonp;
    { Public declarations }
  end;
var
  FNueExpben: TFNueExpben;
  xMarcaPRE : boolean;



implementation

uses PREDM, PRE234, PRE236, PRE235, PRE260, PRE275, PRE283,
      PRE284, Math, PRE277, PRE278, PRE276, PREDMCI, PRE299, PRE001,
  PRE313, PRE295CI;


{$R *.dfm}

procedure TFNueExpben.sbBuscarClick(Sender: TObject);
var
   xSQL : String;
begin
  DM1.xSgr := 'S';
  xpuedeingresarmantenimiento:='N';
  ImgFotoConfirme.Visible  := False;
  ImgFirmaConfirme.Visible := False;
  limpia;
  Try
    FBusAso := TFBusAso.create(Self);
    FBusAso.ShowModal;
  Finally
    FBusAso.Free;
  End;

  If DM1.cdsAsociado.Active = True Then
  Begin
    If Length(Trim(DM1.cdsAsociado.FieldByName('ASOID').AsString)) > 0 Then
    Begin
      if DM1.IndicaAsociadoEnAct(DM1.cdsAsociado.FieldByName('ASOID').AsString) then
      begin
         ErrorMsg('Módulo de Previsión', 'Existe otra opción que puede estar actualizando datos del Asociado'+chr(13)+'no se puede ejecutar en simultáneo con esta Opción');
         xpuedeingresarmantenimiento:='N';
         exit;
      end;
      xSQL := 'begin '
             +' SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                                      +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + '); '
                                      +'end; ';
      DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      xpuedeingresarmantenimiento:='S';
      xMarcaPRE := True;
      llena;
      If DM1.cdsAsociado.FieldByName('AUTDESAPO').AsString <> 'S' Then
         If meAsocodmod.Text <> '' Then mueautdesapo;
      pgmulti.Enabled := True;
      pgmulti.TabIndex := 0;
      IF rgCobAso.Enabled THEN rgCobAso.SetFocus;
    End;
  End;
end;

Procedure TFNueExpben.FormActivate(Sender: TObject);
Var xSql:String;
Begin
  xpuedeingresarmantenimiento:='N';
  rgtipret.Visible := False;  // SPP_201307_PRE
  pgmulti.TabIndex := 0;
  pgmulti.Enabled := False;
  pnlalerta.Visible        := False;
  pnlobservacion.Visible   := False;
  timeralerta.Enabled      := False;
  timerobservacion.Enabled := False;
  gbfotoreniec.Visible     := False;
  btnfonsol.Enabled        := False;
//pnlcci.Visible := False;
//lblctaahocci.Visible     := False;

  DM1.xSgr := 'N';

  xSql := 'SELECT CODCAUREN, DESCAUREN FROM PRE_CAUSA_RENUNCIA ORDER BY CODCAUREN';
  DM1.cdsCauRen.Close;
  DM1.cdsCauRen.DataRequest(xSql);
  DM1.cdsCauRen.Open;
  dblcdcauren.Selected.Add('CODCAUREN'#9'2'#9'Código'#9#9);
  dblcdcauren.Selected.Add('DESCAUREN'#9'30'#9'Descripción'#9#9);

  xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 A WHERE NVL(FLAVIGPRE, ''X'') = ''S'' ORDER BY TIPDESEID';
  DM1.cdsFPago.Close;
  DM1.cdsFPago.DataRequest(xSql);
  DM1.cdsFPago.Open;
  dblcforpag.Selected.Add('TIPDESEID'#9'2'#9'Código'#9#9);
  dblcforpag.Selected.Add('TIPDESEDES'#9'30'#9'Descripción'#9#9);

  xSql := 'SELECT * FROM TGE186 WHERE TIPBENEF IN (''01'',''02'',''03'')';
  DM1.cdsTipBenef.Close;
  DM1.cdsTipBenef.DataRequest(xSql);
  DM1.cdsTipBenef.Open;
  dbltipbenef.Selected.Clear;
  dbltipbenef.Selected.Add('TIPBENEF'#9'2'#9'Código'#9#9);
  dbltipbenef.Selected.Add('BENEFABR'#9'15'#9'Descripción'#9#9);
  xSql := 'SELECT CIUDID, CIUDDES FROM APO123 WHERE CIUDID = ''''';
  DM1.cdsProvincia.Close;
  DM1.cdsProvincia.DataRequest(xSql);
  DM1.cdsProvincia.Open;
  xSql := 'SELECT ZIPID, ZIPDES FROM APO122 WHERE ZIPID = ''''';
  DM1.cdsDist.Close;
  DM1.cdsDist.DataRequest(xSql);
  DM1.cdsDist.Open;

  xSql := 'SELECT DPTOID, DPTODES FROM APO158 ORDER BY DPTOID';
  DM1.cdsDpto.Close;
  DM1.cdsDpto.DataRequest(xSql);
  DM1.cdsDpto.Open;
  dblcdptoid.Selected.Clear;
  dblcdptoid.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
  dblcdptoid.Selected.Add('DPTODES'#9'25'#9'Departamento'#9#9);

  xSql := 'SELECT DPTOID, DPTODES FROM APO158 ORDER BY DPTOID';
  DM1.cdsDpto1.Close;
  DM1.cdsDpto1.DataRequest(xSql);
  DM1.cdsDpto1.Open;
  dblcddptoidsol.Selected.Clear;
  dblcddptoidsol.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
  dblcddptoidsol.Selected.Add('DPTODES'#9'25'#9'Descripción'#9#9);

  DBDTPfecrecexp.SetFocus;
  xMarcaPRE := False;

End;

Procedure TFNueExpben.limpia;
Begin
  pnlalerta.Visible        := False;
  timeralerta.Enabled      := False;
  timerobservacion.Enabled := False;
  redit.Lines.Text := '';
  menumresnom.Text := '';
  menumresces.Text := '';
  dbdtpfecces.Text := '';
  meAsocodmod.Text := '';
  meAsoApeNomDni.Text := '';
  meAsoDocNum.Text := '';
  meUsenom.Text := '';
  meUseid.Text := '';
  meUpagoid.Text := '';
  meUpagonom.Text := '';
  meUproid.Text := '';
  meUpronom.Text := '';
  meAsodir.Text := '';
  // Inicio: PRE_202211_HPC
  // Se inicializa nuevas variables a usar.
  metelefono.Text := '';
  mecelular.Text  := '';
  mecorreo.Text   := '';
  // Fin: PRE_202211_HPC
  meAsozipdes.Text := '';
  meAsodirlab.Text := '';
  meAsodeslab.Text := '';
  meAsozipdeslab.Text := '';
  meAsoncta.Text := '';
  mesitcta.Text := '';
  dblcforpag.Text := '';
  meforpagodes.Text := '';
  dblcBanco.Text := '';
  mebancodes.Text := '';
  meanoultapo.Text := '';
  memesultapo.Text := '';
  meregpen.Text := '';
  dblcdptoid.Text :='';
  dblccodofi.Text :='';
  medptodes.Text  :='';
  meofides.Text   :='';
  btnfotfir.Enabled   := False;
  btncreditos.Enabled := False;
  btnaportes.Enabled  := False;
  btnfonsol.Enabled   := False;
  btnDesApo.Enabled   := False;
  btnFecCargo.Enabled := False;
  btngrasol.Enabled   := False;
  btnautonp.Enabled   := False;
End;


Procedure TFNueExpben.llena;
Var xSql, xapenom, xpasa :String;
Begin
   xreingresante := 'N';
   meAsocodmod.Text := DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString;
   meAsoApeNomDni.Text := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
   // DM1.CargaImagenes(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
   // PRE_202401_HPC: Nueva carga de RENIEC   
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
   // ImgFotoConfirme.Picture.Assign(DM1.Jpg);
   // ImgFirmaConfirme.Picture.Assign(DM1.jpgFirma);
   gbfotoreniec.Visible := True;
   If DM1.cdsAsociado.FieldByName('ASODNI').AsString = '' Then
   Begin
      xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = '+QuotedStr(DM1.cdsAsociado.FieldByName('TIPDOCCOD').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meAsoDocNum.Text :=  DM1.cdsQry.FieldByName('TIPDOCABR').AsString+'-'+DM1.cdsAsociado.FieldByName('ASODOCNUM').AsString;
   End
   Else
   Begin
       xSql := 'SELECT TIPDOCABR FROM TGE159 WHERE TIPDOCCOD = '+QuotedStr('10');
       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest(xSql);
       DM1.cdsQry.Open;
       meAsoDocNum.Text :=  DM1.cdsQry.FieldByName('TIPDOCABR').AsString+'-'+DM1.cdsAsociado.FieldByName('ASODNI').AsString;
   End;
   xSql := 'SELECT USENOM FROM APO101 WHERE USEID = '+QuotedStr(DM1.cdsAsociado.FieldByName('USEID').AsString)+' AND UPAGOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString)+' AND UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   meUsenom.Text   := DM1.cdsQry.FieldByName('USENOM').AsString;
   meUseid.Text    := DM1.cdsAsociado.FieldByName('USEID').AsString;
   xSql := 'SELECT UPAGONOM FROM APO103 WHERE UPAGOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString)+' AND UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   meUpagonom.Text := DM1.cdsQry.FieldByName('UPAGONOM').AsString;
   meUpagoid.Text  := DM1.cdsAsociado.FieldByName('UPAGOID').AsString;
   meUproid.Text   := DM1.cdsAsociado.FieldByName('UPROID').AsString;
   xSql := 'SELECT UPRONOM FROM APO102 WHERE UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   meUpronom.Text  := DM1.cdsQry.FieldByName('UPRONOM').AsString;
   meAsodir.Text := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
   // Inicio: PRE_202211_HPC, se retira asignación de telefono a variable
   // measotelef.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
   meAsodeslab.Text := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
   meAsodirlab.Text := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
   meAsozipdes.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString)+'/'
                       +DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString,1,4))+'/'
                       +DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString,1,2));
   meAsozipdeslab.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString)+'/'
                       +DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString,1,4))+'/'
                       +DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString,1,2));
   menumresnom.Text := DM1.cdsAsociado.FieldByName('ASORESNOM').AsString;
   menumresces.Text := DM1.cdsAsociado.FieldByName('ASORESCESE').AsString;
   mefecresnom.Text := DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString;
   dbdtpfecces.Date := DM1.cdsAsociado.FieldByName('ASOFRESCESE').AsDateTime;

   meAsoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
   mesitcta.Text := DM1.cdsAsociado.FieldByName('SITCTA').AsString;


   // Inicio: PRE_202211_HPC
   // Adicionar datos de contactabilidad
   xSql := 'SELECT DB2ADMIN.SF_SIO_CONTACTO_CORREO('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+') CORREO,'
   +' DB2ADMIN.SF_SIO_CONTACTO_CELULAR('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+') CELULAR,'
   +' DB2ADMIN.SF_SIO_CONTACTO_TELEFONO('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+') TELEFONO'
   +' FROM DUAL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If Trim((DM1.cdsQry.FieldByName('CORREO').AsString)) <> '' Then
      mecorreo.Text := DM1.cdsQry.FieldByName('CORREO').AsString
   Else
      mecorreo.Text := DM1.cdsAsociado.FieldByName('ASOEMAIL').AsString;
   If Trim((DM1.cdsQry.FieldByName('CELULAR').AsString)) <> '' Then
      mecelular.Text := DM1.cdsQry.FieldByName('CELULAR').AsString
   Else
   Begin
      If Copy(DM1.cdsAsociado.FieldByName('ASOTELF1').AsString,1,1) = '9' Then
         mecelular.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString
      Else If Copy(DM1.cdsAsociado.FieldByName('ASOTELF2').AsString,1,1) = '9' Then
         mecelular.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
   End;
   metelefono.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
   // Fin: PRE_202211_HPC
   meregpen.Text := DM1.DevuelveValor('APO105', 'REGPENABR', 'REGPENID', Copy(DM1.cdsAsociado.FieldByName('REGPENID').AsString,1,2));
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03' Then
   Begin
      // Inicio: SPP_201305_PRE  // xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A''';
      xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A'' AND SUBSTR(PROV,4,2) = '+QuotedStr(DM1.cdsAsociado.FieldByName('CODAFP').AsString);
      // Fin: SPP_201305_PRE
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      meregpen.Text := meregpen.Text + ' - ' + DM1.cdsQry.FieldByName('DESAFP').AsString;
   End;
   // Fin: SPP_201304_PRE
   If meAsoApeNomDni.Text <> '' Then
   Begin
      // Verificando si el asociado esta apto para la liquidación
      If (DM1.cdsAsociado.FieldByName('ASOTIPID').AsString <> 'DO')  And (DM1.cdsAsociado.FieldByName('ASOTIPID').AsString <> 'CE') Then
      Begin
         MessageDlg('Verifique la situación del asociado : '+Trim(meAsoApeNomDni.Text), mtInformation, [mbOk], 0);
         meAsocodmod.Text := '';
         meAsocodmod.SetFocus;
         Exit;
      End;
      // Inicio: PRE_202304_HPC
      // Se busca si el asociado cuenta con liquidaciones anterior en el MPS
      xSql := 'SELECT A.PVSLBENNR, A.PVSLFECBE, B.BENEFABR, A.ASODNI, A.ASOAPENOMDNI, C.ASOTIPID'
      +' FROM PVS306 A, TGE186 B, APO201 C'
      +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
      +' AND A.PVSESTLIQ NOT IN (''04'',''13'') AND A.ASOID = C.ASOID(+) AND A.PVSLTIPBE = B.TIPBENEF(+)'
      +' ORDER BY A.PVSLBENNR DESC';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         Try
            Fmuestraliquidaciones := TFmuestraliquidaciones.create(Self);
            Fmuestraliquidaciones.ShowModal;
         Finally
            Fmuestraliquidaciones.Free;
         End;
      End;
      // verifica si el asociado cuenta con una liquidación de beneficios sin aprobar
      xSql := 'SELECT A.PVSLBENNR, A.ASOID, A.ASODNI, A.ASOAPENOMDNI, A.APROBADO, B.PVSLNOFC, B.NROCHEQUE, B.PVSLMONTO, C.FECDESOFICAJ'
      +' FROM PVS306 A, PVS307 B, PVS203 C WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND A.PVSESTLIQ IN (''02'',''05'', ''06'')'
      +' AND A.PVSLBENNR = B.PVSLBENNR(+) AND B.PVSLAGRID(+) = ''FPG'' AND B.FLGVOUCHER(+) = ''N'' AND B.PVSLNOFC = C.NOFID(+)';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
        // Verifica si la liquidación esta aprobada.
        If Trim(DM1.cdsQry.FieldByName('APROBADO').AsString) <> 'S' Then
        Begin
           MessageDlg('El asociado : '+Trim(meAsoApeNomDni.Text)+' cuenta con una liquidación de beneficios por aprobar.' , mtError, [mbAbort], 0);
           pnlalerta.Visible := False;
           timeralerta.Enabled := False;
           meAsocodmod.Text := '';
           meAsocodmod.SetFocus;
           Exit;
        End;
        // Verifica la liquidación sin numero de oficio y/o cheque
        xpasa := 'S';
        DM1.cdsQry.First;
        While Not DM1.cdsQry.Eof Do
        Begin
           If (DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat > 0) And
           ((Trim(DM1.cdsQry.FieldByName('PVSLNOFC').AsString) = '') And (Trim(DM1.cdsQry.FieldByName('NROCHEQUE').AsString) = '')) Then xpasa := 'N';
           DM1.cdsQry.Next;
        End;
        If xpasa = 'N' Then
        Begin
           MessageDlg('El asociado : '+Trim(meAsoApeNomDni.Text)+' cuenta con una liquidación sin generación de oficio y/o cheque.' , mtError, [mbAbort], 0);
           pnlalerta.Visible := False;
           timeralerta.Enabled := False;
           meAsocodmod.Text := '';
           meAsocodmod.SetFocus;
           Exit;
        End;
        // Verifica la liquidación sin fecha de desembolso
        xpasa := 'S';
        DM1.cdsQry.First;
        While Not DM1.cdsQry.Eof Do
        Begin
           If (DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat > 0) And (Trim(DM1.cdsQry.FieldByName('FECDESOFICAJ').AsString) = '') Then xpasa := 'N';
           DM1.cdsQry.Next;
        End;
        If xpasa = 'N' Then
        Begin
           MessageDlg('El asociado : '+Trim(meAsoApeNomDni.Text)+' cuenta con una liquidación sin fecha de desembolso de caja.' , mtError, [mbAbort], 0);
           pnlalerta.Visible := False;
           timeralerta.Enabled := False;
           meAsocodmod.Text := '';
           meAsocodmod.SetFocus;
           Exit;
        End;
      End;
      // Rechazar si es: 1 = Ingresado, 2 = aceptado, 3 = observado, 5 = Tramite iniciado, 6 = liquidado, 8 = registrada
      xSql := 'SELECT A.ASOID, A.ASODNI, B.ASOAPENOMDNI, A.CODESTSOL, C.DESESTSOL'
      +' FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB A, APO201 B,  SIOPRE.SIO_SOLICITUD_BENEFICIO_EST C'
      +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) +' AND A.ASOID = B.ASOID'
      +' AND A.CODESTSOL = C.CODESTSOL'
      +' ORDER BY CODSOL DESC';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         MessageDlg(' El asociado : '+Trim(meAsoApeNomDni.Text)+' cuenta con un expediente virtual de beneficio en estado '+DM1.cdsQry.FieldByName('DESESTSOL').AsString , mtInformation, [mbOk], 0);
         pnlalerta.Visible := False;
         timeralerta.Enabled := False;
         If (DM1.cdsQry.FieldByName('CODESTSOL').AsString = '1') Or (DM1.cdsQry.FieldByName('CODESTSOL').AsString = '2') Or
            (DM1.cdsQry.FieldByName('CODESTSOL').AsString = '3') Or (DM1.cdsQry.FieldByName('CODESTSOL').AsString = '5') Or
            (DM1.cdsQry.FieldByName('CODESTSOL').AsString = '6') Or (DM1.cdsQry.FieldByName('CODESTSOL').AsString = '8') Then
         Begin
            meAsocodmod.Text := '';
            meAsocodmod.SetFocus;
            Exit;
         End;
      End;
      //  Fin: PRE_202304_HPC
      // Verificando si tiene expediente ingresado
      If (DM1.cdsAsociado.FieldByName('ASOTIPID').AsString = 'CE') Then timeralerta.Enabled := true;
      xSql := 'SELECT ASOID, PVSESTADO FROM PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND PVSESTADO NOT IN (''04'',''13'')';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         If DM1.cdsQry.FieldByName('PVSESTADO').AsString = '01' Then
         Begin
            MessageDlg(' El asociado : '+Trim(meAsoApeNomDni.Text)+' ya cuenta con un expediente de beneficio en tramite ', mtInformation, [mbOk], 0);
            pnlalerta.Visible := False;
            timeralerta.Enabled := False;
            meAsocodmod.Text := '';
            meAsocodmod.SetFocus;
            Exit;
         End;
         If DM1.cdsQry.FieldByName('PVSESTADO').AsString = '02' Then
         Begin
           MessageDlg(' El asociado : '+Trim(meAsoApeNomDni.Text)+' cuenta con un expediente ya liquidado,'+#13+' se procederá a crear un expediente como reingresante ', mtInformation, [mbOk], 0);
           xreingresante := 'S';
         End;
      End;
      // Inicio: PRE_202207_HPC Se añade busqueda en liquidaciones antiguas
      // Verificando si tiene liquidacion en las tablas de beneficios antiguos
      xSql := 'SELECT NOM_GEN FROM MCABBEN0_1991 WHERE NOM_GEN LIKE '+QuotedStr(Trim(DM1.cdsAsociado.FieldByname('ASOAPENOMDNI').AsString)+'%');
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         MessageDlg(' Se ha detectado un asociado : '+Trim(DM1.cdsQry.FieldByName('NOM_GEN').AsString)+' que ya cuenta con una liquidación antigua '+#13+'se procederá a crear un expediente como reingresante', mtInformation, [mbOk], 0);
         xreingresante := 'S';
      End;
      xSql := 'SELECT NOM_GEN FROM MCABBEN0_2000 WHERE NOM_GEN LIKE '+QuotedStr(Trim(DM1.cdsAsociado.FieldByname('ASOAPENOMDNI').AsString)+'%');
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         MessageDlg(' Se ha detectado un asociado : '+Trim(DM1.cdsQry.FieldByName('NOM_GEN').AsString)+' que ya cuenta con una liquidación antigua '+#13+'se procederá a crear un expediente como reingresante', mtInformation, [mbOk], 0);
         xreingresante := 'S';
      End;
      // PRE_202207_HPC Se añade busqueda en liquidaciones antiguas
      // Verificando si tiene liquidaciones en las tablas de beneficios antiguos
      // buscando por dni
      xSql := 'SELECT NOM_GEN FROM MCABBEN0_1991 WHERE TRIM(LIB_ELE) = '+QuotedStr(Trim(DM1.cdsAsociado.FieldByname('ASODNI').AsString));
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         MessageDlg('Se ha detectado un asociado : '+Trim(DM1.cdsQry.FieldByName('NOM_GEN').AsString)+' con el DNI de asociado seleccionado en la tabla liquidación antigua', mtInformation, [mbOk], 0);
         xreingresante := 'S';
      End;
      xSql := 'SELECT NOM_GEN FROM MCABBEN0_2000 WHERE TRIM(LIB_ELE) = '+QuotedStr(Trim(DM1.cdsAsociado.FieldByname('ASODNI').AsString));
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         MessageDlg('Se ha detectado un asociado : '+Trim(DM1.cdsQry.FieldByName('NOM_GEN').AsString)+' con el DNI de asociado seleccionado en la tabla liquidación antigua', mtInformation, [mbOk], 0);
         xreingresante := 'S';
      End;
      // Fin: PRE_202207_HPC
   End;
   
   // Mensaje para las observaciones
   // Revisando si ya fue liquidado
   redit.Lines.Clear;
   redit.Color := clMoneyGreen;
   redit.Font.Style := [fsbold];
   If xreingresante = 'S' Then
   Begin
      pnlobservacion.Visible := True;
      redit.Lines.Text := 'Asociado reingresante'#13#13;
   End;
   // revisando si tiene carta de designación.
   // Inicio: HPC_201609_PRE
   // Se añade al script de busqueda la condicion en el cual no debe tomar  tipo de estado = "13" (anulado)
   // xSql := 'SELECT ASOID, COUNT(*) CUENTA FROM PVS302 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' where usuanu is not null  GROUP BY ASOID';
   xSql := 'SELECT ASOID, COUNT(1) CUENTA FROM PVS302 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND DSGESTAD NOT IN ''13'' GROUP BY ASOID';
   // Fin: HPC_201609_PRE
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      redit.Lines.Text := redit.Lines.Text + 'Asociado cuenta con '+DM1.cdsQry.FieldByName('CUENTA').AsString+' carta(s) de designación.'#13#13;
   End;
   // revisando si tiene retención judicial
   xSql := 'SELECT * FROM PVS305 WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      redit.Lines.Text := redit.Lines.Text + 'Asociado cuenta con retención judicial.'#13#13;
   End;
   If Length(Trim(redit.Lines.Text)) > 0 Then
   Begin
      pnlobservacion.Visible := True;
      timerobservacion.Enabled := True;
   End;
   // Inicio: PRE_202207_HPC Se añade busqueda en liquidaciones antiguas
   xapenom := Trim(DM1.cdsAsociado.FieldByName('ASOAPEPAT').AsString)+' '+Trim(DM1.cdsAsociado.FieldByName('ASOAPEMAT').AsString);
   DM1.cdsLiquidacionesAntiguas.EmptyDataSet;
   xSql := 'SELECT FEC_EXP, ANO_EXP||''-''||NUM_EXP NUM_EXP, COD_MOD, NOM_GEN, LIB_ELE FROM MCABBEN0_1991 WHERE NOM_GEN LIKE '+QuotedStr(Trim(xapenom)+'%');
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   While Not DM1.cdsQry.Eof do
   Begin
      DM1.cdsLiquidacionesAntiguas.Insert;
      DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_EXP').AsString := Dm1.cdsQry.FieldByName('FEC_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NUM_EXP').AsString := Dm1.cdsQry.FieldByName('NUM_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_MOD').AsString := Dm1.cdsQry.FieldByName('COD_MOD').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NOM_GEN').AsString := Dm1.cdsQry.FieldByName('NOM_GEN').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('LIB_ELE').AsString := Dm1.cdsQry.FieldByName('LIB_ELE').AsString;
      DM1.cdsLiquidacionesAntiguas.Post;
      DM1.cdsQry.Next;
   End;
   xSql := 'SELECT FEC_EXP, ANO||''-''||NUM_EXP NUM_EXP, COD_MOD, NOM_GEN, LIB_ELE FROM MCABBEN0_2000 WHERE NOM_GEN LIKE '+QuotedStr(Trim(xapenom)+'%');
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   While Not DM1.cdsQry.Eof do
   Begin
      DM1.cdsLiquidacionesAntiguas.Insert;
      DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_EXP').AsString := Dm1.cdsQry.FieldByName('FEC_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NUM_EXP').AsString := Dm1.cdsQry.FieldByName('NUM_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_MOD').AsString := Dm1.cdsQry.FieldByName('COD_MOD').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NOM_GEN').AsString := Dm1.cdsQry.FieldByName('NOM_GEN').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('LIB_ELE').AsString := Dm1.cdsQry.FieldByName('LIB_ELE').AsString;
      DM1.cdsLiquidacionesAntiguas.Post;
      DM1.cdsQry.Next;
   End;
   If DM1.cdsLiquidacionesAntiguas.RecordCount >  0 Then
   Begin
      Try
         FMstLiqAnt := TFMstLiqAnt.create(Self);
         FMstLiqAnt.ShowModal;
      Finally
         FMstLiqAnt.Free;
      End;
   End;
   // Fin: PRE_202207_HPC
   
   pgmulti.Enabled := True;
   pgmulti.TabIndex := 0;
   // Inicio: SPP_201304_PRE
   // Se habilita o deshabilita boton de fondo solidario
   xSql := 'SELECT count(*) REGISTROS FROM COB_FSC_DEUDA_FSC_CAB WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+ ' AND ID_EST_FSC NOT IN (''04'',''13'')';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('REGISTROS').AsInteger = 0 Then btnfonsol.Enabled := False Else btnfonsol.Enabled := True;
   // Fin: SPP_201304_PRE
   // Inicio: HPC_201809_PRE
   // Se añade procedimiento para actualizar el origen del expediente
   actoriexp;
   // Fin: HPC_201809_PRE
   // Inicio: PRE_201907_HPC
   // Se actualiza a disponible los botones para actualizar y visualizar datos
   actdatonp;
   btnfotfir.Enabled := True;
   btncreditos.Enabled := True;
   btnaportes.Enabled := True;
   btnfonsol.Enabled := True;
   btnDesApo.Enabled := True;
   btnFecCargo.Enabled := True;
   btngrasol.Enabled := True;
   // Fin: PRE_201907_HPC
End;

Procedure TFNueExpben.rgCobAsoClick(Sender: TObject);
Begin
   If rgforsolben.ItemIndex = 0 Then
   Begin
      If rgCobAso.ItemIndex = 0 Then
      Begin
         gbforpag.Visible := True;
         If dblcforpag.Text = '' Then
         Begin
            dblcforpag.Text    := '';
            meforpagodes.Text  := '';
            dblcBanco.Text     := '';
            mebancodes.Text    := '';
            measoncta.Text     := '';
            mesitcta.Text := '';
         End;
      End
      Else
      Begin
         gbforpag.Visible := False;
         dblcforpag.Text := '';
         meforpagodes.Text := '';
         dblcBanco.Text := '';
         mebancodes.Text := '';
         meAsoncta.Text := '';
         mesitcta.Text := '';
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         dblcagegir.Text := '';
         meagengir.Text := '';
      End;
   End;
End;

procedure TFNueExpben.dblcdBancoidChange(Sender: TObject);
begin
  If DM1.cdsTipBenef.Locate('TIPBENEF',dbltipbenef.Text,[]) then
     metipbenef.Text := DM1.cdsTipBenef.FieldByName('BENEFDES').AsString
  Else
  Begin
    If Length(dbltipbenef.Text) <> 2 then
    Begin
      Beep;
      dbltipbenef.Text  :='';
    End;
  End;
end;

procedure TFNueExpben.dbdtpfacinvExit(Sender: TObject);
begin
  If dbltipbenef.Text = '02' Then
  Begin
    If dbdtpfacinv.Text = '' Then
    Begin
      MessageDlg('Ingrese la fecha de fallecimiento', mtInformation, [mbOk], 0);
      dbdtpfacinv.SetFocus;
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
    End
    Else
      meAsocodmod.SetFocus;
  End;
end;

procedure TFNueExpben.mefallecimientoExit(Sender: TObject);
begin
  meAsocodmod.SetFocus;
end;

procedure TFNueExpben.dblcdreporiExit(Sender: TObject);
begin
meAsocodmod.SetFocus;
end;

Procedure TFNueExpben.dbltipbenefChange(Sender: TObject);
Begin
  mebuscacausa.Text := '';
  If (dbltipbenef.Text <> '02') And (rgforsolben.ItemIndex = 0)  Then
  Begin
    rgCobAso.Enabled := True;
    rgCobAso.ItemIndex := 0;
    gbforpag.Visible := True;
  End
  Else
  Begin
    rgCobAso.Enabled := True;
    rgCobAso.ItemIndex := 1;
    rgCobAso.Enabled := False;
    gbforpag.Visible := False;
  End;
  If Trim(dbltipbenef.Text) = '' Then
  Begin
    dbltipbenef.Text := '';
    metipbenef.Text := '';
  End;
  If Length(Trim(dbltipbenef.Text)) = 2 then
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
  dbdtpfacinv.Text := '';
End;

procedure TFNueExpben.dbltipbenefExit(Sender: TObject);
Var xSql:String;
begin
  If Trim(dbltipbenef.Text) <> '' Then
  Begin
    xSql := 'SELECT  * FROM TGE186 WHERE TIPBENEF = '+QuotedStr(dbltipbenef.Text);
    If DM1.verificaexiste(xSql) = False Then
    Begin
      MessageDlg('Tipo de beneficio no valido', mtInformation, [mbOk], 0);
      dbltipbenef.Text := '';
      dbltipbenef.SetFocus;
      Exit;
    End;
    If dbltipbenef.Text = '01' Then
    Begin
      lblfacinv.Visible := False;
      dbdtpfacinv.Visible := False;
      dbdtpfacinv.Text := '';
      rgtipret.Visible := True;
      rgtipret.SetFocus;
    End;
    If dbltipbenef.Text = '02' Then
    Begin
      If Trim(meAsoApeNomDni.Text) = '' Then
      Begin
          MessageDlg('Debe seleccionar primero al asociado.', mtInformation, [mbOk], 0);
          dbltipbenef.Text := '';
          meAsocodmod.SetFocus;
          Exit;
      End;
      If DM1.VerificaSolFall(DM1.cdsAsociado.FieldByName('ASOID').AsString) <> '1' Then
      Begin
         MessageDlg('Debe registrar y/o confirmar la solicitud de fallecimiento.', mtInformation, [mbOk], 0);
         meAsocodmod.Text := '';
         meAsocodmod.SetFocus;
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
      If rgCobAso.ItemIndex = -1 Then
      Begin
        rgCobAso.ItemIndex := 0;
        rgCobAso.Enabled := True;
      End;
    End;
  End;
End;

Procedure TFNueExpben.dblcdptoidChange(Sender: TObject);
Var xSql:String;
Begin
  If dblcdptoid.Text = '' Then
  Begin
    medptodes.Text     := '';
    dblccodofi.Text    := '';
    meofides.Text      := '';
    dblccodofi.Enabled := False;
    DM1.cdsOfDes.Close;
  End;
  If Length(dblcdptoid.Text) = 2 then
  Begin
    If DM1.cdsDpto.Locate('DPTOID', dblcdptoid.Text, []) Then
    Begin
      medptodes.Text := DM1.cdsDpto.FieldByName('DPTODES').AsString;
      dblccodofi.Enabled := True;
      dblccodofi.Text    := '';
      meofides.Text      := '';
      xSql := 'SELECT OFDESID, OFDESNOM FROM APO110 WHERE DPTOID = '+QuotedStr(dblcdptoid.Text)+' ORDER BY OFDESID';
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
      dblcdptoid.Text    := '';
      medptodes.Text     := '';
      dblccodofi.Text    := '';
      meofides.Text      := '';
      dblccodofi.Enabled := False;
      Exit;
    End;
  End;
End;

procedure TFNueExpben.dblcRepori1Exit(Sender: TObject);
begin
  If Trim(meAsocodmod.Text) = '' Then meAsocodmod.SetFocus;
end;

Procedure TFNueExpben.dblcBancoChange(Sender: TObject);
Begin
  If Trim(dblcBanco.Text) = '' Then
  Begin
    dblcBanco.Text := '';
    mebancodes.Text := '';
  End;
  If Length(dblcBanco.Text) = 2 then
  Begin
    If DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text, []) Then
    Begin
      mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
    End
    Else
    Begin
      MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
      dblcBanco.Text := '';
      mebancodes.Text := '';
    End;
  End;
End;

Procedure TFNueExpben.dblcagegir1Change(Sender: TObject);
Begin
  If Length(dblcagegir.Text) = 8 then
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

Procedure TFNueExpben.btngrasolClick(Sender: TObject);
Var xSql, xApo201log, xReg, xCobAso, xultapo, xAsoid: String;
    xFecInv, xFecFal, xestado, xforsolben: String;
    xIdeGesFal : String;
    xmoncre    : Double;
    xtipret    : String;
    xsCODCAREXP : String;
    xCAURENOTR  : String;
    xCtaAhoBCP, xCtaAhoBN  : String;
    xcodseg: String;
Begin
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
     xCAURENOTR:= QuotedStr(medescaurem.Text)
   end
   Else xCAURENOTR:= 'NULL';

   if meAsocodmod.Text='' then Exit;
   If Length(trim(DBDTPfecrecexp.Text)) <= 0 Then
   Begin
      MessageDlg('Debe Registrar la Fecha de Recepción del Expediente', mtError, [mbOk], 0);
      DBDTPfecrecexp.SetFocus;
      Exit;
   End;

   If DBDTPfecrecexp.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha de recepción no puede ser mayor al día de hoy.', mtError, [mbOk], 0);
      Exit;
   end;

   xSql:='SELECT A.CODCAREXP, TRUNC(B.FECHA) FECHA_HOJA_CARGO '
       + ' FROM DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV A, '
       + '      DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV B '
       +' WHERE A.CODCAREXP = B.CODCAREXP '
       +  ' AND B.CODCAREXPEST = ''PENDIENTE'' '
       +  ' AND A.ASOID ='''+ DM1.cdsAsociado.FieldByName('ASOID').AsString + '''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount<=0 Then
   Begin
      MessageDlg('NO existe Hoja de Cargo. ', mtError, [mbOk], 0);
      Exit;
   End;

   If DBDTPfecrecexp.Date < StrToDate(Copy(DateToStr(DM1.cdsQry.fieldbyname('FECHA_HOJA_CARGO').AsDateTime), 1, 10)) Then
   Begin
      MessageDlg('Fecha de recepción no puede ser menor a la fecha de la Hoja de Cargo ('
                 +DM1.cdsQry.fieldbyname('FECHA_HOJA_CARGO').AsString+').' , mtError, [mbOk], 0);
      Exit;
   end;
   DM1.cdssinresolver.EmptyDataSet;
   // Inicio: PRE_202304_HPC: Se modifica el Qry para controlar el registro mas actual.
   // xSql := 'SELECT OBSERVA, TO_DATE(FECHA) FECHA, CODOBS FROM OBSERVACION_ASOCIADO WHERE ASOID='+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' ORDER BY FECHA DESC';
   xSql := 'SELECT OBSERVA, FECHA, CODOBS FROM OBSERVACION_ASOCIADO WHERE ASOID='+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' ORDER BY FECHA DESC';
   // Fin: PRE_202304_HPC
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If Dm1.cdsQry.RecordCount>0 Then
   Begin
      If DM1.cdsQry.FieldByName('CODOBS').AsString <> '07' Then
      Begin
         While Not DM1.cdsQry.Eof do
         Begin
            If DM1.cdsQry.FieldByName('CODOBS').AsString = '07' then Break;
            DM1.cdssinresolver.Insert;
            DM1.cdssinresolver.FieldByName('OBSERVACION').AsString := Dm1.cdsQry.FieldByName('OBSERVA').AsString;
            // DM1.cdssinresolver.FieldByName('FECHA').AsString       := Dm1.cdsQry.FieldByName('FECHA').AsString;
            DM1.cdssinresolver.FieldByName('FECHA').AsDateTime      := Dm1.cdsQry.FieldByName('FECHA').AsDateTime;
            DM1.cdssinresolver.FieldByName('PROCEDENCIA').AsString := 'ASOCIADOS';
            DM1.cdssinresolver.Post;
            DM1.cdsQry.Next;
         End;
      End;
   End;
   xSql := 'SELECT * FROM OBS000 Where Asoid='+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND FECAPRO IS NULL';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount>0 Then
   Begin
      While Not DM1.cdsQry.Eof do
      Begin
         DM1.cdssinresolver.Insert;
         DM1.cdssinresolver.FieldByName('OBSERVACION').AsString:= Dm1.cdsQry.FieldByName('MTOOBSR').AsString;
         DM1.cdssinresolver.FieldByName('FECHA').AsString:= Dm1.cdsQry.FieldByName('FECOBSR').AsString;
         DM1.cdssinresolver.FieldByName('PROCEDENCIA').AsString:= 'CREDITOS' ;
         DM1.cdssinresolver.Post;
         DM1.cdsQry.Next;
      End;
   End;
   If DM1.cdssinresolver.RecordCount > 0 Then
   Begin
      Try
         FMstObsOtrAre := TFMstObsOtrAre.create(Self);
         FMstObsOtrAre.ShowModal;
      Finally
         FMstObsOtrAre.Free;
      End;
      MessageDlg('Levante las observaciones pendientes antes de continuar', mtInformation, [mbOk], 0);
      Exit;
   End;
   If rgCobAso.ItemIndex = 0 Then xCobAso := 'S' Else xCobAso := 'N';
   DM1.validaasociados(DM1.cdsAsociado.FieldByName('ASOID').AsString, xCobAso);

   // Validar cuenta BN
   If dblcforpag.Text = '20' Then
   Begin
      If DM1.cdsAsociado.FieldByName('SITCTA').AsString <> 'A' Then
      Begin
        MessageDlg('Cuenta de ahorros cancelada. Por favor actualice cuenta.', mtError, [mbOk], 0);
        Exit;
      End;
   End;

   If chksolicitud = True Then
   Begin
      If MessageDlg('¿ Seguro de crear el expediente de liquidación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         If dbltipbenef.Text = '01' Then
            If rgtipret.ItemIndex = -1 Then
               xtipret := '0'
            Else
               xtipret := IntToStr(rgtipret.ItemIndex)
         Else
            xtipret := '';
         xFecInv:= ''; xFecFal:= '';
         If dbltipbenef.Text = '02' Then xFecFal := dbdtpfacinv.Text;
         If dbltipbenef.Text = '03' Then xFecInv := dbdtpfacinv.Text;
         xultapo := meanoultapo.text+'/'+memesultapo.text;
         If xreingresante = 'S' Then xestado := '05' Else xestado := '01';
         If rgforsolben.ItemIndex = 0 Then xforsolben := 'S';
         If rgforsolben.ItemIndex = 1 Then xforsolben := 'O';
         xSql := 'SELECT NVL(MAX(CODCAREXP),''NULL'') CODCAREXP FROM DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV A, APO201 B'
         +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND B.ASOTIPID IN (''DO'',''CE'') AND A.CODCAREXPEST = ''PENDIENTE'''
         +' AND A.ASOID = B.ASOID';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xsCODCAREXP := DM1.cdsQry.fieldbyname('CODCAREXP').AsString;
         If rgforsolben.ItemIndex = 1 Then
         Begin
            xCobAso := '';
            dblcforpag.Text    := '';
            dblcBanco.Text     := '';
            dblcagegir.Text    := '';
            meAsoncta.Text     := '';
            mesitcta.Text := '';
         End;
         If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
         Begin
            xCtaAhoBCP := '';
            xCtaAhoBN  := '';
         End;
         If dblcforpag.Text = '20' Then
         Begin
            xCtaAhoBCP := '';
            xCtaAhoBN := Trim(meAsoncta.Text);
         End;
         If dblcforpag.Text = '22' Then
         Begin
            xCtaAhoBCP := Trim(measoncta.Text);
            xCtaAhoBN  := '';
         End;
         DM1.xInserta := 'N';

         // HPC_202501_PRE: Se modifica el procedimiento para generar el número de expediente de beneficio
         // DM1.numeroexpediente := DM1.Gennumexp;
         xSql := 'SELECT DB2ADMIN.FN_GENNUMEXP NUMEXP FROM DUAL';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         DM1.numeroexpediente := DM1.cdsQry.FieldByName('NUMEXP').AsString;
         // Fin

         DM1.DCOM1.AppServer.SOLStartTransaction;
         Try
            xSql := 'INSERT INTO DB2ADMIN.PVS301 (CIAID, PVSEXPNRO, PVSTIPBEN, ASOID, ASOCODMOD, ASOCODAUX, PVSESTADO, ASORESNOM, ASOFRESNOM, ASORESCESE,'
            +' ASOFRESCESE, PVSCAUSA, FORPAGOID, BANCOID, AGENBCOID, ASOAPENOMDNI, PVSULTAPO, PVSCOBASO, ASOFECNAC, TIPDOCCOD, ASODOCNUM, ASODNI,'
            +' USUARIO, FREG, HREG, ASOFECINV, ASOFECFAL, ASONCTA, PVSFECEXP, USUCREEXP, APENOMSOL, DNISOL, VINPARSOL, FORSOLBEN, PVSTIPRET,'
            +' VERSEDE, OFDESIDORI, TIPBENEF, CODCAUCES, DEPORIEXP, OFIORIEXP, FECRECEXP, CODCAREXP, TELEFONOSOL, DIRSOL, EMAILSOL, ZIPIDSOL, CODCAUREN,'
            +' CAURENOTR, CTAAHOCCI, CTAAHO_BCP, CORREO, CELULAR, TELEFONO)'
            +' VALUES (''02'', '+QuotedStr(DM1.numeroexpediente)+', '+QuotedStr(dbltipbenef.Text)+', '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
            +', '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString)+', '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODAUX').AsString)
            +','+QuotedStr(xestado)+', '+QuotedStr(menumresnom.Text)+', '+QuotedStr(mefecresnom.Text)+', '+QuotedStr(menumresces.Text)+', '+QuotedStr(dbdtpfecces.Text)
            +', SUBSTR('+QuotedStr(mebuscacausa.Text)+',1,50)'
            +','+QuotedStr(dblcforpag.Text)+', '+QuotedStr(dblcBanco.Text)+', '+QuotedStr(dblcagegir.Text)+', '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString)
            +', '+QuotedStr(xultapo)+', '+QuotedStr(xCobAso)+','+QuotedStr(DM1.cdsAsociado.FieldByName('ASOFECNAC').AsString)+', '+QuotedStr(DM1.cdsAsociado.FieldByName('TIPDOCCOD').AsString)
            +', '+QuotedStr(DM1.cdsAsociado.FieldByName('ASODOCNUM').AsString)+', '+QuotedStr(DM1.cdsAsociado.FieldByName('ASODNI').AsString)+', '+QuotedStr(DM1.wUsuario)
            +', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE ,'+QuotedStr(xFecInv)+', '+QuotedStr(xFecFal)+', '+QuotedStr(xCtaAhoBN)+', SYSDATE'
            +','+QuotedStr(DM1.wUsuario)+', '+QuotedStr(meapenomsol.Text)+', '+QuotedStr(meDNIsol.Text)+', '+QuotedStr(mevinparentesco.Text)+','+QuotedStr(xforsolben)
            +','+QuotedStr(xtipret)+', '+QuotedStr('S')+', '+QuotedStr(DM1.wofides)+', ' + QuotedStr(dbltipbenef.Text) + ', ' + QuotedStr(xCodCauCes)
            +','+QuotedStr(dblcdptoid.Text)+', '+QuotedStr(dblccodofi.Text)+', '+QuotedStr(DBDTPfecrecexp.Text)+ ',' + QuotedStr(xsCODCAREXP)
            +', '+QuotedStr(metelsol.Text)+', '+QuotedStr(medirsol.Text)+ ',' + QuotedStr(meemailsol.Text)+', '+QuotedStr(dblcddistritosol.Text)
         // +', '+QuotedStr(dblcdcauren.Text)+','+xCAURENOTR+','+QuotedStr(xctaahocci)+','+QuotedStr(xCtaAhoBCP)
            +', '+QuotedStr(dblcdcauren.Text)+','+xCAURENOTR+','+QuotedStr(edtCCI.Text)+','+QuotedStr(xCtaAhoBCP)
            +', '+QuotedStr(mecorreo.Text)+','+QuotedStr(mecelular.Text)+','+QuotedStr(metelefono.Text)+')';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            If (DM1.cdsAsociado.FieldByName('ASORESNOM').AsString <> menumresnom.text) Or (DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString  <> mefecresnom.Text)  Then
            Begin
               xSql := 'UPDATE DB2ADMIN.APO205 SET RESFVIG = ''N'' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND RESID = ''01'' ';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               xSql := 'INSERT INTO DB2ADMIN.APO205 (ASOID, ASOCODMOD, ASOCODAUX, ASONRES, ASOFRES, RESID, RESFVIG, USUARIO, FREG, HREG)'
               +' VALUES ('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString)
               +','+QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODAUX').AsString)+','+QuotedStr(menumresnom.Text)+','+QuotedStr(mefecresnom.Text)+', ''01'', ''S'', '
               +QuotedStr(DM1.wUsuario)+','+'TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE )';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            End;
            If (DM1.cdsAsociado.FieldByName('ASORESCESE').AsString <> menumresces.text) Or (DM1.cdsAsociado.FieldByName('ASOFRESCESE').AsString <> dbdtpfecces.text) Then
            Begin
               xSql := 'UPDATE APO205 SET RESFVIG = ''N'' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND RESID = ''04'' ';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               xSql := 'INSERT INTO APO205 (ASOID, ASOCODMOD, ASOCODAUX, ASONRES, ASOFRES, RESID, RESFVIG, USUARIO, FREG, HREG)'
               +' VALUES ('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString)
               +','+QuotedStr(DM1.cdsAsociado.FieldByName('ASOCODAUX').AsString)+','+QuotedStr(menumresces.Text)+','+QuotedStr(dbdtpfecces.text)+', ''04'', ''S'', '
               + QuotedStr(DM1.wUsuario)+','+'TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE )';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            End;
            xSql := 'UPDATE DB2ADMIN.APO201 SET ASORESNOM = '+QuotedStr(menumresnom.Text)+', ASOFRESNOM = '+QuotedStr(mefecresnom.Text)
            +', ASORESCESE = '+QuotedStr(menumresces.Text)+', ASOFRESCESE = '+QuotedStr(dbdtpfecces.text);
            If dbltipbenef.Text = '02' Then
               xSql := xSql + ', FALLECIDO = ''S'', TIPO_FALL_ID = ''X LIQ.FALL''';
            xSql := xSql + ' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
            QuotedStr(xSql)+','+
            QuotedStr(DM1.wUsuario)+','+
            QuotedStr('PRE')
            +', ''S'' ); END;';
            DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
            xAsoid := DM1.cdsAsociado.FieldByName('ASOID').AsString;
            If Not DM1.inserta_aso_resolucion(xAsoid) Then
               MessageDlg('El expediente fue registrado con errores en la tabla de resoluciones', mtInformation, [mbOk], 0)
            Else
               DM1.xCnd := 'I';
            DM1.DCOM1.AppServer.SOLCommit;
            MessageDlg('Grabación Ok', mtInformation, [mbOk], 0);
            DM1.xInserta := 'S';
         Except
            DM1.xInserta := 'N';
            MessageDlg('Error al intentar actualizar la Base de datos', mtInformation, [mbOk], 0);
            DM1.DCOM1.AppServer.SOLRollBack;
            Exit;
         End;
         If DM1.xInserta = 'S' Then
         Begin
            xcodseg := DM1.CodigoSeguimiento(DM1.cdsAsociado.FieldByName('ASOID').AsString, DM1.numeroexpediente);
            // REGISTRADO
            xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.numeroexpediente)
            +', ''01'', ''01'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL,'+QuotedStr(xcodseg)+'); End;';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            // RECEPCIONADO
            xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.numeroexpediente)
            +', ''02'', ''01'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL,'+QuotedStr(xcodseg)+'); End;';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            DM1.registrasuceso(xAsoid, dbltipbenef.Text, mebuscacausa.Text, dbdtpfacinv.Text);
         End;
         xSql := 'SELECT A.CIAID, A.PVSEXPNRO, A.PVSTIPBEN, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSESTADO, A.PVSCAUSA, A.FORPAGOID, A.BANCOID, A.PVSULTAPO,'
         +' A.USUARIO, A.FREG, A.HREG, A.AGENBCOID, A.REPRID, A.PVSCOBASO, A.ASOAPENOMDNI, A.ASONCTA, A.PVSLBENNR, A.PVSLFECBE, A.ASORESNOM, A.ASOFRESNOM,'
         +' A.ASORESCESE, A.ASOFRESCESE, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI, A.ASOFECINV, A.ASOFECFAL, A.OFDESIDORI, A.DISORIEXP, A.USU_ANU,'
         +' A.FEC_ANU, A.COM_ANU, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, TO_DATE(A.PVSFECEXP) PVSFECEXP, A.USUCREEXP, A.APENOMSOL, A.DNISOL, A.VINPARSOL, A.FORSOLBEN,'
         +' A.PVSTIPRET, A.GENPORWEB, A.VERSEDE, A.CONOFIDE, A.COD_ERR_DNI, A.OBS_MEMO_ACTUAL, A.TIPBENEF, NVL(A.CODCAUCES,''XXXX'') CODCAUCES, A.DEPORIEXP,'
         +' A.OFIORIEXP, A.FECRECEXP, A.CODCAREXP, A.DIRSOL, A.EMAILSOL, A.TELEFONOSOL, A.ZIPIDSOL, A.CODCAUREN, A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.ESTTRAEXPVIR,'
         +' TO_DATE(A.FECTRAEXPVIRT) FECTRAEXPVIRT, A.USUTRAEXPVIRT,  A.IDTRAVIRTUAL, F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM,'
         +' B.AUTDESAPO, B.FECAUTDESAPO, A.TELEFONOSOL, A.DIRSOL, A.EMAILSOL, A.ZIPIDSOL, A.CODCAUREN,A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.IDTRAVIRTUAL, A.USR_VERI_ACEPTA, A.CODCAREXP,'
         +' A.FEC_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID, TRIM(C.PVSESTDES)|| CASE WHEN A.PVSESTADO IN (''01'',''05'') AND  A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO'
         +' FROM PVS301 A, APO201 B, PVS102 C, TGE186 D, COB201 E, TGE159 F'
         +' WHERE A.ASOID = '+QuotedStr(xAsoid)+' AND PVSEXPNRO = '+QuotedStr(DM1.numeroexpediente)
         +' AND A.ASOID = B.ASOID And A.PVSESTADO = C.PVSESTDSG AND C.PVSDOC = ''E'' AND A.PVSTIPBEN = D.TIPBENEF  AND A.TIPDOCCOD = F.TIPDOCCOD(+)'
         +' AND A.REPRID = E.REPRID(+)'
         +' ORDER BY A.FREG DESC';
         DM1.cdsExpLiq.Close;
         DM1.cdsExpLiq.DataRequest(xSql);
         DM1.cdsExpLiq.Open;
         DM1.Carga_cdsAsociado(xAsoid);
         btngrasol.Enabled := False;
         btncerrar.OnClick(btncerrar);
      End;
   End;
End;

Function TFNueExpben.chksolicitud: Boolean;
Var xSql, xvalren, xasoid:String;
Begin
   If Trim(DBDTPfecrecexp.Text) = '' Then
   Begin
      MessageDlg('Debe ingresar fecha de recepción del expediente.', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If rgforsolben.ItemIndex = -1 Then
   Begin
      MessageDlg('Seleccione el tipo de origen de la solicitud', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If DM1.cdsincompletos.RecordCount > 0 Then
   Begin
      MessageDlg('Existen datos por actualizar, pase por el modulo de asociados', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;

   xasoid := DM1.cdsAsociado.FieldByName('ASOID').AsString;
   xvalren := 'N';
   // Validando datos de RECNIEC
   // Validando DNI
   xSql := 'SELECT A.FECCAD FROM VAL_DAT_ASO A, CAMPOS_VALIDA B WHERE A.ASOID = '+QuotedStr(xasoid)
   +' AND A.CAMPO = ''ASODNI'' AND NVL(A.STATUS,''X'') = ''S'' AND (A.CAMPO = B.CAMPO AND NVL(B.VALPER, ''X'') <> ''S'' AND A.FECCAD < SYSDATE)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then   xvalren := 'S';
   // Validando Apelido Paterno
   xSql := 'SELECT A.FECCAD FROM VAL_DAT_ASO A, CAMPOS_VALIDA B WHERE A.ASOID = '+QuotedStr(xasoid)
   +' AND A.CAMPO = ''ASOAPEPATDNI'' AND NVL(A.STATUS,''X'') = ''S'' AND (A.CAMPO = B.CAMPO AND NVL(B.VALPER, ''X'') <> ''S'' AND A.FECCAD < SYSDATE)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then   xvalren := 'S';
   // Validando Apelido Materno
   xSql := 'SELECT A.FECCAD FROM VAL_DAT_ASO A, CAMPOS_VALIDA B WHERE A.ASOID = '+QuotedStr(xasoid)
   +' AND A.CAMPO = ''ASOAPEMATDNI'' AND NVL(A.STATUS,''X'') = ''S'' AND (A.CAMPO = B.CAMPO AND NVL(B.VALPER, ''X'') <> ''S'' AND A.FECCAD < SYSDATE)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then xvalren := 'S';
   // Validando Nombres
   xSql := 'SELECT A.FECCAD FROM VAL_DAT_ASO A, CAMPOS_VALIDA B WHERE A.ASOID = '+QuotedStr(xasoid)
   +' AND A.CAMPO = ''ASONOMDNI'' AND NVL(A.STATUS,''X'') = ''S'' AND (A.CAMPO = B.CAMPO AND NVL(B.VALPER, ''X'') <> ''S'' AND A.FECCAD < SYSDATE)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then   xvalren := 'S';
   // Validando Sexo
   xSql := 'SELECT A.FECCAD FROM VAL_DAT_ASO A, CAMPOS_VALIDA B WHERE A.ASOID = '+QuotedStr(xasoid)
   +' AND A.CAMPO = ''ASOSEXO'' AND NVL(A.STATUS,''X'') = ''S'' AND (A.CAMPO = B.CAMPO AND NVL(B.VALPER, ''X'') <> ''S'' AND A.FECCAD < SYSDATE)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then xvalren := 'S';
   // Validando Fecha de Nacimiento
   xSql := 'SELECT A.FECCAD FROM VAL_DAT_ASO A, CAMPOS_VALIDA B WHERE A.ASOID = '+QuotedStr(xasoid)
   +' AND A.CAMPO = ''ASOFECNAC'' AND NVL(A.STATUS,''X'') = ''S'' AND (A.CAMPO = B.CAMPO AND NVL(B.VALPER, ''X'') <> ''S'' AND A.FECCAD < SYSDATE)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount = 0 Then xvalren := 'S';
   If xvalren = 'N' Then
   Begin
      MessageDlg('Los datos capturados de RENIEC ya caducaron', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Primeros datos de la liquidación
   // Ubigeo del asociado
   If DM1.cdsAsociado.FieldByName('ZIPID').AsString = '' Then
   Begin
      MessageDlg('Ingrese el ubigeo del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   // regimen de pensión
   If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '' Then
   Begin
      // INICIO: HPC_201704_PRE
      // Se añade tilde a la palabra "regimen"
      //MessageDlg('Registre el tipo de regimen de pensión', mtInformation, [mbOk], 0);
      MessageDlg('Registre el tipo de régimen de pensión', mtInformation, [mbOk], 0);
      // FIN: HPC_201704_PRE
      dbltipbenef.SetFocus;
      Result := False;
      Exit;
   End;
   // Tipo de beneficio
   If dbltipbenef.Text = '' Then
   Begin
      MessageDlg('Ingrese el tipo de beneficio', mtInformation, [mbOk], 0);
      dbltipbenef.SetFocus;
      Result := False;
      Exit;
   End;
   // Inicio: HPC_201605_PRE --Se retira
   //Departamento de origen del expediente
   // If dblcdistid.Text = ''  Then
   If dblcdptoid.Text = ''  Then
   Begin
      //  MessageDlg('Ingrese el origen del expediente', mtInformation, [mbOk], 0);
      MessageDlg('Debe ingresar el departamento de origen del expediente', mtInformation, [mbOk], 0);
      dblcdptoid.SetFocus;
      Result := False;
      Exit;
   End;
   // Oficina del departamento de origen del expediente
   If dblccodofi.Text = ''  Then
   Begin
      MessageDlg('Debe ingresar la oficina del departamento de origen del expediente.', mtInformation, [mbOk], 0);
      dblccodofi.SetFocus;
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
         MessageDlg('Ingrese la fecha de fallecimiento', mtInformation, [mbOk], 0);
         dbdtpfacinv.SetFocus;
         Result := False;
         Exit;
      End;
   End;
   //Verificar en el caso que sea por invalidez
   If dbltipbenef.Text = '03' Then
   Begin
      If dbdtpfacinv.Text = '' Then
      Begin
         MessageDlg('Ingrese la fecha de invalidez', mtInformation, [mbOk], 0);
         dbdtpfacinv.SetFocus;
         Result := false;
         Exit;
      End;
   End;
   //Datos personales del asociado
   //Verificando si se ha seleccionado al asociado
   If meAsocodmod.Text = '' Then
   Begin
      MessageDlg('Seleccione el asociado', mtInformation, [mbOk], 0);
      meAsocodmod.SetFocus;
      Result := False;
      Exit;
   End;
   //Verificando datos del asociado
   If meAsoApeNomDni.Text = '' Then
   Begin
      MessageDlg('Ingrese los apellidos y nombre(s) del cesante ', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando DNI
   If meAsoDocNum.Text = '' Then
   Begin
      MessageDlg('Ingrese el número de DNI del cesante', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando UGEL
   If meUseid.Text = '' Then
   Begin
      MessageDlg('Ingrese los datos de la UGEL del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   //Verificando UPAGOID
   If meUpagoid.Text = '' Then
   Begin
    MessageDlg('Ingrese los datos de la unidad de pago del asociado', mtInformation, [mbOk], 0);
    Result := False;
    Exit;
  End;
  //Verificando UPROID
  If meUproid.Text = '' Then
  Begin
    MessageDlg('Ingrese los datos de la unidad de proceso del asociado', mtInformation, [mbOk], 0);
    Result := False;
    Exit;
  End;
  // Dirección domiciliaria
  If meAsodir.Text = '' Then
  Begin
    MessageDlg(' Actualice la dirección del asociado ', mtInformation, [mbOk], 0);
    btncerrar.SetFocus;
    Result := False;
    Exit;
  End;
  // Ubigeo de la dirección del asociado
  If meAsozipdes.Text = '' Then
  Begin
    MessageDlg(' Actualice el ubigeo de la dirección del asociado ', mtInformation, [mbOk], 0);
    btncerrar.SetFocus;
    Result := False;
    Exit;
  End;
  //Resoluciones del asociado
  //Verifica el numero de resolución de nombramiento
  If menumresnom.Text = '' Then
  Begin
    MessageDlg('Ingrese el número de resolución de nombramiento', mtInformation, [mbOk], 0);
    pgmulti.TabIndex := 1;
    menumresnom.SetFocus;
    Result := False;
    Exit;
  End;
  //Verifica fecha de resolución de nombramiento
  If mefecresnom.Text = '' Then
  Begin
    MessageDlg('Ingrese la fecha de resolución de nombramiento', mtInformation, [mbOk], 0);
    pgmulti.TabIndex := 1;
    mefecresnom.SetFocus;
    Result := False;
    Exit;
  End;
  //Verifica numero de resolución de cese
  If menumresces.Text = '' Then
  Begin
    MessageDlg('Ingrese el número de resolución de cese', mtInformation, [mbOk], 0);
    pgmulti.TabIndex := 1;
    menumresces.SetFocus;
    Result := False;
    Exit;
  End;
  //Verifica fecha de resolución de cese
  If dbdtpfecces.Text = '' Then
  Begin
    MessageDlg('Ingrese la fecha de resolución de cese', mtInformation, [mbOk], 0);
    pgmulti.TabIndex := 1;
    dbdtpfecces.SetFocus;
    Result := False;
    Exit;
  End;
  //verifica si fecha de cese es menor a la fecha de nombramiento
  If dbdtpfecces.Date < StrToDate(mefecresnom.Text) Then
  Begin
    MessageDlg('Fecha de resolución de cese es menor a la fecha de resolución de nombramiento', mtInformation, [mbOk], 0);
    pgmulti.TabIndex := 1;
    dbdtpfecces.SetFocus;
    Result := False;
    Exit;
  End;
  // Verificando fecha de nombramiento para el caso de reingresante.
  //Verificando si cobra el asociado
  // Inicio: HPC_201802_PRE
  // Se valida forma de pago solo si la forma de pago es por solicitud del beneficiario
  // Inicio: PRE_201908_HPC
  // Se añade validación de forma de pago CCI
  If rgforsolben.ItemIndex = 0 Then
  Begin
     pgmulti.TabIndex := 0;
     If rgCobAso.ItemIndex = 0 Then
     Begin
     //Verificando si ingreso la forma de pago
       If dblcforpag.text = '' Then
       Begin
         MessageDlg('Ingrese la forma de pago', mtInformation, [mbOk], 0);
         dblcforpag.SetFocus;
         Result := false;
         Exit;
       End;
       //Si es cheque
       // 01	CHEQUE CONVENIOS (BCO.CREDITO)
       If dblcforpag.text = '01' Then
       Begin
         If dblcBanco.Text = '' Then
         Begin
           MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
           dblcBanco.SetFocus;
           Result := False;
           Exit;
         End;
         dblcagegir.Text := '';
         meagengir.Text  := '';
         measoncta.Text  := '';
         mesitcta.Text := '';
      // xctaahocci      := '';
         edtCCI.Text := '';
       End;
       //Si es giros a agencias
       If dblcforpag.text = '05' Then
       Begin
         If dblcBanco.Text = '' Then
         Begin
           MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
           dblcBanco.SetFocus;
           Result := False;
           Exit;
         End;
         If dblcagegir.Text = '' Then
         Begin
           MessageDlg('Ingrese la agencia del banco', mtInformation, [mbOk], 0);
           dblcagegir.SetFocus;
           Result := False;
           Exit;
         End;
         measoncta.Text  := '';
         mesitcta.Text := '';
      // xctaahocci      := '';
         edtCCI.Text := '';
       End;
       //Si es abono en cuenta
       If dblcforpag.text = '06' Then
       Begin
         // Verificando si se ingreo el banco
         If dblcBanco.Text = '' Then
         Begin
           MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
           dblcBanco.SetFocus;
           Result := False;
           Exit;
         End;
         // verificando que exista cuenta
         If meAsoncta.Text = '' Then
         Begin
           MessageDlg('Ingrese el número de la cuenta del banco', mtInformation, [mbOk], 0);
           meAsoncta.SetFocus;
           Result := False;
           Exit;
         End;
         dblcagegir.Text := '';
         meagengir.Text  := '';
      // xctaahocci      := '';
         edtCCI.Text := '';
       End;
       //Si es abono en cuenta de ahorros
       // 11	LIBRETA DE AHORRO
       If dblcforpag.text = '11' Then
       Begin
         If dblcBanco.Text = '' Then
         Begin
           MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
           dblcBanco.SetFocus;
           Result := False;
           Exit;
         End;
         dblcagegir.Text := '';
         meagengir.Text  := '';
         measoncta.Text  := '';
         mesitcta.Text := '';
      // xctaahocci      := '';
         edtCCI.Text := '';
       End;
       // 20	TRANSFERENCIA INTERBANCARIA DEL BCP AL B.N.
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
       // 22	TRANSFERENCIA BANCARIA BANCO DE CRÉDITO
       If dblcforpag.Text = '22' Then
       Begin
          If dblcBanco.Text = '' Then
          Begin
             MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
             dblcBanco.SetFocus;
             Result := False;
             Exit;
     End;
          If dblcBanco.Text = '03' Then
          Begin
             If (Length(trim(meAsoncta.Text))>0)  AND (Length(trim(meAsoncta.Text))<>14) Then
             Begin
                ShowMessage('La cuenta del BCP debe ser de 14 caracteres.(numéricos)');
                meAsoncta.SelectAll;
                meAsoncta.SetFocus;
                exit;
             End;
          End
          Else
          Begin
             MessageDlg('Banco no valido para esta forma de pago.', mtError, [mbOk], 0);
             dblcBanco.SetFocus;
             Exit;
          End;
       End;
       // 16	ORDEN DE PAGO BANCO DE CRÉDITO
       If dblcforpag.Text = '16' Then
       Begin
          If dblcBanco.Text = '' Then
          Begin
             MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
             dblcBanco.SetFocus;
             Result := False;
             Exit;
          End;
          If dblcBanco.Text <> '03' Then
          Begin
             MessageDlg('Banco no valido para esta forma de pago.', mtError, [mbOk], 0);
             dblcBanco.SetFocus;
             Exit;
  End;
       End;
     End;
  End;

  // Fin: PRE_201908_HPC
  // Fin: HPC_201802_PRE
  // Revisando ultimos aportes
  If Copy(dbdtpfecces.Text,7,4)+Copy(dbdtpfecces.Text,4,2) < '199701' Then
  Begin
    meanoultapo.Text := Copy(dbdtpfecces.Text,7,4);
    memesultapo.Text := Copy(dbdtpfecces.Text,4,2);
  End
  Else
  Begin
    If Length(trim(meanoultapo.Text)) <> 4 Then
    Begin
      MessageDlg('Existe una inconsistencia en el año del ultimo aporte', mtInformation, [mbOk], 0);
      pgmulti.TabIndex := 2;
      meanoultapo.SetFocus;
      Result := False;
      Exit;
    End;
    If StrToInt(meanoultapo.Text) >  StrToInt(Copy(DateToStr(Date),7,4)) Then
    Begin
      MessageDlg('Existe una inconsistencia en el año del ultimo aporte.'+#13+'Año del ultimo aporte mayor al año actual', mtInformation, [mbOk], 0);
      pgmulti.TabIndex := 2;
      meanoultapo.SetFocus;
      Result := False;
      Exit;
    End;
    If Length(trim(memesultapo.Text)) <> 2 Then
    Begin
      MessageDlg('Existe una inconsistencia en el mes del ultimo aporte', mtInformation, [mbOk], 0);
      pgmulti.TabIndex := 2;
      memesultapo.SetFocus;
      Result := False;
      Exit;
    End;
    If (StrToInt(memesultapo.Text) < 1) Or (StrToInt(memesultapo.Text) > 12) Then
    Begin
      MessageDlg('El rango de los meses deben estar entre 1 y 12', mtInformation, [mbOk], 0);
      pgmulti.TabIndex := 2;
      memesultapo.SetFocus;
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
           pgmulti.TabIndex := 3;
           meDNIsol.SetFocus;
           Result := False;
           Exit;
        End;
        If Trim(meapenomsol.Text) = '' Then
        Begin
           MessageDlg('Debe registrar apellidos y nombres del solicitante.', mtInformation, [mbOk], 0);
           pgmulti.TabIndex := 3;
           meapenomsol.SetFocus;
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
        pgmulti.TabIndex := 3;
        meDNIsol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(meapenomsol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar apellidos y nombres del solicitante', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        meapenomsol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(mevinparentesco.Text) = '' Then
     Begin
        MessageDlg('Debe registrar el parentesco con el asociado.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        mevinparentesco.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(metelsol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar como mínimo un número de teléfono del solicitante.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        metelsol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(medirsol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar la dirección del solicitante.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        medirsol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(dblcddptoidsol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar el código de departamento del solicitante.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        dblcddptoidsol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(dblcdProvinciasol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar el código de provincia del solicitante.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        dblcdProvinciasol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(dblcddistritosol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar el código de distrito del solicitante.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        dblcddistritosol.SetFocus;
        Result := False;
        Exit;
     End;
     If Trim(meemailsol.Text) = '' Then
     Begin
        MessageDlg('Debe registrar el correo electronico del solicitante.', mtInformation, [mbOk], 0);
        pgmulti.TabIndex := 3;
        meemailsol.SetFocus;
        Result := False;
        Exit;
     End;
  End;
  If Trim(mebuscacausa.Text) = '' Then
  Begin
     MessageDlg('Debe registrar el motivo de la causa de cese.', mtInformation, [mbOk], 0);
     mebuscacausa.SetFocus;
     Result := False;
     Exit;
  End;
  // Fin: HPC_201809_PRE
  Result := True;
End;

procedure TFNueExpben.btncerrarClick(Sender: TObject);
begin
   If btngrasol.Enabled = True Then
   Begin
      If MessageDlg('¿Seguro que desea salir?', mtConfirmation, [mbYes, mbNo], 0) = mrNo Then
         Exit;
   End;
   FNueExpben.Close;
end;

procedure TFNueExpben.btncreditosClick(Sender: TObject);
var xSql:String;
begin
   // xSql := 'SELECT ASOID, CREDID, CREINTERES, CREDFLAT, ASOTIPID, SUBSTR(CREDID,10,6) NUMERO, CREFOTORG, TMONABR, CREMTOOTOR,'
   // +' CRENUMCUO, CRESDOACT, TIPCREDES, CREESTADO, TIPDESEID, TIPCREID, USUARIO, FORPAGOID, TASFONDES, OFDESID FROM CRE301'
   // +' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND CREESTID NOT IN (''04'',''13'') ORDER BY CREFOTORG';
   // DM1.cdsCreditos.Close;
   // DM1.cdsCreditos.DataRequest(xSql);
   // DM1.cdsCreditos.Open;
   //   If DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString = '' Then

  DM1.xFlgCreAnteLiq := 'S';
  xSql := 'SELECT ASOID, CREDID, CREINTERES, CREDFLAT, ASOTIPID, SUBSTR(CREDID,10,6) NUMERO, CREFOTORG, TMONABR, CREMTOOTOR, CREESTID,'
  +' CRENUMCUO, CRESDOACT, TIPCREDES, CREESTADO, TIPDESEID, TIPCREID, USUARIO, FORPAGOID, TASFONDES, OFDESID FROM CRE301'
  +' WHERE ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND CREESTID = ''02'' ORDER BY CREFOTORG DESC';

   //Else
   //   xSql := 'SELECT A.ASOID, A.CREDID, A.CREINTERES, A.CREDFLAT, A.ASOTIPID, SUBSTR(A.CREDID,10,6) NUMERO, A.CREFOTORG, A.TMONABR, A.CREMTOOTOR, A.CRENUMCUO, A.CRESDOACT,'
   //   +' A.TIPCREDES, A.CREESTID, A.CREESTADO, A.TIPDESEID, A.TIPCREID, A.USUARIO, A.FORPAGOID, A.TASFONDES, A.OFDESID'
   //   +' FROM CRE301 A, CRE310 B WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND A.CREESTID NOT IN (''04'',''13'')'
   //   +' AND B.CREESTID NOT IN (''04'',''13'',''99'') AND B.NUMDEV IS NULL AND A.ASOID = B.ASOID AND A.CREDID = B.CREDID AND B.NROOPE = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString)
   //   +' GROUP BY A.ASOID, A.CREDID, A.CREINTERES, A.CREDFLAT, A.ASOTIPID, SUBSTR(A.CREDID,10,6),            A.CREFOTORG, A.TMONABR, A.CREMTOOTOR, A.CRENUMCUO, A.CRESDOACT,'
   //   +' A.TIPCREDES, A.CREESTID, A.CREESTADO, A.TIPDESEID, A.TIPCREID, A.USUARIO, A.FORPAGOID, A.TASFONDES, A.OFDESID';
   DM1.cdsCreditos.Close;
   DM1.cdsCreditos.DataRequest(xSql);
   DM1.cdsCreditos.Open;

   {
   xSql := 'SELECT A.ASOID, A.CREDID, A.CREINTERES, A.CREDFLAT, A.ASOTIPID, SUBSTR(A.CREDID,10,6) NUMERO, A.CREFOTORG, A.TMONABR, A.CREMTOOTOR,'
   +' A.CRENUMCUO, A.CRESDOACT, A.TIPCREDES, A.CREESTID, A.CREESTADO, A.TIPDESEID, A.TIPCREID, A.USUARIO, A.FORPAGOID, A.TASFONDES, A.OFDESID, NULL CANCELA_PREVISION'
   +' FROM CRE301 A'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+' AND A.CREESTID = ''02''';
   DM1.cdsCreditos.Close;
   DM1.cdsCreditos.DataRequest(xSql);
   DM1.cdsCreditos.Open;
   }

   Try
      fMstCre := TfMstCre.create(Self);
      fMstCre.ShowModal;
   Finally
      fMstCre.Free;
   end;
end;

//Inicio PRE_201908_HPC
// Cuenta individual
Procedure TFNueExpben.btnaportesClick(Sender: TObject);
 VAR xsql:String;
Begin
  FPrincipal.CreaDM_CtaInd;
   xSql := 'SELECT A.*, C.ASOTIPDES, C.ASOTIPABR, B.USENOM FROM APO201 A, APO101 B, APO107 C'
      + ' WHERE A.ASOID = ' + DM1.cdsAsociado.FieldByName('ASOID').AsString
      + ' AND A.USEID = B.USEID'
      + ' AND A.UPAGOID = B.UPAGOID AND A.UPROID = B.UPROID AND A.ASOTIPID = C.ASOTIPID';
   DMCI.cdsAsociado.Close;
   DMCI.cdsAsociado.DataRequest(xSql);
   DMCI.cdsAsociado.Open;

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
   DMCI.xpvslbennr := '';
   DMCI.xSgr := 'R';
  Try
     Fnuerepcueind2 := TFnuerepcueind2.create(Self);
     Fnuerepcueind2.ShowModal;
   Finally
      Fnuerepcueind2.Free;
   End;
End;
//Fin PRE_201908_HPC

procedure TFNueExpben.dbdtpfeccesExit(Sender: TObject);
begin
 // HPC_202501_PRE: Se controla que la fecha de cese sea hasta el día de hoy.
 If  DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsDateTime > dbdtpfecces.Date Then
 Begin
   MessageDlg('La fecha de cese debe ser mayor a la fecha de nombramiento.', mtError, [mbOk], 0);
   dbdtpfecces.Text := '';
   dbdtpfecces.SetFocus;
   Exit;
 End;
 If dbdtpfecces.Date > Now Then
 Begin
   MessageDlg('Fecha de cese no puede ser mayor a la fecha actual.', mtError, [mbOk], 0);
   dbdtpfecces.Text := '';
   dbdtpfecces.SetFocus;
   Exit;
 End;
 btngrasol.SetFocus;
end;

procedure TFNueExpben.dblcagegirChange(Sender: TObject);
begin
  If Trim(dblcagegir.Text) = '' Then
  Begin
    meagengir.Text := '';
    dblcagegir.Text := '';
  End;
  If Length(dblcagegir.Text) = 8 then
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
end;

procedure TFNueExpben.FormClose(Sender: TObject; var Action: TCloseAction);
var
   xSQL : String;
begin
   if xMarcaPRE then
   begin
      xSQL := 'begin '
      +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
      + quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + '); '
      +'end; ';
      DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      xMarcaPRE := False;
   end;
   DM1.cdsTipBenef.Close;
   Action := caFree;
end;


procedure TFNueExpben.timeralertaTimer(Sender: TObject);
begin
  If pnlalerta.Visible = True Then pnlalerta.Visible := False Else pnlalerta.Visible := true;
end;

// Inicio: PRE_201908_HPC
// Se añade a la validación la forma de pago Transferencia Interbancaria
{
Procedure TFNueExpben.dblcforpagExit(Sender: TObject);
Var xSql:String;
Begin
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
      // 01	CHEQUE CONVENIOS (BCO.CREDITO), 11	LIBRETA DE AHORRO, 16	ORDEN DE PAGO BANCO DE CRÉDITO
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
         dblcagegir.Text := '';
         meAsoncta.Text := '';
         mesitcta.Text := '';
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         gbctacci.Visible := False;
      End;

      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '16') Then
      Begin
         gbctacci.Visible := False;
         dblcBanco.Enabled := False;
      End;

      // 19 BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.), 18	DEPOSITO EN CUENTA
      If (dblcforpag.Text = '18') Or (dblcforpag.Text = '19') Then
      Begin
         gbctacci.Visible := False;
         lblasoncta.Visible := True;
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
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         mesitcta.Text := DM1.cdsAsociado.FieldByName('SITCTA').AsString;
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
      End;
      If dblcforpag.Text = '05' Then
      Begin
         gbctacci.Visible := False;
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
         mesitcta.Text := '';
      // ctacci.Text := '';
      // mepre1ctaahocci.Text := '';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         gbctacci.Visible := False;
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
         dblcBanco.Text := '04';
         dblcBanco.Enabled := False;
         gbctacci.Visible := True;
      // lblctaahocci.Top := 96;
      // lblctaahocci.Left := 5;
      // ctacci.MaxLength := 17;
      // mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
         meAsoncta.Text       := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         mesitcta.Text := DM1.cdsAsociado.FieldByName('SITCTA').AsString;
      // ctacci.Text          := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
      // lblCCI.Caption := '';
      // ctacci.SetFocus;
         pnlasoncta.Enabled := False;
      End;
      If dblcforpag.Text = '22' Then
      Begin
         lblasoncta.Visible := True;
         meAsoncta.Text := '';
         mesitcta.Text := '';
         meAsoncta.MaxLength := 14;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlasoncta.Enabled := True;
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
         dblcBanco.Enabled := False;
         meAsoncta.SetFocus;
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


procedure TFNueExpben.dblcBancoExit(Sender: TObject);
Var xSql:String;
begin
  If Trim(dblcBanco.Text) <> '' Then
  Begin
    xSql := 'SELECT * FROM TGE105 WHERE BANCOID = '+QuotedStr(dblcBanco.Text);
    If DM1.verificaexiste(xSql) = False Then
    Begin
      MessageDlg('Código de banco no valido', mtInformation, [mbOk], 0);
      dblcBanco.Text := '';
      dblcBanco.SetFocus;
      Exit;
    End;
  End;
End;

procedure TFNueExpben.dblcagegirExit(Sender: TObject);
Var xSql:String;
begin
  If Trim(dblcagegir.Text) <> '' Then
  Begin
    xSql := 'SELECT * FROM COB102 WHERE AGENBCOID = '+QuotedStr(dblcagegir.Text);
    If DM1.verificaexiste(xSql) = False Then
    Begin
      MessageDlg('Código de agencia no valida', mtInformation, [mbOk], 0);
      dblcagegir.Text := '';
      dblcagegir.SetFocus;
      Exit;
    End;
  End;
End;

procedure TFNueExpben.timerobservacionTimer(Sender: TObject);
begin
  If redit.Visible = True Then
    redit.Visible := False
  Else
    redit.Visible := True;
end;

procedure TFNueExpben.btnfotfirClick(Sender: TObject);

begin
   Try
    Fmstfotder := TFmstfotder.create(Self);
    Fmstfotder.ShowModal;
   Finally
    Fmstfotder.Free;
   End;
end;

Procedure TFNueExpben.ImgFotoConfirmeDblClick(Sender: TObject);
Begin
  Try
    fmstdatrec := Tfmstdatrec.create(Self);
    fmstdatrec.ShowModal;
  Finally
    fmstdatrec.Free;
  End;
End;

procedure TFNueExpben.meAsocodmodKeyPress(Sender: TObject; var Key: Char);
var
   xSQL : String;
begin
  If Key = #13 then
  Begin
    If Length(Trim(meAsocodmod.Text))>10 Then
    Begin
      MessageDlg('Código Modular No Puede Tener Mas De 10 Caracteres...!', mtError, [mbOk], 0);
      meAsocodmod.Text:='';
      Exit;
    End;
    meAsocodmod.Text:=Format('%.10d',[StrToInt(meAsocodmod.Text)]);
    DM1.cdsAsociado.Close;
    DM1.cdsAsociado.DataRequest('Select * From APO201 Where ASOCODMOD LIKE '+QuotedStr(Trim(meAsocodmod.Text)+'%'));
    DM1.cdsAsociado.Open;
    If DM1.cdsAsociado.RecordCount = 1 Then
    Begin
       xpuedeingresarmantenimiento:='S';
       ImgFotoConfirme.Visible := False;
       ImgFirmaConfirme.Visible := False;
       limpia;
       // se controla para que si el Asociado se encuentra en actualización por el módulo de Asociados
       // no pueda ingresar a esta opción, ya que tembién actualiza el Maestro de Asociados
       if DM1.IndicaAsociadoEnAct(DM1.cdsAsociado.FieldByName('ASOID').AsString) then
       begin
          ErrorMsg('Módulo de Previsión', 'Existe otra opción que puede estar actualizando datos del Asociado'+chr(13)
                                         +'no se puede ejecutar en simultáneo con esta Opción');
          xpuedeingresarmantenimiento:='N';
          exit;
       end;
       // marca el registro del Asociado en Maestro de Asociados, para que no pueda sea actualizado por otro lado
       xSQL := 'begin '
              +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                                       +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + ');'
                                       +'end; ';
       DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
       xMarcaPRE := True;
       xpuedeingresarmantenimiento:='S';
       llena;
       If DM1.cdsAsociado.FieldByName('AUTDESAPO').AsString <> 'S' Then
          If meAsocodmod.Text <> '' Then mueautdesapo;
       pgmulti.TabIndex := 0;
       pgmulti.SetFocus;
    End
    Else
    Begin
      If DM1.cdsAsociado.RecordCount > 1 Then
      Begin
         ImgFotoConfirme.Visible := False;
         ImgFirmaConfirme.Visible := False;
         limpia;
         FBusAso := TFBusAso.create(self);
         FBusAso.mebuscar.Text := meAsocodmod.Text;
         FBusAso.Showmodal;
         FBusAso.free;
         if DM1.IndicaAsociadoEnAct(DM1.cdsAsociado.FieldByName('ASOID').AsString) then
         begin
            ErrorMsg('Módulo de Previsión', 'Existe otra opción que puede estar actualizando datos del Asociado'+chr(13)
                                           +'no se puede ejecutar en simultáneo con esta Opción');
            xpuedeingresarmantenimiento:='N';
            exit;
         end;
         // marca el registro del Asociado en Maestro de Asociados, para que no pueda sea actualizado por otro lado
         xSQL := 'begin '
                +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + '); '
                +'end; ';
         DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
         xpuedeingresarmantenimiento:='S';
         xMarcaPRE := True;
         llena;
         If DM1.cdsAsociado.FieldByName('AUTDESAPO').AsString <> 'S' Then
            If meAsocodmod.Text <> '' Then mueautdesapo;
      End
      Else
      Begin
         ImgFotoConfirme.Visible := False;
         ImgFirmaConfirme.Visible := False;
         limpia;
         MessageDlg('Código Modular No Existe...!', mtError, [mbOk], 0);
         xpuedeingresarmantenimiento:='N';
         meAsocodmod.SetFocus;
      End;
    End;
    // libera el registro del Asociado en Maestro de Asociados, para que pueda sea actualizado
    if xMarcaPRE then
    begin
       xSQL := 'begin '
              +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                                         +quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + '); '
              +'end; ';
       DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
    end;
  End;
end;

procedure TFNueExpben.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFNueExpben.meAsocodmodChange(Sender: TObject);
begin
 If Trim(meAsocodmod.Text) = '' Then
 Begin
   ImgFotoConfirme.Visible := False;
   ImgFirmaConfirme.Visible := False;
   limpia;
 End;
end;

// Inicio: SPP_201304_PRE - Procedimiento que controla el mensaje de autorización de descuento de aportes
procedure TFNueExpben.mueautdesapo;
begin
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

// Inicio: SPP_201304_PRE - Procedimiento que muestra hoja de datos de reniec del asociado
procedure TFNueExpben.gbfotoreniecClick(Sender: TObject);
Var xSql:String;
begin
   Fprincipal.ImprimeRENIEC(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
end;
// Fin: SPP_201304_PRE

// Inicio: SPP_201304_PRE - Procedimiento que invoca al procedimiento de mueautdesapo
procedure TFNueExpben.btnDesApoClick(Sender: TObject);
begin
   mueautdesapo;
end;
// Fin: SPP_201304_PRE

// Inicio: SPP_201304_PRE - Procedimiento que invoca al formulario de fondo solidario de contingencia
Procedure TFNueExpben.btnfonsolClick(Sender: TObject);
Var
   xSql: String;
Begin
   xSql := 'SELECT A.ASOID,A.NUM_DEU,A.NRO_REF_FSC,A.FEC_REF_FSC,B.FORPAGODES,A.FEC_APL_FSC,A.IMP_APL_FSC,C.ESTDES,'
   +' A.USU_APL_FSC,A.IMP_COB_FSC,A.ULT_FEC_COB,A.IMP_SAL_FSC,FORPAGID,A.ID_EST_FSC,A.OBS_FSC,A.FREG_ANULA,A.USER_ANULA,OBS_ANULA, A.OFI_CREACION'
   +' FROM COB_FSC_DEUDA_FSC_CAB A,COB101 B, CRE113 C'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.Fieldbyname('ASOID').AsString)
   +' AND A.ID_EST_FSC NOT IN (''04'',''13'') AND A.FORPAGID = B.FORPAGOID(+) AND A.ID_EST_FSC = C.ESTID(+)';
   DM1.cdsFonSolCab.Close;
   DM1.cdsFonSolCab.DataRequest(XSQL);
   DM1.cdsFonSolCab.Open;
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
// Fin: SPP_201304_PRE

// Inicio: HPC_201605_PRE --Expediente de beneficio
procedure TFNueExpben.dblccodofiChange(Sender: TObject);
Var xSql:String;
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

procedure TFNueExpben.DBDTPfecrecexpExit(Sender: TObject);
begin
   If DBDTPfecrecexp.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha de recepción no puede ser mayor al día de hoy.', mtInformation, [mbOk], 0);
      DBDTPfecrecexp.Text := '';
      DBDTPfecrecexp.SetFocus;
   End;
end;
// Fin: HPC_201605_PRE


// Inicio HPC_201707_PRE : Validar la Fecha de la Hoja de Cargo
procedure TFNueExpben.btnFecCargoClick(Sender: TObject);
begin
   if meAsocodmod.Text<>'' then
   begin
      FFecCargo := TFFecCargo.Create(self);
      FFecCargo.dFechaExp := DBDTPfecrecexp.Date;
      FFecCargo.sExpedienteBen:='';
      FFecCargo.Flag_Anular:='S';
      FFecCargo.ShowModal;
      FFecCargo.Free;
      // Inicio: HPC_201809_PRE
      // Se añade procedimiento para actualizar datos del origen del expediente 
      actoriexp;
      // Inicio: HPC_201809_PRE
   end;
end;
// Fin   HPC_201707_PRE : Validar la Fecha de la Hoja de Cargo

// Inicio: HPC_201802_PRE
// Valida la forma de pago
procedure TFNueExpben.rgforsolbenClick(Sender: TObject);
begin
   dblcforpag.Text := '';
   dblcBanco.Text := '';
   dblcagegir.Text := '';
   meAsoncta.Text := '';
   mesitcta.Text := '';
   If rgforsolben.ItemIndex = 0 Then
   Begin
      rgCobAso.ItemIndex := 0;
      rgCobAso.Visible := True;
      rgCobAso.Enabled := True;
      gbforpag.Visible := True;
   End
   Else
   Begin
      rgCobAso.ItemIndex := -1;
      rgCobAso.Enabled := False;
      rgCobAso.Visible := False;
      gbforpag.Visible := False;
   End;
end;
// Fin: HPC_201802_PRE

// Inicio: HPC_201809_PRE
// Nuevos procedimientos para controlar datos del solicitante,
// El departamento y origen de oficina
procedure TFNueExpben.meDNIsolExit(Sender: TObject);
begin
   If Trim(meDNIsol.Text) = '' Then Exit;
   // Inicio: PRE_202304_HPC
   // Se añade zeros al inicio del DNI para los casos de DNI que inicien con Zeros.
   // meDNIsol.Text :=  DM1.FormatoEntero(meDNIsol.Text);
   meDNIsol.Text :=  DM1.strzero(DM1.FormatoEntero(meDNIsol.Text),8);
   // Fin: PRE_202304_HPC
   If ((Trim(meDNIsol.Text) = '') Or  (Length(Trim(meDNIsol.Text)) <> 8)) Then
   Begin
      MessageDlg('Debe registrar un número de DNI valido', mtError, [mbAbort], 0);
      meDNIsol.SetFocus;
      Exit;
   End;
end;

procedure TFNueExpben.meemailsolExit(Sender: TObject);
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

procedure TFNueExpben.dblcddptoidsolChange(Sender: TObject);
begin
   medptosol.Text         := '';
   dblcdProvinciasol.Text := '';
   meprovinciasol.Text    := '';
   dblcddistritosol.Text  := '';
   medistritosol.Text     := '';
end;

procedure TFNueExpben.dblcddptoidsolExit(Sender: TObject);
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
      medptodes.Text      := '';
      dblcdProvinciasol.Text := '';
      meprovinciasol.Text := '';
      dblcddistritosol.Text  := '';
      medistritosol.Text  := '';
      dblcdProvinciasol.Enabled := False;
      dblcddistritosol.Enabled  := False;
      MessageDlg('Código errado', mtError, [mbOk], 0);
      dblcddptoidsol.SetFocus;
   End;
end;

procedure TFNueExpben.dblcdProvinciasolExit(Sender: TObject);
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

procedure TFNueExpben.dblcddistritosolExit(Sender: TObject);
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

procedure TFNueExpben.dblcdProvinciasolChange(Sender: TObject);
begin
  meprovinciasol.Text   := '';
  dblcddistritosol.Text := '';
  medistritosol.Text    := '';
end;

procedure TFNueExpben.btnbuscacausaClick(Sender: TObject);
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
      FCboCausaCese.Top  := FNueExpben.Top+133;
      FCboCausaCese.Left := FNueExpben.Left+375;
      FCboCausaCese.ShowModal;
   Finally
      FCboCausaCese.Free;
   End;
   // Inicio : PRE_201901_HPC
   // Controla la seleccion de la causa de renuncia   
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

procedure TFNueExpben.mebuscacausaExit(Sender: TObject);
Var xSql:String;
begin
   If Trim(mebuscacausa.Text) = '' Then
      Exit;
   xSql := 'SELECT TIPBENEF, CODCAUCES, DESCAUCES FROM PRE_CAUSA_CESE_CAB WHERE TIPBENEF = '+QuotedStr(dbltipbenef.Text)
   +' AND DESCAUCES = '+QuotedStr(Trim(mebuscacausa.Text));
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   // Inicio : PRE_201901_HPC
   // Controla la seleccion de la causa de renuncia   
   mebuscacausa.Text := DM1.cdsQry.FieldByName('DESCAUCES').AsString;
   xCodCauCes := DM1.cdsQry.FieldByName('CODCAUCES').AsString;
   If (xCodCauCes = '0001') And (dbltipbenef.Text = '01') Then
      gbcauren.Visible := True
   Else
   Begin
      gbcauren.Visible := False;
      dblcdcauren.Text := '';
   End;
   // Fin : PRE_201901_HPC
   If DM1.cdsQry.RecordCount = 0 Then
   Begin
      MessageDlg('Descripción de causa de cese no existe, seleccione o registro uno valido.', mtError, [mbOk], 0);
      mebuscacausa.Text := '';
      mebuscacausa.SetFocus;
      Exit;
   End;
end;

procedure TFNueExpben.dblcddistritosolChange(Sender: TObject);
begin
   medistritosol.Text := '';
end;

procedure TFNueExpben.actoriexp;
Var xSql:String;
begin
   If DM1.cdsAsociado.Active = True Then
   Begin
      xSql := 'SELECT C.DPTOID, C.DPTODES, B.OFDESID, B.OFDESNOM FROM PRE_CARGO_EXPEDIENTE_MOV A, APO110 B, APO158 C'
      +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) +' AND A.CODCAREXPEST <> ''ANULADA'' AND A.OFDESID = B.OFDESID AND B.DPTOID = C.DPTOID';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If Length(trim(dblcdptoid.Text))=0 Then
      begin
         xDpto:=DM1.cdsQry.FieldByName('DPTOID').AsString;
         xOfici:=DM1.cdsQry.FieldByName('OFDESID').AsString;
       end
      Else
      begin
         xDpto :=dblcdptoid.Text;
         xOfici:=dblccodofi.Text;
      end;
      dblcdptoid.Text := xDpto;
      dblccodofi.Text := xOfici;
    End;
end;


procedure TFNueExpben.BitBtn1Click(Sender: TObject);
VAR DATOS  : sTRING ;
   SEInfo  : TShellExecuteInfo;
   ExitCode: DWORD;
   ExecuteFile, ParamString, StartInString: string;
begin
   Try
      If (Length(Trim(DM1.cdsAsociado.FieldByName('ASOID').AsString))=0) or
         (xpuedeingresarmantenimiento='N') or (Length(trim(meAsocodmod.Text))=0) Then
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
   FNueExpben.Enabled := False;
   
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
     FNueExpben.Enabled := True;
     actualiza;
     // DM1.CargaImagenes(DM1.cdsAsociado.FieldByName('ASODNI').AsString);
     // PRE_202401_HPC: Nueva carga de RENIEC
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
     ImgFotoConfirme.Visible := True;
     ImgFirmaConfirme.Visible := True;

     dblcdptoid.Text := xDpto;
     dblccodofi.Text := xOfici;
 end;
end;
end;

procedure TFNueExpben.actualiza;
var xsql,xsql2:String;
begin
    If Length(Trim(meAsocodmod.Text))>10 Then
    Begin
      MessageDlg('Código Modular No Puede Tener Mas De 10 Caracteres...!', mtError, [mbOk], 0);
      meAsocodmod.Text:='';
      Exit;
    End;
 xsql2:='Select '
    +'asoid, asocodmod, asocodaux, asocodpago, asoapepat, asoapemat, asonombres, asoapenom, useid, uproid, upagoid, asoresnom, asofresnom,'
    +'resid, regpenid, asositid, asofact, asotipid, viaid, vianombre, asonumdir, asofdpto, asodpto, zonaid, zonanomb, ubigeoid, dptoid,'
    +'paisid, refdom, asofecnac, asotelf1, asotelf2, tipdoccod, asodocnum, asolibmil, asoruc, estcivid, asosexo, asoemail, bancoid, asoncta,'
    +'sitcta, asodni, graacid, grainsid, profid, asofmov, asofluging,'
    +' CASE WHEN INSTR(ASODIR,CHR(39))>0 THEN REPLACE(ASODIR,CHR(39),'' '')  ELSE '
    +' CASE WHEN INSTR(ASODIR,CHR(34))>0 THEN REPLACE(ASODIR,CHR(34),'' '')  ELSE  ASODIR END END ASODIR, '
    +'usuario, hreg, freg, asolugest, fecterest, tiempoest, asolnacid,'
    +'asorescese, asofrescese, fgarante, zipid, ciudid, archivoftp, ciaid, flagvar, asoapncre, flgfsol, estclf, observa, usr_crea, fec_crea,'
    +'usr_ben, fec_ben, ctaser, cargo, variascuot, crencuota, nfusion, idimage, fsinliq, asodescol, asodircol, asozipcol, asoapepatdni, asoapematdni,'
    +'asonomdni, asoapenomdni, asodeslab, asodirlab, asodptlabid, asoprvlabid, asodstlabid, asotellab, dptnacid, prvnacid, dstnacid, vialabid,'
    +'zonalabid, fecact, indicador, ccosid, password, codafp, deshabilitado, valida_ci, tcreacion, regverif, codmodant, valcodmoddni, actarcrenant,'
    +'actarcren, reingreso, autdesapo, fecautdesapo, usuregautdesapo, ofiregautdesapo, codmodautdesapo, codarchivo, gencodbar, envautdes, corenvautdes,'
    +'codtiplug, numdirviv, nummanviv, numlotviv, desintviv, desrefviv, codurbviv, desurbviv, numetaviv, desetaviv, numintviv, nomdirviv, anoenv, envio,'
    +'codotrdocide, numotrdocide, codmotdestapo, autdescuo, fecautdescuo, usuregautdescuo, ofiregautdescuo, codmodautdescuo, mdfasodir, mdfzipid, mdfcntreg,'
    +'mdfusrmod, mdffecmod, emicarta, desmanviv, codmotdestcuo, fecactpad, ceneduid, fallecido, tipo_fall_id, en_actualiz, codtiptel1, codreftel1, codtiptel2,'
    +'codreftel2, codpension, fecregautdesapo, codleypen, numautonp, codblocharen, numblocharen, coddepintren, desdepintren, asoapecasdni,'
    +'invalidez, tipo_inva_id, fecautonp, asoaptser, fecactsit, codreglab, usuautonp, oriopeonp, codciutelfij1, codciutelfij2, fecreccadaps,'
    +'usureccadaps, codmotautcadaps, codpre, asocci, latitud_dir, longitud_dir '
    +'From APO201 Where ASOCODMOD LIKE ';
    DM1.cdsAsociado.Close;
    DM1.cdsAsociado.DataRequest(xsql2+QuotedStr(Trim(meAsocodmod.Text)+'%'));
    DM1.cdsAsociado.Open;

    xSql := 'SELECT USENOM FROM APO101 WHERE USEID = '+QuotedStr(DM1.cdsAsociado.FieldByName('USEID').AsString)+' AND UPAGOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString)+' AND UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Open;
    meUsenom.Text   := DM1.cdsQry.FieldByName('USENOM').AsString;
    meUseid.Text    := DM1.cdsAsociado.FieldByName('USEID').AsString;
    xSql := 'SELECT UPAGONOM FROM APO103 WHERE UPAGOID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPAGOID').AsString)+' AND UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Open;
    meUpagonom.Text := DM1.cdsQry.FieldByName('UPAGONOM').AsString;
    meUpagoid.Text  := DM1.cdsAsociado.FieldByName('UPAGOID').AsString;
    meUproid.Text   := DM1.cdsAsociado.FieldByName('UPROID').AsString;
    xSql := 'SELECT UPRONOM FROM APO102 WHERE UPROID = '+QuotedStr(DM1.cdsAsociado.FieldByName('UPROID').AsString);
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Open;
    meUpronom.Text  := DM1.cdsQry.FieldByName('UPRONOM').AsString;
    meAsodir.Text    := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
    // Inicio: PRE_202211_HPC
    // Se modifica variable para guadar telefono.
    // measotelef.Text  := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
       metelefono.Text := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
    // Fin: PRE_202211_HPC
    meAsodeslab.Text := DM1.cdsAsociado.FieldByName('ASODESLAB').AsString;
    meAsodirlab.Text := DM1.cdsAsociado.FieldByName('ASODIRLAB').AsString;
    meAsozipdes.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ZIPID').AsString)+'/'
                      +DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString,1,4))+'/'
                      +DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ZIPID').AsString,1,2));
    meAsozipdeslab.Text := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString)+'/'
                      +DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString,1,4))+'/'
                      +DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', Copy(DM1.cdsAsociado.FieldByName('ASODSTLABID').AsString,1,2));
    menumresnom.Text := DM1.cdsAsociado.FieldByName('ASORESNOM').AsString;
    mefecresnom.Text := DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsString;
    meAsoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
    mesitcta.Text := DM1.cdsAsociado.FieldByName('SITCTA').AsString;

    meregpen.Text := DM1.DevuelveValor('APO105', 'REGPENABR', 'REGPENID', Copy(DM1.cdsAsociado.FieldByName('REGPENID').AsString,1,2));
    If DM1.cdsAsociado.FieldByName('REGPENID').AsString = '03' Then
    Begin
     xSql := 'SELECT SUBSTR(PROV,4,2) CODAFP, PROVDES DESAFP  FROM TGE201 WHERE SUBSTR(PROV,1,1) = ''A'' AND CLAUXID = ''A'' AND SUBSTR(PROV,4,2) = '+QuotedStr(DM1.cdsAsociado.FieldByName('CODAFP').AsString);
     DM1.cdsQry.Close;
     DM1.cdsQry.DataRequest(xSql);
     DM1.cdsQry.Open;
     meregpen.Text := meregpen.Text + ' - ' + DM1.cdsQry.FieldByName('DESAFP').AsString;
    End;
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
    If DM1.cdsAsociado.RecordCount = 1 Then
    Begin
      ImgFotoConfirme.Visible := False;
      ImgFirmaConfirme.Visible := False;

      xSQL := 'begin '
             +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                                      +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + '); '
                                   +'end; ';
      DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      xMarcaPRE := True;
      If DM1.cdsAsociado.FieldByName('AUTDESAPO').AsString <> 'S' Then
         If meAsocodmod.Text <> '' Then mueautdesapo;
      pgmulti.TabIndex := 0;
      pgmulti.SetFocus;
    End
    Else
    Begin
      If DM1.cdsAsociado.RecordCount > 1 Then
      Begin
        ImgFotoConfirme.Visible := False;
        ImgFirmaConfirme.Visible := False;
        FBusAso := TFBusAso.create(self);
        FBusAso.mebuscar.Text := meAsocodmod.Text;
        FBusAso.Showmodal;
        FBusAso.free;
        xSQL := 'begin '
                +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                                         +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + '); '
                                         +'end; ';
         DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
         xMarcaPRE := True;
        llena;
        If DM1.cdsAsociado.FieldByName('AUTDESAPO').AsString <> 'S' Then
           If meAsocodmod.Text <> '' Then mueautdesapo;
      End
      Else
      Begin
       ImgFotoConfirme.Visible := False;
       ImgFirmaConfirme.Visible := False;
       MessageDlg('Código Modular No Existe...!', mtError, [mbOk], 0);
       meAsocodmod.SetFocus;
      End;
    End;
  // libera el registro del Asociado en Maestro de Asociados, para que pueda sea actualizado
      if xMarcaPRE then
      begin
         xSQL := 'begin '
                +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','
                                         +quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + '); '
                +'end; ';
         DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      end;

end;

// HPC_202501_PRE: Se valida el registro de los lookup. Controla que no sea valor en blanco  
procedure TFNueExpben.dblcdptoidExit(Sender: TObject);
begin
   If Not DM1.cdsDpto.Locate('DPTOID', dblcdptoid.Text, []) Then
   Begin
      MessageDlg('Departamento del origen de expediente no valido.', mtInformation, [mbOk], 0);
      dblcdptoid.SetFocus;
      Exit;
   End;
 xDpto := dblcdptoid.Text;
 xOfici:= dblccodofi.Text;
end;

procedure TFNueExpben.dblccodofiExit(Sender: TObject);
begin
   If Not DM1.cdsOfDes.Locate('OFDESID', dblccodofi.Text , []) Then
   Begin
      MessageDlg('Oficina del origen de expediente no valido.', mtInformation, [mbOk], 0);
      dblccodofi.SetFocus;
      Exit;
   End;
 xDpto:=dblcdptoid.Text;
 xOfici:=dblccodofi.Text;
end;
// HPC_202501_PRE: Fin


// Inicio : PRE_201901_HPC
// Controla el acceso por causa de renuncia
procedure TFNueExpben.dblcdcaurenExit(Sender: TObject);
begin
   If  dblcdcauren.Text='999' Then
   Begin
     gbcauren.Caption:='Causa de renuncia (máx.35 Caracteres)';
     medescaurem.Text := '';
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

// Inicio: PRE_201907_HPC
// Nuevos procedimientos que controla actualización de autorización ONP
procedure TFNueExpben.dblcdcaurenKeyPress(Sender: TObject; var Key: Char);
begin
   begin
      If Key = #13 Then
      Begin
         Key := #0;
         Perform(CM_DIALOGKEY, VK_TAB, 0);
      End;
   end;
end;

procedure TFNueExpben.btnautonpClick(Sender: TObject);
Var xNumAutOnp, xSql, xApo201log:String;
xImpreso:Boolean;
xFecAutONP: TDateTime;
begin
   If MessageDlg('¿Desea autorizar su descuento por ONP?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      If DM1.cdsAsociado.FieldByName('NUMAUTONP').AsString = '' Then
      Begin
         xSql := 'SELECT LPAD(MAX(NUMAUTONP+1),6,''0'') NUMAUTONP FROM APO201';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xNumAutOnp := DM1.cdsQry.FieldByName('NUMAUTONP').AsString;
         xFecAutONP := DM1.FechaSys;
      End
      Else
      Begin
         xNumAutOnp := DM1.cdsAsociado.FieldByName('NUMAUTONP').AsString;
         xFecAutONP := DM1.cdsAsociado.FieldByName('FECAUTONP').AsDateTime;
      End;
      Fprincipal.pplnumautonp.Caption    := xNumAutOnp;
      Fprincipal.pplfecautonp.Caption    := DateToStr(xFecAutONP);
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
         actdatonp;
      End;
   End;
end;

procedure TFNueExpben.actdatonp;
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
// Fin: PRE_201907_PRE

//Inicio: PRE_201908_HPC
//consistencia solo numerico
procedure TFNueExpben.ctacciKeyPress(Sender: TObject;
  var Key: Char);
begin
//Inicio PRE_202106_HPC
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
//Fin PRE_202106_HPC
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

{
procedure TFNueExpben.ctacciExit(Sender: TObject);
VAR xSql, xAsoCta: STRING;
begin
   xSql := 'SELECT REPLACE('''+TRIM(ctacci.Text)+''',''-'','''') CCI FROM DUAL ';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xsql);
   DM1.cdsQry.Open;
   ctacci.Text:= DM1.cdsQry.Fieldbyname('CCI').AsString;
   lblCCI.Caption := trim(mepre1ctaahocci.Text)+trim(ctacci.Text);
   If Length(trim(lblCCI.Caption))<>20 Then
   Begin
      ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
      ctacci.Text:='';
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

procedure TFNueExpben.meAsonctaKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (key in ['0'..'9','.',#8]) Then
   Begin
      key:=#0;
      Showmessage('Por favor introduzca numeros.');
   End;
end;

procedure TFNueExpben.meAsonctaExit(Sender: TObject);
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
         // Inicio: PRE_202211_HPC
         // Se modifica mensaje.
         // ShowMessage('La cuenta del BCP debe ser de 10 caracteres.(numéricos)');
         ShowMessage('La cuenta del BCP debe ser de 14 caracteres.(numéricos)');
         // Fin: PRE_202211_HPC
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         exit;
      End;
end;

procedure TFNueExpben.bbtnCCIClick(Sender: TObject);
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
    // xUrlService:='http://localhost:10081//CCI/GetImageCaptchaInBase641';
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

procedure TFNueExpben.btnValidarCaptchaClick(Sender: TObject);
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
         MessageDlg(obj.Field['MENSAJE'].Value, mtError, [mbOk], 0);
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

procedure TFNueExpben.bbtnValidarClick(Sender: TObject);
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

procedure TFNueExpben.dblcforpagChange(Sender: TObject);
Var xSql:String;
begin
   If Length(Trim(dblcforpag.Text)) <> 2 Then Exit;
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
      // 01	CHEQUE CONVENIOS (BCO.CREDITO), 11	LIBRETA DE AHORRO, 16	ORDEN DE PAGO BANCO DE CRÉDITO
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
         dblcagegir.Text := '';
         meAsoncta.Text := '';
         mesitcta.Text := '';
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
         gbctacci.Visible := False;
      End;

      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '16') Then
      Begin
         gbctacci.Visible := False;
         dblcBanco.Enabled := False;
      End;

      // 19 BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.), 18	DEPOSITO EN CUENTA
      If (dblcforpag.Text = '18') Or (dblcforpag.Text = '19') Then
      Begin
         gbctacci.Visible := False;
         lblasoncta.Visible := True;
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
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         mesitcta.Text := DM1.cdsAsociado.FieldByName('SITCTA').AsString;
      // mepre1ctaahocci.Text := '';
      // ctacci.Text := '';
      End;
      If dblcforpag.Text = '05' Then
      Begin
         gbctacci.Visible := False;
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
         mesitcta.Text := '';
      // ctacci.Text := '';
      // mepre1ctaahocci.Text := '';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         gbctacci.Visible := False;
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
         dblcBanco.Text := '04';
         dblcBanco.Enabled := False;
         gbctacci.Visible := True;
      // lblctaahocci.Top := 96;
      // lblctaahocci.Left := 5;
      // ctacci.MaxLength := 17;
      // mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
         meAsoncta.Text       := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         mesitcta.Text := DM1.cdsAsociado.FieldByName('SITCTA').AsString;
      // ctacci.Text          := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
      // lblCCI.Caption := '';
      // ctacci.SetFocus;
         pnlasoncta.Enabled := False;
      End;
      If dblcforpag.Text = '22' Then
      Begin
         lblasoncta.Visible := True;
         meAsoncta.Text := '';
         mesitcta.Text := '';
         meAsoncta.MaxLength := 14;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlasoncta.Enabled := True;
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
         dblcBanco.Enabled := False;
         meAsoncta.SetFocus;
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

procedure TFNueExpben.dblcforpagExit(Sender: TObject);
begin
   If Not DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      MessageDlg('Forma de pago no válida', mtInformation, [mbOk], 0);
      dblcforpag.SetFocus;
      Exit;
   End;
end;

End.
// Fin: PRE_201908_HPC


