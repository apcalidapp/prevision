// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Fnuegenofi
// Fecha de Creación: 08/08/2011
// Autor : Sistemas
// Objetivo: Generación de Oficios
// Actualizaciones
// PRE_201906_HPC: Se actualiza DNI del beneficiario
// PRE_201911_HPC: Se añade grabación del codigo de banco en la maestra de libretas de ahorros
// PRE_202003_HPC: Se añade cobra TUTOR para menores de edad
// PRE_202207_HPC: Se añade forma de pago 22.
// PRE_202211_HPC: Se modifica procedimiento para actualizar las formas de pago.
Unit PRE255;

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, Wwdbdlg, Mask, ExtCtrls, wwdblook;
Type
   TFmodforpagdeu = Class(TForm)
      GroupBox1: TGroupBox;
      btncerrar: TBitBtn;
      btneditar: TBitBtn;
      lblforpag: TLabel;
      dblcforpag: TwwDBLookupCombo;
    pnlforpagodes: TPanel;
      meforpagodes: TMaskEdit;
      lblbanco: TLabel;
      dblcBanco: TwwDBLookupCombo;
    pnlbancodes: TPanel;
      mebancodes: TMaskEdit;
      lblagegir: TLabel;
      dblcagegir: TwwDBLookupComboDlg;
      pnlagegir: TPanel;
      meagengir: TMaskEdit;
      lblasoncta: TLabel;
      pnlasoncta: TPanel;
      measoncta: TMaskEdit;
      Label1: TLabel;
      Label2: TLabel;
    pnlapepatben: TPanel;
    meapepatben: TMaskEdit;
    pnldniben: TPanel;
    medniben: TMaskEdit;
      btngrabar: TBitBtn;
    pnlapematben: TPanel;
    meapematben: TMaskEdit;
    pnlnombreben: TPanel;
    menombreben: TMaskEdit;
      Label3: TLabel;
      Label4: TLabel;
      pnlapepattut: TPanel;
      meapepattut: TMaskEdit;
      pnlapemattut: TPanel;
      meapemattut: TMaskEdit;
    pnlnombretut: TPanel;
    menombretut: TMaskEdit;
      Label5: TLabel;
      Label6: TLabel;
    pnldnitut: TPanel;
    mednitut: TMaskEdit;
    chkCobratut: TCheckBox;
    lbldospuncci: TLabel;
    lblctaahocci: TLabel;
    pnlcci: TPanel;
    mepre1ctaahocci: TMaskEdit;
    ctacci: TMaskEdit;
    Label7: TLabel;
    pnlapecasben: TPanel;
    meapecasben: TMaskEdit;
    pnlapecastut: TPanel;
    meapecastut: TMaskEdit;
    gbcci: TGroupBox;
    lblCCI: TLabel;
      Procedure FormActivate(Sender: TObject);
      Procedure dblcforpagChange(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      Procedure dblcBancoChange(Sender: TObject);
      Procedure dblcagegirChange(Sender: TObject);
      Procedure btneditarClick(Sender: TObject);
      Procedure btngrabarClick(Sender: TObject);
      Procedure dblcforpagExit(Sender: TObject);
      Procedure dblcagegirExit(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
    procedure measonctaKeyPress(Sender: TObject; var Key: Char);
    procedure measonctaExit(Sender: TObject);
    procedure ctacciExit(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
    procedure mednibenKeyPress(Sender: TObject; var Key: Char);
    procedure mednitutKeyPress(Sender: TObject; var Key: Char);

   Private
    { Private declarations }
   Public
      apepatcob, apematcob, nomcob, forpagoid, bancoid, agenbcoid, asoapenomdeu, dnideu, cueaho: String;
    { Public declarations }
   End;
Var
   Fmodforpagdeu: TFmodforpagdeu;

Implementation

Uses PREDM;
{$R *.dfm}

Procedure TFmodforpagdeu.FormActivate(Sender: TObject);
Var
   xSql: String;
Begin
   xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 A WHERE NVL(FLAVIGPRE, ''X'') = ''S'' ORDER BY TIPDESEID';
   DM1.cdsFPago.Close;
   DM1.cdsFPago.DataRequest(xSql);
   DM1.cdsFPago.Open;
   xSql := 'SELECT BANCOID, BANCONOM FROM TGE105 WHERE BANCOID IN (''03'', ''04'')';
   DM1.cdsBanco.Close;
   DM1.cdsBanco.DataRequest(xSql);
   DM1.cdsBanco.Open;
   lblasoncta.Visible := False;
   pnlasoncta.Visible := False;
   lblctaahocci.Visible := False;
   pnlcci.Visible := False;
   gbcci.Visible := False;
   lblagegir.Visible := False;
   dblcagegir.Visible := False;
   pnlagegir.Visible := False;
   If DM1.cdsDFam.FieldByName('COBRATUT').AsString= 'S' Then
        chkCobratut.Checked := True
   Else chkCobratut.Checked := False;
   dblcforpag.Text := DM1.cdsDFam.FieldByName('FORPAGOID').AsString;
   meforpagodes.Text :=  DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', dblcforpag.Text);
   dblcBanco.Text  := DM1.cdsDFam.FieldByName('BANCOID').AsString;
   mebancodes.Text :=  DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
   dblcagegir.Text := DM1.cdsDFam.FieldByName('AGENBCOID').AsString;
   measoncta.Text  := DM1.cdsDFam.FieldByName('AGENBCOID').AsString;
   medniben.Text    := DM1.cdsDFam.FieldByName('PVSLDNIBEN').AsString;
   meapepatben.Text := DM1.cdsDFam.FieldByName('PVSAPEPAT_BEN').AsString;
   meapematben.Text := DM1.cdsDFam.FieldByName('PVSAPEMAT_BEN').AsString;
   meapecasben.Text := DM1.cdsDFam.FieldByName('PVSAPECAS_BEN').AsString;
   menombreben.Text := DM1.cdsDFam.FieldByName('PVSNOMBRE').AsString;
   mednitut.Text    := DM1.cdsDFam.FieldByName('DOCIDETUT').AsString;
   meapepattut.Text := DM1.cdsDFam.FieldByName('APEPATTUT').AsString;
   meapemattut.Text := DM1.cdsDFam.FieldByName('APEMATTUT').AsString;
   meapecastut.Text := DM1.cdsDFam.FieldByName('APECASTUT').AsString;
   menombretut.Text := DM1.cdsDFam.FieldByName('NOMTUT').AsString;
End;

Procedure TFmodforpagdeu.dblcforpagChange(Sender: TObject);
Begin
   dblcBanco.Text := '';
   mebancodes.Text := '';
   dblcagegir.Text := '';
   meagengir.Text := '';
   meAsoncta.Text     := '';
   mepre1ctaahocci.Text := '';
   lblcci.Caption     := '';
   ctacci.Text        := '';
   lblCCI.Visible     := False;
   gbcci.Visible     := False;
   pnlasoncta.Visible := False;
   pnlcci.Visible     := False;
   lblasoncta.Visible := False;
   lblctaahocci.Visible := False;
   meforpagodes.Text :=  DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', dblcforpag.Text);
End;

Procedure TFmodforpagdeu.btncerrarClick(Sender: TObject);
Begin
   Fmodforpagdeu.Close;
End;

Procedure TFmodforpagdeu.dblcBancoChange(Sender: TObject);
Begin
   If dblcBanco.Text = '03' Then lblasoncta.Caption := 'Núm. de Cuenta: BCP';
   If dblcBanco.Text = '04' Then lblasoncta.Caption := 'Núm. de Cuenta: BN';
   If Trim(dblcBanco.Text) = '' Then
   Begin
      dblcBanco.Text := '';
      mebancodes.Text := '';
      dblcagegir.Text := '';
      meagengir.Text := '';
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

Procedure TFmodforpagdeu.dblcagegirChange(Sender: TObject);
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

Procedure TFmodforpagdeu.btneditarClick(Sender: TObject);
Begin
   pnlapepatben.Enabled := True;
   pnlapematben.Enabled := True;
   pnlapecasben.Enabled := True;
   pnlnombreben.Enabled := True;
   pnldniben.Enabled    := True;
   pnlapepattut.Enabled := True;
   pnlapemattut.Enabled := True;
   pnlapecastut.Enabled := True;
   pnlnombretut.Enabled := True;
   pnldnitut.Enabled  := True;
   dblcforpag.Enabled := True;
   dblcBanco.Enabled  := True;
   dblcagegir.Enabled := True;
   If dblcforpag.Text = '05' Then dblcagegir.Enabled := True;
   If dblcforpag.Text = '06' Then pnlasoncta.Enabled := True;
   meapepatben.SetFocus;
End;

Procedure TFmodforpagdeu.btngrabarClick(Sender: TObject);
Var
   texto, xSql:String;
   xapenomben, xapenomtut: String;
   xCobratut, xCtaAhoBN, xCtaAhoBCP: String;
   xitem :Double;
Begin
   If MessageDlg('¿Seguro de actualizar los datos de la forma de pago?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'DELETE FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLAGRID = ''FPG'' AND PVSLNVOU = '+QuotedStr(DM1.cdsDFam.FieldByName('PVSLNVOU').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      If chkCobratut.Checked = True Then xCobratut := 'S' Else xCobratut := 'N';
      xapenomben := '';
      If Trim(meapepatben.Text) <> '' Then xapenomben := Trim(meapepatben.Text);
      If Trim(meapematben.Text) <> '' Then xapenomben := xapenomben+' '+Trim(meapematben.Text);
      If Trim(meapecasben.Text) <> '' Then xapenomben := xapenomben+' '+Trim(meapecasben.Text);
      If Trim(menombreben.Text) <> '' Then xapenomben := xapenomben+' '+Trim(menombreben.Text);
      xapenomtut := '';
      If Trim(meapepattut.Text) <> '' Then xapenomtut := Trim(meapepattut.Text);
      If Trim(meapemattut.Text) <> '' Then xapenomtut := xapenomtut+' '+Trim(meapemattut.Text);
      If Trim(meapecastut.Text) <> '' Then xapenomtut := xapenomtut+' '+Trim(meapecastut.Text);
      If Trim(menombretut.Text) <> '' Then xapenomtut := xapenomtut+' '+Trim(menombretut.Text);
      xCtaAhoBN  := measoncta.Text;
      xCtaAhoBCP := measoncta.Text;
      If dblcforpag.Text = '' Then
      Begin
         MessageDlg('Debe seleccionar la forma de pago para generar el desembolso.', mtConfirmation,[mbOK], 0 );
         dblcforpag.SetFocus;
         Exit;
      End;
      If dblcBanco.Text = '' Then
      Begin
         MessageDlg('Debe seleccionar el banco para generar el desembolso.', mtConfirmation,[mbOK], 0 );
         dblcBanco.SetFocus;
         Exit;
      End;
      If dblcforpag.Text = '20' Then
      Begin
         xCtaAhoBCP := '';
         If (Length(trim(lblCCI.Caption)) <> 20) Then
         Begin
            ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
            ctacci.Text := '';
            exit;
         End;
      End
      Else lblCCI.Caption := '';
      If dblcforpag.Text = '22' Then
      Begin
         xCtaAhoBN := '';
         lblcci.Caption := '';
         If Length(Trim(meAsoncta.Text)) <> 14 Then
         Begin
            MessageDlg('Debe registrar correctamente la cuenta de ahorros BCP.', mtInformation, [mbOk], 0);
            Exit;
         End;
      End;
      DM1.cdsForPag.EmptyDataSet;
      If dblcforpag.Text = '01' Then
         texto := '* CHEQUE DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '05' Then
         texto := '* GIRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)
                 +' A LA CIUDAD DE ' + DM1.DevuelveValor('COB102', 'AGENBCODES', 'AGENBCOID', dblcagegir.Text)
                 +'-'+DM1.DevuelveValor('TGE158', 'DPTODES', 'DPTOID', DM1.DevuelveValor('COB102', 'DPTOID', 'AGENBCOID', dblcagegir.Text));
      If dblcforpag.Text = '06' Then
         texto := '* ABONO EN CUENTA Nº ' + meASONCTA.Text + ' DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '11' Then
         texto := '* LIBRETA DE AHORRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '16' Then
         texto := '* CHEQUE DE GERENCIA ' + meASONCTA.Text + ' DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '19' Then
         texto := '* DEPOSITO EN CUENTA DEL BANCO DE LA NACION  - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '20' Then
         texto := '* TRANSFERENCIA INTERBANCARIA - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)
         +' Nº '+lblCCI.Caption;
      If dblcforpag.Text = '22' Then
         texto := '* TRANSFERENCIA EN CUENTA Nº '+meASONCTA.Text+' DEL '+DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      DM1.cdsForPag.Append;
      DM1.cdsForPag.FieldByName('DESC').AsString       := texto;
      DM1.cdsForPag.FieldByName('FORPAGID').AsString   := dblcforpag.Text;
      DM1.cdsForPag.FieldByName('BANCOID').AsString    := dblcBanco.Text;
      DM1.cdsForPag.FieldByName('PVSLNCTA').AsString   := xCtaAhoBN;
      DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := xCtaAhoBCP;
      DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString  := Trim(lblcci.Caption);
      DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := medniben.Text;
      DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := meapepatben.Text;
      DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := meapematben.Text;
      DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := meapecasben.Text;
      DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString     := menombreben.Text;
      DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := xapenomben;
      If chkCobratut.Checked = True Then
      Begin
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := mednitut.Text;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := meapepattut.Text;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := meapemattut.Text;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := meapecastut.Text;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString    := menombretut.Text;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xapenomtut;
      End
      Else
      Begin
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := medniben.Text;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := meapepatben.Text;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := meapematben.Text;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := meapecasben.Text;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString    := menombreben.Text;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xapenomben;
      End;
      DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat := 0.00000;
      DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString := DM1.cdsDFam.FieldByName('DIRDOMCOB').AsString;
      DM1.cdsForPag.FieldByName('CODZIPCOB').AsString := DM1.cdsDFam.FieldByName('CODZIPCOB').AsString;
      DM1.cdsForPag.FieldByName('TELMOVCOB').AsString :=  DM1.cdsDFam.FieldByName('TELMOVCOB').AsString;
      DM1.cdsForPag.FieldByName('EMAILCOB').AsString :=  DM1.cdsDFam.FieldByName('EMAILCOB').AsString;
      DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString := DM1.cdsDFam.FieldByName('DIRDOMCOB').AsString;
      DM1.cdsForPag.FieldByName('APEPATTUT').AsString := meapepattut.Text;
      DM1.cdsForPag.FieldByName('APEMATTUT').AsString := meapemattut.Text;
      DM1.cdsForPag.FieldByName('APECASTUT').AsString := meapecastut.Text;
      DM1.cdsForPag.FieldByName('NOMTUT').AsString    := menombretut.Text;
      DM1.cdsForPag.FieldByName('APENOMTUT').AsString := xapenomtut;
      DM1.cdsForPag.FieldByName('DOCIDETUT').AsString := mednitut.Text;
      DM1.cdsForPag.Post;
      DM1.cdsForPag.Append;
      If chkCobratut.Checked = True Then
      Begin
         texto := '  A : ' + Trim(xapenomtut);
         If mednitut.Text <> '' Then
            texto := texto + ' [DNI.: ' + mednitut.Text+']';
         texto := texto + ' MENOR:['+FloatToStrF(DM1.cdsDFam.FieldByName('PORDES').AsFloat, ffNumber, 5, 2)+'%]';
         texto := texto + ' ['+Trim(xapenomben)+']';
      End
      Else
      Begin
         texto := '  A : ' + Trim(xapenomben);
         If medniben.Text <> '' Then
            texto := texto + ' [DNI.: ' + medniben.Text+']';
         If DM1.cdsDFam.FieldByName('CODRELCOB').AsString = '16' Then
            texto := texto + ' ['+DM1.cdsDFam.FieldByName('PARENDES').AsString
         Else
             texto := texto + ' ['+DM1.DevuelveValor('TGE149', 'PARENABR', 'PARENID', DM1.cdsDFam.FieldByName('CODRELCOB').AsString);
         If (DM1.cdsDFam.FieldByName('CODRELCOB').AsString = '02') Or (DM1.cdsDFam.FieldByName('CODRELCOB').AsString = '15') Or (DM1.cdsDFam.FieldByName('CODRELCOB').AsString = '16') Then
            If DM1.cdsDFam.FieldByName('CODRELCOB').AsString = '02' Then
               texto := texto + ' MENOR]'
            Else
               texto := texto + ' MAYOR]';
         texto := texto + ' ['+FloatToStrF(DM1.cdsDFam.FieldByName('PORDES').AsFloat, ffNumber, 5, 2)+'%]';
      End;
      DM1.cdsForPag.FieldByName('DESC').AsString := texto;
      DM1.cdsForPag.FieldByName('MONTO').AsCurrency := DM1.cdsDFam.FieldByName('PVSLSALDO').AsFloat;
      DM1.cdsForPag.FieldByName('FORPAGID').AsString := dblcforpag.Text;
      DM1.cdsForPag.FieldByName('BANCOID').AsString := dblcBanco.Text;
      DM1.cdsForPag.FieldByName('PVSLNCTA').AsString := xCtaAhoBN;
      DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := xCtaAhoBCP;
      DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString  := Trim(lblcci.Caption);
      DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := medniben.Text;
      DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := meapepatben.Text;
      DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := meapematben.Text;
      DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := meapecasben.Text;
      DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString := menombreben.Text;
      DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := xapenomben;
      If chkCobratut.Checked = True Then
      Begin
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := mednitut.Text;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := meapepattut.Text;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := meapemattut.Text;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := meapecastut.Text;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString    := menombretut.Text;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xapenomtut;
      End
      Else
      Begin
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := medniben.Text;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := meapepatben.Text;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := meapematben.Text;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := meapecasben.Text;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString    := menombreben.Text;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xapenomben;
      End;
      DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat  := DM1.cdsDFam.FieldByName('PORDES').AsFloat;
      DM1.cdsForPag.FieldByName('MOVCOB').AsString     := DM1.cdsDFam.FieldByName('TELMOVCOB').AsString;
      DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString := DM1.cdsDFam.FieldByName('DIRDOMCOB').AsString;
      DM1.cdsForPag.FieldByName('CODZIPCOB').AsString := DM1.cdsDFam.FieldByName('CODZIPCOB').AsString;
      DM1.cdsForPag.FieldByName('TELMOVCOB').AsString :=  DM1.cdsDFam.FieldByName('TELMOVCOB').AsString;
      DM1.cdsForPag.FieldByName('EMAILCOB').AsString :=  DM1.cdsDFam.FieldByName('EMAILCOB').AsString;
      DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString := DM1.cdsDFam.FieldByName('DIRDOMCOB').AsString;
      DM1.cdsForPag.FieldByName('APEPATTUT').AsString := meapepattut.Text;
      DM1.cdsForPag.FieldByName('APEMATTUT').AsString := meapemattut.Text;
      DM1.cdsForPag.FieldByName('APECASTUT').AsString := meapecastut.Text;
      DM1.cdsForPag.FieldByName('NOMTUT').AsString    := menombretut.Text;
      DM1.cdsForPag.FieldByName('APENOMTUT').AsString := xapenomtut;
      DM1.cdsForPag.FieldByName('DOCIDETUT').AsString := mednitut.Text;
      DM1.cdsForPag.Post;
      xSql := 'SELECT MAX(NVL(PVSLSEC,0))+1 PVSLSEC FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xitem := DM1.cdsQry.FieldByName('PVSLSEC').AsInteger;
      DM1.cdsForPag.First;
      xSql := 'INSERT INTO PVS307 (CIAID, PVSLBENNR, PVSLTIPBE,PVSLAGRID,PVSLSEC,PVSLCONCE,PVSLMONTO,USUARIO,FREG,'
      + ' HREG,PVSLNVOU,BANCOID, FORPAGOID, PVSLSALDO, PVSAPEPAT_BEN, PVSAPEMAT_BEN, PVSAPECAS_BEN, PVSNOMBRE, PVSAPENOM_BEN, PVSDIRECC_BEN,'
      + ' FLGVOUCHER, AGENBCOID, PVSLDNIBEN, PVSLNCTA, CTAAHOCCI, APENOMTUT,'
      + ' DOCIDETUT, FECNACMEN, PORDES, APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB,'
      + ' TELFIJCOB, TELMOVCOB, APECASCOB, EMAILCOB, DNICOB, CTAAHO_BCP, APENOMCOB, COBRATUT)'
      + ' VALUES (' + QuotedStr('02')
      + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
      + ',' + QuotedStr('FPG')
      + ',' + FloatToStr(xitem)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString)
      + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
      + ',' + QuotedStr(DM1.wUsuario)
      + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, '
      + QuotedStr(DM1.cdsDFam.FieldByName('PVSLNVOU').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FORPAGID').AsString)
      + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString)
      + ',' + QuotedStr('S')
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('AGENBCOID').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLNCTA').AsString)
      + ',' + QuotedStr(TRIM(DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString))
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMTUT').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DOCIDETUT').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FECNACMEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PORCENTAJE').AsString)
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
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('EMAILCOB').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DNICOB').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMCOB').AsString)
      + ',' + QuotedStr(xCobratut)
      + ')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      DM1.cdsForPag.Next;
      xitem := xitem + 1;
      xSql := 'INSERT INTO PVS307 (CIAID, PVSLBENNR, PVSLTIPBE,PVSLAGRID,PVSLSEC,PVSLCONCE,PVSLMONTO,USUARIO,FREG,'
      + ' HREG,PVSLNVOU,BANCOID, FORPAGOID, PVSLSALDO, PVSAPEPAT_BEN, PVSAPEMAT_BEN, PVSAPECAS_BEN, PVSNOMBRE, PVSAPENOM_BEN, PVSDIRECC_BEN,'
      + ' FLGVOUCHER, AGENBCOID, PVSLDNIBEN, PVSLNCTA, CTAAHOCCI, APENOMTUT, DOCIDETUT, FECNACMEN, PORDES,'
      + ' APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, APECASCOB, EMAILCOB,'
      + ' COBRATUT, DNICOB, CTAAHO_BCP, APENOMCOB)'
      + ' VALUES (' + QuotedStr('02')
      + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
      + ',' + QuotedStr('FPG')
      + ',' + FloatToStr(xitem)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString)
      + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
      + ',' + QuotedStr(DM1.wUsuario)
      + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, ' + QuotedStr(DM1.cdsDFam.FieldByName('PVSLNVOU').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FORPAGID').AsString)
      + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString)
      + ',' + QuotedStr('N')
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('AGENBCOID').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLNCTA').AsString)
      + ',' + QuotedStr(TRIM(DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString))
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMTUT').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DOCIDETUT').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FECNACMEN').AsString)
      + ',' + FloatToStr(DM1.cdsDFam.FieldByName('PORDES').AsFloat)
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
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('EMAILCOB').AsString)
      + ',' + QuotedStr(xCobratut)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DNICOB').AsString )
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString)
      + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMCOB').AsString)
      + ')';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Forma de pago fue modificado satisfactoriamente.', mtConfirmation,[mbOK], 0 );
      btncerrar.OnClick(btncerrar);
   End;
End;

Procedure TFmodforpagdeu.dblcforpagExit(Sender: TObject);
Var
   xSql: String;
Begin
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
      pnlbancodes.Visible := True;
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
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
         lblagegir.Visible := True;
         dblcagegir.Visible := True;
         pnlagegir.Visible := True;
         dblcBanco.Text := '04';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '04';
      End;
      If dblcforpag.Text = '19' Then
      Begin
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '15';
      End;
      If dblcforpag.Text = '20' Then
      Begin
       dblcBanco.Text := '04';
       lblctaahocci.Visible := True;
       pnlasoncta.Visible   := True;
       pnlcci.Visible       := True;
       gbcci.Visible        := True;
       dblcBanco.Enabled    := False;
       ctacci.MaxLength     := 19;
       mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
       lblasoncta.Visible   := True;
       If  dm1.xCnd<>'M' Then
        Begin
         measoncta.Text       := '';
         ctacci.Text          := '';
         measoncta.Text       := '';
         meAsoncta.SetFocus;
        End;
      End;
      If dblcforpag.Text = '22' Then
      Begin
         dblcBanco.Text := '03';
         dblcBanco.Enabled := False;
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         lblasoncta.Visible := True;
         meAsoncta.MaxLength := 14;
         pnlasoncta.Visible := True;
         pnlasoncta.Enabled := True;
         meAsoncta.SetFocus;
      End;
   End
   Else
   Begin
      MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
      dblcforpag.Text := '';
      meforpagodes.Text := '';
   End;
End;

Procedure TFmodforpagdeu.dblcagegirExit(Sender: TObject);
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
End;

Procedure TFmodforpagdeu.FormKeyPress(Sender: TObject; Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
End;

procedure TFmodforpagdeu.measonctaKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In ['0'..'9','.',#8]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFmodforpagdeu.measonctaExit(Sender: TObject);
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
         ShowMessage('La cuenta del BCP debe ser de 14 caracteres.(numéricos)');
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         exit;
      End;
end;

procedure TFmodforpagdeu.ctacciExit(Sender: TObject);
Var xSql, xAsoCta:String;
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

procedure TFmodforpagdeu.ctacciKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In ['0'..'9']) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;


procedure TFmodforpagdeu.mednibenKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In ['0'..'9','.',#8]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFmodforpagdeu.mednitutKeyPress(Sender: TObject; var Key: Char);
begin
   If Not (Key In ['0'..'9','.',#8]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

End.

