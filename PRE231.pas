// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FmanProAceptacionExpediente
// Fecha de Creación : 01/08/2023
// Autor : Sistemas
// Objetivo : Proceso de validación del expediente.
// Actualizaciones
// PRE_202304_HPC: Creación.
unit PRE231;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, Buttons, ppDB, ppDBPipe, ppDBBDE, ppComm,
  ppRelatv, ppProd, ppClass, ppReport, ppCtrls, jpeg, ppPrnabl, ppBands,
  ppCache, myChkBox, ExtCtrls, DB, Wwdatsrc, DBClient, wwclient;

type
  TFmanProAceExp = class(TForm)
    btnGrabaAceExpBen: TBitBtn;
    btncerrar: TBitBtn;
    gbdatosprincipal: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    metipobeneficio: TMaskEdit;
    Label6: TLabel;
    measoapenomDNI: TMaskEdit;
    measoDNI: TMaskEdit;
    meusuarioverificado: TMaskEdit;
    Label7: TLabel;
    Label8: TLabel;
    mefechaaceptacion: TMaskEdit;
    Label9: TLabel;
    Label10: TLabel;
    gbverificacion: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    edt_OTR_VER_TEXTO: TEdit;
    chk_TIP_SOLI_FIRMA: TCheckBox;
    chk_REQ_COMPLETOS: TCheckBox;
    chk_CON_RENIEC: TCheckBox;
    chk_VER_FEC_RES_NOM: TCheckBox;
    chk_VER_REC_RES_CES: TCheckBox;
    chk_MOD_PAGO: TCheckBox;
    chk_CAU_CESE: TCheckBox;
    chk_CRE_VIGENTES: TCheckBox;
    chk_VAL_DICTAMEN: TCheckBox;
    chk_ULT_APORTACION: TCheckBox;
    chk_OTR_VERIFICACIONES: TCheckBox;
    btnimprimir: TBitBtn;
    pprimprime: TppReport;
    ppBDEPipeline1: TppBDEPipeline;
    ppDetailBand1: TppDetailBand;
    ppTitleBand1: TppTitleBand;
    ppSummaryBand1: TppSummaryBand;
    ppImage1: TppImage;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLine1: TppLine;
    ppltipobeneficio: TppLabel;
    pplasoapenomdni: TppLabel;
    pplverificadopor: TppLabel;
    pplfechaaceptacion: TppLabel;
    pplasodni: TppLabel;
    ppShape1: TppShape;
    ppLabel12: TppLabel;
    ppShape2: TppShape;
    ppLabel13: TppLabel;
    ppShape3: TppShape;
    ppLabel14: TppLabel;
    ppShape4: TppShape;
    ppLabel15: TppLabel;
    ppShape5: TppShape;
    ppLabel16: TppLabel;
    ppShape6: TppShape;
    ppLabel17: TppLabel;
    ppShape7: TppShape;
    ppLabel18: TppLabel;
    ppShape8: TppShape;
    ppLabel19: TppLabel;
    ppShape9: TppShape;
    ppLabel20: TppLabel;
    ppShape10: TppShape;
    ppLabel21: TppLabel;
    ppShape11: TppShape;
    ppLabel22: TppLabel;
    ppltextootras: TppLabel;
    pplimpresopor: TppLabel;
    ppLine2: TppLine;
    btnadjacepexpben: TBitBtn;
    pnlmensaje: TPanel;
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    btnEditAceExpBen: TBitBtn;
    btnCancela: TBitBtn;
    ppShape12: TppShape;
    ppShape13: TppShape;
    ppShape14: TppShape;
    ppShape15: TppShape;
    ppShape16: TppShape;
    ppShape17: TppShape;
    ppShape18: TppShape;
    ppShape19: TppShape;
    ppShape20: TppShape;
    ppShape21: TppShape;
    ppl_TIP_SOLI_FIRMA: TppLabel;
    ppl_REQ_COMPLETOS: TppLabel;
    ppl_CON_RENIEC: TppLabel;
    ppl_VER_FEC_RES_NOM: TppLabel;
    ppl_VER_REC_RES_CES: TppLabel;
    ppl_CAU_CESE: TppLabel;
    ppl_ULT_APORTACION: TppLabel;
    ppl_MOD_PAGO: TppLabel;
    ppl_CRE_VIGENTES: TppLabel;
    ppl_VAL_DICTAMEN: TppLabel;
    ppShape22: TppShape;
    ppl_OTR_VERIFICACIONES: TppLabel;
    procedure btnGrabaAceExpBenClick(Sender: TObject);
    procedure chk_OTR_VERIFICACIONESClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
    procedure btnadjacepexpbenClick(Sender: TObject);
    procedure btnEditAceExpBenClick(Sender: TObject);
    procedure btnCancelaClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure carga;

   public
      xPVSEXPNRO:String;
      xPVSLBENNR:String;
      xASOID:String;
    { Public declarations }

  end;

var
  FmanProAceExp: TFmanProAceExp;

implementation

uses PREDM, PRE309;

{$R *.dfm}

procedure TFmanProAceExp.btnGrabaAceExpBenClick(Sender: TObject);
Var xSql, xitem, xTexto: String;
  var xResultado:Integer;
  xCodsol:String;
begin
   If Not chk_TIP_SOLI_FIRMA.Checked And Not chk_REQ_COMPLETOS.Checked And Not chk_CON_RENIEC.Checked And Not chk_VER_FEC_RES_NOM.Checked And
      Not chk_VER_REC_RES_CES.Checked And Not chk_CAU_CESE.Checked And Not chk_ULT_APORTACION.Checked And Not chk_MOD_PAGO.Checked And
      Not chk_CRE_VIGENTES.Checked And Not chk_VAL_DICTAMEN.Checked And Not chk_OTR_VERIFICACIONES.Checked Then
   Begin
      MessageDlg('Debe seleccionar al menos una opción.', mtError, [mbOk], 0);
      Exit;
   End;

   xCodsol:=Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString);
   If chk_OTR_VERIFICACIONES.Checked = True Then
   Begin
      If Trim(edt_OTR_VER_TEXTO.Text) = '' Then
      Begin
         MessageDlg('Debe especificar las otras verificaciones.', mtError, [mbOk], 0);
         edt_OTR_VER_TEXTO.SetFocus;
         Exit;
      End;
   End;
   If chk_TIP_SOLI_FIRMA.Checked = False Then
      xTexto := 'TIPO DE SOLICITUD Y FIRMA'+#13;
   If chk_REQ_COMPLETOS.Checked = False Then
      xTexto := xTexto + 'REQUISITOS COMPLETOS'+#13;
   If chk_CON_RENIEC.Checked = False Then
      xTexto := xTexto + 'CONSULTA EN RENIEC'+#13;
   If chk_VER_FEC_RES_NOM.Checked = False Then
      xTexto := xTexto + 'FECHA DE RESOL. NOMBRAMIENTO'+#13;
   If chk_VER_REC_RES_CES.Checked = False Then
      xTexto := xTexto + 'FECHA DE RESOL. DE CESE'+#13;
   If chk_CAU_CESE.Checked = False Then
      xTexto := xTexto + 'CAUSA DE CESE'+#13;
   If chk_ULT_APORTACION.Checked = False Then
      xTexto := xTexto + 'ULTIMA APORTACIÓN'+#13;
   If chk_MOD_PAGO.Checked = False Then
      xTexto := xTexto + 'MODALIDAD DE PAGO'+#13;
   If chk_CRE_VIGENTES.Checked = False Then
      xTexto := xTexto + 'CREDITOS VIGENTES'+#13;
   If chk_VAL_DICTAMEN.Checked = False Then
      xTexto := xTexto + 'VALIDACION DE DICTAMEN'+#13;
   If chk_OTR_VERIFICACIONES.Checked = False Then
      xTexto := xTexto + 'OTRAS VERIFICACIONES';

   If xTexto <> '' Then
      If MessageDlg('¿Seguro de dejar en blanco algunas verificaciones?'+#13+#13+xTexto, mtConfirmation, [mbYes, mbNo], 0) = mrNo Then
         Exit;
      If MessageDlg('¿Confirmar la aceptación del expediente de beneficio?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         xSql := 'UPDATE DB2ADMIN.PRE_PRO_ACE_EXP SET ESTADO = ''N'' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
         +' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'SELECT LPAD(NVL(MAX(ITEM),0)+1,2,''0'') ITEM FROM DB2ADMIN.PRE_PRO_ACE_EXP WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
         +' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xitem := DM1.cdsQry.FieldByName('ITEM').AsString;
         xSql := 'INSERT INTO DB2ADMIN.PRE_PRO_ACE_EXP (ASOID, ITEM, ESTADO, PVSEXPNRO, IDTRAVIRTUAL, OTR_VER_TEXTO, USR_VERI_ACEPTA, FEC_VERI_ACEPTA,'
         +' TIP_SOLI_FIRMA, REQ_COMPLETOS, CON_RENIEC, VER_FEC_RES_NOM, VER_REC_RES_CES, CAU_CESE, ULT_APORTACION, MOD_PAGO, CRE_VIGENTES, VAL_DICTAMEN,'
         +' OTR_VERIFICACIONES) VALUES ('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','+QuotedStr(xitem)+', ''S'' ,'+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+','
         +QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString)+','+QuotedStr(edt_OTR_VER_TEXTO.Text)+','+QuotedStr(DM1.wUsuario)+', SYSDATE';
         If chk_TIP_SOLI_FIRMA.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_REQ_COMPLETOS.Checked = True      Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_CON_RENIEC.Checked = True         Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_VER_FEC_RES_NOM.Checked = True    Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_VER_REC_RES_CES.Checked = True    Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_CAU_CESE.Checked = True           Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_ULT_APORTACION.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_MOD_PAGO.Checked = True           Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_CRE_VIGENTES.Checked = True       Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_VAL_DICTAMEN.Checked = True       Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_OTR_VERIFICACIONES.Checked = True Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         xSql := xSql + ')';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS301 SET USR_VERI_ACEPTA = '+QuotedStr(DM1.wUsuario)+', FEC_VERI_ACEPTA = SYSDATE'
         +' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         DM1.cdsExpLiq.Edit;
         DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString := DM1.wUsuario;
         DM1.cdsExpLiq.FieldByName('FEC_VERI_ACEPTA').AsDateTime   := DM1.FechaSys;
         DM1.cdsExpLiq.Post;
         if xCodsol <> '' Then
         Begin
           xResultado:= DM1.GrabarDocumentosAntes(xCodsol,xASOID,DM1.wUsuario,xPVSEXPNRO);
           If xResultado > 0 Then
           Begin
             MessageDlg('Aceptación Ok', mtInformation, [mbOk], 0);
             carga;
           End;
         End
         else
         Begin
           MessageDlg('Aceptación Ok', mtInformation, [mbOk], 0);
           carga;
         End;
      End;
End;







procedure TFmanProAceExp.chk_OTR_VERIFICACIONESClick(
  Sender: TObject);
begin
   edt_OTR_VER_TEXTO.Text := '';
   If chk_OTR_VERIFICACIONES.Checked = True Then
   Begin
      edt_OTR_VER_TEXTO.Enabled := True;
      edt_OTR_VER_TEXTO.Color := clWhite;
   End
   Else
   Begin
      edt_OTR_VER_TEXTO.Enabled := False;
      edt_OTR_VER_TEXTO.Color := clMenuBar;
   End;
end;

procedure TFmanProAceExp.FormActivate(Sender: TObject);
begin
   If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then
   Begin
      If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Then
      Begin
         DM1.xFlgGrabDocExpVirt := 'N';
         btnadjacepexpben.Visible := False;
      End
      Else
      Begin
         DM1.xFlgGrabDocExpVirt := 'S';
         btnadjacepexpben.Visible := True;
      End;
   End
   Else
   Begin
      DM1.xFlgGrabDocExpVirt := 'N';
      btnadjacepexpben.Visible := False;
   End;
   carga;
   btnadjacepexpben.Visible:=false;
   // btnEditAceExpBen.Enabled := False;
   // btnimprimir.Enabled := False;
   // btnadjacepexpben.Enabled := False;
   // btnGrabaAceExpBen.Enabled := True;
   // btnCancela.Enabled := True;
   // gbverificacion.Enabled := True;
end;

procedure TFmanProAceExp.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFmanProAceExp.carga;
Var xSql: String;
begin
   pnlmensaje.Visible := False;
   xSql := 'SELECT ASOID, ITEM, ESTADO, PVSEXPNRO, IDTRAVIRTUAL, TIP_SOLI_FIRMA, REQ_COMPLETOS, CON_RENIEC, VER_FEC_RES_NOM, VER_REC_RES_CES,'
   +' CAU_CESE, ULT_APORTACION, MOD_PAGO, CRE_VIGENTES, VAL_DICTAMEN, OTR_VERIFICACIONES, OTR_VER_TEXTO, USR_VERI_ACEPTA, FEC_VERI_ACEPTA'
   +' FROM DB2ADMIN.PRE_PRO_ACE_EXP WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
   +' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
   +' AND NVL(ESTADO,''N'') = ''S''';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   If DM1.cdsQry2.RecordCount = 1 Then
   Begin
      If DM1.cdsQry2.FieldByName('TIP_SOLI_FIRMA').AsString = 'S' Then
      Begin
         chk_TIP_SOLI_FIRMA.Checked     := True;
         // chk_imp_TIP_SOLI_FIRMA.Checked := True;
         ppl_TIP_SOLI_FIRMA.Caption := 'X';
      End
      Else
      Begin
         chk_TIP_SOLI_FIRMA.Checked     := False;
         // chk_imp_TIP_SOLI_FIRMA.Checked := False;
         ppl_TIP_SOLI_FIRMA.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('REQ_COMPLETOS').AsString = 'S' Then
      Begin
         chk_REQ_COMPLETOS.Checked     := True;
         // chk_imp_REQ_COMPLETOS.Checked := True;
         ppl_REQ_COMPLETOS.Caption := 'X';
      End
      Else
      Begin
         chk_REQ_COMPLETOS.Checked     := False;
         // chk_imp_REQ_COMPLETOS.Checked := False;
         ppl_REQ_COMPLETOS.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('CON_RENIEC').AsString = 'S' Then
      Begin
         chk_CON_RENIEC.Checked     := True;
         // chk_imp_CON_RENIEC.Checked := True;
         ppl_CON_RENIEC.Caption := 'X';
      End
      Else
      Begin
         chk_CON_RENIEC.Checked     := False;
         // chk_imp_CON_RENIEC.Checked := False;
         ppl_CON_RENIEC.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('VER_FEC_RES_NOM').AsString = 'S' Then
      Begin
         chk_VER_FEC_RES_NOM.Checked     := True;
         // chk_imp_VER_FEC_RES_NOM.Checked := True;
         ppl_VER_FEC_RES_NOM.Caption := 'X';
      End
      Else
      Begin
         chk_VER_FEC_RES_NOM.Checked     := False;
         // chk_imp_VER_FEC_RES_NOM.Checked := False;
         ppl_VER_FEC_RES_NOM.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('VER_REC_RES_CES').AsString = 'S' Then
      Begin
         chk_VER_REC_RES_CES.Checked     := True;
         // chk_imp_VER_REC_RES_CES.Checked := True;
         ppl_VER_REC_RES_CES.Caption := 'X';
      End
      Else
      Begin
         chk_VER_REC_RES_CES.Checked     := False;
         // chk_imp_VER_REC_RES_CES.Checked := False;
         ppl_VER_REC_RES_CES.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('CAU_CESE').AsString = 'S' Then
      Begin
         chk_CAU_CESE.Checked     := True;
         // chk_imp_CAU_CESE.Checked := True;
         ppl_CAU_CESE.Caption := 'X';
      End
      Else
      Begin
         chk_CAU_CESE.Checked     := False;
         // chk_imp_CAU_CESE.Checked := False;
         ppl_CAU_CESE.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('ULT_APORTACION').AsString = 'S' Then
      Begin
         chk_ULT_APORTACION.Checked := True;
         // chk_imp_ULT_APORTACION.Checked := True;
         ppl_ULT_APORTACION.Caption := 'X';
      End
      Else
      Begin
         chk_ULT_APORTACION.Checked     := False;
         // chk_imp_ULT_APORTACION.Checked := False;
         ppl_ULT_APORTACION.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('MOD_PAGO').AsString = 'S' Then
      Begin
         chk_MOD_PAGO.Checked := True;
         //chk_imp_MOD_PAGO.Checked := True;
         ppl_MOD_PAGO.Caption := 'X';
      End
      Else
      Begin
         chk_MOD_PAGO.Checked := False;
         // chk_imp_MOD_PAGO.Checked := False;
         ppl_MOD_PAGO.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('CRE_VIGENTES').AsString = 'S' Then
      Begin
         chk_CRE_VIGENTES.Checked := True;
         // chk_imp_CRE_VIGENTES.Checked := True;
         ppl_CRE_VIGENTES.Caption := 'X';
      End
      Else
      Begin
         chk_CRE_VIGENTES.Checked := False;
         // chk_imp_CRE_VIGENTES.Checked := False;
         ppl_CRE_VIGENTES.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('VAL_DICTAMEN').AsString = 'S' Then
      Begin
         chk_VAL_DICTAMEN.Checked     := True;
         // chk_imp_VAL_DICTAMEN.Checked := True;
         ppl_VAL_DICTAMEN.Caption := 'X';
      End
      Else
      Begin
         chk_VAL_DICTAMEN.Checked     := False;
         // chk_imp_VAL_DICTAMEN.Checked := False;
         ppl_VAL_DICTAMEN.Caption := '';
      End;
      If DM1.cdsQry2.FieldByName('OTR_VERIFICACIONES').AsString = 'S' Then
      Begin
         chk_OTR_VERIFICACIONES.Checked     := True;
         // chk_imp_OTR_VERIFICACIONES.Checked := True;
         ppl_OTR_VERIFICACIONES.Caption := 'X';
      End
      Else
      Begin
         // chk_imp_OTR_VERIFICACIONES.Checked := False;
         // chk_imp_OTR_VERIFICACIONES.Checked := False;
         ppl_OTR_VERIFICACIONES.Caption := '';
      End;
      edt_OTR_VER_TEXTO.Text := DM1.cdsQry2.FieldByName('OTR_VER_TEXTO').AsString;
      ppltextootras.Caption  := DM1.cdsQry2.FieldByName('OTR_VER_TEXTO').AsString;
      metipobeneficio.Text := DM1.cdsExpLiq.FieldByName('BENEFDES').AsString;
      ppltipobeneficio.Caption := DM1.cdsExpLiq.FieldByName('BENEFDES').AsString;
      measoDNI.Text := DM1.cdsExpLiq.FieldByName('ASODNI').AsString;
      pplasodni.Caption := DM1.cdsExpLiq.FieldByName('ASODNI').AsString;
      measoapenomDNI.Text := DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString;
      pplasoapenomdni.Caption := DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString;
      meusuarioverificado.Text := UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsQry2.FieldByName('USR_VERI_ACEPTA').AsString));
      pplverificadopor.Caption := UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsQry2.FieldByName('USR_VERI_ACEPTA').AsString));
      mefechaaceptacion.Text     := DM1.cdsQry2.FieldByName('FEC_VERI_ACEPTA').AsString;
      pplfechaaceptacion.Caption := DM1.cdsQry2.FieldByName('FEC_VERI_ACEPTA').AsString;
      pplimpresopor.Caption := 'Impreso por : '+DM1.CrgDescrip('ID_USUARIO='+QuotedStr(Trim(DM1.wUsuario)),'SEGURIDAD.M_USUARIO','NOMBRE_COMPLETO');
      gbverificacion.Enabled := False;
      If ((DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05')) Then
      Begin
         btnEditAceExpBen.Enabled := True;
         btnCancela.Enabled := False;
         btnGrabaAceExpBen.Enabled := true;
         btnimprimir.Enabled := True;
         gbverificacion.Enabled:=true;
         If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then btnadjacepexpben.Enabled := True;
      End
      Else
      Begin
         btnEditAceExpBen.Enabled   := False;
         btnCancela.Enabled  := False;
         btnGrabaAceExpBen.Enabled  := False;
         btnimprimir.Enabled := True;
         If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then btnadjacepexpben.Enabled := False;
      End;
   End
   Else
   Begin
         btnEditAceExpBen.Enabled := False;
         btnCancela.Enabled := False;
      If ((DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05')) And
         (Trim(DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString) = '') Then
      Begin
         meusuarioverificado.Text  := UpperCase(DM1.DevuelveValor('SEGURIDAD.M_USUARIO', 'NOMBRE_COMPLETO', 'ID_USUARIO', DM1.wUsuario));
         mefechaaceptacion.Text := DateToStr(DM1.FechaSys);
         btnGrabaAceExpBen.Enabled := True;
         gbverificacion.Enabled := True;
         btnimprimir.Enabled := False;
         btnadjacepexpben.Enabled := False;
      End
      Else
      Begin
         btnGrabaAceExpBen.Enabled := False;
         gbverificacion.Enabled := False;
         btnimprimir.Enabled := False;
         btnadjacepexpben.Enabled := False;
         pnlmensaje.Visible := True;
         pnlmensaje.Left := 115;
         pnlmensaje.Top  := 201;
      End;
      metipobeneficio.Text := DM1.cdsExpLiq.FieldByName('BENEFDES').AsString;
      measoDNI.Text        := DM1.cdsExpLiq.FieldByName('ASODNI').AsString;
      measoapenomDNI.Text  := DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString;
   End;
   btnCancela.Visible:=false;
   btnEditAceExpBen.Visible:=false;
end;

procedure TFmanProAceExp.btnimprimirClick(Sender: TObject);
begin
   pprimprime.Print;
   pprimprime.Stop;
end;

procedure TFmanProAceExp.btnadjacepexpbenClick(Sender: TObject);
Var NombrePDF:String;

begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnadjacepexpben') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   pprimprime.AllowPrintToFile := True;
   pprimprime.DeviceType       := 'PDFFile';
   NombrePDF := 'C:\SOLEXES\ACEEXP_'+DM1.cdsAsociado.FieldByName('ASOID').AsString+'.PDF';
   pprimprime.TextFileName    := NombrePDF;
   pprimprime.ShowPrintDialog := False;
   pprimprime.Print;
   pprimprime.Stop;
   Finsdocvirt.guardadocumento(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString, '25', NombrePDF);
   pprimprime.AllowPrintToFile := False;
   pprimprime.ShowPrintDialog := True;
   pprimprime.DeviceType      :='Screen';
   pprimprime.TextFileName    := '';
end;

procedure TFmanProAceExp.btnEditAceExpBenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnEditAceExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;

  gbverificacion.Enabled := True;
  btnGrabaAceExpBen.Enabled := True;
  btnEditAceExpBen.Enabled := False;
  btnCancela.Enabled := True;
end;

procedure TFmanProAceExp.btnCancelaClick(Sender: TObject);
begin
   btnEditAceExpBen.Enabled := True;
   btnGrabaAceExpBen.Enabled := False;
   gbverificacion.Enabled := False;
   btnCancela.Enabled := False;
end;

end.
