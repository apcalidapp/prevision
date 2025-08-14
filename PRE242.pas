Unit PRE242;
// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : 
// Fecha de Creación : 03/05/2016
// Autor             : Sistemas
// Objetivo          : Modifica Forma de Pago
//
// Actualizaciones
// ---------------
// HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
// PRE_202207_HPC : Se añade forma de pago 42, transferencia banco BCP.
// PRE_202211_HPC : Se modifica mensaje de validación de número de cuenta BCP.
// PRE_202302_HPC : Se actualiza procedimiento para la captura de la forma de pago.

Interface
Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, wwdblook, fcButton, fcImgBtn,
   fcShapeBtn, Wwdbdlg;
Type
   TFModificaformadepago = Class(TForm)
    gbforpag: TGroupBox;
    lblforpag: TLabel;
    lblbanco: TLabel;
    lblagegir: TLabel;
    lblasoncta: TLabel;
    lblctaahocci: TLabel;
    dblcforpag: TwwDBLookupCombo;
    pnlforpag: TPanel;
    meforpagodes: TMaskEdit;
    dblcBanco: TwwDBLookupCombo;
    pnlbanco: TPanel;
    mebancodes: TMaskEdit;
    pnlagegir: TPanel;
    meagengir: TMaskEdit;
    pnlasoncta: TPanel;
    measoncta: TMaskEdit;
    dblcagegir: TwwDBLookupComboDlg;
    pnlcci: TPanel;
    mepre1ctaahocci: TMaskEdit;
    ctacci: TMaskEdit;
    btnGeneraLiquidacion: TBitBtn;
    btncerrar: TBitBtn;
    gbcci: TGroupBox;
    lblCCI: TLabel;
      Procedure FormActivate(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      // Procedure dblcforpagChange(Sender: TObject);
      Procedure btnCerrarModClick(Sender: TObject);
      Procedure dblcBancoChange(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      Procedure btnGeneraLiquidacionClick(Sender: TObject);
      Procedure dblcagegirChange(Sender: TObject);
      Procedure dblcforpagExit(Sender: TObject);
      Procedure dblcBancoExit(Sender: TObject);
      Procedure dblcagegirExit(Sender: TObject);
    procedure measonctaExit(Sender: TObject);
    procedure ctacciExit(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
    procedure measonctaKeyPress(Sender: TObject; var Key: Char);
   Private
    { Private declarations }
   Public
    { Public declarations }
   End;
Var
   FModificaformadepago: TFModificaformadepago;
Implementation
Uses PREDM, PRE241;
{$R *.dfm}

Procedure TFModificaformadepago.FormActivate(Sender: TObject);
Var
   xSql: String;
Begin
   xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 A WHERE NVL(FLAVIGPRE, ''X'') = ''S'' ORDER BY TIPDESEID';
   DM1.cdsFPago.Close;
   DM1.cdsFPago.DataRequest(xSql);
   DM1.cdsFPago.Open;
  {
  xSql := 'SELECT BANCOID, BANCONOM FROM TGE105 WHERE BANCOID IN (''03'', ''04'')';
  DM1.cdsBanco.Close;
  DM1.cdsBanco.DataRequest(xSql);
  DM1.cdsBanco.Open;
  }
   lblagegir.Visible := False;
   dblcagegir.Visible := False;
   pnlagegir.Visible := False;
   lblasoncta.Visible := False;
   pnlasoncta.Visible := False;
End;

Procedure TFModificaformadepago.btncerrarClick(Sender: TObject);
Begin
   gbforpag.Visible := False;
   FModificaformadepago.Close;
End;



Procedure TFModificaformadepago.btnCerrarModClick(Sender: TObject);
Begin
   FModificaformadepago.Close;
End;

Procedure TFModificaformadepago.dblcBancoChange(Sender: TObject);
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

Procedure TFModificaformadepago.FormKeyPress(Sender: TObject;
   Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
End;

Procedure TFModificaformadepago.btnGeneraLiquidacionClick(Sender: TObject);
Var
   xSql, texto: String;
   xCtaAhoBCP, xCtaAhoBN: String;
Begin
   DM1.xmoddeu := 'N';
   DM1.xFlg := 'N';
   If dblcforpag.Text = '' Then
   Begin
      MessageDlg('Ingrese el codigo de la forma de pago', mtInformation, [mbOk], 0);
      dblcforpag.SetFocus;
      Exit;
   End;
   If dblcBanco.Text = '' Then
   Begin
      MessageDlg('Ingrese el codigo del banco', mtInformation, [mbOk], 0);
      dblcBanco.SetFocus;
      Exit;
   End;
   If dblcforpag.Text = '05' Then
   Begin
      If dblcagegir.Text = '' Then
      Begin
         MessageDlg('Ingrese el código de la agencia del banco', mtInformation, [mbOk], 0);
         dblcagegir.SetFocus;
         Exit;
      End;
   End;
   If dblcforpag.Text = '06' Then
   Begin
      If measoncta.Text = '' Then
      Begin
         MessageDlg('Ingrese el numero de la cuenta del asociado', mtInformation, [mbOk], 0);
         btncerrar.SetFocus;
         Exit;
      End;
   End;
   // Verificando si los datos ingresados son consistentes
   If (dblcforpag.Text = '05') And (dblcagegir.Text = '') Then
   Begin
      MessageDlg(' Ingrese la agencia del banco ', mtInformation, [mbOk], 0);
      Exit;
   End;
   If (dblcforpag.Text = '06') And (measoncta.Text = '') Then
   Begin
      MessageDlg(' Ingrese número de la cuenta del asociado ', mtInformation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('¿ Seguro de actualizar la liquidación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      If dblcforpag.Text = '20' Then
      Begin
         If Trim(meAsoncta.Text) = '' Then
         Begin
            MessageDlg('Debe registrar número de cuenta BN.', mtError, [mbOk], 0);
            Exit;
         End;
         xCtaAhoBCP := '';
         xCtaAhoBN := Trim(meAsoncta.Text);
      End;
      If dblcforpag.Text = '22' Then
      Begin
         xCtaAhoBCP := Trim(measoncta.Text);
         xCtaAhoBN  := '';
      End;
      DM1.xmoddeu := 'S';
      DM1.xFlg := 'F';
      xSql := 'UPDATE PVS301'
      +' SET FORPAGOID = '+QuotedStr(dblcforpag.Text)
      +', BANCOID = '+QuotedStr(dblcBanco.Text)
      +', AGENBCOID = '+QuotedStr(dblcagegir.text)
      +', ASONCTA = '+QuotedStr(xCtaAhoBN)
      +', CTAAHO_BCP = '+QuotedStr(xCtaAhoBCP)
      +', CTAAHOCCI = '+QuotedStr(lblCCI.Caption)
      +' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND '
      +' PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'UPDATE PVS307 '
            + '   SET FORPAGOID = ' + QuotedStr(dblcforpag.Text)
            + '     , BANCOID   = ' + QuotedStr(dblcBanco.Text)
            + '     , AGENBCOID = ' + QuotedStr(dblcagegir.text)
            + '     , PVSLNCTA  = ' + QuotedStr(xCtaAhoBN)
            + '     , CTAAHO_BCP = ' + QuotedStr(xCtaAhoBCP)
            + '     , CTAAHOCCI = ' + QuotedStr(lblCCI.Caption)
            + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
            + '   AND PVSLAGRID = ''FPG''';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      If dblcforpag.Text = '01' Then
         texto := '* CHEQUE DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '05' Then
         texto := '* GIRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)
            + ' A LA CIUDAD DE ' + DM1.DevuelveValor('COB102', 'AGENBCODES', 'AGENBCOID', dblcagegir.Text) + '-'
            + DM1.DevuelveValor('TGE158', 'DPTODES', 'DPTOID', DM1.DevuelveValor('COB102', 'DPTOID', 'AGENBCOID', dblcagegir.Text));
      If dblcforpag.Text = '06' Then
         texto := '* ABONO EN CUENTA DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '11' Then
         texto := '* LIBRETA DE AHORRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '16' Then
         texto := '* CHEQUE DE GERENCIA DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '18' Then
         texto := '* DEPOSITO EN CUENTA : ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text) + ' ' + '[CTA.TEL. ' + measoncta.Text + ']';
      If dblcforpag.Text = '19' Then
         texto := '* DEPOSITO EN CUENTA DEL BANCO DE LA NACION  - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
      If dblcforpag.Text = '20' Then
         texto := '* TRANSFERENCIA INTERBANCARIA - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)
                    +' Nº '+lblCCI.Caption;
      If dblcforpag.Text = '22' Then
               texto := '* TRANSFERENCIA A CUENTA BCP - DNI Nº : '+DM1.cdsDetCartas.FieldByName('DSGDNI').AsString+' // Cuenta BCP Nº : '+DM1.cdsDetCartas.FieldByName('CTAAHO_BCP').AsString;
      xSql := 'UPDATE PVS307 '
            + '   SET PVSLCONCE = ' + QuotedStr(texto)
            + '     , PVSLNCTA  = ' + QuotedStr(xCtaAhoBN)
            + '     , CTAAHO_BCP = ' + QuotedStr(xCtaAhoBCP)
            + '     , CTAAHOCCI = ' + QuotedStr(lblCCI.Caption)
            + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
            + '   AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''S'' ';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      If dblcforpag.Text <> '05' Then
      Begin
         xSql := 'SELECT * FROM PVS307 '
               + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND '
               + '       TIPDES    = ''T''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If DM1.cdsQry.RecordCount > 0 Then
         Begin
            xSql := 'DELETE PVS307 '
                  + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND '
                  + '       TIPDES    = ''T''';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            xSql := 'UPDATE PVS307 '
                  + '   SET PVSLSALDO = NVL(PVSLSALDO,0)+11.50, '
                  + '       PVSLMONTO = NVL(PVSLMONTO,0)+11.50'
                  + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND  PVSLAGRID = ''FPG''  AND FLGVOUCHER = ''N''';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
      End;
      If dblcforpag.Text = '05' Then
      Begin
         xSql := 'SELECT * FROM PVS307 '
               + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND '
               + '       TIPDES = ''T''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If DM1.cdsQry.RecordCount = 0 Then
         Begin
            xSql := 'INSERT INTO PVS307 (CIAID, PVSLBENNR, PVSLTIPBE, PVSLAGRID, PVSLSEC, PVSLCONCE, PVSLMONTO, USUARIO, FREG, HREG,  PVSLSALDO, TIPDES)'
               + ' VALUES (''02'''
               + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
               + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
               + ', ''DSC'' '
               + ', 0.00'
               + ',' + QuotedStr('TRANSFERENCIA DE BENEFICIOS (G.PROV)')
               + ', 11.50'
               + ',' + QuotedStr(DM1.wUsuario)
               + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE'
               + ', 11.50'
               + ',''T'' )';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            xSql := 'UPDATE PVS307 SET PVSLSALDO = NVL(PVSLSALDO,0)-11.50, PVSLMONTO = NVL(PVSLMONTO,0)-11.50'
               + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND  PVSLAGRID = ''FPG''  AND FLGVOUCHER = ''N''';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
      End;
      xSql := 'SELECT * FROM PVS307 '
            + ' WHERE PVSLBENNR  = ' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ' AND '
            + '       PVSLAGRID  = ''FPG'' AND '
            + '       FLGVOUCHER = ''N''';
      DM1.cdsDetLiq.Close;
      DM1.cdsDetLiq.DataRequest(xSql);
      DM1.cdsDetLiq.Open;
      If (DM1.cdsDetLiq.FieldByName('PVSLMONTO').AsFloat > 0) And (DM1.cdsDetLiq.FieldByName('FORPAGOID').AsString = '01') Then
      Begin
         xSql := 'SELECT * FROM PVS_CHE_GEN_CAB '
               + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString)
               + '   AND PVSNVOU   = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLNVOU').AsString)
               + '   AND APENOMBEN = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSAPENOM_BEN').AsString);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If DM1.cdsQry.RecordCount = 0 Then
         Begin
            xSql := 'INSERT INTO PVS_CHE_GEN_CAB(ASOID, PVSLBENNR, APENOMBEN, DOCIDEBEN, MONCHE, ESTCHE, PORDES, PVSNVOU, PVSLTIPBE, PVSLFECBE)'
               + ' VALUES (' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
               + ',' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString)
               + ',' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSAPENOM_BEN').AsString)
               + ',' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLDNIBEN').AsString)
               + ',' + FloatToStr(DM1.cdsDetLiq.FieldByName('PVSLMONTO').AsFloat)
               + ',' + QuotedStr('01')
               + ',' + DM1.cdsDetLiq.FieldByName('PORDES').AsString
               + ',' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLNVOU').AsString)
               + ',' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLTIPBE').AsString)
               + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY'') )';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End
         Else
         Begin
            If DM1.cdsDetLiq.FieldByName('PVSLMONTO').AsFloat <> DM1.cdsQry.FieldByName('MONCHE').AsFloat Then
            Begin
               xSql := 'UPDATE PVS_CHE_GEN_CAB '
                     + '   SET MONCHE    = ' + DM1.cdsDetLiq.FieldByName('PVSLMONTO').AsString
                     + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString)
                     + '   AND PVSNVOU   = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLNVOU').AsString)
                     + '   AND APENOMBEN = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSAPENOM_BEN').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            End;
         End;
      End
      Else
      Begin
         xSql := 'DELETE PVS_CHE_GEN_CAB '
               + ' WHERE PVSLBENNR = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString)
               + '   AND PVSNVOU   = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSLNVOU').AsString)
               + '   AND APENOMBEN = ' + QuotedStr(DM1.cdsDetLiq.FieldByName('PVSAPENOM_BEN').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;
      MessageDlg(' Modificación concluida Ok ', mtInformation, [mbOk], 0);
      FModificaformadepago.Close;
   End
   Else
   Begin
      dblcforpag.SetFocus;
      Exit;
   End;
End;

Procedure TFModificaformadepago.dblcagegirChange(Sender: TObject);
Begin
   If Trim(dblcagegir.Text) = '' Then meagengir.Text := '';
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

Procedure TFModificaformadepago.dblcforpagExit(Sender: TObject);
Var
   xSql: String;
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
      // 01	CHEQUE CONVENIOS (BCO.CREDITO), 11	LIBRETA DE AHORRO, 16	CHEQUE DE GERENCIA
      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
         lblasoncta.Visible := False;
         pnlasoncta.Visible := False;
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         gbcci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         meAsoncta.Text := '';
         mepre1ctaahocci.Text := '';
         ctacci.Text := '';
      End;
      // 18	DEPOSITO EN CUENTA
      // 19 BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.)
      If (dblcforpag.Text = '18') Or (dblcforpag.Text = '19') Then
      Begin
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         dblcBanco.Enabled := True;
         dblcagegir.Text := '';
         measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         mepre1ctaahocci.Text := '';
         ctacci.Text := '';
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
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         meAsoncta.Text := '';
         ctacci.Text := '';
         mepre1ctaahocci.Text := '';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         lblagegir.Visible   := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         dblcagegir.Text     := '';
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         lblasoncta.Left := 110;
         lblasoncta.Top  := 57;
         pnlasoncta.Left := 274;
         pnlasoncta.Top  := 57;
      End;
      If dblcforpag.Text = '20' Then
      Begin
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         lblctaahocci.Visible := True;
         pnlcci.Visible := True;
         gbcci.Visible := True;
         lblagegir.Visible   := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         dblcBanco.Text := '04';
         dblcBanco.Enabled := False;
         lblctaahocci.Top := 96;
         lblctaahocci.Left := 5;
         ctacci.MaxLength := 17;
         mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
         meAsoncta.Text       := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         ctacci.Text          := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         lblCCI.Caption := '';
         ctacci.SetFocus;
      End;

      If dblcforpag.Text = '22' Then
      Begin
         lblasoncta.Visible := True;
         meAsoncta.Text := '';
         meAsoncta.MaxLength := 14;
         pnlasoncta.Visible := True;
         pnlasoncta.Enabled := True;
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         gbcci.Visible := False;
         lblagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcBanco.Text := '03';
         dblcBanco.Enabled := False;
         meAsoncta.SetFocus;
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


Procedure TFModificaformadepago.dblcBancoExit(Sender: TObject);
Var
   xSql: String;
Begin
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
End;

Procedure TFModificaformadepago.dblcagegirExit(Sender: TObject);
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

// Inicio: PRE_202207_HPC
procedure TFModificaformadepago.measonctaExit(Sender: TObject);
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

procedure TFModificaformadepago.ctacciExit(Sender: TObject);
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

procedure TFModificaformadepago.ctacciKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFModificaformadepago.measonctaKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

End.

