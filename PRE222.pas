// Inicio Uso Estándares: 01/08/2011
// Unidad               : Previsión Social
// Formulario           : FProgramacionDesembolso
// Fecha de Creación    : 22/01/2018
// Autor                : Sistemas
// Objetivo             : Programación de desembolso
// Actualizaciones:
// HPC_201802_PRE       : Creación
// HPC_201805_PRE       : Se corrige inconsistencia al momento de seleccionar tipo de desembolso
// PRE_201907_HPC       : Se modifica una actualización por problemas en el desembolso
// PRE_202003_HPC       : Se corrige algunas problemas en la programación de desembolso y se adiciona una verificación de libreta de ahorros
//                        Se adiciona variables cuando cobra tutor
// PRE_202106_HPC       : Se modifica para la programación de desembolso con transferencia interbancaria
// PRE_202201_HPC       : Se adiciona tipo canal.
// PRE_202207_HPC       : Se modifica la forma de pago, tanto si cobra o no el asociado, se añade forma de pago Transferencia a BCP
// PRE_202208_HPC       : Se modifica validación del cuenta interbancaria CCI banco de la nación,
//                        Se añaden campos para grabar en la base de datos (PVSAPEPAT_BEN, PVSAPEMAT_BEN, PVSAPECAS_BEN, PVSAPENOM_BEN, DNICOB, APENOMCOB)
// PRE_202211_HPC       : Se modifica texto de la forma de pago
// PRE_202304_HPC       : Se añade mensaje que la liquidación fue pagada con carta de beneficiarios.
                       
unit PRE222;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, wwdblook, Wwdbigrd, Grids,
  Wwdbgrid, Wwdbdlg;

type
  TFProgramacionDesembolso = class(TForm)
    rgCobAso: TRadioGroup;
    gbCobAso: TGroupBox;
    lblforpag: TLabel;
    lblbanco: TLabel;
    lbldospuntosbanco: TLabel;
    Label19: TLabel;
    lblasoncta: TLabel;
    lbldospuncueaho: TLabel;
    dblcBanco: TwwDBLookupCombo;
    pnlbanco: TPanel;
    mebancodes: TMaskEdit;
    pnlforpag: TPanel;
    meforpagodes: TMaskEdit;
    pnlasoncta: TPanel;
    meASONCTA: TMaskEdit;
    btnbeneficiarios: TBitBtn;
    Label1: TLabel;
    Panel1: TPanel;
    meASODNI: TMaskEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel2: TPanel;
    meASOAPENOMDNI: TMaskEdit;
    gbProgramacion: TGroupBox;
    btnGenerar: TBitBtn;
    dbgPrevioDesembolso: TwwDBGrid;
    btnSalir: TBitBtn;
    Panel3: TPanel;
    meMONAPAG: TMaskEdit;
    Label6: TLabel;
    Label7: TLabel;
//Inicio PRE_202106_HPC
    lblctaahocci: TLabel;
    pnlcci: TPanel;
    mepre1ctaahocci: TMaskEdit;
    ctacci: TMaskEdit;
    lbldospuncci: TLabel;
    gbcci: TGroupBox;
    lblCCI: TLabel;
    lblagegir: TLabel;
    lbldospunagegir: TLabel;
    dblcagegir: TwwDBLookupComboDlg;
    pnlagegir: TPanel;
    meagengir: TMaskEdit;
    btnAnadir: TBitBtn;
    Cerrar: TBitBtn;
    dblcforpag: TwwDBLookupCombo;
//Fin PRE_202106_HPC
    procedure btnbeneficiariosClick(Sender: TObject);
    procedure rgCobAsoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dblcforpagChange(Sender: TObject);
    procedure dblcBancoChange(Sender: TObject);
    procedure dblcBancoExit(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure btnGenerarClick(Sender: TObject);
//Inicio PRE_202106_HPC
    procedure ctacciExit(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CerrarClick(Sender: TObject);
    procedure dblcforpagExit(Sender: TObject);
    procedure btnAnadirClick(Sender: TObject);
    procedure meASONCTAExit(Sender: TObject);
    procedure meASONCTAKeyPress(Sender: TObject; var Key: Char);
//Fin PRE_202106_HPC
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FProgramacionDesembolso: TFProgramacionDesembolso;

implementation
//Inicio PRE_202003_HPC
uses PREDM, PRE264, PRE216, PRE239,PRE235;
//Fin PRE_202003_HPC
{$R *.dfm}

procedure TFProgramacionDesembolso.btnbeneficiariosClick(Sender: TObject);
Var xSql:String;
    xtotal,montoCob:double;
begin
   FModExpben := TFModExpben.Create(Self);
   FModExpben.sModExpR := 'S';
   {
   xSql := 'SELECT ASOID, ASODNI, ASOCODMOD, ASOAPENOMDNI, ASOAPEPATDNI, ASOAPEMATDNI, ASOAPECASDNI, ASONOMDNI, ASOTELF1, UPROID, UPAGOID, USEID,ASONCTA, AUTDESAPO FROM APO201 WHERE ASOID = '+DM1.cdsCabLiq.FieldByName('ASOID').AsString;
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
  }
  DM1.Carga_cdsAsociado(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   xSql := 'SELECT ASOID, PVSESTADO, PVSCOBASO FROM PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+ ' AND PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   xSql := 'SELECT A.DSGFAPER, A.USUAPE, A.PVSLBENNR, A.DSGESTAD, A.ASOID, A.DSGNRO, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, A.PVSLBENNR, A.DSGOBS,A.TIPOCANAL'
   +' FROM PVS302 A, PVS102 B WHERE A.ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C''';
   DM1.cdsMaestCartas.Close;
   DM1.cdsMaestCartas.DataRequest(xSql);
   DM1.cdsMaestCartas.Open;
   If DM1.cdsMaestCartas.RecordCount > 0 Then
   Begin
      If DM1.cdsMaestCartas.FieldByName('TIPOCANAL').AsString='S' Then
         DM1.xCanal:='S' Else DM1.xCanal:='N';
      Try
         Fapecardes := TFapecardes.create(Self);
         Fapecardes.ShowModal;
      Finally
         Fapecardes.Free;
      End;
      // PRE_202304_HPC: Variable de liquidación con carta de beneficiario.
      DM1.xLiqConCarBen := 'S';
   End
   Else
   Begin
      Try
         FDatFam := TFDatFam.create(Self);
         FDatFam.ShowModal;
      Finally
         FDatFam.Free;
      End;
      // PRE_202304_HPC: Variable de liquidación con carta de beneficiario.
      DM1.xLiqConCarBen := 'N';
   End;
   DM1.cdsExpLiq.Edit;
   DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString := 'N';
   DM1.cdsExpLiq.Post;
   DM1.liquidacionbeneficio := DM1.cdsCabLiq.FieldByName('MONLIQBEN').AsFloat;
   DM1.totalMontoDescuento  := DM1.cdsCabLiq.FieldByName('MONDES').AsFloat;
   DM1.totalMontoDevolucion := DM1.cdsCabLiq.FieldByName('MONDEV').AsFloat;
   DM1.montoDevolucion      := DM1.cdsCabLiq.FieldByName('MONDEV').AsFloat;
   DM1.montoTransferencia   := 0;
   DM1.formadepago(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   DM1.cdsForPag.First;
   xtotal:=0;
   While not DM1.cdsForPag.Eof DO
   Begin
     xtotal:=xtotal+ DM1.cdsForPag.FieldByName('MONTO').AsFloat;
     DM1.cdsForPag.Next;
   End;
   dbgPrevioDesembolso.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', xtotal);
   dbgPrevioDesembolso.ColumnByName('DESC').FooterValue  := 'Total a Pagar:';
   If xtotal> 0 Then
   Begin
     gbProgramacion.Top  := 58;
     gbProgramacion.Left :=  7;
     gbProgramacion.Visible := True;
   End;
end;

procedure TFProgramacionDesembolso.rgCobAsoClick(Sender: TObject);
begin
   gbProgramacion.Visible := False;
   If rgCobAso.ItemIndex = 0 Then
   Begin
      gbCobAso.Left := 105;
      gbCobAso.Top  := 11;
      gbCobAso.Visible := True;
      btnbeneficiarios.Visible := False;
   End
   Else
   Begin
      gbCobAso.Visible := False;
      btnbeneficiarios.Visible := True;
   End;
end;

procedure TFProgramacionDesembolso.FormActivate(Sender: TObject);
Var xSql:String;
begin
   // PRE_202304_HPC: Varible de liquidación con carta de beneficiario.  
   DM1.xLiqConCarBen := 'N';
   // Inicio: PRE_202207_HPC
   xSql := 'SELECT ASOID, ASOAPENOMDNI FROM PVS302 WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount >= 1 Then
      MessageDlg('               ¡¡¡ ADVERTENCIA !!!'+chr(13)+
                 'El asociado cuenta con carta de beneficiarios.', mtWarning,[mbOK], 0 );
   // Fin: PRE_202207_HPC
   DM1.xprodes := 'S';
   gbProgramacion.Visible := False;
   DM1.cdsForPag.EmptyDataSet;
   dblcforpag.Text := '';
   dblcBanco.Text  := '';
   rgCobAso.ItemIndex := 0;
   gbCobAso.Visible := True;
   btnbeneficiarios.Visible := False;
   meASODNI.Text        := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
   meASOAPENOMDNI.Text  := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
   meASONCTA.Text       := DM1.cdsCabLiq.FieldByName('ASONCTA').AsString;
   meMONAPAG.Text       := FloatToStrF(DM1.cdsCabLiq.FieldByName('MONAPAG').AsFloat,ffNumber,9,2);
   lblbanco.Visible := False;
   lbldospuntosbanco.Visible := False;
   dblcBanco.Visible := False;
   pnlbanco.Visible := False;
   lblasoncta.Visible := False;
   lbldospuncueaho.Visible := False;
   pnlasoncta.Visible := False;
   lblctaahocci.Visible := False;
   lbldospuncci.Visible := False;
   pnlcci.Visible := False;
   gbcci.Visible := False;
   lblagegir.Visible := False;
   dblcagegir.Visible := False;
   pnlagegir.Visible := False;
   
   {
   xSql := 'SELECT ASOID, ASODNI, ASOCODMOD, ASOAPENOMDNI, ASOAPEPATDNI, ASOAPEMATDNI, ASOAPECASDNI, ASONOMDNI, ASOTELF1, UPROID, UPAGOID, USEID, ASONCTA, AUTDESAPO FROM APO201 WHERE ASOID = '+DM1.cdsCabLiq.FieldByName('ASOID').AsString;
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
   }
   DM1.Carga_cdsAsociado(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 WHERE NVL(FLAVIGPRE, ''X'') = ''S'' AND TIPDESEID <> ''18''  ORDER BY TIPDESEID';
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
   measoncta.Text := DM1.cdsCabLiq.FieldByName('ASONCTA').AsString;
end;

procedure TFProgramacionDesembolso.dblcforpagChange(Sender: TObject);
begin
   dblcBanco.Text := '';
   mebancodes.Text := '';
   meAsoncta.Text     := '';
   mepre1ctaahocci.Text := '';
   lblcci.Caption     := '';
   lblCCI.Visible     := False;
   gbcci.Visible     := False;
   pnlasoncta.Visible := False;
   pnlcci.Visible     := False;
   lblasoncta.Visible := False;
   lblctaahocci.Visible := False;
   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
end;



procedure TFProgramacionDesembolso.dblcBancoChange(Sender: TObject);
begin
   If Trim(dblcBanco.Text) = '' Then
   Begin
      dblcBanco.Text := '';
      mebancodes.Text := '';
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
end;

procedure TFProgramacionDesembolso.dblcBancoExit(Sender: TObject);
Var xSql:String;
begin
  If Trim(dblcBanco.Text) <> '' Then
  Begin
    xSql := 'SELECT BANCOID FROM TGE105 WHERE BANCOID = '+QuotedStr(dblcBanco.Text);
    If DM1.verificaexiste(xSql) = False Then
    Begin
      MessageDlg('Código de banco no valido', mtInformation, [mbOk], 0);
      dblcBanco.Text := '';
      Exit;
    End;
  End;
end;

procedure TFProgramacionDesembolso.btnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFProgramacionDesembolso.btnGenerarClick(Sender: TObject);
Var item: integer;
    xValor, xMonPag: Double;
    xcobaso, xSql, xVoucher: String;
    xPVSAPEPAT_BEN,xPVSAPEMAT_BEN,xPVSAPENOM_BEN,xPVSDIRECC_BEN,xDNICOB,xCOBRATUT,xDOCIDETUT : String;
begin
   If MessageDlg('¿Seguro de proceder a generar el desembolso de esta liquidación?'+chr(13)+
                 'Número  : '+ DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString+chr(13)+
                 'Asociado: '+ DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString , mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.numeroVoucherLib := '';
      DM1.numeroVoucher := '';
      xSql := 'SELECT MAX(PVSLSEC) ITEMINICIAL  FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      item := DM1.cdsQry.FieldByName('ITEMINICIAL').AsInteger;
      DM1.cdsForPag.First;
      While Not DM1.cdsForPag.Eof Do
      Begin
         item := item + 1;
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
            + ' HREG,PVSLNVOU,BANCOID, FORPAGOID, PVSLSALDO, PVSAPEPAT_BEN, PVSAPEMAT_BEN, PVSAPECAS_BEN, PVSNOMBRE, PVSAPENOM_BEN, PVSDIRECC_BEN,'
            + ' FLGVOUCHER, AGENBCOID, PVSLDNIBEN, PVSLNCTA, CTAAHOCCI, APENOMTUT,'
            + ' DOCIDETUT, FECNACMEN, PORDES, APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB,'
            + ' TELFIJCOB, TELMOVCOB, APECASCOB, EMAILCOB, DNICOB, CTAAHO_BCP, APENOMCOB)'
            + ' VALUES (' + QuotedStr('02')
            + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
            + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
            + ',' + QuotedStr('FPG')
            + ',' + IntToStr(item)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString)
            + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
            + ',' + QuotedStr(DM1.wUsuario)
            + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, '
            + QuotedStr(xVoucher)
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
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('EMAILCOB').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DNICOB').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString)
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
            + ' HREG,PVSLNVOU,BANCOID, FORPAGOID, PVSLSALDO, PVSAPEPAT_BEN, PVSAPEMAT_BEN, PVSAPECAS_BEN, PVSNOMBRE, PVSAPENOM_BEN, PVSDIRECC_BEN,'
            + ' FLGVOUCHER, AGENBCOID, PVSLDNIBEN, PVSLNCTA, CTAAHOCCI, APENOMTUT, DOCIDETUT, FECNACMEN, PORDES,'
            + ' APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, APECASCOB, EMAILCOB,'
            + ' COBRATUT, DNICOB, CTAAHO_BCP, APENOMCOB)'
            + ' VALUES (' + QuotedStr('02')
            + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
            + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
            + ',' + QuotedStr('FPG')
            + ',' + IntToStr(item)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString)
            + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
            + ',' + QuotedStr(DM1.wUsuario)
            + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, ' + QuotedStr(xVoucher)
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
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('EMAILCOB').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('COBRATUT').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DNICOB').AsString )
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMCOB').AsString)
            + ')';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         If (DM1.cdsForPag.FieldByName('MONTO').AsFloat > 0) And (DM1.cdsForPag.FieldByName('FORPAGID').AsString = '01') Then
         Begin
            xSql := 'INSERT INTO PVS_CHE_GEN_CAB(ASOID, PVSLBENNR, APENOMBEN, DOCIDEBEN, MONCHE, ESTCHE, PORDES, PVSNVOU, PVSLTIPBE, PVSLFECBE, BANCOID)'
               + ' VALUES (' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
               + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString) + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat) + ',' + QuotedStr('01') + ',' + FloatToStr(xValor)
               + ',' + QuotedStr(DM1.numeroVoucher) + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''),' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString) + ')';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
         DM1.cdsForPag.Next;
      End;
      // Inicio: PRE_202304_HPC
      // Graba mensaje si la liquidación es pagada con carta de beneficiario.
      If DM1.xLiqConCarBen = 'S' Then
      Begin
         item := item + 1;
         xSql := 'INSERT INTO DB2ADMIN.PVS307 (CIAID, PVSLBENNR, PVSLTIPBE, PVSLAGRID, PVSLSEC, PVSLCONCE, PVSLMONTO, USUARIO, FREG, HREG)'
         +' VALUES (''02'', '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         +', '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
         +', ''OBS'', '+ IntToStr(item) +', ''DOCENTE LIQUIDADO CON CARTA DE BENEFICIARIO'', 0.00, '+QuotedStr(DM1.wUsuario)+',TRUNC(SYSDATE), SYSDATE)';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;
      DM1.numeroLiquidacion := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
      DM1.Grabaretencion(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
      DM1.Grabafamiliares(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
      DM1.Grabacartasdesignacion(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
      // Fin: PRE_202304_HPC
      xSql := 'UPDATE PVS306 SET FLADES = ''S'', DIFERIDO = ''S'', FECDIFLIQ = SYSDATE, FECDES = SYSDATE, USUDES = '+QuotedStr(DM1.wUsuario)+' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
      +' AND PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      If rgCobAso.ItemIndex = 0 Then xcobaso := 'S';
      If rgCobAso.ItemIndex = 1 Then xcobaso := 'N';
      xSql := 'SELECT SUM(NVL(PVSLMONTO,0)) PVSLMONTO FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xMonPag := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      xSql := 'UPDATE PVS306 SET PVSCOBASO = '+QuotedStr(xcobaso)+', MONPAG = '+FloatToStr(xMonPag)+' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSLBENNR = '+ DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      XSQL:='BEGIN DB2ADMIN.SP_PRE_ACT_LIB_AHORRO('+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)+','+QuotedStr(DM1.wUsuario)+',''03''); END;';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Información de desembolso fue generado satisfactoriamente.', mtConfirmation,[mbOK], 0 );
      btnSalir.OnClick(btnSalir);
   End;
End;

procedure TFProgramacionDesembolso.ctacciExit(Sender: TObject);
VAR xSql, xAsoCta: STRING;
begin
  xSql := 'SELECT REPLACE('''+TRIM(ctacci.Text)+''',''-'','''') CCI FROM DUAL ';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xsql);
  DM1.cdsQry.Open;
  ctacci.Text:= DM1.cdsQry.Fieldbyname('CCI').AsString;
  lblCCI.Caption := trim(mepre1ctaahocci.Text)+trim(ctacci.Text);
  lblCCI.Visible := True;
  // PRE_202208_HPC - Se modifica validación cuenta CCI.
  // xAsoCta := copy(TRIM(lblCCI.Caption),6,10);
  xAsoCta := copy(TRIM(ctacci.Text),6,10);
  If xAsoCta <> Trim(DM1.cdsAsociado.FieldByName('ASONCTA').AsString) then
  Begin
    ShowMessage('La cuenta CCI no coincide con la cta. de ahorros del asociado registrado en el MMA o el formato es diferente' );
    ctacci.Text:= meASONCTA.Text;
    ctacci.SetFocus;
    exit;
  End;
  If Length(trim(lblCCI.Caption))<>20 Then
  Begin
    ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
    ctacci.Text := meASONCTA.Text;
    ctacci.SetFocus;
    exit;
  End;

end;

procedure TFProgramacionDesembolso.ctacciKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Not (Key In ['0'..'9','-',^V,^C,chr(08)]) Then
   Begin
      Key:=#0;
      MessageDlg('Introduzca solo números.', mtError, [mbOk], 0);
   End;
end;

procedure TFProgramacionDesembolso.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
end;

// Inicio: PRE_202207_HPC Se añade la forma de pago 22, Transferencia a BCP.
procedure TFProgramacionDesembolso.CerrarClick(Sender: TObject);
begin
   Close;
end;


procedure TFProgramacionDesembolso.dblcforpagExit(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
   Begin
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
      If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
         xSql := 'SELECT BANCOID, BANCONOM,PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
      Else
         xSql := 'SELECT BANCOID, BANCONOM,PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
      DM1.cdsBanco.Close;
      DM1.cdsBanco.DataRequest(xSql);
      DM1.cdsBanco.Open;

      lblbanco.Visible := True;
      lbldospuntosbanco.Visible := True;
      dblcBanco.Visible := True;
      pnlbanco.Visible := True;

      If (dblcforpag.Text = '01') Or (dblcforpag.Text = '11') Or (dblcforpag.Text = '16') Then
      Begin
         lblasoncta.Visible := False;
          pnlasoncta.Visible := False;
          // lbldospun04.Visible := False;
          meAsoncta.Text := '';
          dblcBanco.Text := '03';
      End;
      If (dblcforpag.Text = '19') Or (dblcforpag.Text = '18') Then
      Begin
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         lblasoncta.Visible := True;
         // lbldospun04.Visible := True;
         pnlasoncta.Visible := True;
         measoncta.Text := DM1.cdsCabLiq.FieldByName('ASONCTA').AsString;
      End;
      If dblcforpag.Text = '05' Then
      Begin
         dblcBanco.Text := '04';
         xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = '+QuotedStr(dblcBanco.Text)
         +' ORDER BY DPTODES, AGENBCODES';
         DM1.cdsAgBco.Close;
         DM1.cdsAgBco.DataRequest(xSql);
         DM1.cdsAgBco.Open;
         lblasoncta.Visible := False;
         pnlasoncta.Visible := False;
         meAsoncta.Text := '';
      End;
      If dblcforpag.Text = '06' Then
      Begin
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         // lbldospun04.Visible := False;
      End;
      If dblcforpag.Text = '20' Then
      Begin
         dblcBanco.Text := '04';
         lblctaahocci.Visible := True;
         pnlcci.Visible       := True;
         gbcci.Visible        := True;
         lblasoncta.Visible   := True;
         pnlasoncta.Visible   := True;
         dblcBanco.Enabled    := False;
         ctacci.MaxLength     := 19;
         measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         If Trim(ctacci.Text) = '' Then
            ctacci.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
          If Trim(mepre1ctaahocci.Text) = '' Then
          Begin
             DM1.cdsBanco.Locate('BANCOID', dblcBanco.Text,[]);
             mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
          End;
          ctacci.SetFocus;
          ctacci.SelectAll;
      End;
      If dblcforpag.Text = '22' Then
      Begin
         lblasoncta.Visible := True;
         meAsoncta.Text := '';
         meAsoncta.MaxLength := 14;
         lbldospuncueaho.Visible := True;
         pnlasoncta.Visible := True;
         pnlasoncta.Enabled := True;
         lblctaahocci.Visible := False;
         lbldospuncci.Visible := False;
         pnlcci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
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
      Exit;
   End;
End;


procedure TFProgramacionDesembolso.btnAnadirClick(Sender: TObject);
Var xVoucher, texto, xSql:String;
    item:Integer;
    xValor:Double;
    xCtaAhoBN, xCtaAhoBCP: String;
begin
   xCtaAhoBN := meASONCTA.Text;
   xCtaAhoBCP := meASONCTA.Text;
   If rgCobAso.ItemIndex = 0 Then
   Begin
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
      If MessageDlg('¿Seguro de insertar la forma de pago?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         If dblcforpag.Text = '01' Then
            texto := '* CHEQUE DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '05' Then
            texto := '* GIRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)
            +' A LA CIUDAD DE ' + DM1.DevuelveValor('COB102', 'AGENBCODES', 'AGENBCOID', dblcagegir.Text)
            +'-'+DM1.DevuelveValor('TGE158', 'DPTODES', 'DPTOID', DM1.DevuelveValor('COB102', 'DPTOID', 'AGENBCOID', dblcagegir.Text));
         If dblcforpag.Text = '06' Then
            texto := '* ABONO EN CUENTA Nº ' + meASONCTA.Text + ' DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '16' Then
            // Inicio: PRE_202211_HPC: Se modifica texto de la forma de pago
            // texto := '* CHEQUE DE GERENCIA ' + meASONCTA.Text + ' DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
            texto := '* CHEQUE DE GERENCIA DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
            // Fin: PRE_202211_HPC
         If dblcforpag.Text = '19' Then
            texto := '* DEPOSITO EN CUENTA DEL BANCO DE LA NACION  - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '20' Then
            texto := '* TRANSFERENCIA INTERBANCARIA - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)
            +' Nº '+lblCCI.Caption;
         If dblcforpag.Text = '22' Then
            texto := '* TRANSFERENCIA EN CUENTA Nº '+meASONCTA.Text+' DEL '+DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         DM1.cdsForPag.Append;
         DM1.cdsForPag.FieldByName('DESC').AsString := texto;
         DM1.cdsForPag.FieldByName('FORPAGID').AsString := dblcforpag.Text;
         DM1.cdsForPag.FieldByName('BANCOID').AsString := dblcBanco.Text;
         DM1.cdsForPag.FieldByName('PVSLNCTA').AsString := xCtaAhoBN;
         DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := xCtaAhoBCP;
         DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString  := Trim(lblcci.Caption);
         DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString := DM1.cdsCabLiq.FieldByName('ASONOMDNI').AsString;
         // PRE_202208_HPC
         // Se añade la actualización del campo "DNICOB"
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := DM1.cdsCabLiq.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := DM1.cdsCabLiq.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := DM1.cdsCabLiq.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString    := DM1.cdsCabLiq.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.Post;
         DM1.cdsForPag.Append;
         DM1.cdsForPag.FieldByName('DESC').AsString := '  A : ' + DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsForPag.FieldByName('DESC').AsString + ' [DNI.: '+DM1.cdsCabLiq.FieldByName('ASODNI').AsString+']';
         DM1.cdsForPag.FieldByName('MONTO').AsCurrency    := DM1.cdsCabLiq.FieldByName('MONAPAG').AsFloat;
         DM1.cdsForPag.FieldByName('FORPAGID').AsString := dblcforpag.Text;
         DM1.cdsForPag.FieldByName('BANCOID').AsString := dblcBanco.Text;
         DM1.cdsForPag.FieldByName('PVSLNCTA').AsString := xCtaAhoBN;
         DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := xCtaAhoBCP;
         DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString  := Trim(lblcci.Caption);
         DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
         // PRE_202208_HPC - Se actualizan nuevos campos
         DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;         
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;         
         DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString := DM1.cdsCabLiq.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString  := DM1.cdsCabLiq.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString  := DM1.cdsCabLiq.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString  := DM1.cdsCabLiq.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString     := DM1.cdsCabLiq.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat  := 100;
         DM1.cdsForPag.FieldByName('MOVCOB').AsString     := DM1.cdsCabLiq.FieldByName('ASOTELF1').AsString;
         DM1.cdsForPag.FieldByName('DNICOB').AsString := DM1.cdsCabLiq.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.Post;
         MessageDlg('Se ha añadido la forma de pago de la liquidación. Revise y puede proceder a generar el desembolso.', mtConfirmation,[mbOK], 0 );
         gbCobAso.Visible := False;
         gbProgramacion.Visible := True;
         gbProgramacion.Left    := 5;
         gbProgramacion.Top     := 58;
      End;
   End;
end;

procedure TFProgramacionDesembolso.meASONCTAExit(Sender: TObject);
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
         // Inicio: PRE_202211_HPC: Se modifica texto
         // ShowMessage('La cuenta del BCP debe ser de 10 caracteres.(numéricos)');
         ShowMessage('La cuenta del BCP debe ser de 14 caracteres.(numéricos)');
         meAsoncta.SelectAll;
         meAsoncta.SetFocus;
         exit;
      End;
end;

procedure TFProgramacionDesembolso.meASONCTAKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Not (key in ['0'..'9','.',#8]) Then
   Begin
      key:=#0;
      Showmessage('Por favor introduzca numeros.');
   End;
end;

// Fin: PRE_202207_HPC

end.
