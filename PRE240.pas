// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FManFami
// Fecha de Creación : 20/05/2018
// Autor : Sistemas
// Objetivo : Mantenimiento de Familiares
// Actualizaciones
// HPC_201809_PRE : Se modifca todo el formulario
// PRE_201902_HPC : Se modifica usuario para acceso a RENIEC
// PRE_201906_HPC : Se controla el ingreso de DNI para menores de edad
// PRE_202003_HPC : Cobra tutor
// PRE 202106_HPC : Se modifica la logica para tranferencia interbancaria para beneficiario y beneficiario del canal web.
// PRE_202207_HPC : Se añade forma de pago 22, Transferencia a BCP.
// PRE_202211_HPC : Se añade apellido de casada de tutor.
// PRE_202301_HPC : Se modifica la asignación de nombre de usuario para acceder a RENIEC. 
// PRE_202304_HPC : Se controla la modificación de datos de los beneficiarios si es por canal o no.	
Unit PRE240;

Interface
Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Mask, ExtCtrls, Wwdbdlg, wwdbdatetimepicker, StdCtrls, wwdblook,
   Buttons, db, jpeg, SIPSvc, SIPSvcUTIL, JPEGLoader, ExtDlgs,
   ImageDLLLoader, ICOLoader, PNGLoader, HIPSLoader, BMPLoader, PCXLoader, WMFLoader, LinarBitmap,
  ppDB, ppDBPipe, ppDBBDE, ppBands, ppCtrls, ppPrnabl, ppClass, ppCache,
  ppComm, ppRelatv, ppProd, ppReport, wwdbedit, fcButton, fcImgBtn,
  uLkJSON, idHTTP, fcShapeBtn;
Type
   TFManFami = Class(TForm)
      btnCerrar: TBitBtn;
      btnGrabar: TBitBtn;
      btneditar: TBitBtn;
      btnElimina: TBitBtn;
    gbtutor: TGroupBox;
    Label18: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    pnldnitut: TPanel;
    mednitut: TMaskEdit;
    btnbuscarentut: TBitBtn;
    pnlapepattut: TPanel;
    meapepattut: TMaskEdit;
    pnlapemattut: TPanel;
    meapemattut: TMaskEdit;
    pnlnomtut: TPanel;
    menomtut: TMaskEdit;
    GroupBox4: TGroupBox;
    ImagenTut: TImage;
    FirmaTut: TImage;
    btnRENIECTut: TBitBtn;
    gbbeneficiario: TGroupBox;
    Label4: TLabel;
    Label12: TLabel;
    Label17: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    lblporcentaje: TLabel;
    Label11: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label16: TLabel;
    Label6: TLabel;
    lblbanco: TLabel;
    lblagegir: TLabel;
    dblctiprel: TwwDBLookupCombo;
    pnldestiprel: TPanel;
    medestiprel: TMaskEdit;
    pnlfamotrtiprel: TPanel;
    mefamotrtiprel: TMaskEdit;
    pnldni: TPanel;
    medni: TMaskEdit;
    btnbuscarenben: TBitBtn;
    pnlapepatben: TPanel;
    meapepatben: TMaskEdit;
    pnlapematben: TPanel;
    meapematben: TMaskEdit;
    pnlApeCas: TPanel;
    meapecas: TMaskEdit;
    pnlnomben: TPanel;
    menomben: TMaskEdit;
    dbdtpfecnac: TwwDBDateTimePicker;
    dblcidesex: TwwDBLookupCombo;
    pnldessex: TPanel;
    medessex: TMaskEdit;
    pnlporcentaje: TPanel;
    pnldireccionfam: TPanel;
    medireccionfam: TMaskEdit;
    dblcddptoid: TwwDBLookupComboDlg;
    pnldesdptoben: TPanel;
    medptodes: TMaskEdit;
    dblcdProvincia: TwwDBLookupComboDlg;
    pnldesproben: TPanel;
    meprovinciades: TMaskEdit;
    dblcdDistrito: TwwDBLookupComboDlg;
    pnldesdisben: TPanel;
    medistritodes: TMaskEdit;
    pnltelefonofijo: TPanel;
    metelefonofijo: TMaskEdit;
    pnlmovil: TPanel;
    memovil: TMaskEdit;
    pnlemail: TPanel;
    meemail: TMaskEdit;
    dblcforpag: TwwDBLookupCombo;
    pnlforpagodes: TPanel;
    meforpagodes: TMaskEdit;
    dblcBanco: TwwDBLookupCombo;
    pnldesban: TPanel;
    mebancodes: TMaskEdit;
    dblcagegir: TwwDBLookupComboDlg;
    pnlagegir: TPanel;
    meagegir: TMaskEdit;
    gbfotofirmaben: TGroupBox;
    ImagenBen: TImage;
    FirmaBen: TImage;
    btnRENIECBen: TBitBtn;
    rgbenmenedad: TRadioGroup;
    chkCobraTutor: TCheckBox;
    pnlasoncta: TPanel;
    meAsoncta: TMaskEdit;
    lblasoncta: TLabel;
 // lblctaahocci: TLabel;
 // gbcci: TGroupBox;
 // lblCCI: TLabel;
 // pnlcci: TPanel;
 // mepre1ctaahocci: TMaskEdit;
 // ctacci: TMaskEdit;
    chkNoAuto: TCheckBox;
    meporcentaje: TMaskEdit;
    pnlValDNI: TPanel;
    StaticText1: TStaticText;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label10: TLabel;
    medni1: TMaskEdit;
    medni2: TMaskEdit;
    btnvalidar: TBitBtn;
    btncancelar: TBitBtn;
    Label24: TLabel;
    pnlapecastut: TPanel;
    meapecastut: TMaskEdit;
    pnlCaptcha: TPanel;
    Shape2: TShape;
    Label39: TLabel;
    Label40: TLabel;
    imgCaptcha: TImage;
    Button2: TButton;
    fcShapeBtn3: TfcShapeBtn;
    edtCaptcha: TEdit;
    btnValidarCaptcha: TBitBtn;
    gbctacci: TGroupBox;
    Label38: TLabel;
    dbeTmpCCI: TwwDBEdit;
    lblCCIVal: TLabel;
    pnlCCI: TPanel;
    edtCCI: TEdit;
    bbtnCCI: TBitBtn;
    bbtnValidar: TBitBtn;
    // Fin: PRE_202211_HPC
    Procedure btnCerrarClick(Sender: TObject);
    Procedure btnGrabarClick(Sender: TObject);
    Procedure FormKeyPress(Sender: TObject; Var Key: Char);
    Procedure dblctiprelChange(Sender: TObject);
    Procedure dblcidesexChange(Sender: TObject);
    Procedure dblcBancoChange(Sender: TObject);
    Procedure dblcagegirChange(Sender: TObject);
    Procedure btneditarClick(Sender: TObject);
    Procedure dbdtpfecnacExit(Sender: TObject);
    Procedure btnEliminaClick(Sender: TObject);
 // Procedure dblcforpagExit(Sender: TObject);
    Procedure dblcforpagChange(Sender: TObject);
    procedure dblcddptoidChange(Sender: TObject);
    procedure dblcddptoidExit(Sender: TObject);
    procedure dblcdProvinciaChange(Sender: TObject);
    procedure dblcdProvinciaExit(Sender: TObject);
    procedure dblcdDistritoExit(Sender: TObject);
    procedure meemailExit(Sender: TObject);
    procedure memovilKeyPress(Sender: TObject; var Key: Char);
    procedure memovilExit(Sender: TObject);
    procedure medniKeyPress(Sender: TObject; var Key: Char);
    procedure btnbuscarenbenClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnbuscarentutClick(Sender: TObject);
    procedure btnRENIECBenClick(Sender: TObject);
    procedure btnRENIECTutClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rgbenmenedadClick(Sender: TObject);
    procedure btncancelarClick(Sender: TObject);
    procedure btnvalidarClick(Sender: TObject);
    procedure medniEnter(Sender: TObject);
    procedure medni1KeyPress(Sender: TObject; var Key: Char);
    procedure medni2KeyPress(Sender: TObject; var Key: Char);
    procedure medni1Exit(Sender: TObject);
    procedure medni1Click(Sender: TObject);
    procedure meAsonctaKeyPress(Sender: TObject; var Key: Char);
    procedure meAsonctaExit(Sender: TObject);
 // procedure ctacciExit(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
    procedure meporcentajeKeyPress(Sender: TObject; var Key: Char);
    procedure meporcentajeExit(Sender: TObject);
    procedure btnValidarCaptchaClick(Sender: TObject);
    procedure bbtnValidarClick(Sender: TObject);
    procedure dblcforpagExit(Sender: TObject);
    procedure ValidarClick(Sender: TObject);
    procedure bbtnCCIClick(Sender: TObject);

    Private
    uuidRPA:String;    
    Function  validadatos: Boolean;
    Procedure llenafamilia;
    Procedure llenabeneficiario;
    Procedure inhabilitar;
    Procedure HabIngDeuMay;
    Procedure HabIngDeuMen;
    procedure Inicializa;
    procedure limpia;
    Public
      xfila: String;
      xusuRENIEC:String;
      xDNI:String;
   End;
Var
   FManFami: TFManFami;
   ISipObj : ISIPService;

Implementation

Uses DateUtils, PREDM, PRE235, PRE001;

{$R *.dfm}

Procedure TFManFami.btnCerrarClick(Sender: TObject);
Begin
   FManFami.Close;
End;

Function TFManFami.validadatos: Boolean;
Var
   xSql :String;
   xedad, xConyuge, xPadres, xActual: Integer;
Begin
   If DM1.xSgr = 'F' Then
   Begin
      xConyuge := 0;
      xPadres := 0;
      xActual := DM1.cdsDFam.RecNo;
      If dblctiprel.Text = '01' Then xConyuge := xConyuge + 1;
      If dblctiprel.Text = '14' Then xPadres := xPadres + 1;
      DM1.cdsDFam.First;
      While Not DM1.cdsDFam.Eof Do
      Begin
         If (DM1.xCnd = 'M') Then
         Begin
            If (DM1.cdsDFam.RecNo <> xActual) Then
            Begin
               If DM1.cdsDFam.FieldByName('FAMRELID').AsString = '01' Then xConyuge := xConyuge + 1;
               If DM1.cdsDFam.FieldByName('FAMRELID').AsString = '14' Then xPadres := xPadres + 1;
            End;
         End
         Else
         Begin
            If DM1.cdsDFam.FieldByName('FAMRELID').AsString = '01' Then xConyuge := xConyuge + 1;
            If DM1.cdsDFam.FieldByName('FAMRELID').AsString = '14' Then xPadres := xPadres + 1;
         End;
         DM1.cdsDFam.Next;
      End;
      DM1.cdsDFam.First;
      If xConyuge > 1 Then
      Begin
         MessageDlg('No puede existir más de un Conyuge', mtCustom, [mbOk], 0);
         Result := False;
         Exit;
      End;
      If xPadres > 2 Then
      Begin
         MessageDlg('No pueden existir más de dos padres', mtCustom, [mbOk], 0);
         Result := False;
         Exit;
      End;
   End;

   // Chequeo si es menor de edad
   If rgbenmenedad.ItemIndex = 0 Then
   Begin
      If Trim(meapepatben.Text) = '' Then
      Begin
         MessageDlg('Apellido paterno del beneficiario no valido', mtInformation, [mbOk], 0);
         Result := False;
         meapepatben.SetFocus;
         Exit;
      End;
      If Trim(meapematben.Text) = '' Then
      Begin
         MessageDlg('Apellido materno del beneficiario no valido', mtInformation, [mbOk], 0);
         Result := False;
         meapematben.SetFocus;
         Exit;
      End;
      If Trim(menomben.Text) = '' Then
      Begin
         MessageDlg('Nombre del beneficiario no valido', mtInformation, [mbOk], 0);
         Result := False;
         menomben.SetFocus;
         Exit;
      End;
      If trim(dbdtpfecnac.Text) = '' Then
      Begin
         MessageDlg('Fecha de nacimiento del beneficiario no valido', mtInformation, [mbOk], 0);
         Result := False;
         dbdtpfecnac.SetFocus;
         Exit;
      End;
      If trim(dblcidesex.Text) = '' Then
      Begin
         MessageDlg('Sexo del beneficiario no valido', mtInformation, [mbOk], 0);
         Result := False;
         dblcidesex.SetFocus;
         Exit;
      End;

      If Trim(meapepattut.Text)+Trim(meapemattut.Text)+Trim(menomtut.Text) = '' Then
      Begin
         MessageDlg('DNI del tutor no valido', mtInformation, [mbOk], 0);
         Result := False;
         mednitut.SetFocus;
         Exit;
      End;
   End;
   If Trim(medni.Text) = '' Then
   Begin
      MessageDlg('DNI del beneficiario no valido', mtInformation, [mbOk], 0);
      Result := False;
      medni.SetFocus;
      Exit;
   End;
   If Trim(dblctiprel.text) = '' Then
   Begin
      MessageDlg('Tipo de relación no valido', mtInformation, [mbOk], 0);
      Result := False;
      dblctiprel.SetFocus;
      Exit;
   End;

   If DM1.xSgr = 'D' Then
   Begin
      If Trim(meporcentaje.text) = '' Then
      Begin
         MessageDlg('Debe registrar monto del porcentaje', mtInformation, [mbOk], 0);
         Result := False;
         meporcentaje.SetFocus;
         Exit;
      End;
   End;

   If Trim(dblcforpag.Text) = '' Then
   Begin
      MessageDlg('Forma de pago no valido', mtInformation, [mbOk], 0);
      Result := False;
      dblcforpag.SetFocus;
      Exit;
   End;

   If Trim(dblcBanco.Text) = '' Then
   Begin
      MessageDlg('Banco no valido', mtInformation, [mbOk], 0);
      Result := False;
      dblcBanco.SetFocus;
      Exit;
   End;

   If dblcforpag.Text = '05' Then
   Begin
      If Trim(dblcagegir.Text) = '' Then
      Begin
         MessageDlg('Código de agencia no valido', mtInformation, [mbOk], 0);
         Result := False;
         dblcagegir.SetFocus;
         Exit;
      End;
   End;



//Inicio PRE_202106_HPC
   If dblcforpag.Text = '20' Then
   Begin
      If Length(trim(edtCCI.Text)) <> 20 Then
      Begin
         ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
         dbeTmpCCI.Text := '';
         edtCCI.Text := '';
         meAsoncta.Text := '';
         meAsoncta.SetFocus;
         meAsoncta.SelectAll;
         exit;
      End;
   End;

   If dblcforpag.Text = '22' Then
   Begin
      If Length(Trim(meAsoncta.Text)) <> 14 Then
      Begin
         MessageDlg('Debe registrar correctamente la cuenta de ahorros BCP.', mtInformation, [mbOk], 0);
         meAsoncta.Text := '';
         meAsoncta.SetFocus;
         meAsoncta.SelectAll;
         Exit;
      End;
   End;


//Fin PRE_202106_HPC

   Result := True;
End;

// Inicio: PRE_202207_HPC Se añade actualización de campos CTAAHO_BCP
// Se añade forma de pago 22
Procedure TFManFami.btnGrabarClick(Sender: TObject);
Var
   xMenEdad, xSql, xApenom, xTipDocTut,xCobratutor: String;
   // Inicio: PRE_202211_HPC
   // Se añade variable para guardar apellidos y nombres del tutor
   // xCtaAhoBN, xCtaAhoBCP, xCheck: String;
      xCtaAhoBN, xCtaAhoBCP, xCheck, xApenomTut: String;
   // Fin: PRE_202211_HPC
Begin
   // lblCCI.Caption := trim( mepre1ctaahocci.Text)+trim(ctacci.Text);
   If validadatos = True Then
   Begin

      If dblcBanco.Text = '04' Then
      Begin
         xCtaAhoBN      := meAsoncta.Text;
         xCtaAhoBCP     := '';
         // dbeTmpCCI.Text := '';
         // edtCCI.Text    := '';
      End;

      If dblcBanco.Text = '03' Then
      Begin
         xCtaAhoBN  := '';
         xCtaAhoBCP := meAsoncta.Text;
         // dbeTmpCCI.Text := '';
         // edtCCI.Text := '';
      End;

      If dblcBanco.Text = '20' Then
      Begin
         xCtaAhoBCP := '';
      End;

      If dblcforpag.Text = '22' Then
      Begin
         xCtaAhoBN := '';
         dbeTmpCCI.Text := '';
         edtCCI.Text := '';
      End;

      If MessageDlg('¿ Actualizar datos de los familiares ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         If chkCobraTutor.Checked Then  xCobratutor := 'S' Else xCobratutor := 'N';
         If mednitut.Text <> '' Then
            xTipDocTut := '10'
         Else
            xTipDocTut := '';
         If rgbenmenedad.ItemIndex = 0 Then xMenEdad := 'S'
         Else If rgbenmenedad.ItemIndex = 1 Then xMenEdad := 'N';
         // Inicio: PRE_202211_HPC
         // Se arma variables con apellidos y nombres del beneficiario y el tutor.
         xApenom := '';
         If Trim(meapepatben.Text) <> '' Then xApenom := Trim(meapepatben.Text);
         If Trim(meapematben.Text) <> '' Then xApenom := xApenom + ' ' + Trim(meapematben.Text);
         If Trim(meapecas.Text) <> ''    Then xApenom := xApenom + ' ' + Trim(meapecas.Text);
         If Trim(menomben.Text) <> ''    Then xApenom := xApenom + ' ' + Trim(menomben.Text);
         xApenomTut := '';
         If Trim(meapepattut.Text) <> '' Then xApenomTut := Trim(meapepattut.Text);
         If Trim(meapemattut.Text) <> '' Then xApenomTut := xApenomTut + ' ' + Trim(meapemattut.Text);
         If Trim(meapecastut.Text) <> '' Then xApenomTut := xApenomTut + ' ' + Trim(meapecastut.Text);
         If Trim(menomtut.Text)    <> '' Then xApenomTut := xApenomTut + ' ' + Trim(menomtut.Text);
         // Fin: PRE_202211_HPC
         If DM1.xSgr = 'F' Then
         Begin
            If DM1.xCnd = 'I' Then
            Begin
               // Inicio: PRE_202211_HPC
               // Se añade actualizar datos del apellido de casada del tutor
               xSql := 'INSERT INTO APO203 (ASOID, FAMAPEPAT, FAMAPEMAT, FAMNOMBRE, FAMAPENOM, FAMRELID, FAMFECNAC, FAMSEXO, FAMDIRECC, DISTID, FAMTELF, FAMTELMOV,FAMPORC,'
               +' TIPDOCCOD, FAMNUMDOC, APEPATTUT, APEMATTUT, NOMTUT,  FORPAGOID, BANCOID, AGENBCOID, USUARIO, FREG, HREG, TUTTIPDOC, TUTNUMDOC, FAMFLLQ, TUTAPENOM, FAMOTRTIPREL,'
               +' FAMAPECAS, EMAILFAM, MENEDAD,COBRATUT,CTAAHO,CTAAHOCCI, CTAAHO_BCP, APECASTUT)'
               + ' VALUES (' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString) + ',' + QuotedStr(meapepatben.Text) + ','
               + QuotedStr(meapematben.Text) + ',' + QuotedStr(menomben.Text) + ',' + QuotedStr(xApenom) + ',' + QuotedStr(dblctiprel.Text) + ','
               + QuotedStr(dbdtpfecnac.Text) + ',' + QuotedStr(dblcidesex.Text) + ',' + QuotedStr(medireccionfam.Text) + ',' + QuotedStr(dblcdDistrito.Text) + ','
               + QuotedStr(metelefonofijo.Text) + ',' + QuotedStr(memovil.Text) +','+meporcentaje.Text+','
               + QuotedStr('10') + ',' + QuotedStr(medni.Text) + ','
               + QuotedStr(meapepattut.Text) + ',' + QuotedStr(meapemattut.Text) + ',' + QuotedStr(menomtut.Text) + ',' + QuotedStr(dblcforpag.Text) + ','
               + QuotedStr(dblcBanco.Text) + ',' + QuotedStr(dblcagegir.Text) + ',' + QuotedStr(DM1.wUsuario) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE,'
               + QuotedStr(xTipDocTut) + ',' + QuotedStr(mednitut.Text) + ',' + QuotedStr('S') + ','
            // + QuotedStr(Trim(meapepattut.Text)+' '+Trim(meapemattut.Text)+' '+Trim(menomtut.Text)) + ',' + QuotedStr(Trim(mefamotrtiprel.Text)) + ',' + QuotedStr(Trim(meapecas.Text)) + ',' + QuotedStr(meemail.Text)+ ','
               + QuotedStr(xApenomTut) + ',' + QuotedStr(Trim(mefamotrtiprel.Text)) + ',' + QuotedStr(Trim(meapecas.Text)) + ',' + QuotedStr(meemail.Text)+ ','
               + QuotedStr(xMenEdad)+','
               + QuotedStr(xCobratutor)+','
               + QuotedStr(TRIM(xCtaAhoBN))+','
            // + QuotedStr(TRIM(lblCCI.Caption))+ ','
               + QuotedStr(TRIM(edtCCI.Text))+ ','
               + QuotedStr(TRIM(xCtaAhoBCP))+ ','
               + QuotedStr(meapecastut.Text)
               + ')';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               // Fin: PRE_202211_HPC
            End;
            If DM1.xCnd = 'M' Then
            Begin
               // Inicio: PRE_202211_HPC
               // Se añade actualizar datos del apellido de casada del tutor
               xSql := 'UPDATE APO203 SET'
               + '  FAMAPEPAT = ' + QuotedStr(meapepatben.Text)
               + ', FAMAPEMAT = ' + QuotedStr(meapematben.Text)
               + ', FAMAPECAS = ' + QuotedStr(meapecas.Text)
               + ', FAMNOMBRE = ' + QuotedStr(menomben.Text)
               + ', FAMAPENOM = ' + QuotedStr(xApenom)
               + ', FAMRELID  = ' + QuotedStr(dblctiprel.Text)
               + ', FAMFECNAC = ' + QuotedStr(dbdtpfecnac.Text)
               + ', FAMSEXO   = ' + QuotedStr(dblcidesex.Text)
               + ', TIPDOCCOD = ' + QuotedStr('10')
               + ', FAMNUMDOC = ' + QuotedStr(medni.Text)
               + ', FAMDIRECC = ' + QuotedStr(medireccionfam.Text)
               + ', DISTID    = ' + QuotedStr(dblcdDistrito.Text)
               + ', FAMTELF   = ' + QuotedStr(metelefonofijo.Text)
               + ', FAMTELMOV = ' + QuotedStr(memovil.Text)
               + ', APEPATTUT = ' + QuotedStr(meapepattut.Text)
               + ', APEMATTUT = ' + QuotedStr(meapemattut.Text)
               + ', APECASTUT = ' + QuotedStr(meapecastut.Text)
               + ', NOMTUT    = ' + QuotedStr(menomtut.Text)
            // + ', TUTAPENOM = ' + QuotedStr(Trim(meapepattut.Text) + ' ' + Trim(meapemattut.Text) + ' ' + Trim(menomtut.Text))
               + ', TUTAPENOM = ' + QuotedStr(xApenomTut)
               + ', TUTTIPDOC = ' + QuotedStr(xTipDocTut)
               + ', TUTNUMDOC = ' + QuotedStr(mednitut.Text)
               + ', FORPAGOID = ' + QuotedStr(dblcforpag.Text)
               + ', BANCOID   = ' + QuotedStr(dblcBanco.Text)
               + ', AGENBCOID = ' + QuotedStr(dblcagegir.Text)
               + ', USUARIO   = ' + QuotedStr(DM1.wUsuario)
               + ', FAMFLLQ   = ' + QuotedStr('S')
               + ', EMAILFAM   = ' + QuotedStr(meemail.Text)
               + ', FREG = TO_CHAR(SYSDATE, ''DD/MM/YYYY''), HREG = SYSDATE'
               + ', FAMOTRTIPREL = ' + QuotedStr(mefamotrtiprel.Text)
               + ', FAMPORC    = '+ meporcentaje.Text
               + ', MENEDAD = ' + QuotedStr(xMenEdad)
               + ', COBRATUT = ' + QuotedStr(xCobratutor)
               + ', CTAAHO     = ' + QuotedStr(TRIM(xCtaAhoBN))
               + ', CTAAHO_BCP = ' + QuotedStr(TRIM(xCtaAhoBCP))
            // + ', CTAAHOCCI  = ' + QuotedStr(TRIM(lblCCI.Caption))
               + ', CTAAHOCCI  = ' + QuotedStr(TRIM(edtCCI.Text))
               + ' WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
               + ' AND ROWID = ' + QuotedStr(xfila);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               // Fin: PRE_202211_HPC
            End;
            XSQL:='Select A.FAMAPENOM,A.FAMAPEPAT,A.FAMAPEMAT,A.FAMNOMBRE,A.FAMRELID,B.PARENDES,A.TIPDOCCOD,A.FAMNUMDOC, A.FAMOTRTIPREL,'
            +' A.FREG,A.FAMPORC,A.FAMFLLQ,A.USUARIO,A.CODCARBEN, A.FAMFECNAC, A.BANCOID, A.FAMDIRECC, A.DISTID, A.FAMTELF, A.FAMTELMOV,'
            +' A.FORPAGOID, A.TUTAPENOM, A.APEPATTUT, A.APEMATTUT, A.NOMTUT, A.TUTNUMDOC, A.FAMSEXO, A.AGENBCOID, A.ASOID, A.FAMAPECAS,'
            +' A.EMAILFAM, A.ROWID FILA, A.MENEDAD, A.COBRATUT, A.CTAAHO, A.CTAAHOCCI, A.CTAAHO_BCP, A.APECASTUT'
            +' From Apo203 A,TGE149 B '
            +' Where ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)
            +' AND NVL(A.ANULADO,''N'')<>''S'' '
            +' AND A.FAMRELID = B.PARENID(+)';
            DM1.cdsDFam.Close;
            DM1.cdsDFam.DataRequest(xSql);
            DM1.cdsDFam.Open;
            // Inicio: PRE_202304_HPC
            // Se retira control que no realice actualización de porcentaje si es por canal
            // If DM1.xCanal<>'S' Then
            // Begin
            DM1.RepartePorcentaje(DM1.cdsAsociado.FieldByName('ASOID').AsString);
            // End;
            // Fin: PRE_202304_HPC
            MessageDlg('Grabación Ok', mtInformation, [mbOk], 0);
            FManFami.Close;
         End;
         If DM1.xSgr = 'D' Then
         Begin
            If DM1.xCnd = 'I' Then DM1.cdsdetcardes.Append;
            If DM1.xCnd = 'M' Then DM1.cdsdetcardes.Edit;
            DM1.cdsdetcardes.FieldByName('APEPAT').AsString       := meapepatben.Text;
            DM1.cdsdetcardes.FieldByName('APEMAT').AsString       := meapematben.Text;
            DM1.cdsdetcardes.FieldByName('APECAS').AsString       := meapecas.Text; // SPP_201403_PRE
            DM1.cdsdetcardes.FieldByName('APENOM').AsString       := menomben.Text;
            DM1.cdsdetcardes.FieldByName('TIPREL').AsString       := dblctiprel.Text;
            DM1.cdsdetcardes.FieldByName('DSGOTRTIPREL').AsString := mefamotrtiprel.Text;  // SPP_201305_PRE
            DM1.cdsdetcardes.FieldByName('FECNAC').AsDateTime     := dbdtpfecnac.DateTime;
            DM1.cdsdetcardes.FieldByName('SEXO').AsString         := dblcidesex.Text;
            DM1.cdsdetcardes.FieldByName('DNI').AsString          := medni.Text;
            DM1.cdsdetcardes.FieldByName('PORC').AsString         := meporcentaje.Text;
            DM1.cdsdetcardes.FieldByName('APEPATTUT').AsString    := meapepattut.Text;
            DM1.cdsdetcardes.FieldByName('APEMATTUT').AsString    := meapemattut.Text;
            // Inicio: PRE_202211_HPC
            // Se añade campo apellido de casada del tutor.
            DM1.cdsdetcardes.FieldByName('APECASTUT').AsString    := meapecastut.Text;
            // Fin: PRE_202211_HPC
            DM1.cdsdetcardes.FieldByName('NOMTUT').AsString       := menomtut.Text;
            DM1.cdsdetcardes.FieldByName('DNITUT').AsString       := mednitut.Text;
            DM1.cdsdetcardes.FieldByName('FORPAGID').AsString     := dblcforpag.Text;
            DM1.cdsdetcardes.FieldByName('BANCOID').AsString      := dblcBanco.Text;
            DM1.cdsdetcardes.FieldByName('AGEBCOID').AsString := dblcagegir.Text;
            DM1.cdsdetcardes.FieldByName('DSGDIRDES').AsString := medireccionfam.Text;
            DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString     := dblcdDistrito.Text;
            DM1.cdsdetcardes.FieldByName('DSGTELFIJDES').AsString  := metelefonofijo.Text;
            DM1.cdsdetcardes.FieldByName('DSGTELMOVDES').AsString     := memovil.Text;
            DM1.cdsdetcardes.FieldByName('EMAILDES').AsString     := meemail.Text;
            DM1.cdsdetcardes.FieldByName('MENEDAD').AsString     := xMenEdad;
            DM1.cdsdetcardes.FieldByName('CTAAHO').AsString      := TRIM(xCtaAhoBN);
         // DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString   := TRIM(lblCCI.Caption);
            DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString   := TRIM(edtCCI.Text);
            DM1.cdsdetcardes.FieldByName('CTAAHO_BCP').AsString   := TRIM(xCtaAhoBCP);
            If chkCobraTutor.Checked Then xCheck := 'S' Else  xCheck := 'N';
            DM1.cdsdetcardes.FieldByName('COBRATUT').AsString := xCheck;
            DM1.cdsdetcardes.Post;
            FManFami.Close;
         End;
      End;
   End;
End;

Procedure TFManFami.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
End;

Procedure TFManFami.dblctiprelChange(Sender: TObject);
Begin
   If not gbbeneficiario.Enabled Then Exit;
   mefamotrtiprel.Text := '';
   If dblctiprel.Text = '16' Then
   Begin
      pnlfamotrtiprel.Enabled := True;
      mefamotrtiprel.Color := clWindow;
   End
   Else
   Begin
      pnlfamotrtiprel.Enabled := False;
      mefamotrtiprel.Color := clMoneyGreen;
   End;
   If Length(dblctiprel.Text) = 2 Then
   Begin
      medestiprel.Text := DM1.DevuelveValor('TGE149', 'PARENDES', 'PARENID', dblctiprel.Text);
      If Trim(medestiprel.Text) = '' Then
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         dblctiprel.Text := '';
         medestiprel.Text := '';
         dblctiprel.SetFocus;
         Exit;
      End;
   End;
   If Trim(medestiprel.Text) <> '' Then
   Begin
      If dblctiprel.Text = '16' Then
         pnlfamotrtiprel.Enabled := True
      Else
         pnlfamotrtiprel.Enabled := False;
      If Trim(dblctiprel.Text) = '' Then
         medestiprel.Text := '';
   End;
End;

Procedure TFManFami.dblcidesexChange(Sender: TObject);
Begin
   If Trim(dblcidesex.Text) = '' Then
   Begin
      dblcidesex.Text := '';
      medessex.Text := '';
   End;
   If Length(dblcidesex.Text) = 1 Then
   Begin
      If DM1.cdsSexo.Locate('ID', dblcidesex.Text, []) Then
      Begin
         medessex.Text := DM1.cdsSexo.FieldByName('DESCRIP').AsString;
      End
      Else
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         dblcidesex.Text := '';
         medessex.Text := '';
         dblcidesex.SetFocus;
      End;
   End;
End;

Procedure TFManFami.dblcBancoChange(Sender: TObject);
Begin
   If dblcBanco.Text = '03' Then lblasoncta.Caption := 'Núm. de Cuenta: BCP';
   If dblcBanco.Text = '04' Then lblasoncta.Caption := 'Núm. de Cuenta: BN';
   If Trim(dblcBanco.Text) = '' Then
   Begin
      dblcBanco.Text := '';
      mebancodes.Text := '';
      dblcagegir.Text := '';
      meagegir.Text := '';
   End;
   If Length(dblcBanco.Text) = 2 Then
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

Procedure TFManFami.dblcagegirChange(Sender: TObject);
Begin
   If Trim(dblcagegir.Text) = '' Then
   Begin
      dblcagegir.Text := '';
      meagegir.Text := '';
   End;
   If Length(dblcagegir.Text) = 8 Then
   Begin
      If DM1.cdsAgBco.Locate('AGENBCOID', dblcagegir.Text, []) Then
      Begin
         meagegir.Text := DM1.cdsAgBco.FieldByName('AGENBCODES').AsString;
      End
      Else
      Begin
         MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
         dblcagegir.Text := '';
         meagegir.Text := '';
      End;
   End;
End;

Procedure TFManFami.llenafamilia;
Var
   xmenedad, xSql: String;
Begin
   If DM1.cdsDFam.FieldByName('COBRATUT').AsString = 'S' Then
      chkCobraTutor.Checked := True
   Else chkCobraTutor.Checked := False;
   If DM1.cdsDFam.FieldByName('MENEDAD').AsString = 'S' Then rgbenmenedad.ItemIndex := 0;
   If DM1.cdsDFam.FieldByName('MENEDAD').AsString = 'N' Then rgbenmenedad.ItemIndex := 1;
   pnlporcentaje.Visible:=True;
   if DM1.Valores(trim(DM1.cdsDFam.FieldByName('FAMPORC').AsString))=0 Then
      meporcentaje.Text:='0.00'
   Else meporcentaje.Text   := DM1.cdsDFam.FieldByName('FAMPORC').AsString;
   medni.Text          := DM1.cdsDFam.FieldByName('FAMNUMDOC').AsString;
   meapepatben.Text    := DM1.cdsDFam.FieldByName('FAMAPEPAT').AsString;
   meapematben.Text    := DM1.cdsDFam.FieldByName('FAMAPEMAT').AsString;
   meapecas.Text       := DM1.cdsDFam.FieldByName('FAMAPECAS').AsString;
   menomben.Text       := DM1.cdsDFam.FieldByName('FAMNOMBRE').AsString;
   dblctiprel.Text     := DM1.cdsDFam.FieldByName('FAMRELID').AsString;
   medestiprel.Text     := DM1.DevuelveValor('TGE149', 'PARENDES', 'PARENID', dblctiprel.Text);
   If dblctiprel.Text = '16' Then
   Begin
      pnlfamotrtiprel.Enabled := True;
      mefamotrtiprel.Color := clWindow;
      mefamotrtiprel.Text := DM1.cdsDFam.FieldByName('FAMOTRTIPREL').AsString;
   End
   Else
   Begin
      mefamotrtiprel.Text := '';
      pnlfamotrtiprel.Enabled := False;
      mefamotrtiprel.Color := clMoneyGreen;
   End;
   dbdtpfecnac.Date    := DM1.cdsDFam.FieldByName('FAMFECNAC').AsDateTime;
   dblcidesex.Text     := DM1.cdsDFam.FieldByName('FAMSEXO').AsString;
   medessex.Text        := DM1.DevuelveValor('TGE817', 'DESCRIP', 'ID', dblcidesex.Text);
   medireccionfam.Text := DM1.cdsDFam.FieldByName('FAMDIRECC').AsString;
   dblcddptoid.Text    := Copy(DM1.cdsDFam.FieldByName('DISTID').AsString,1,2);
   medptodes.Text      := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', dblcddptoid.Text);
   dblcdProvincia.Text := Copy(DM1.cdsDFam.FieldByName('DISTID').AsString,1,4);
   meprovinciades.Text :=  DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', dblcdProvincia.Text);
   dblcdDistrito.Text  := DM1.cdsDFam.FieldByName('DISTID').AsString;
   medistritodes.Text  :=  DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', dblcdDistrito.Text);
   metelefonofijo.Text := DM1.cdsDFam.FieldByName('FAMTELF').AsString;
   memovil.Text        := DM1.cdsDFam.FieldByName('FAMTELMOV').AsString;
   meemail.Text        := DM1.cdsDFam.FieldByName('EMAILFAM').AsString;
   dblcforpag.Text     := DM1.cdsDFam.FieldByName('FORPAGOID').AsString;
   If DM1.cdsDFam.FieldByName('FORPAGOID').AsString ='20' Then
   Begin
     measoncta.Text       := DM1.cdsDFam.FieldByName('CTAAHO').AsString;
     If Trim(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString) <> '' Then
        dbeTmpCCI.Text := Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,1,3)+'-'+
                          Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,4,3)+'-'+
                          Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,7,12)+'-'+
                          Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,19,2);
     edtCCI.Text := DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString;
   End;
   If DM1.cdsDFam.FieldByName('FORPAGOID').AsString ='22' Then
      measoncta.Text       := DM1.cdsDFam.FieldByName('CTAAHO_BCP').AsString;

   dblcforpagExit(Self);
   meforpagodes.Text :=  DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', dblcforpag.Text);
   dblcBanco.Text      := DM1.cdsDFam.FieldByName('BANCOID').AsString;
   mebancodes.Text :=  DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
   dblcagegir.Text := DM1.cdsDFam.FieldByName('AGENBCOID').AsString;
   meapepattut.Text    := DM1.cdsDFam.FieldByName('APEPATTUT').AsString;
   meapemattut.Text    := DM1.cdsDFam.FieldByName('APEMATTUT').AsString;
   meapecastut.Text    := DM1.cdsDFam.FieldByName('APECASTUT').AsString;
   menomtut.Text       := DM1.cdsDFam.FieldByName('NOMTUT').AsString;
   mednitut.Text       := DM1.cdsDFam.FieldByName('TUTNUMDOC').AsString;
   If DM1.cdsDFam.FieldByName('MENEDAD').AsString = 'N' Then
   Begin
      If rgbenmenedad.ItemIndex = 1 Then
         If Trim(medni.Text) = '' Then
            btnRENIECBen.Enabled := False
         Else
            btnRENIECBen.Enabled := True;
         DM1.CargaRENIEC(medni.Text, '000438');
         If DM1.Reg = Nil Then Exit;
         If(DM1.Reg.Field['FOTO'].Value <> '') Then
         Begin
            Try
              ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenBen);
   	        Except
            End;
         End;
         If(DM1.Reg.Field['FIRMA'].Value <> '') Then
         Begin
            Try
               ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, FirmaBen);
            Except
            End;
         End;
   End;

   If DM1.cdsDFam.FieldByName('MENEDAD').AsString = 'S' Then
   Begin
      DM1.CargaRENIEC(mednitut.Text,'000438');
      If DM1.Reg = Nil Then Exit;
      If(DM1.Reg.Field['FOTO'].Value <> '') Then
      Begin
         Try
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenTut);
   	     Except
         End;
      End;
      If(DM1.Reg.Field['FIRMA'].Value <> '') Then
      Begin
         Try
            ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, FirmaTut);
         Except
         End;
      End;
      If Trim(mednitut.Text) = '' Then
         btnRENIECTut.Enabled := False
      Else
         btnRENIECTut.Enabled := True;
   End;
   pnlValDNI.Visible := False;
   inhabilitar;
End;

Procedure TFManFami.inhabilitar;
Begin
   rgbenmenedad.Enabled    := False;
   pnldni.Enabled          := False;
   pnlapepatben.Enabled    := False;
   pnlapematben.Enabled    := False;
   pnlapecas.Enabled       := False;
   pnlnomben.Enabled       := False;
   dblctiprel.Enabled      := False;
   pnlfamotrtiprel.Enabled := False;
   dbdtpfecnac.Enabled     := False;
   dblcidesex.Enabled      := False;
   pnldireccionfam.Enabled := False;
   dblcddptoid.Enabled     := False;
   dblcdProvincia.Enabled  := False;
   dblcdDistrito.Enabled   := False;
   pnltelefonofijo.Enabled := False;
   pnlmovil.Enabled        := False;
   pnlemail.Enabled        := False;
   dblcforpag.Enabled      := False;
   dblcBanco.Enabled       := False;
   dblcagegir.Enabled      := False;
   pnldnitut.Enabled       := False;
   pnlapepattut.Enabled    := False;
   pnlapemattut.Enabled    := False;
   pnlapecastut.Enabled    := False;
   pnlnomtut.Enabled       := False;
   btnbuscarenben.Enabled  := False;
   btnbuscarentut.Enabled  := False;
// pnlcci.Enabled          := False;
   pnlasoncta.Enabled      := False;
   chkCobraTutor.Enabled   := False;
End;

Procedure TFManFami.btneditarClick(Sender: TObject);
Begin
   btnGrabar.Enabled  := True;
   btnElimina.Enabled := True;
   DM1.xCnd := 'M';
   If rgbenmenedad.ItemIndex = 0 Then HabIngDeuMen;
   If rgbenmenedad.ItemIndex = 1 Then HabIngDeuMay;
   gbbeneficiario.Enabled := True;
   If rgbenmenedad.ItemIndex = 0 then
      gbtutor.Enabled := True
   Else gbtutor.Enabled := False;

End;

Procedure TFManFami.dbdtpfecnacExit(Sender: TObject);
Var
   edad: Double;
Begin
   If Trim(dbdtpfecnac.Text) = '' Then Exit;
   If (dbdtpfecnac.Date > DM1.FechaSys) Then
   Begin
      MessageDlg('Fecha de nacimiento mayor a la fecha actual', mtInformation, [mbOk], 0);
      dbdtpfecnac.SetFocus;
      Exit;
   End;
   edad := DM1.CalculaEdad(dbdtpfecnac.Text, DateToStr(DM1.FechaSys));
   If rgbenmenedad.ItemIndex = 0 Then
   Begin
      If edad >= 18 Then
      Begin
         MessageDlg('Beneficiario mayor de edad', mtInformation, [mbOk], 0);
         dbdtpfecnac.SetFocus;
         Exit;
      End;
   End;
   If rgbenmenedad.ItemIndex = 1 Then
   Begin
      If edad < 18 Then
      Begin
         MessageDlg('Beneficiario menor de edad', mtInformation, [mbOk], 0);
         dbdtpfecnac.SetFocus;
         Exit;
      End;
   End;
End;

Procedure TFManFami.btnEliminaClick(Sender: TObject);
Var
   xSql: String;
Begin
   If DM1.xSgr = 'F' Then
   Begin
      If MessageDlg('¿ Eliminar registro ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         xSql := 'DELETE FROM APO203 WHERE ROWID = ' + QuotedStr(DM1.cdsDFam.FieldByName('FILA').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         MessageDlg('Eliminación Ok', mtInformation, [mbOk], 0);
         FManFami.Close;
      End;
   End;
   If DM1.xSgr = 'D' Then
   Begin
      If MessageDlg('¿ Eliminar registro ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         xSql := 'DELETE FROM PVS303 WHERE ROWID = ' + QuotedStr(DM1.cdsdetcardes.FieldByName('FILA').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         MessageDlg('Eliminación Ok', mtInformation, [mbOk], 0);
         FManFami.Close;
      End;
   End;
End;

Procedure TFManFami.dblcforpagChange(Sender: TObject);
Var xSql:String;
Begin
   dblcBanco.Text := '';
   mebancodes.Text := '';
   dblcagegir.Text := '';
   meagegir.Text := '';
   meAsoncta.Text     := '';
   pnlasoncta.Visible := False;
   lblasoncta.Visible := False;

   If Length(Trim(dblcforpag.Text)) <> 2 Then Exit;

   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
         xSql := 'SELECT BANCOID, BANCONOM,PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
      Else
         xSql := 'SELECT BANCOID, BANCONOM,PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
      DM1.cdsBanco.Close;
      DM1.cdsBanco.DataRequest(xSql);
      DM1.cdsBanco.Open;
      dblcBanco.Selected.Clear;
      dblcBanco.Selected.Add('BANCOID'#9'2'#9'Código'#9#9);
      dblcBanco.Selected.Add('BANCONOM'#9'25'#9'Descripción'#9#9);
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
      lblbanco.Visible := True;
      dblcBanco.Visible := True;
      pnldesban.Visible := True;
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
         gbctacci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
      End;
      If dblcforpag.Text = '05' Then
      Begin
         dblcagegir.Selected.Clear;
         dblcagegir.Selected.Add('AGENBCOID'#9'8'#9'Código'#9#9);
         dblcagegir.Selected.Add('AGENBCODES'#9'25'#9'Nombre de Agencia'#9#9);
         dblcagegir.Selected.Add('DPTODES'#9'20'#9'Departamento de Agencia'#9#9);
         xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = ' + QuotedStr(dblcBanco.Text)
            + ' ORDER BY DPTODES, AGENBCODES';
         DM1.cdsAgBco.Close;
         DM1.cdsAgBco.DataRequest(xSql);
         DM1.cdsAgBco.Open;
         gbctacci.Visible := False;
         lblagegir.Visible := True;
         dblcagegir.Visible := True;
         pnlagegir.Visible := True;
         dblcBanco.Text := '04';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         gbctacci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '04';
      End;
      If dblcforpag.Text = '19' Then
      Begin
         gbctacci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '15';
      End;
      If dblcforpag.Text = '20' Then
      Begin
         dblcBanco.Text := '04';
         pnlasoncta.Visible   := True;
         dblcBanco.Enabled    := False;
         lblasoncta.Visible   := True;
         gbctacci.Visible := True;
         If DM1.xSgr = 'F' Then
         Begin
            measoncta.Text       := DM1.cdsDFam.FieldByName('CTAAHO').AsString;
            If Trim(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString) <> '' Then
               dbeTmpCCI.Text := Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,1,3)+'-'+
                                 Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,4,3)+'-'+
                                 Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,7,12)+'-'+
                                Copy(DM1.cdsDFam.FieldByName('CTAAHOCCI').AsString,19,2);
            edtCCI.Text := DM1.cdsDFam.FieldByName('CTAAHO').AsString;
         End;
         If DM1.xSgr = 'D' Then
         Begin
            measoncta.Text       := DM1.cdsdetcardes.FieldByName('CTAAHO').AsString;
            If Trim(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString) <> '' Then
               dbeTmpCCI.Text := Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,1,3)+'-'+
                                 Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,4,3)+'-'+
                                 Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,7,12)+'-'+
                                 Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,19,2);
               edtCCI.Text := DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString;
         End;
         If  dm1.xCnd<>'M' Then
         Begin
            dbeTmpCCI.Text := '';
            edtCCI.Text := '';
            measoncta.Text       := '';
            meAsoncta.SetFocus;
         End;
         meAsoncta.SetFocus;
      End;

      If dblcforpag.Text = '22' Then
      Begin
         dblcBanco.Text := '03';
         dblcBanco.Enabled := False;
         gbctacci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         lblasoncta.Visible := True;
         meAsoncta.MaxLength := 14;
         pnlasoncta.Visible := True;
         pnlasoncta.Enabled := True;
         If DM1.xSgr = 'F' Then
            measoncta.Text       := DM1.cdsDFam.FieldByName('CTAAHO_BCP').AsString;
         If DM1.xSgr = 'D' Then
            measoncta.Text       := DM1.cdsdetcardes.FieldByName('CTAAHO_BCP').AsString;
         meAsoncta.SetFocus;
      End;

      // Fin: PRE_202207_HPC
   End
   Else
   Begin
      MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
      dblcforpag.Text := '';
      meforpagodes.Text := '';
   End;

End;


procedure TFManFami.dblcddptoidChange(Sender: TObject);
Var xSql:String;
begin
  dblcdProvincia.Text := '';
  meprovinciades.Text := '';
  dblcdDistrito.Text  := '';
  medistritodes.Text  := '';
  xSql := 'SELECT CIUDID, CIUDDES FROM APO123 WHERE DPTOID = '+QuotedStr(dblcddptoid.Text)+' ORDER BY CIUDID';
  DM1.cdsProvincia.Close;
  DM1.cdsProvincia.DataRequest(xSql);
  DM1.cdsProvincia.Open;
  dblcdProvincia.Selected.Clear;
  dblcdProvincia.Selected.Add('CIUDID'#9'4'#9'Ubigeo'#9#9);
  dblcdProvincia.Selected.Add('CIUDDES'#9'23'#9'Provincia'#9#9);
end;

procedure TFManFami.dblcddptoidExit(Sender: TObject);
Var xSql:String;
begin
   If Length(trim(dblcddptoid.Text)) = 2 Then
   Begin
      If DM1.cdsDpto.Locate('DPTOID',VarArrayof([dblcddptoid.text]),[]) Then
      Begin
         medptodes.Text := DM1.cdsDpto.FieldByName('DPTODES').AsString;
      End
      Else
      Begin
         dblcddptoid.Text    := '';
         medptodes.Text      := '';
         dblcdProvincia.Text := '';
         meprovinciades.Text := '';
         dblcdDistrito.Text  := '';
         medistritodes.Text  := '';
         MessageDlg('Código errado', mtError, [mbOk], 0);
         dblcddptoid.SetFocus;
      End;
   End
   Else
   Begin
      dblcddptoid.Text    := '';
      medptodes.Text      := '';
      dblcdProvincia.Text := '';
      meprovinciades.Text := '';
      dblcdDistrito.Text  := '';
      medistritodes.Text  := '';
      MessageDlg('Código errado', mtError, [mbOk], 0);
   End;
end;

procedure TFManFami.dblcdProvinciaChange(Sender: TObject);
Var xSql:String;
begin
   dblcdDistrito.Text := '';
   medistritodes.Text := '';
   xSql := 'SELECT ZIPID, ZIPDES FROM APO122 WHERE CIUDID = '+QuotedStr(dblcdProvincia.Text)+' ORDER BY ZIPID';
   DM1.cdsDist.Close;
   DM1.cdsDist.DataRequest(xSql);
   DM1.cdsDist.Open;
   dblcdDistrito.Selected.Clear;
   dblcdDistrito.Selected.Add('ZIPID'#9'6'#9'Ubigeo'#9#9);
   dblcdDistrito.Selected.Add('ZIPDES'#9'23'#9'Distrito'#9#9);
end;

procedure TFManFami.dblcdProvinciaExit(Sender: TObject);
Var xSql:String;
begin
  If Length(trim(dblcdProvincia.Text)) = 4 Then
  Begin
     If DM1.cdsProvincia.Locate('CIUDID',VarArrayof([dblcdProvincia.text]),[]) Then
     Begin
        meprovinciades.Text := DM1.cdsProvincia.FieldByName('CIUDDES').AsString;
     End
     Else
     Begin
        dblcdProvincia.Text := '';
        meprovinciades.Text := '';
        MessageDlg('Código errado', mtError, [mbOk], 0);
        dblcdProvincia.SetFocus;
     End;
  End
  Else
  Begin
     dblcdProvincia.Text := '';
     meprovinciades.Text := '';
     MessageDlg('Código errado', mtError, [mbOk], 0);
  End;
end;

procedure TFManFami.dblcdDistritoExit(Sender: TObject);
begin
   If Length(trim(dblcdDistrito.Text)) = 6 Then
  Begin
    If DM1.cdsDist.Locate('ZIPID',VarArrayof([dblcdDistrito.text]),[]) Then
    Begin
      medistritodes.Text := DM1.cdsDist.FieldByName('ZIPDES').AsString;
    End
    Else
    Begin
      medistritodes.Text := '';
      dblcdDistrito.Text := '';
      MessageDlg('Código errado', mtError, [mbOk], 0);
      dblcdDistrito.SetFocus;
    End;
  End
  Else
  Begin
    dblcdDistrito.Text := '';
    medistritodes.Text := '';
    MessageDlg('Código errado', mtError, [mbOk], 0);
  End;
end;

procedure TFManFami.meemailExit(Sender: TObject);
Var xSql:String;
begin
   If Trim(meemail.Text) <> '' Then
   Begin
      xSql := 'SELECT SF_ASO_VALIDA_DIR_CORREO('+QuotedStr(Trim(meemail.Text))+') VALOR FROM DUAL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.FieldByName('VALOR').AsInteger <> 0 Then
      Begin
         MessageDlg('Email no valido, o debe dejar en blanco.', mtInformation, [mbOk], 0);
         meemail.SetFocus;
      End;
   End;
end;

procedure TFManFami.memovilKeyPress(Sender: TObject; var Key: Char);
Begin
   If Not (Key In ['0'..'9','.',#8]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFManFami.memovilExit(Sender: TObject);
begin
  If Trim(memovil.Text) = '' Then Exit;
  If Copy(Trim(memovil.Text),1,1) <> '9' Then
  Begin
    MessageDlg('Número de celular debe empezar con 9.', mtError, [mbOk], 0);
    memovil.SetFocus;
    Exit;
  End;
  If Length(Trim(memovil.Text)) <> 9 Then
  Begin
    MessageDlg('Número de celular debe contener 9 dígitos.', mtError, [mbOk], 0);
    memovil.SetFocus;
    Exit;
  End;
end;

procedure TFManFami.medniKeyPress(Sender: TObject; var Key: Char);
begin
   If Key In [' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
      Key := #0;
end;

procedure TFManFami.btnbuscarenbenClick(Sender: TObject);
Var xSql, xEstCiv, xSexo, xgrains, xrestriccion:String;
    xDNI, xFirma, xFoto, ubigeodom, ubigeonac: String;
    PictureFoto,PictureFirma: TPicture;
begin
   If Length(trim(medni.Text)) <> 8 Then
   Begin
     MessageDlg('DNI Incorrecto...', mtError, [mbOk], 0);
     Exit;
   End;
   // PRE_202401_HPC: Nueva carga de RENIEC
   DM1.CargaRENIEC(medni.Text, '000438');
   If DM1.Reg = Nil Then Exit;
   meapepatben.Text    := VarToStrDef(DM1.Reg.Field['APEPAT'].Value,'');
   meapematben.Text    := VarToStrDef(DM1.Reg.Field['APEMAT'].Value,'');
   meapecas.Text       := VarToStrDef(DM1.Reg.Field['APECAS'].Value,'');
   menomben.Text       := VarToStrDef(DM1.Reg.Field['NOMBRE'].Value,'');
   dbdtpfecnac.Date    := StrToDate(VarToStrDef(DM1.Reg.Field['FECNAC'].Value,''));
   dblcidesex.Text     := Copy(VarToStrDef(DM1.Reg.Field['SEXO'].Value,''),1,1);
   medessex.Text       := VarToStrDef(DM1.Reg.Field['SEXO'].Value,'');
   medireccionfam.Text := VarToStrDef(DM1.Reg.Field['DIRECCION'].Value,'');

   dblcddptoid.Text    := VarToStrDef(DM1.Reg.Field['CODUBIDEPDOM'].Value,'');
   medptodes.Text      := VarToStrDef(DM1.Reg.Field['DESDEPDOM'].Value,'');

   dblcdProvincia.Text := VarToStrDef(DM1.Reg.Field['CODUBIDEPDOM'].Value,'')+VarToStrDef(DM1.Reg.Field['CODUBIPRODOM'].Value,'');
   meprovinciades.Text := VarToStrDef(DM1.Reg.Field['DESDEPDOM'].Value,'');

   dblcdDistrito.Text  := VarToStrDef(DM1.Reg.Field['CODUBIDEPDOM'].Value,'')+VarToStrDef(DM1.Reg.Field['CODUBIPRODOM'].Value,'')+VarToStrDef(DM1.Reg.Field['CODUBIDISDOM'].Value,'');
   medistritodes.Text  := VarToStrDef(DM1.Reg.Field['DESDISDOM'].Value,'');


   // presentar FOTO
   If(DM1.Reg.Field['FOTO'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenBen);
	    Except
      End;
   End;
   // presentar FIRMA
   If(DM1.Reg.Field['FIRMA'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, FirmaBen);
	    Except
	    End;
   End;
   If rgbenmenedad.ItemIndex = 1 Then
      If Trim(medni.Text) = '' Then
         btnRENIECBen.Enabled := False
      Else
         btnRENIECBen.Enabled := True;
end;

procedure TFManFami.FormCreate(Sender: TObject);
begin
   Try
      ISipObj := GetISIPService(false,DM1.V_URL_RENIEC);
   Except On E: Exception Do
      Begin
         showmessage('Existe un problema de conexión al Web Service, comuníquese con Helpdesk ('+E.Message+')');
      End;
   End;
end;

procedure TFManFami.btnbuscarentutClick(Sender: TObject);
Var
   xDNI, xSql, xEstCiv, xSexo, ubigeonac, ubigeodom, xgrains, xrestriccion, xFoto, xFirma:String;
   PictureFoto,PictureFirma: TPicture;
begin
   If Length(trim(mednitut.Text)) <> 8 Then
   Begin
      MessageDlg('DNI Incorrecto...', mtError, [mbOk], 0);
      Exit;
   End;
// PRE_202401_HPC: Nueva carga de RENIEC   
   DM1.CargaRENIEC(mednitut.Text, '000438');
   If DM1.Reg = Nil Then Exit;   

   btnRENIECTut.Enabled := True;

   meapepattut.Text    := VarToStrDef(DM1.Reg.Field['APEPAT'].Value,'');
   meapemattut.Text    := VarToStrDef(DM1.Reg.Field['APEMAT'].Value,'');
   meapecastut.Text       := VarToStrDef(DM1.Reg.Field['APECAS'].Value,'');
   menomtut.Text       := VarToStrDef(DM1.Reg.Field['NOMBRE'].Value,'');

      // presentar FOTO
   If(DM1.Reg.Field['FOTO'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenTut);
	    Except
      End;
   End;
   // presentar FIRMA
   If(DM1.Reg.Field['FIRMA'].Value <> '') Then
   Begin
      Try
         //carga imagenes del response del json
         ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, FirmaTut);
	    Except
	    End;
   End;

   If rgbenmenedad.ItemIndex = 1 Then
      If Trim(mednitut.Text) = '' Then
         btnRENIECTut.Enabled := False
      Else
         btnRENIECTut.Enabled := True;
end;

procedure TFManFami.btnRENIECTutClick(Sender: TObject);
begin
   DM1.xFlgGrabDocExpVirt := 'N';
   Fprincipal.ImprimeRENIEC(mednitut.Text);
end;

procedure TFManFami.Inicializa;
begin
   dblctiprel.Enabled      := True;
   pnlfamotrtiprel.Enabled := False;
   pnldni.Enabled          := False;
   btnbuscarenben.Enabled  := False;
   pnlapepatben.Enabled    := False;
   pnlapematben.Enabled    := False;
   pnlApeCas.Enabled       := False;
   pnlnomben.Enabled       := False;
   dbdtpfecnac.Enabled     := False;
   dblcidesex.Enabled      := False;
   pnldireccionfam.Enabled := False;
   dblcddptoid.Enabled     := False;
   dblcdProvincia.Enabled  := False;
   dblcdDistrito.Enabled   := False;
   pnltelefonofijo.Enabled := False;
   pnlmovil.Enabled        := False;
   pnlemail.Enabled        := False;
   dblcforpag.Enabled      := False;
   dblcBanco.Enabled       := False;
   dblcagegir.Enabled      := False;
   btnbuscarentut.Enabled  := False;
   pnlapepattut.Enabled    := False;
   pnlapemattut.Enabled    := False;
   pnlapecastut.Enabled    := False;
   pnlnomtut.Enabled       := False;
   ImagenBen.Enabled       := False;
   FirmaBen.Enabled        := False;
   btnRENIECBen.Enabled    := False;
   ImagenTut.Enabled       := False;
   FirmaTut.Enabled        := False;
   btnRENIECTut.Enabled    := False;
end;

procedure TFManFami.HabIngDeuMay;
begin
   mednitut.Text           := '';
   meapepattut.Text        := '';
   meapemattut.Text        := '';
   meapecastut.Text        := '';
   menomtut.Text           := '';
   ImagenTut.Picture       := nil;
   FirmaTut.Picture        := nil;
   rgbenmenedad.Enabled    := True;
   pnldni.Enabled          := True;
   medni.Color             := clWindow;
   dblctiprel.Enabled      := True;
   dblctiprel.Color        := clWindow;
   pnlapepatben.Enabled    := False;
   meapepatben.Color       := clMoneyGreen;
   pnlapematben.Enabled    := False;
   meapematben.Color       := clMoneyGreen;
   pnlApeCas.Enabled       := False;
   meapecas.Color          := clMoneyGreen;
   pnlnomben.Enabled       := False;
   menomben.Color          := clMoneyGreen;
   dbdtpfecnac.Enabled     := False;
   dbdtpfecnac.Color       := clMoneyGreen;
   dblcidesex.Enabled      := False;
   dblcidesex.Color        := clMoneyGreen;
   pnldessex.Enabled       := False;
   medessex.Color          := clMoneyGreen;
   If DM1.xSgr = 'D' Then
   If  DM1.xCanal='S' Then
      pnlporcentaje.Enabled := False
   Else
      pnlporcentaje.Enabled   := True;
  
   pnldireccionfam.Enabled := True;
   dblcddptoid.Enabled     := True;
   dblcdProvincia.Enabled  := True;
   dblcdDistrito.Enabled   := True;
   pnltelefonofijo.Enabled := True;
   pnlmovil.Enabled        := True;
   pnlemail.Enabled        := True;
   dblcforpag.Enabled      := True;
   dblcBanco.Enabled       := True;
   dblcagegir.Enabled      := True;
   mednitut.Enabled        := False;
   mednitut.Color          := clMoneyGreen;
   meapepattut.Enabled     := False;
   meapepattut.Color       := clMoneyGreen;
   meapemattut.Enabled     := False;
   meapemattut.Color       := clMoneyGreen;
   meapecastut.Enabled    := False;
   meapecastut.Color       := clMoneyGreen;
   menomtut.Enabled        := False;
   menomtut.Color          := clMoneyGreen;
   btnbuscarenben.Enabled  := True;
   btnbuscarentut.Enabled  := False;
// pnlcci.Enabled          := True;
   pnlasoncta.Enabled      := True;
End;

procedure TFManFami.HabIngDeuMen;
begin
   ImagenBen.Picture       := nil;
   FirmaBen.Picture        := nil;
   pnldni.Enabled          := True;
   rgbenmenedad.Enabled    := True;
   dblctiprel.Enabled      := True;
   dblctiprel.Color        := clWindow;
   pnlapepatben.Enabled    := True;
   meapepatben.Color       := clWindow;
   pnlapematben.Enabled    := True;
   meapematben.Color       := clWindow;
   pnlApeCas.Enabled       := True;
   meApeCas.Color          := clWindow;
   pnlnomben.Enabled       := True;
   menomben.Color          := clWindow;
   dbdtpfecnac.Enabled     := True;
   dbdtpfecnac.Color       := clWindow;
   dblcidesex.Enabled      := True;
   dblcidesex.Color        := clWindow;
   pnldessex.Enabled       := True;
   medessex.Color          := clWindow;
   
   
   If DM1.xSgr = 'D' Then   
      If  DM1.xCanal='S' Then
         pnlporcentaje.Enabled   := False
      Else
         pnlporcentaje.Enabled   := True;
   meporcentaje.Color      := clWindow;
   pnldireccionfam.Enabled := True;
   medireccionfam.Color    := clWindow;
   dblcddptoid.Enabled     := True;
   dblcddptoid.Color       := clWindow;
   dblcdProvincia.Enabled  := True;
   dblcdProvincia.Color    := clWindow;
   dblcdDistrito.Enabled   := True;
   dblcdDistrito.Color     := clWindow;
   pnltelefonofijo.Enabled := True;
   metelefonofijo.Color    := clWindow;
   pnlmovil.Enabled        := True;
   memovil.Color           := clWindow;
   pnlemail.Enabled        := True;
   meemail.Color           := clWindow;
   dblcforpag.Enabled      := True;
   dblcforpag.Color        := clWindow;
   dblcBanco.Enabled       := True;
   dblcBanco.Color         := clWindow;
   dblcagegir.Enabled      := True;
   dblcagegir.Color        := clWindow;
   mednitut.Enabled        := True;
   mednitut.Color          := clWindow;
   meapepattut.Enabled     := False;
   meapepattut.Color       := clMoneyGreen;
   meapemattut.Enabled     := False;
   meapemattut.Color       := clMoneyGreen;
   meapecastut.Color       := clMoneyGreen;
   meapecastut.Enabled     := False;
   menomtut.Enabled        := False;
   menomtut.Color          := clMoneyGreen;
   pnldnitut.Enabled       := True;
   btnbuscarenben.Enabled  := False;
   btnbuscarentut.Enabled  := True;
// pnlcci.Enabled          := True;
   pnlasoncta.Enabled      := True;
   chkCobraTutor.Enabled   := True;
end;

procedure TFManFami.FormActivate(Sender: TObject);
Var xSql:String;
begin
   meporcentaje.Text:='0.00';
   xSql := 'SELECT ID, '' ''||UPPER(DESCRIP) DESCRIP FROM TGE817';
   DM1.cdsSexo.Close;
   DM1.cdsSexo.DataRequest(xSQL);
   DM1.cdsSexo.Open;
   dblcidesex.Selected.Clear;
   dblcidesex.Selected.Add('ID'#9'1'#9'Código'#9#9);
   dblcidesex.Selected.Add('DESCRIP'#9'25'#9'Descripción'#9#9);
   xSql := 'SELECT DPTOID, DPTODES FROM APO158 ORDER BY DPTOID';
   DM1.cdsDpto.Close;
   DM1.cdsDpto.DataRequest(xSql);
   DM1.cdsDpto.Open;
   dblcddptoid.Selected.Clear;
   dblcddptoid.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
   dblcddptoid.Selected.Add('DPTODES'#9'25'#9'Descripción'#9#9);
   xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 A WHERE NVL(FLAVIGPRE, ''X'') = ''S'' AND NVL(FLAHISPRE, ''X'') = ''S'' AND TIPDESEID <> ''19'' ORDER BY TIPDESEID';
   DM1.cdsFPago.Close;
   DM1.cdsFPago.DataRequest(xSql);
   DM1.cdsFPago.Open;
   dblcforpag.Selected.Clear;
   dblcforpag.Selected.Add('TIPDESEID'#9'2'#9'Código'#9#9);
   dblcforpag.Selected.Add('TIPDESEDES'#9'25'#9'Descripción'#9#9);
   xSql := 'SELECT BANCOID, BANCONOM,PRECODCCI FROM TGE105 WHERE BANCOID IN (''04'', ''03'')';
   DM1.cdsBanco.Close;
   DM1.cdsBanco.DataRequest(xSql);
   DM1.cdsBanco.Open;
   dblcBanco.Selected.Clear;
   dblcBanco.Selected.Add('BANCOID'#9'2'#9'Código'#9#9);
   dblcBanco.Selected.Add('BANCONOM'#9'25'#9'Descripción'#9#9);
   xSql := 'SELECT PARENID, PARENDES FROM TGE149 ORDER BY PARENID';
   DM1.cdsTRelacion.Close;
   DM1.cdsTRelacion.DataRequest(xSql);
   DM1.cdsTRelacion.Open;
   dblctiprel.Selected.Clear;
   dblctiprel.Selected.Add('PARENID'#9'2'#9'Código'#9#9);
   dblctiprel.Selected.Add('PARENDES'#9'25'#9'Descripción'#9#9);
   btneditar.Enabled := False;
   btnElimina.Enabled := False;
   btnGrabar.Enabled := False;
   pnlValDNI.Visible := False;
   If DM1.xCnd = 'M' Then
   Begin
      If DM1.xSgr = 'F' Then llenafamilia;
      If DM1.xSgr = 'D' Then llenabeneficiario;
   End;
   xSql := 'SELECT * FROM PVS306 WHERE ASOID = ' + QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+ ' AND PVSESTLIQ IN (''02'',''05'', ''06'')';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      If FModExpben.sModExpR='S' then
      Begin
         btneditar.Enabled := True;
         btnGrabar.Enabled := False;
      End
      Else
      Begin
         btneditar.Enabled := False;
         btnGrabar.Enabled := False;
      End;
   End
   Else
   Begin
      btneditar.Enabled := True;
   End;

   If DM1.xSgr = 'F' Then
   Begin
      xfila := DM1.cdsDFam.FieldByName('FILA').AsString;
      lblporcentaje.Visible := True;
      pnlporcentaje.Visible := True;
      pnlporcentaje.Enabled := False;
   End
   Else
   Begin
      lblporcentaje.Visible := True;
      pnlporcentaje.Visible := True;
      pnlporcentaje.Enabled := True;
   End;

   If DM1.xCnd = 'I' Then
   Begin
      btnElimina.Enabled := False;
      btneditar.Enabled  := False;
      btnGrabar.Enabled  := True;
      gbbeneficiario.Enabled := True;
      gbtutor.Enabled := False;
      lblasoncta.Visible := False;
//      pnldnitut.Visible := False;
      gbctacci.Visible := False;
   End;

   If DM1.xFlg = 'E' Then pnlporcentaje.Enabled := False
   Else pnlporcentaje.Enabled := True;

   If rgbenmenedad.ItemIndex = -1 Then
   Begin
      MessageDlg('Selecccione si el beneficiario es menor de edad.', mtError,[mbOk], 0);
      pnldni.Enabled := False;
      rgbenmenedad.Enabled := True;
      rgbenmenedad.SetFocus;
      Exit;
   End;

   gbbeneficiario.Enabled := False;
   gbtutor.Enabled := False;
   rgbenmenedad.Enabled := False;


end;

procedure TFManFami.rgbenmenedadClick(Sender: TObject);
Var xSql:String;
begin
   If rgbenmenedad.ItemIndex = 0 Then
   Begin
      pnldni.Enabled    := True;
      medni.Enabled     := True;
      medni1.PasswordChar:= #0;
      pnlValDNI.Visible := True;
      pnlValDNI.Top := 38;
      pnlValDNI.Left := 6;
      gbtutor.Enabled := True;
      medni1.SetFocus;
   End
   Else
   Begin
      pnlValDNI.Visible := False;
      gbtutor.Enabled := False;
      pnldni.Enabled    := True;
      medni.Enabled     := True;
      medni.SetFocus;
   End;

   If DM1.xCnd<>'M' Then limpia;
   If rgbenmenedad.ItemIndex = 0 Then
   Begin
      btnbuscarenben.Visible := False;
      pnldni.Enabled         := False;
     If Dm1.xCanal<>'S' Then
     Begin
      xSql := 'SELECT PARENID, PARENDES FROM TGE149 WHERE PARENID IN (''02'', ''15'', ''16'') ORDER BY PARENID';
      DM1.cdsTRelacion.Close;
      DM1.cdsTRelacion.DataRequest(xSql);
      DM1.cdsTRelacion.Open;
     End;
     HabIngDeuMen;
     medni1.SetFocus;
   End;
   If rgbenmenedad.ItemIndex = 1 Then
   Begin
      If Dm1.xCanal<>'S' Then
      Begin
         xSql := 'SELECT PARENID, PARENDES FROM TGE149 ORDER BY PARENID';
         DM1.cdsTRelacion.Close;
         DM1.cdsTRelacion.DataRequest(xSql);
         DM1.cdsTRelacion.Open;
      End;
      HabIngDeuMay;
      If DM1.xCnd='I' then
      Begin
         gbbeneficiario.Enabled := True;
         medni.SetFocus;
      End;
      pnlValDNI.Visible      := False;
      pnlValDNI.Top          := 19;
      pnlValDNI.Left         := 6;
      btnbuscarenben.Visible := True;
      pnldni.Enabled         := True;
   End;
   dblctiprel.Selected.Clear;
   dblctiprel.Selected.Add('PARENID'#9'2'#9'Código'#9#9);
   dblctiprel.Selected.Add('PARENDES'#9'25'#9'Descripción'#9#9);
   btnGrabar.Enabled := True;
end;

procedure TFManFami.llenabeneficiario;
Var xSql:String;
begin
   medestiprel.Text     := DM1.DevuelveValor('TGE149', 'PARENDES', 'PARENID', dblctiprel.Text);
   medessex.Text        := DM1.DevuelveValor('TGE817', 'DESCRIP', 'ID', dblcidesex.Text);
   meforpagodes.Text    := DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', dblcforpag.Text);
   mebancodes.Text      := DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
   dblcddptoid.Text     := Copy(DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString,1,2);
   meprovinciades.Text  := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', dblcdProvincia.Text);
   medistritodes.Text   := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', dblcdDistrito.Text);
   If DM1.cdsdetcardes.FieldByName('MENEDAD').AsString = 'S' Then rgbenmenedad.ItemIndex := 0;
   If DM1.cdsdetcardes.FieldByName('MENEDAD').AsString = 'N' Then rgbenmenedad.ItemIndex := 1;
   medni.Text           := DM1.cdsdetcardes.FieldByName('DNI').AsString;
   dblctiprel.Text      := DM1.cdsdetcardes.FieldByName('TIPREL').AsString;
   medestiprel.Text     := DM1.DevuelveValor('TGE149', 'PARENDES', 'PARENID', dblctiprel.Text);
   mefamotrtiprel.Text  := DM1.cdsdetcardes.FieldByName('DSGOTRTIPREL').AsString;
   meapepatben.Text     := DM1.cdsdetcardes.FieldByName('APEPAT').AsString;
   meapematben.Text     := DM1.cdsdetcardes.FieldByName('APEMAT').AsString;
   meapecas.Text        := DM1.cdsdetcardes.FieldByName('APECAS').AsString;
   menomben.Text        := DM1.cdsdetcardes.FieldByName('APENOM').AsString;
   dbdtpfecnac.DateTime := DM1.cdsdetcardes.FieldByName('FECNAC').AsDateTime;
   dblcidesex.Text      := DM1.cdsdetcardes.FieldByName('SEXO').AsString;
   medessex.Text        := DM1.DevuelveValor('TGE817', 'DESCRIP', 'ID', dblcidesex.Text);
   pnlporcentaje.Visible:=True;
   if DM1.Valores(trim(DM1.cdsdetcardes.FieldByName('PORC').AsString))=0 Then
      meporcentaje.Text:='0.00'
   Else meporcentaje.Text   := DM1.cdsdetcardes.FieldByName('PORC').AsString;
   medireccionfam.Text  := DM1.cdsdetcardes.FieldByName('DSGDIRDES').AsString;
   dblcddptoid.Text     := Copy(DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString,1,2);
   medptodes.Text       := DM1.DevuelveValor('APO158', 'DPTODES', 'DPTOID', dblcddptoid.Text);
   dblcdProvincia.Text  := Copy(DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString,1,4);
   meprovinciades.Text  := DM1.DevuelveValor('APO123', 'CIUDDES', 'CIUDID', dblcdProvincia.Text);
   dblcdDistrito.Text   := DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString;
   medistritodes.Text   := DM1.DevuelveValor('APO122', 'ZIPDES', 'ZIPID', dblcdDistrito.Text);
   meapepattut.Text     := DM1.cdsdetcardes.FieldByName('APEPATTUT').AsString;
   meapemattut.Text     := DM1.cdsdetcardes.FieldByName('APEMATTUT').AsString;
   meapecastut.Text     := DM1.cdsdetcardes.FieldByName('APECASTUT').AsString;
   menomtut.Text        := DM1.cdsdetcardes.FieldByName('NOMTUT').AsString;
   mednitut.Text        := DM1.cdsdetcardes.FieldByName('DNITUT').AsString;
   dblcforpag.Text      := DM1.cdsdetcardes.FieldByName('FORPAGID').AsString;
   If DM1.cdsdetcardes.FieldByName('FORPAGID').AsString ='20' Then
   Begin
     measoncta.Text       := DM1.cdsdetcardes.FieldByName('CTAAHO').AsString;
     If Trim(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString) <> '' Then
        dbeTmpCCI.Text := Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,1,3)+'-'+
                          Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,4,3)+'-'+
                          Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,7,12)+'-'+
                          Copy(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString,19,2);
     edtCCI.Text := DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString;
   End;
   If DM1.cdsdetcardes.FieldByName('FORPAGID').AsString ='22' Then
      measoncta.Text := DM1.cdsdetcardes.FieldByName('CTAAHO_BCP').AsString;
   meforpagodes.Text    := DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', dblcforpag.Text);
   dblcBanco.Text       := DM1.cdsdetcardes.FieldByName('BANCOID').AsString;
   mebancodes.Text      := DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
   dblcagegir.Text      := DM1.cdsdetcardes.FieldByName('AGEBCOID').AsString;
   metelefonofijo.Text  := DM1.cdsdetcardes.FieldByName('DSGTELFIJDES').AsString;
   memovil.Text         := DM1.cdsdetcardes.FieldByName('DSGTELMOVDES').AsString;
   meemail.Text         := DM1.cdsdetcardes.FieldByName('EMAILDES').AsString;
   If DM1.cdsdetcardes.FieldByName('COBRATUT').AsString = 'S' Then chkCobraTutor.Checked := True Else chkCobraTutor.Checked := False;

   If Trim(medni.Text) = '' Then
      btnRENIECBen.Enabled := False
   Else
      btnRENIECBen.Enabled := True;

   If Trim(mednitut.Text) = '' Then
      btnRENIECTut.Enabled := False
   Else
      btnRENIECTut.Enabled := True;

   If (rgbenmenedad.ItemIndex = 1) And (Trim(medni.Text) <> '') Then
   Begin
      DM1.CargaRENIEC(medni.Text, '000438');
      If DM1.Reg = Nil Then Exit;
      // presentar FOTO
      If(DM1.Reg.Field['FOTO'].Value <> '') Then
      Begin
         Try
            //carga imagenes del response del json
            ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenBen);
      	 Except
         End;
      End;
      // presentar FIRMA
      If(DM1.Reg.Field['FIRMA'].Value <> '') Then
      Begin
         Try
            //carga imagenes del response del json
            ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, FirmaBen);
         Except
         End;
      End;
      // ImagenBen.Picture.Assign(DM1.Jpg);
      // FirmaBen.Picture.Assign(DM1.jpgFirma);
   End;

   If Trim(mednitut.Text) <> '' Then
   Begin
      DM1.CargaRENIEC(mednitut.Text, '000438');
      If DM1.Reg = Nil Then Exit;
      // presentar FOTO
      If(DM1.Reg.Field['FOTO'].Value <> '') Then
      Begin
         Try
            //carga imagenes del response del json
            ShowImageFromBase64(DM1.Reg.Field['FOTO'].Value, ImagenTut);
      	 Except
         End;
      End;
      // presentar FIRMA
      If(DM1.Reg.Field['FIRMA'].Value <> '') Then
      Begin
         Try
            //carga imagenes del response del json
            ShowImageFromBase64(DM1.Reg.Field['FIRMAJPG'].Value, FirmaTut);
         Except
         End;
      End;
      // ImagenTut.Picture.Assign(DM1.Jpg);
      // FirmaTut.Picture.Assign(DM1.jpgFirma);
   End;


   pnlValDNI.Visible := False;
   inhabilitar;

end;

procedure TFManFami.limpia;
begin
   medni1.Text := '';
   medni2.Text := '';
   medni.Text := '';
   dblctiprel.Text := '';
   medestiprel.Text := '';
   mefamotrtiprel.Text := '';
   meapepatben.Text := '';
   meapematben.Text := '';
   meapecas.Text := '';
   menomben.Text := '';
   ImagenBen.Picture := nil;
   FirmaBen.Picture := nil;
   dbdtpfecnac.Text := '';
   dblcidesex.Text := '';
   medessex.Text := '';
   meporcentaje.Text := '0.00';
   medireccionfam.Text := '';
   dblcddptoid.Text := '';
   medptodes.Text := '';
   dblcdProvincia.Text := '';
   meprovinciades.Text := '';
   dblcdDistrito.Text := '';
   medistritodes.Text := '';
   metelefonofijo.Text := '';
   memovil.Text := '';
   meemail.Text := '';
   dblcforpag.Text := '';
   meforpagodes.Text := '';
   dblcBanco.Text := '';
   mebancodes.Text := '';
   dblcagegir.Text := '';
   meagegir.Text := '';
   mednitut.Text := '';
   meapepattut.Text := '';
   meapemattut.Text := '';
   meapecastut.Text := '';
   menomtut.Text := '';
   ImagenTut.Picture := nil;
   FirmaTut.Picture := nil;
   btnRENIECBen.Enabled := False;
   btnRENIECTut.Enabled := False;
   chkCobraTutor.Checked := False;
end;

procedure TFManFami.btncancelarClick(Sender: TObject);
begin
   pnlValDNI.Visible := False;
   If DM1.xCnd = 'I' Then rgbenmenedad.ItemIndex := 1;
end;

procedure TFManFami.btnvalidarClick(Sender: TObject);
begin
   If Length(Trim(medni1.Text)) <> 8 Then
   Begin
      MessageDlg('Número de DNI debe contener 8 digitos', mtError,[mbOk], 0);
      medni1.SetFocus;
      Exit;
   End;
   If Length(Trim(medni2.Text)) <> 8 Then
   Begin
      MessageDlg('Número de DNI debe contener 8 digitos', mtError,[mbOk], 0);
      medni2.SetFocus;
      Exit;
   End;
   If Trim(medni1.Text) = '' Then
   Begin
      MessageDlg('Debe ingresar numero de DNI para proceder a la validación', mtError,[mbOk], 0);
      medni1.SetFocus;
      Exit;
   End;
   If Trim(medni2.Text) = '' Then
   Begin
      MessageDlg('Debe ingresar numero de DNI para proceder a la validación', mtError,[mbOk], 0);
      medni2.SetFocus;
      Exit;
   End;
   If medni1.Text <> medni2.Text Then
   Begin
      MessageDlg('DNI no coindicen. Debe proceder a registrar nuevamente', mtError,[mbOk], 0);
      medni1.Text := '';
      medni2.Text := '';
      medni1.PasswordChar:= #0;
      medni1.SetFocus;
      Exit;
   End;
   medni.Text := medni1.Text;
   pnlValDNI.Visible := False;
end;

procedure TFManFami.medniEnter(Sender: TObject);
begin
   If rgbenmenedad.ItemIndex = 0 Then
   Begin
      medni1.PasswordChar:= #0;
      pnlValDNI.Visible      := True;
      pnlValDNI.Top          := 19;
      pnlValDNI.Left         := 6;
      medni1.Text := '';
      medni2.Text := '';
      medni1.SetFocus;
   End;
   If rgbenmenedad.ItemIndex = 1 Then
      pnlValDNI.Visible := False;
end;

procedure TFManFami.medni1KeyPress(Sender: TObject; var Key: Char);
begin
   medni1.PasswordChar:= #0;
   If Key In [' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
      Key := #0;
end;

procedure TFManFami.medni2KeyPress(Sender: TObject; var Key: Char);
begin
   If Key In [' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
      Key := #0;
end;

procedure TFManFami.medni1Exit(Sender: TObject);
begin
  medni1.PasswordChar:= '*';
end;

procedure TFManFami.medni1Click(Sender: TObject);
begin
medni1.PasswordChar:= #0;
end;
procedure TFManFami.meAsonctaKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFManFami.meAsonctaExit(Sender: TObject);
begin
   If dblcBanco.Text = '04' Then
      If (Length(trim(meAsoncta.Text))>0) And (Length(trim(meAsoncta.Text))<>10) Then
      Begin
         ShowMessage('La cuenta del BN debe ser de 10 caracteres.(numéricos)');
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         Exit;
      End;
   If dblcBanco.Text = '03' Then
      If (Length(trim(meAsoncta.Text))>0)  AND (Length(trim(meAsoncta.Text))<>14) Then
      Begin
         ShowMessage('La cuenta del BCP debe ser de 14 caracteres.(numéricos)');
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         Exit;
      End;
End;

{
procedure TFManFami.ctacciExit(Sender: TObject);
VAR xSql, xAsoCta: STRING;
begin
  xSql := 'SELECT REPLACE('''+TRIM(ctacci.Text)+''',''-'','''') CCI FROM DUAL ';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xsql);
  DM1.cdsQry.Open;
  ctacci.Text:= DM1.cdsQry.Fieldbyname('CCI').AsString;
  xAsoCta := copy(TRIM(DM1.cdsQry.Fieldbyname('CCI').AsString),6,10);
  If xAsoCta <> Trim(meAsoncta.Text) then
  Begin
    ShowMessage('La cuenta CCI no coincide con la cta. de ahorros del asociado registrado en el MMA o el formato es diferente' );
    ctacci.Text:='';
    exit;
  End;
  lblCCI.Caption := trim( mepre1ctaahocci.Text)+trim(ctacci.Text);
  If Length(trim(lblCCI.Caption))<>20 Then
  Begin
    ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
    ctacci.Text:='';
    exit;
  End;
  lblCCI.Visible:= True;
end;
}

procedure TFManFami.ctacciKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In [^V,^C]) Then
   Begin
      Key:=#0;
      MessageDlg('Solo puede usar Crt+V (pegar) la cuenta CCI', mtError, [mbOk], 0);
   End;
end;

procedure TFManFami.meporcentajeKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFManFami.meporcentajeExit(Sender: TObject);
begin
   If DM1.Valores(meporcentaje.Text)>100 Then
   Begin
      ShowMessage('Valor no puede ser mayor a 100');
     meporcentaje.SetFocus;
     meporcentaje.SelectAll;
     exit;
   End;
end;

procedure TFManFami.btnRENIECBenClick(Sender: TObject);
begin
   DM1.xFlgGrabDocExpVirt := 'N';
   Fprincipal.ImprimeRENIEC(medni.Text);
end;




procedure TFManFami.btnValidarCaptchaClick(Sender: TObject);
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
    If Trim(meAsoncta.Text) = '' Then
    begin
      raise Exception.Create('Debe ingresar cuenta de ahorros BN.');
    end;
    xNumCuenta:= Trim(meAsoncta.Text);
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

procedure TFManFami.bbtnValidarClick(Sender: TObject);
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

procedure TFManFami.dblcforpagExit(Sender: TObject);
begin
   If Not DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      MessageDlg('Forma de pago no válida', mtInformation, [mbOk], 0);
      dblcforpag.SetFocus;
      Exit;
   End;
end;




procedure TFManFami.ValidarClick(Sender: TObject);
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

procedure TFManFami.bbtnCCIClick(Sender: TObject);
Var  HTTPClient: TidHTTP;
  xUrlService: String;
  Response: String;
  jsonBase:TlkJSONbase;
  obj:TlkJSONobject;
  outputPath : String;
  captchaBase64: String;
  Json: string;
  JsonToSend: TStringStream;
begin
  If Trim(meAsoncta.Text) = '' Then
  Begin
    MessageDlg('Debe registrar número de cuenta BN.', mtError, [mbOk], 0);
    meAsoncta.SetFocus;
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

End.

