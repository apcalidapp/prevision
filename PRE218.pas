// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE218                                                                                                          
// Formulario           : Freprogdesembolso
// Fecha de Creación    : 26/06/2017
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Opción de reprogramación de desembolsos.
// Actualizaciones
// HPC_201705_PRE : Creación
// HPC_201807_PRE : Se actualiza los campos Flag de reprogramado, usuario y fecha de reprogramación
// PRE_201906_HPC : Se añade campo DSGDNI de menor de edad
// PRE_201908_HPC : Se añade forma de pago Transferencias Bancarias CCI
// PRE_201911_HPC : Sello de VB
// PRE_202003_HPC : Cobra tutor
// PRE_202106_HPC : Se modifica se adiciona filtro para no considerar los beneficiarios anulados
// PRE_202207_HPC : Mejoras en la forma de pago para reprogramación de desembolso.  
// PRE_202211_HPC : Mejoras en la selección de la forma de pago, se coloca en invisible etiquetas que no deben ser visualizadas.
//                  Se añade campo ASODIR en Qry.
//                  Se actualiza el monto pagado en la cabecera de las liquidaciones de beneficio.
// PRE_202302_HPC : Se corrige error al momento de seleccionar la forma de pago.
// PRE_202401_HPC : Se corrige error que no graba cuenta CCI.
unit PRE218;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls, Mask, wwdblook, DB,
  Wwdbdlg, Buttons;

type
  TFreprogdesembolso = class(TForm)
    gbtitdesext: TGroupBox;
    dbgdesext: TwwDBGrid;
    gbCobAso: TGroupBox;
    lblforpag: TLabel;
    lblbanco: TLabel;
    lbldospuntosbanco: TLabel;
    Label19: TLabel;
    dblcforpag: TwwDBLookupCombo;
    dblcBanco: TwwDBLookupCombo;
    pnlbanco: TPanel;
    mebancodes: TMaskEdit;
    pnlforpag: TPanel;
    meforpagodes: TMaskEdit;
    rgCobAso: TRadioGroup;
    gbtitnueben: TGroupBox;
    dbgbenrep: TwwDBGrid;
    lblasoncta: TLabel;
    lbldospuncueaho: TLabel;
    pnlasoncta: TPanel;
    measoncta: TMaskEdit;
    btnbeneficiarios: TBitBtn;
    btncerrar: TBitBtn;
    btnreprogramar: TBitBtn;
//INICIO PRE_COVID_01
    pnlcci: TPanel;
    mepre1ctaahocci: TMaskEdit;
    ctacci: TMaskEdit;
    lblctaahocci: TLabel;
    lbldospuncci: TLabel;
    lblagegir: TLabel;
    lbldospunagegir: TLabel;
    dblcagegir: TwwDBLookupComboDlg;
    pnlagegir: TPanel;
    meagengir: TMaskEdit;
    gbcci: TGroupBox;
    lblCCI: TLabel;
    // Fin: PRE_201908_HPC
    procedure FormActivate(Sender: TObject);
    procedure rgCobAsoClick(Sender: TObject);
    procedure dblcforpagExit(Sender: TObject);
    procedure btnbeneficiariosClick(Sender: TObject);
    procedure dblcBancoChange(Sender: TObject);
    procedure dblcBancoExit(Sender: TObject);
    procedure dblcforpagChange(Sender: TObject);
    procedure btnreprogramarClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure ctacciExit(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
  private
    xmontorep: Double;
    xctaahocci: String;
//FIN PRE_COVID_01
    { Private declarations }
    Function verificaporcentaje: bool;
  public

    { Public declarations }
  end;

var
  Freprogdesembolso: TFreprogdesembolso;

implementation

uses PREDM, PRE219, Math, PRE241, PRE216;

{$R *.dfm}

procedure TFreprogdesembolso.FormActivate(Sender: TObject);
Var xSql: String;
begin

   xSql := 'SELECT TIPDESEID, TIPDESEDES, FLACOBPRE FROM CRE104 WHERE NVL(FLAVIGPRE, ''X'') = ''S'' AND TIPDESEID<>''18''  ORDER BY TIPDESEID';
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
   xSql := 'SELECT B.ROWID FILA, B.PVSAPENOM_BEN, C.BANCONOM, D.TIPDESEDES, B.PVSLSALDO PVSLMONTO, B.USUEXT, TO_DATE(B.FECEXT,''DD/MM/YYYY'') FECEXT'
   +' FROM PVS306 A, PVS307 B, TGE105 C, CRE104 D'
   +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.PVSLBENNR = B.PVSLBENNR'
   +' AND B.PVSLAGRID = ''FPG'' AND B.FLGVOUCHER = ''N'''
   +' AND NVL(B.PVSLSALDO,0) > 0 AND NVL(FLAEXT,''X'') = ''S'' AND B.CODREP IS NULL AND B.BANCOID = C.BANCOID'
   +' AND B.FORPAGOID = D.TIPDESEID';
   DM1.cdsDetLiq.Close;
   DM1.cdsDetLiq.DataRequest(xSql);
   DM1.cdsDetLiq.Open;
   xSql := 'SELECT FORPAGOID, BANCOID, AGENBCOID, ASONCTA, ASODNI FROM PVS301 WHERE ASOID = '
   +QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND PVSCOBASO = ''S''';
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   dblcforpag.Text := DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString;
   dblcBanco.Text  := DM1.cdsExpLiq.FieldByName('BANCOID').AsString;
   measoncta.Text  := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
   {
   xSql := 'SELECT ASOID, ASODNI, ASOAPENOMDNI, ASOAPEPATDNI, ASOAPEMATDNI, ASOAPECASDNI, ASONOMDNI, ASOTELF1,ASONCTA, ASODIR, AUTDESAPO, ASOCODMOD, UPROID, UPAGOID, USEID FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
   }
  DM1.Carga_cdsAsociado(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   gbtitdesext.Caption := 'Desembolsos extornados Liquidación Nº '+DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   gbtitnueben.Caption := 'Beneficiarios a incluir en la reprogramación de pago Liquidación Nº '+DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   xmontorep := 0;
   While Not DM1.cdsDetLiq.Eof Do
   Begin
      xmontorep := xmontorep + DM1.cdsDetLiq.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDetLiq.Next;
   End;
   DM1.cdsDetLiq.First;
   dbgdesext.Selected.Clear;
   dbgdesext.Selected.Add('PVSAPENOM_BEN'#9'42'#9'Apellidos y nombre(s)~del beneficiario'#9#9);
   dbgdesext.Selected.Add('BANCONOM'#9'20'#9'Banco de desembolso'#9#9);
   dbgdesext.Selected.Add('TIPDESEDES'#9'22'#9'Tipo de desembolso'#9#9);
   dbgdesext.Selected.Add('PVSLMONTO'#9'12'#9'Monto~extornado'#9#9);
   dbgdesext.Selected.Add('USUEXT'#9'12'#9'Usuario que~extorno'#9#9);
   dbgdesext.Selected.Add('FECEXT'#9'12'#9'Fecha de~extorno'#9#9);
   dbgdesext.ApplySelected;
   TNumericField(DM1.cdsDetLiq.FieldByName('PVSLMONTO')).DisplayFormat := '###,###,##0.00';
   dbgdesext.ColumnByName('TIPDESEDES').FooterValue := 'Monto a Reprogramar S/.';
   dbgdesext.ColumnByName('PVSLMONTO').FooterValue := FormatFloat('###,###.#0', xmontorep);

   rgCobAso.ItemIndex := 0;
   gbCobAso.Visible := True;
   btnbeneficiarios.Visible := False;
   If DM1.cdsDetCartas.Active = True Then DM1.cdsDetCartas.Close;
   xSql := 'SELECT A.ASOID, A.PVSLBENNR, A.PVSLNVOU, A.TIPBEN, A.TIPRELBEN, B.PARENDES, A.APEPATBEN, A.APEMATBEN, A.APECASBEN, A.NOMBEN,A.COBRATUT,'
   +' TRIM(A.APEPATBEN)||'' ''||TRIM(A.APEMATBEN)||'' ''||TRIM(A.APECASBEN)||'' ''||TRIM(A.NOMBEN) APENOMBEN, A.TIPDOCIDEBEN, A.DOCIDEBEN, A.FECNACBEN, A.SEXBEN,'
   +' A.PORBEN, A.FORPAGOID, C.TIPDESEDES, A.BANCOID, D.BANCONOM, A.AGENBCOID, A.DIRBEN, A.ZIPIDBEN, A.TELFIJBEN, A.TELMOVBEN, A.OTRTIPRELBEN, A.EMAILBEN,'
   +' A.APEPATTUTBEN, A.APEMATTUTBEN, A.NOMTUTBEN, A.TIPDOCIDETUT, A.DOCIDETUT, A.USUREG, A.FECREG, A.USUMOD, A.FECMOD, A.CTAAHO_BCP, A.APECASTUTBEN, A.CTAAHO'
   +' FROM PRE_REP_DES_MOV A, TGE149 B, CRE104 C, TGE105 D'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
   +' AND A.PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.TIPRELBEN = B.PARENID(+) AND A.FORPAGOID = C.TIPDESEID(+) AND A.BANCOID = D.BANCOID(+)';
   DM1.cdsDetCartas.Close;
   DM1.cdsDetCartas.DataRequest(xSql);
   DM1.cdsDetCartas.Open;

   If DM1.cdsDetCartas.RecordCount > 0 Then
      rgCobAso.ItemIndex := 1
   Else
      rgCobAso.ItemIndex := 0;

   dbgbenrep.Selected.Clear;
   dbgbenrep.Selected.Add('APENOMBEN'#9'42'#9'Apellidos y nombre(s)~del beneficiario'#9#9);
   dbgbenrep.Selected.Add('PARENDES'#9'22'#9'Parentesco'#9#9);
   dbgbenrep.Selected.Add('BANCONOM'#9'22'#9'Banco de~desembolso'#9#9);
   dbgbenrep.Selected.Add('TIPDESEDES'#9'22'#9'Forma de~desembolso'#9#9);
   dbgbenrep.Selected.Add('PORBEN'#9'22'#9'Porcentaje'#9#9);
   dbgbenrep.ApplySelected;

end;

procedure TFreprogdesembolso.rgCobAsoClick(Sender: TObject);
Var xSql:String;
begin
   If rgCobAso.ItemIndex = 0 Then
   Begin
      If DM1.cdsDetCartas.RecordCount > 0 Then
      Begin
         MessageDlg('Existe información ingresada de beneficiarios'+#13+'En el caso de elegir que cobra el asociado,'+#13+'esta información será borrada.', mtInformation, [mbOk], 0);
         If MessageDlg('Seguro de cambiar ¿Quién cobrará la liquidación?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
         Begin
            xSql := 'DELETE FROM PRE_REP_DES_MOV WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
      End;
      gbCobAso.Visible := True;
      btnbeneficiarios.Visible := False;
   End
   Else
   Begin
      gbCobAso.Visible  := False;
      btnbeneficiarios.Visible := True;
      dblcforpag.Text   := '';
      meforpagodes.Text := '';
      dblcBanco.Text    := '';
      mebancodes.Text   := '';
      measoncta.Text    := '';
   End;
end;

procedure TFreprogdesembolso.dblcforpagExit(Sender: TObject);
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
         meAsoncta.Text := '';
         dblcBanco.Text := '03';
         // Inicio: PRE_202211_HPC
         // Se pone en invisible etiquetas que no deben ser visualizadas en esta opción.
         lblctaahocci.Visible := False;
         lbldospuncci.Visible := False;
         pnlcci.Visible := False;
         gbcci.Visible := False;
         // Fin: PRE_202211_HPC
      End;
      If (dblcforpag.Text = '19') Or (dblcforpag.Text = '18') Then
      Begin
         If dblcforpag.Text = '19' Then dblcBanco.Text := '15'
         Else dblcBanco.Text := '04';
         lblasoncta.Visible := True;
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
         // Inicio: PRE_202211_HPC: Se modifica longitud maxima de campo de CII banco de la nación.
         ctacci.MaxLength     := 17;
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
      // PRE_202207_HPC Se añade forma de pago "Transferencia BCP"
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
      MessageDlg('Forma de pago no válido', mtInformation, [mbOk], 0);
      dblcforpag.Text := '';
      Exit;
   End;
end;

function TFreprogdesembolso.verificaporcentaje: bool;
Var xSql:String;
begin
   xSql := 'SELECT SUM(NVL(PORBEN,0)) PORBEN FROM PRE_REP_DES_MOV WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('PORBEN').AsFloat = 100 Then
      Result := True
   Else
      Result := False;
end;

procedure TFreprogdesembolso.btnbeneficiariosClick(Sender: TObject);
begin
   Try
      Fbeneficiarios := TFbeneficiarios.Create(self);
      Fbeneficiarios.Showmodal;
   Finally
      Fbeneficiarios.Free;
   End;
end;


procedure TFreprogdesembolso.dblcBancoChange(Sender: TObject);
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
End;
procedure TFreprogdesembolso.dblcBancoExit(Sender: TObject);
var xSql:String;
begin
  If Trim(dblcBanco.Text) <> '' Then
  Begin
    xSql := 'SELECT BANCOID FROM TGE105 WHERE BANCOID = '+QuotedStr(dblcBanco.Text);
    If DM1.verificaexiste(xSql) = False Then
    Begin
      MessageDlg('Código de banco no valido', mtInformation, [mbOk], 0);
      dblcBanco.Text := '';
      dblcBanco.SetFocus;
      Exit;
    End;
  End;
end;

procedure TFreprogdesembolso.dblcforpagChange(Sender: TObject);
begin
   If DM1.cdsFPago.Locate('TIPDESEID', dblcforpag.Text, []) Then
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
end;

procedure TFreprogdesembolso.btnreprogramarClick(Sender: TObject);
// Inicio: PRE_202302_HPC
// Se añade variable xCtaAhoBN
// var xCtaAhoBCP, texto, xSql, xApeNom:String;
var xCtaAhoBN, xCtaAhoBCP, texto, xSql, xApeNom:String;
// Fin: PRE_202302_HPC
    montoCob, xMonPag: Double;
    item: Integer;
    xVoucher:String;
    xValor:Double;
    xPVSAPEPAT_BEN,xPVSAPEMAT_BEN,xPVSAPENOM_BEN,xPVSDIRECC_BEN,xDNICOB,xCOBRATUT,xDOCIDETUT : String;
    xCodRep:String;
begin
   DM1.cdsForPag.EmptyDataSet;
   If rgCobAso.ItemIndex = 1 Then
   Begin
      If Not verificaporcentaje Then
      Begin
         MessageDlg('El total porcentaje de los beneficiario debe ser 100%', mtInformation, [mbOK], 0);
         Exit;
      End;
   End;
   MessageDlg('Se va a proceder a realizar la reprogramación del monto extornado.', mtInformation, [mbOK], 0);
   If MessageDlg('¿ Está seguro de realizar la reprogramación del monto extornado ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      If rgCobAso.ItemIndex = 0 Then  //COBRA ASOCIADO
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
         If dblcforpag.Text = '01' Then
            texto := '* CHEQUE DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '11' Then
            texto := '* LIBRETA DE AHORRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '16' Then
            texto := '* CHEQUE DE GERENCIA DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '19' Then
            texto := '* DEPOSITO EN CUENTA DEL - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text);
         If dblcforpag.Text = '20' Then
           texto := '* TRANSFERENCIA INTERBANCARIA - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)+' Nº '+lblCCI.Caption
         Else lblCCI.Caption:= '';
         If dblcforpag.Text = '22' Then
           texto := '* TRANSFERENCIA A CUENTA BCP - DNI Nº : '+DM1.cdsAsociado.FieldByName('ASODNI').AsString+' // Cuenta BCP Nº : '+xCtaAhoBCP;
         DM1.cdsForPag.Append;
         DM1.cdsForPag.FieldByName('DESC').AsString       := texto;
         DM1.cdsForPag.FieldByName('FORPAGID').AsString   := dblcforpag.Text;
         DM1.cdsForPag.FieldByName('BANCOID').AsString    := dblcBanco.Text;
         DM1.cdsForPag.FieldByName('PVSLNCTA').AsString   := xCtaAhoBN;
         DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := xCtaAhoBCP;
         DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString  := lblCCI.Caption;
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString := DM1.cdsAsociado.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('MOVCOB').AsString := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
         DM1.cdsForPag.FieldByName('TELMOVCOB').AsString  := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
         DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString := DM1.cdsAsociado.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
         DM1.cdsForPag.Post;
         DM1.cdsForPag.Append;
         DM1.cdsForPag.FieldByName('DESC').AsString := '  A : ' + DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('DESC').AsString := DM1.cdsForPag.FieldByName('DESC').AsString + ' [D.N.I. : ' + DM1.cdsAsociado.FieldByName('ASODNI').AsString + ']';
         If xmontorep < 0 Then
            xmontorep := 0;
         DM1.cdsForPag.FieldByName('MONTO').AsCurrency    := xmontorep;
         DM1.cdsForPag.FieldByName('PORCENTAJE').AsFloat  := 100;
         DM1.cdsForPag.FieldByName('FORPAGID').AsString   := dblcforpag.Text;
         DM1.cdsForPag.FieldByName('BANCOID').AsString    := dblcBanco.Text;
         DM1.cdsForPag.FieldByName('PVSLNCTA').AsString   := xCtaAhoBN;
         DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := xCtaAhoBCP;
         DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString  := lblCCI.Caption;
         DM1.cdsForPag.FieldByName('DNICOB').AsString    := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.FieldByName('APEPATCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('APEMATCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('APECASCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('NOMCOB').AsString := DM1.cdsAsociado.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('APENOMCOB').AsString := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('MOVCOB').AsString := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
         DM1.cdsForPag.FieldByName('TELMOVCOB').AsString  := DM1.cdsAsociado.FieldByName('ASOTELF1').AsString;
         DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsAsociado.FieldByName('ASODNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPEPATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPEMATDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPECASDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString := DM1.cdsAsociado.FieldByName('ASONOMDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString;
         DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString := DM1.cdsAsociado.FieldByName('ASODIR').AsString;
         DM1.cdsForPag.Post;
      End;
      If rgCobAso.ItemIndex = 1 Then // No cobra el asociado
      Begin
         DM1.cdsDetCartas.First;
         DM1.cdsForPag.EmptyDataSet;
         While Not  DM1.cdsDetCartas.Eof Do
         Begin
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '01' Then
               texto := '* CHEQUE DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString);
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '05' Then
               texto := '* GIRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString)
                   + ' A LA CIUDAD DE ' + DM1.DevuelveValor('COB102', 'AGENBCODES', 'AGENBCOID', DM1.cdsDetCartas.FieldByName('AGENBCOID').AsString) + '-'
                   + DM1.DevuelveValor('TGE158', 'DPTODES', 'DPTOID', DM1.DevuelveValor('COB102', 'DPTOID', 'AGENBCOID', DM1.cdsDetCartas.FieldByName('AGENBCOID').AsString));
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '11' Then
               texto := '* LIBRETA DE AHORRO DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString);
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '06' Then
               texto := '* ABONO EN CUENTA DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString);
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '16' Then
               texto := '* CHEQUE DE GERENCIA DEL ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString);
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '19' Then
               texto := '* DEPOSITO EN CUENTA - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString);
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '20' Then
               texto := '* TRANSFERENCIA INTERBANCARIA - ' + DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', dblcBanco.Text)+' Nº '+DM1.cdsDetCartas.FieldByName('CTAAHOCCI').AsString;
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '22' Then
            Begin
               texto := '* TRANSFERENCIA EN CUENTA Nº '+DM1.cdsDetCartas.FieldByName('CTAAHO_BCP').AsString+' DEL '+DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsDetCartas.FieldByName('BANCOID').AsString);
            End;
            montoCob := xmontorep * DM1.cdsDetCartas.FieldByName('PORBEN').AsFloat/100;
            DM1.cdsForPag.Append;
            DM1.cdsForPag.FieldByName('DESC').AsString       := texto;
            DM1.cdsForPag.FieldByName('FORPAGID').AsString   := DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString;
            DM1.cdsForPag.FieldByName('BANCOID').AsString    := DM1.cdsDetCartas.FieldByName('BANCOID').AsString;
            DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := DM1.cdsDetCartas.FieldByName('CTAAHO_BCP').AsString;
            DM1.cdsForPag.FieldByName('AGENBCOID').AsString  := DM1.cdsDetCartas.FieldByName('AGENBCOID').AsString;
            // dato del beneficiario
            DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsDetCartas.FieldByName('DOCIDEBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString := DM1.cdsDetCartas.FieldByName('DIRBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := DM1.cdsDetCartas.FieldByName('APECASBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString     := DM1.cdsDetCartas.FieldByName('NOMBEN').AsString;
            xApeNom := '';
            If Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString);
            DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString := xApeNom;
            If DM1.cdsDetCartas.FieldByName('COBRATUT').AsString='S' Then
            Begin
               DM1.cdsForPag.FieldByName('APEPATCOB').AsString  := DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString;
               DM1.cdsForPag.FieldByName('APEMATCOB').AsString  := DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString;
               DM1.cdsForPag.FieldByName('APECASCOB').AsString  := DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString;
               DM1.cdsForPag.FieldByName('NOMCOB').AsString     := DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString;
               xApeNom := '';
               If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString);
               DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xApeNom;
               DM1.cdsForPag.FieldByName('DNICOB').AsString     := DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString;
               DM1.cdsForPag.FieldByName('CODRELCOB').AsString  := '16';
            End
            Else
            Begin
               DM1.cdsForPag.FieldByName('APEPATCOB').AsString := DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString;
               DM1.cdsForPag.FieldByName('APEMATCOB').AsString := DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString;
               DM1.cdsForPag.FieldByName('APECASCOB').AsString := DM1.cdsDetCartas.FieldByName('APECASBEN').AsString;
               DM1.cdsForPag.FieldByName('NOMCOB').AsString    := DM1.cdsDetCartas.FieldByName('NOMBEN').AsString;
               xApeNom := '';
               If Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString);
               DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xApeNom;
               DM1.cdsForPag.FieldByName('DNICOB').AsString     := DM1.cdsDetCartas.FieldByName('DOCIDEBEN').AsString;
               DM1.cdsForPag.FieldByName('CODRELCOB').AsString := DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString;
            End;
            DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString := DM1.cdsDetCartas.FieldByName('DIRBEN').AsString;
            DM1.cdsForPag.FieldByName('CODZIPCOB').AsString :=  DM1.cdsDetCartas.FieldByName('ZIPIDBEN').AsString;
            DM1.cdsForPag.FieldByName('TELFIJCOB').AsString :=  DM1.cdsDetCartas.FieldByName('TELFIJBEN').AsString;
            DM1.cdsForPag.FieldByName('TELMOVCOB').AsString :=  DM1.cdsDetCartas.FieldByName('TELMOVBEN').AsString;
            DM1.cdsForPag.FieldByName('EMAILCOB').AsString  := DM1.cdsDetCartas.FieldByName('EMAILBEN').AsString;
            DM1.cdsForPag.FieldByName('COBRATUT').AsString  := DM1.cdsDetCartas.FieldByName('COBRATUT').AsString;
            DM1.cdsForPag.FieldByName('TELMOVCOB').AsString  := DM1.cdsDetCartas.FieldByName('TELMOVBEN').AsString;
            DM1.cdsForPag.FieldByName('MOVCOB').AsString  := DM1.cdsDetCartas.FieldByName('TELMOVBEN').AsString;
            xApeNom := '';
            If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString);
            DM1.cdsForPag.FieldByName('APENOMTUT').AsString := xApeNom;
            DM1.cdsForPag.FieldByName('APEPATTUT').AsString := DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('APEMATTUT').AsString := DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('APECASTUT').AsString := DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('NOMTUT').AsString := DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('DOCIDETUT').AsString := DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString;
            DM1.cdsForPag.Post;
            // Fila 2
           // Quien cobra
           If DM1.cdsDetCartas.FieldByName('COBRATUT').AsString = 'S' Then
           Begin
              xApeNom := '';
              If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString);
                 texto := '  A : ' + xApeNom;
              If DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString <> '' Then
                 texto := texto + ' [DNI.: ' + DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString+']';
              texto := texto + ' MENOR:['+FloatToStrF(DM1.cdsDetCartas.FieldByName('PORBEN').AsFloat, ffNumber, 5, 2)+'%]';
              xApeNom := '';
              If Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString);
              texto := texto + ' ['+xApeNom+']';
           End
           Else
           Begin
              xApeNom := '';
              If Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString);
              texto := '  A : ' + xApeNom;
              If DM1.cdsDetCartas.FieldByName('DOCIDEBEN').AsString <> '' Then
                 texto := texto + ' [DNI.: ' + DM1.cdsDetCartas.FieldByName('DOCIDEBEN').AsString+']';
              If DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString = '16' Then
                     texto := texto + ' ['+DM1.cdsDetCartas.FieldByName('OTRTIPRELBEN').AsString
                  Else
                     texto := texto + ' ['+DM1.DevuelveValor('TGE149', 'PARENABR', 'PARENID', DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString);
              If (DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString = '02') Or (DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString = '15') Or (DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString = '16') Then
                 If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then
                    texto := texto + ' MENOR]'
                 Else
                    texto := texto + ' MAYOR]';
              texto := texto + ' ['+FloatToStrF(DM1.cdsDetCartas.FieldByName('PORBEN').AsFloat, ffNumber, 5, 2)+'%]';
           End;
           DM1.cdsForPag.Append;
           DM1.cdsForPag.FieldByName('DESC').AsString := texto;
           If montoCob < 0 Then montoCob := 0;
           DM1.cdsForPag.FieldByName('MONTO').AsFloat := montoCob;
           DM1.cdsForPag.FieldByName('PORCENTAJE').AsString := DM1.cdsDetCartas.FieldByName('PORBEN').AsString;
           DM1.cdsForPag.FieldByName('FORPAGID').AsString := DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString;
           DM1.cdsForPag.FieldByName('BANCOID').AsString := DM1.cdsDetCartas.FieldByName('BANCOID').AsString;
           // PRE_202401_HPC: Se guarda cuenta CCI.
           DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString := DM1.cdsDetCartas.FieldByName('CTAAHOCCI').AsString;
           DM1.cdsForPag.FieldByName('AGENBCOID').AsString := DM1.cdsDetCartas.FieldByName('AGENBCOID').AsString;
           DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString := DM1.cdsDetCartas.FieldByName('CTAAHO_BCP').AsString;
           DM1.cdsForPag.FieldByName('PVSLNCTA').AsString := DM1.cdsDetCartas.FieldByName('CTAAHO').AsString;
           DM1.cdsForPag.FieldByName('COBRATUT').AsString  := DM1.cdsDetCartas.FieldByName('COBRATUT').AsString;

            DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString := DM1.cdsDetCartas.FieldByName('DOCIDEBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSDIRECC_BEN').AsString := DM1.cdsDetCartas.FieldByName('DIRBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSAPEPAT_BEN').AsString := DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSAPEMAT_BEN').AsString := DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSAPECAS_BEN').AsString := DM1.cdsDetCartas.FieldByName('APECASBEN').AsString;
            DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString     := DM1.cdsDetCartas.FieldByName('NOMBEN').AsString;
            If  DM1.cdsDetCartas.FieldByName('COBRATUT').AsString ='S' Then
            Begin
               DM1.cdsForPag.FieldByName('APEPATCOB').AsString  := DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString;
               DM1.cdsForPag.FieldByName('APEMATCOB').AsString  := DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString;
               DM1.cdsForPag.FieldByName('APECASCOB').AsString  := DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString;
               DM1.cdsForPag.FieldByName('NOMCOB').AsString     := DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString;
               xApeNom := '';
               If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString);
               DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xApeNom;
               DM1.cdsForPag.FieldByName('DNICOB').AsString     := DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString;
               DM1.cdsForPag.FieldByName('CODRELCOB').AsString  := '16';
            End
            Else
            Begin
               DM1.cdsForPag.FieldByName('APEPATCOB').AsString := DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString;
               DM1.cdsForPag.FieldByName('APEMATCOB').AsString := DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString;
               DM1.cdsForPag.FieldByName('APECASCOB').AsString := DM1.cdsDetCartas.FieldByName('APECASBEN').AsString;
               DM1.cdsForPag.FieldByName('NOMCOB').AsString    := DM1.cdsDetCartas.FieldByName('NOMBEN').AsString;
               xApeNom := '';
               If Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASBEN').AsString);
               If Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMBEN').AsString);
               DM1.cdsForPag.FieldByName('APENOMCOB').AsString := xApeNom;
               DM1.cdsForPag.FieldByName('DNICOB').AsString     := DM1.cdsDetCartas.FieldByName('DOCIDEBEN').AsString;
               DM1.cdsForPag.FieldByName('CODRELCOB').AsString := DM1.cdsDetCartas.FieldByName('TIPRELBEN').AsString;
            End;
            xApeNom := '';
            If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString);
            If Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString);
            DM1.cdsForPag.FieldByName('APENOMTUT').AsString := xApeNom;
            DM1.cdsForPag.FieldByName('APEPATTUT').AsString := DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('APEMATTUT').AsString := DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('APECASTUT').AsString := DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('NOMTUT').AsString := DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString;
            DM1.cdsForPag.FieldByName('DOCIDETUT').AsString := DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString;
            If DM1.cdsDetCartas.FieldByName('FORPAGOID').AsString = '11' Then
            Begin
              xApeNom := '';
              If Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + Trim(DM1.cdsDetCartas.FieldByName('APEPATTUTBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APEMATTUTBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('APECASTUTBEN').AsString);
              If Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString) <> '' Then xApeNom := xApeNom + ' '+Trim(DM1.cdsDetCartas.FieldByName('NOMTUTBEN').AsString);
              DM1.cdsForPag.FieldByName('APENOMTUT').AsString := xApeNom;
              DM1.cdsForPag.FieldByName('DOCIDETUT').AsString := DM1.cdsDetCartas.FieldByName('DOCIDETUT').AsString;
              DM1.cdsForPag.FieldByName('FECNACMEN').AsString := DM1.cdsDetCartas.FieldByName('FECNACBEN').AsString;
            End;
            DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString := DM1.cdsDetCartas.FieldByName('DIRBEN').AsString;
            DM1.cdsForPag.FieldByName('CODZIPCOB').AsString :=  DM1.cdsDetCartas.FieldByName('ZIPIDBEN').AsString;
            DM1.cdsForPag.FieldByName('TELFIJCOB').AsString :=  DM1.cdsDetCartas.FieldByName('TELFIJBEN').AsString;
            DM1.cdsForPag.FieldByName('TELMOVCOB').AsString :=  DM1.cdsDetCartas.FieldByName('TELMOVBEN').AsString;
            DM1.cdsForPag.FieldByName('EMAILCOB').AsString := DM1.cdsDetCartas.FieldByName('EMAILBEN').AsString;
            DM1.cdsForPag.Post;
            DM1.cdsDetCartas.Next;
         End;
      End;  //FIN NO COBRA ASOCIADO

      // Guardando en la base de datos
      xSql := 'SELECT MAX(PVSLSEC) ITEMINICIAL  FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      item := DM1.cdsQry.FieldByName('ITEMINICIAL').AsInteger;

      // Se recupera codigo de reprogramación. Se amarra al registro extornado con el o los nuevo(s) registros reprogramados
      xSql := 'SELECT MAX(PVSLBENNR)||LPAD(MAX(NVL(SUBSTR(CODREP,12,2),0)+1),2,''0'') CODREP FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xCodRep := DM1.cdsQry.FieldByName('CODREP').AsString;

      DM1.cdsForPag.First;
      While Not DM1.cdsForPag.Eof Do
      Begin

         xPVSAPEPAT_BEN := '';
         xPVSAPEMAT_BEN := '';
         xPVSAPENOM_BEN := '';
         xPVSDIRECC_BEN := '';
         xDNICOB        := '';
         xCOBRATUT      := '';
         xDOCIDETUT     := DM1.cdsForPag.FieldByName('DOCIDETUT').AsString;
         If DM1.cdsForPag.FieldByName('COBRATUT').AsString='S' Then
         Begin
            xSql:= 'SELECT ASOID,FAMAPEPAT,FAMAPEMAT,FAMNOMBRE,FAMNUMDOC,FAMDIRECC,TUTNUMDOC FROM DB2ADMIN.APO203'
                  +' WHERE ASOID = '''+DM1.cdsAsociado.FieldByName('ASOID').AsString+''''
                  +' AND FAMNUMDOC='''+DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString+''''
                  +' AND NVL(ANULADO,''N'')<>''S''';
            DM1.cdsTRelacion.Close;
            DM1.cdsTRelacion.DataRequest(xSql);
            DM1.cdsTRelacion.Open;
            xPVSAPEPAT_BEN := DM1.cdsTRelacion.FieldByName('FAMAPEPAT').AsString;
            xPVSAPEMAT_BEN := DM1.cdsTRelacion.FieldByName('FAMAPEMAT').AsString;
            xPVSAPENOM_BEN := DM1.cdsTRelacion.FieldByName('FAMNOMBRE').AsString;
            xPVSDIRECC_BEN := DM1.cdsTRelacion.FieldByName('FAMDIRECC').AsString;
            xDNICOB        := DM1.cdsTRelacion.FieldByName('TUTNUMDOC').AsString;
            xDOCIDETUT     := DM1.cdsTRelacion.FieldByName('TUTNUMDOC').AsString;
            xCOBRATUT      :='S';
         End;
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
            + ' COBRATUT, DOCIDETUT, FECNACMEN, PORDES, APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB,'
            + ' DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, APECASCOB, EMAILCOB,CTAAHOCCI, FLAREP, USUREP, FECREP, CTAAHO_BCP, DNICOB, APENOMCOB)'
            + ' VALUES (' + QuotedStr('02') + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
            + ',' + QuotedStr('FPG') + ',' + IntToStr(item) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString) + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
            + ',' + QuotedStr(DM1.wUsuario) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, ' + QuotedStr(xVoucher) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FORPAGID').AsString)
            + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
            + ',' + QuotedStr('S') + ',' + QuotedStr(DM1.cdsForPag.FieldByName('AGENBCOID').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLNCTA').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMTUT').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('COBRATUT').AsString)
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
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString)
            + ',' + QuotedStr('S')
            + ',' + QuotedStr(DM1.wUsuario)
            + ', SYSDATE'
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DNICOB').AsString)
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
            + ' APEPATTUT, APEMATTUT, NOMTUT, APEPATCOB, APEMATCOB, NOMCOB, CODRELCOB, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, APECASCOB, EMAILCOB, FLAREP, USUREP, FECREP,CTAAHOCCI,'
            + ' COBRATUT,PVSAPEPAT_BEN, PVSAPEMAT_BEN, PVSAPENOM_BEN, PVSDIRECC_BEN, DNICOB, CTAAHO_BCP, APENOMCOB, CODREP)'
            + ' VALUES (' + QuotedStr('02')
            + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
            + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
            + ',' + QuotedStr('FPG') + ',' + IntToStr(item)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DESC').AsString)
            + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
            + ',' + QuotedStr(DM1.wUsuario) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''), SYSDATE, ' + QuotedStr(xVoucher)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('FORPAGID').AsString)
            + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSNOMBRE').AsString)
            + ',' + QuotedStr('N')
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('AGENBCOID').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLNCTA').AsString)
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
            + ',' + QuotedStr('S')
            + ',' + QuotedStr(DM1.wUsuario)
            + ', SYSDATE '
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHOCCI').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('COBRATUT').AsString)
            + ',' + QuotedStr(xPVSAPEPAT_BEN)
            + ',' + QuotedStr(xPVSAPEMAT_BEN)
            + ',' + QuotedStr(xPVSAPENOM_BEN)
            + ',' + QuotedStr(xPVSDIRECC_BEN)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('DNICOB').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('CTAAHO_BCP').AsString)
            + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APENOMCOB').AsString)
            + ',' + QuotedStr(xCodRep)
            + ')';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);

            If (DM1.cdsForPag.FieldByName('BANCOID').AsString = '03') And (DM1.cdsForPag.FieldByName('FORPAGID').AsString = '11') Then
            Begin
               xSql := 'INSERT INTO PVS308(ASOID, PVSLTIPBE, PVSLBENNR, DSGTREL, DSGAPEPAT, DSGAPEMAT, DSGNOMBR, DSGPORC, DSGMTOORI, DSGMTOLOC,'
               +' FLGENTLIB, FLGLIB, PVSEXPNRO, USUARIO, FREG, HREG, DSGFECPAGO, DSGTDNI, DSGTAPENOM, DSGTAPEPAT, DSGTAPEMAT, DSGTNOMBR, FECNACMEN,'
               +' DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB, DSGDNI, BANCOID)'
               +' VALUES ('+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
               +','+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString)
               +','+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
               +','+QuotedStr('02')
               + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEPATCOB').AsString)
               + ',' + QuotedStr(DM1.cdsForPag.FieldByName('APEMATCOB').AsString)
               + ',' + QuotedStr(DM1.cdsForPag.FieldByName('NOMCOB').AsString)
               + ',' + FloatToStr(xValor)
               + ',' + DM1.cdsForPag.FieldByName('MONTO').AsString
               + ',' + DM1.cdsForPag.FieldByName('MONTO').AsString
               + ',' + QuotedStr('N')
               + ',' + QuotedStr('S')
               +','+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString)
               + ',' + QuotedStr(DM1.wUsuario)
               + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY'')'
               +', SYSDATE'
               +', TO_CHAR(SYSDATE, ''DD/MM/YYYY'')'
               +','+QuotedStr(DM1.cdsForPag.FieldByName('DOCIDETUT').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('APENOMTUT').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('APEPATTUT').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('APEMATTUT').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('NOMTUT').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('FECNACMEN').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('DIRDOMCOB').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('CODZIPCOB').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('TELFIJCOB').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('TELMOVCOB').AsString)
               // Inicio: PRE_201911_HPC
               // Se añade la grabación de codigo de banco en la tabla de libretas de ahorros
               +','+QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString)
               +','+QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString)
               +')';
               // Fin: PRE_201911_HPC
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            End;

            If (DM1.cdsForPag.FieldByName('MONTO').AsFloat > 0) And (DM1.cdsForPag.FieldByName('FORPAGID').AsString = '01') Then
            Begin
               xSql := 'INSERT INTO PVS_CHE_GEN_CAB(ASOID, PVSLBENNR, APENOMBEN, DOCIDEBEN, MONCHE, ESTCHE, PORDES, PVSNVOU, PVSLTIPBE, PVSLFECBE, BANCOID)'
               + ' VALUES (' + QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString) + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString) + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSAPENOM_BEN').AsString)
               + ',' + QuotedStr(DM1.cdsForPag.FieldByName('PVSLDNIBEN').AsString) + ',' + FloatToStr(DM1.cdsForPag.FieldByName('MONTO').AsFloat) + ',' + QuotedStr('01') + ',' + FloatToStr(xValor)
               + ',' + QuotedStr(DM1.numeroVoucher) + ',' + QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString) + ', TO_CHAR(SYSDATE, ''DD/MM/YYYY''),' + QuotedStr(DM1.cdsForPag.FieldByName('BANCOID').AsString) + ')';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            End;
            DM1.cdsForPag.Next;
      End;

      // Inicio: PRE_202211_HPC
      // 1. Se guarda en la variable xMonPag el monto a desembolsar de la liquidación.
      // 2. Se actualiza el campo MONPAG en la cabecera de la liquidación.
      xSql := 'SELECT SUM(NVL(PVSLMONTO,0)) PVSLMONTO FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xMonPag := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      xSql := 'UPDATE PVS306 SET MONPAG = '+FloatToStr(xMonPag)+', DIFERIDO = ''S'', FECDIFLIQ = TO_DATE(SYSDATE,''DD/MM/YYYY'') WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      // Fin: PRE_202211_HPC

      // Se marca el registro extornado con codigo de reprogramación.
      DM1.cdsDetLiq.First;
      While Not DM1.cdsDetLiq.Eof Do
      Begin
         xSql := 'UPDATE DB2ADMIN.PVS307 SET CODREP = '+QuotedStr(xCodRep)+' WHERE ROWID = '+QuotedStr(DM1.cdsDetLiq.FieldByName('FILA').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         DM1.cdsDetLiq.Next;
      End;

      FExtRepDes.actualizagrid;
      MessageDlg('Proceso de reprogramación ha concluido.', mtInformation, [mbOK], 0);
     btncerrar.OnClick(btncerrar);
   End;
end;

procedure TFreprogdesembolso.btncerrarClick(Sender: TObject);
begin
   Close;
end;

//INICIO PRE_COVID_01
procedure TFreprogdesembolso.ctacciExit(Sender: TObject);
VAR xSql, xAsoCta: STRING;
begin
   // Inicio: PRE_202211_HPC: Se modifica procedimiento para la validación de CCI.
   // If Length(Trim(ctacci.Text)) > 10 Then
   // Begin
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
   If Length(trim(lblCCI.Caption)) <> 20 Then
   Begin
      ShowMessage('La cuenta CCI debe tener 20 caracteres numéricos, verifique.' );
      ctacci.Text:='';
      exit;
   End;
   gbcci.Visible := True;
   lblCCI.Visible:= True;
   // Fin: PRE_202211_HPC
end;

procedure TFreprogdesembolso.ctacciKeyPress(Sender: TObject;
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
//FIN PRE_COVID_01


end.
