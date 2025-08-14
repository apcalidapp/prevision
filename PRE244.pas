// Inicio Uso Estándares : 01/08/2011                                                                                                                       
// Unidad                : PRE244.pas
// Formulario            : FReliquidacionBeneficios
// Fecha de Creación     : 15/12/1993
// Autor                 : Área de Desarrollo de Sistemas
// Objetivo              : Liquidación de Beneficios
// Actualizaciones:
// HPC_201609_PRE : Se controla los registos que van a contabizar el total de la cuenta individual.
// HPC_201703_PRE : Se Modifica procedimiento de calculo de nivelaciones y/o devoluciones 
// HPC_201805_PRE : Se añade el signo de pregunta a una expresión.
// PRE_201908_HPC : Se homologa la forma de pago con la existente en expediente de beneficios
// PRE_202003_HPC : Se adiciona check para cambio de Resolución de Nombramiento en la reliquidación
// PRE_202106_HPC : Se adicionó filtro de ANULADO para familiares
// PRE_202201_HPC : Se adiciona CCI y columna de fecha de fallecimiento
// PRE_202207_HPC : Se añade forma de pago 22, Transferencias en cuenta BCP.
// PRE_202401_HPC : Se corrige error de expediente duplicado en grid.
unit PRE244;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, wwdbdatetimepicker, Mask, ExtCtrls, wwdblook,
  Grids, Wwdbigrd, Wwdbgrid, Wwdbdlg;

type
  TFReliquidacionBeneficios = class(TForm)
    btncerrarreliquidacion: TBitBtn;
    pnlliqant: TPanel;
    btngenerareliquidacion: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Panel3: TPanel;
    menumeroliquidacion: TMaskEdit;
    Panel4: TPanel;
    measoapenomdni: TMaskEdit;
    Label6: TLabel;
    Panel5: TPanel;
    mefechaliquidacion: TMaskEdit;
    Label7: TLabel;
    Panel6: TPanel;
    metipoliquidacion: TMaskEdit;
    Label8: TLabel;
    Panel7: TPanel;
    medocumentoidentidad: TMaskEdit;
    Label9: TLabel;
    Panel9: TPanel;
    menumeronombramiento: TMaskEdit;
    Label10: TLabel;
    Panel10: TPanel;
    mefechanombramiento: TMaskEdit;
    Label11: TLabel;
    Panel11: TPanel;
    menumerocese: TMaskEdit;
    Label12: TLabel;
    Panel12: TPanel;
    mefechacese: TMaskEdit;
    Label13: TLabel;
    // Inicio: PRE_201908_HPC
    // Se crean nuevas variables y se eliminan las no usadas
    dbgDetCalBenRel: TwwDBGrid;
    GroupBox1: TGroupBox;
    rgCobAso: TRadioGroup;
    gbforpag: TGroupBox;
    lblforpag: TLabel;
    lblbanco: TLabel;
    lblagegir: TLabel;
    lblasoncta: TLabel;
    lbldospuncueaho: TLabel;
    lbldospunagegir: TLabel;
    lbldospunbanco: TLabel;
    lbldospunforpag: TLabel;
    lblctaahocci: TLabel;
    lbldospuncci: TLabel;
    dblcagegir: TwwDBLookupComboDlg;
    pnlforpag: TPanel;
    meforpagodes: TMaskEdit;
    pnlbanco: TPanel;
    mebancodes: TMaskEdit;
    pnlagegir: TPanel;
    meagengir: TMaskEdit;
    pnlasoncta: TPanel;
    meAsoncta: TMaskEdit;
    pnlcci: TPanel;
    mepre1ctaahocci: TMaskEdit;
    ctacci: TMaskEdit;
    GroupBox2: TGroupBox;
    pnlresoluciones: TPanel;
    Label18: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    menumresnom: TMaskEdit;
    menumresces: TMaskEdit;
    dbdtpfecnom: TwwDBDateTimePicker;
    dbdtpfecces: TwwDBDateTimePicker;
    dblcdBanco: TwwDBLookupComboDlg;
    dblcdforpag: TwwDBLookupComboDlg;
//Inicio PRE_202003_HPC
    chkResNom: TCheckBox;
//Final PRE_202003_HPC
    // Fin: PRE_201908_HPC

    procedure btncerrarreliquidacionClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btngenerareliquidacionClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure rgCobAsoClick(Sender: TObject);

    // Inicio: PRE_201908_HPC
    // Nuevos procedimientos para el control de ingreso de datos
    // procedure dblcforpagChange(Sender: TObject);
    // procedure dblcforpagExit(Sender: TObject);
    // procedure dblcBancoChange(Sender: TObject);
    // procedure dblcagegir1Change(Sender: TObject);
    // procedure dblcagegirChange(Sender: TObject);
    // procedure dblcBancoExit(Sender: TObject);
    procedure ctacciExit(Sender: TObject);
    procedure ctacciKeyPress(Sender: TObject; var Key: Char);
    procedure dblcdBancoExit(Sender: TObject);
    procedure dblcdforpagExit(Sender: TObject);
   // Fin: PRE_201908_HPC


    procedure dblcagegirExit(Sender: TObject);
//Inicio PRE_201908_HPC 
//Se adiciona al cambio del código del banco
    procedure dblcdBancoChange(Sender: TObject);
//Inicio PRE_202003_HPC
    procedure chkResNomClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
//Fin PRE_202003_HPC
//Fin PRE_201908_HPC 
  private
        bMsgCCI : Boolean;
    { Private declarations }
  public
//Inicio PRE_202003_HPC
     xmenumresnom,xmenumresces: String;
     xdbdtpfecnom,xdbdtpfecces: Tdate;
//Fin PRE_202003_HPC
    { Public declarations }
  end;

var
  FReliquidacionBeneficios: TFReliquidacionBeneficios;

implementation

uses PREDM, PRE230, PRE241;

{$R *.dfm}

procedure TFReliquidacionBeneficios.btncerrarreliquidacionClick(
  Sender: TObject);
begin
//Inicio PRE_202003_HPC
 // FReliquidacionBeneficios.Close;
 close;
//Fin PRE_202003_HPC
end;

// Inicio: PRE_201908_HPC
// Se carga la información inicial en la forma de re-liquidaciones
procedure TFReliquidacionBeneficios.FormActivate(Sender: TObject);
Var xSql:String;
begin
   {
   xSql := 'SELECT ASOID, ASODNI, UPROID, UPAGOID, USEID, ASORESNOM, ASOFRESNOM, ASOFRESCESE, ASORESCESE, ASONCTA, ASOFECNAC, ASOTIPID, ASOAPENOMDNI, ASOCODMOD FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
  }
   DM1.Carga_cdsAsociado(DM1.cdsCabLiq.FieldByName('ASOID').AsString);

   xSql := 'SELECT A.TIPDESEID, A.TIPDESEDES, A.FLACOBPRE FROM CRE104 A WHERE NVL(A.FLAVIGPRE, ''X'') = ''S'' ORDER BY A.TIPDESEID';
   DM1.cdsFPago.Close;
   DM1.cdsFPago.DataRequest(xSql);
   DM1.cdsFPago.Open;
   dblcdforpag.Selected.Clear;
   dblcdforpag.Selected.Add('TIPDESEID'#9'2'#9'Código'#9#9);
   dblcdforpag.Selected.Add('TIPDESEDES'#9'25'#9'Descripción'#9#9);

   xSql := 'SELECT BANCOID, BANCOABR, BANCONOM, PRECODCCI FROM TGE105 WHERE NVL(FLAHISPRE, ''X'') = ''S'' ORDER BY BANCOID';
   DM1.cdsBanco.Close;
   DM1.cdsBanco.DataRequest(xSql);
   DM1.cdsBanco.Open;
   dblcdBanco.Selected.Clear;
   dblcdBanco.Selected.Add('BANCOID'#9'2'#9'Código'#9#9);
   dblcdBanco.Selected.Add('BANCONOM'#9'25'#9'Descripción'#9#9);

   xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('BANCOID').AsString)+' ORDER BY DPTODES, AGENBCODES';
   DM1.cdsAgBco.Close;
   DM1.cdsAgBco.DataRequest(xSql);
   DM1.cdsAgBco.Open;
   dblcagegir.Selected.Clear;
   dblcagegir.Selected.Add('AGENBCOID'#9'8'#9'Código'#9#9);
   dblcagegir.Selected.Add('AGENBCODES'#9'25'#9'Descripción'#9#9);

   If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
      rgCobAso.ItemIndex := 0
   Else
      rgCobAso.ItemIndex := 1;

//Inicio PRE_202003_HPC
 If rgCobAso.ItemIndex=0 then  
 Begin                         
//Final PRE_202003_HPC
   dblcdforpag.Text := DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString;
//Inicio PRE_201908_HPC 
//Se adiciona para actualizar la forma de pago al hacer una modificación
   dblcdforpagExit(self);    
//Fin PRE_201908_HPC 
   DM1.cdsFPago.Locate('TIPDESEID', dblcdforpag.Text, []);
   meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
   dblcdBanco.Text  := DM1.cdsExpLiq.FieldByName('BANCOID').AsString;
   DM1.cdsBanco.Locate('BANCOID', dblcdBanco.Text, []);
   mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
   measoncta.Text  := DM1.cdsExpLiq.FieldByName('ASONCTA').AsString;
   dblcagegir.Text := DM1.cdsExpLiq.FieldByName('AGENBCOID').AsString;
   DM1.cdsAgBco.Locate('AGENBCOID', dblcagegir.Text, []);
   meagengir.Text := DM1.cdsAgBco.FieldByName('AGENBCODES').AsString;
   lblforpag.Visible := True;
   lbldospunforpag.Visible := True;
   dblcdforpag.Visible := True;
   pnlforpag.Visible := True;
   lblbanco.Visible := True;
   lbldospunbanco.Visible := True;
   dblcdBanco.Visible := True;
   pnlbanco.Visible := True;

   // 01	CHEQUE CONVENIOS (BCO.CREDITO), 11	LIBRETA DE AHORRO, 16	CHEQUE DE GERENCIA
   If (dblcdforpag.Text = '01') Or (dblcdforpag.Text = '11') Or (dblcdforpag.Text = '16') Then
   Begin
      dblcdBanco.Enabled := False;
      lblasoncta.Visible := False;
      lbldospuncueaho.Visible := False;
      pnlasoncta.Visible := False;
      lblctaahocci.Visible := False;
      lbldospuncci.Visible := False;
      pnlcci.Visible := False;
      lblagegir.Visible := False;
      lbldospunagegir.Visible := False;
      dblcagegir.Visible := False;
      pnlagegir.Visible := False;
   End;

   // 18	DEPOSITO EN CUENTA, 19 BANCO DE LA NACIÓN (DEPÓSITOS EN CTA.)
   If (dblcdforpag.Text = '18') Or (dblcdforpag.Text = '19') Then
   Begin
      dblcdBanco.Enabled := True;
      lblasoncta.Visible := True;
      lbldospuncueaho.Visible := True;
      pnlasoncta.Visible := True;
      lblctaahocci.Visible := False;
      lbldospuncci.Visible := False;
      pnlcci.Visible := False;
      lblagegir.Visible := False;
      lbldospunagegir.Visible := False;
      dblcagegir.Visible := False;
      pnlagegir.Visible := False;
   End;

   If (dblcdforpag.Text = '20') Then
   Begin
      lblasoncta.Visible := True;
      lbldospuncueaho.Visible := True;
      pnlasoncta.Visible := True;
      lblctaahocci.Visible := True;
      lbldospuncci.Visible := True;
      pnlcci.Visible := True;
      lblagegir.Visible := False;
      lbldospunagegir.Visible := False;
      dblcagegir.Visible := False;
      pnlagegir.Visible := False;
   End;
//Inicio PRE_202003_HPC
 End;
//Fin PRE_202003_HPC
   menumresnom.Text          := DM1.cdsAsociado.FieldByName('ASORESNOM').AsString;
   dbdtpfecnom.Date          := DM1.cdsAsociado.FieldByName('ASOFRESNOM').AsDateTime;
   dbdtpfecces.Date          := DM1.cdsAsociado.FieldByName('ASOFRESCESE').AsDateTime;
   menumresces.Text          := DM1.cdsAsociado.FieldByName('ASORESCESE').AsString;
   menumeroliquidacion.Text  := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   mefechaliquidacion.Text   := Copy(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString,1,2)+'/'+Copy(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString,4,2)+'/'+Copy(DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString,7,4);
   mefechanombramiento.Text  := DM1.cdsCabLiq.FieldByName('ASOFRESNOM').AsString;
   menumeronombramiento.Text := DM1.cdsCabLiq.FieldByName('ASORESNOM').AsString;
   menumerocese.Text         := DM1.cdsCabLiq.FieldByName('ASORESCESE').AsString;
   mefechacese.Text          := DM1.cdsCabLiq.FieldByName('ASOFRESCESE').AsString;
   measoapenomdni.Text       := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
   metipoliquidacion.Text    := DM1.DevuelveValor('TGE186', 'BENEFDES', 'TIPBENEF', DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString);
   medocumentoidentidad.Text := DM1.cdsCabLiq.FieldByName('ASODOCNUM').AsString+'-'+DM1.DevuelveValor('TGE159', 'TIPDOCDES', 'TIPDOCCOD', DM1.cdsCabLiq.FieldByName('TIPDOCCOD').AsString);
   DM1.montoliquidacionanterior := 0;
 //Inicio PRE_202003_HPC
   xmenumresnom := menumresnom.Text;
   xmenumresces := menumresces.Text;
   xdbdtpfecnom := dbdtpfecnom.Date;
   xdbdtpfecces := dbdtpfecces.Date;
//Fin PRE_202003_HPC
   xSql := 'SELECT PVSLCONCE, PVSLMONTO  FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)+' AND PVSLAGRID = ''DET'' AND TIPDES <> ''TC'' ORDER BY PVSLSEC';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsQry.First;
   DM1.cdsDetCalLiq.EmptyDataSet;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsDetCalLiq.Append;
      DM1.cdsDetCalLiq.FieldByName('DESC').AsString := DM1.cdsQry.FieldByName('PVSLCONCE').AsString;
      DM1.cdsDetCalLiq.FieldByName('MONTO').AsFloat := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsDetCalLiq.Post;
      DM1.montoliquidacionanterior := DM1.montoliquidacionanterior + DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
      DM1.cdsQry.Next;
   End;
   // Detalle de la liquidación
   dbgDetCalBenRel.ColumnByName('DESC').FooterValue := 'TOTAL BENEFICIO ASIGNADO '+metipoliquidacion.Text;
   dbgDetCalBenRel.ColumnByName('MONTO').FooterValue := FormatFloat('###,###.#0', DM1.montoliquidacionanterior);
   menumresces.SetFocus;
End;
// Fin: PRE_201908_HPC

procedure TFReliquidacionBeneficios.btngenerareliquidacionClick(Sender: TObject);
Var xSql, xultmesapo:String;
    porcentanje:Double;
begin
  // chequeando nuevas resoluciones
  If menumresnom.Text = '' Then
  Begin
    Beep;
    MessageDlg(' No se ha ingresado nueva resolución de nombramiento ', mtInformation, [mbOk], 0);
    menumresnom.SetFocus;
    Exit;
  End;
  If dbdtpfecnom.Text = '' Then
  Begin
    Beep;
    MessageDlg(' No se ha ingresado nueva fecha de nombramiento ', mtInformation, [mbOk], 0);
    dbdtpfecnom.SetFocus;
    Exit;
  End;
  If menumresces.Text = '' Then
  Begin
    Beep;
    MessageDlg(' No se ha ingresado nueva resolución de cese ', mtInformation, [mbOk], 0);
    meNumResCes.SetFocus;
    Exit;
  End;
  If dbdtpfecces.Text = '' Then
  Begin
    Beep;
    MessageDlg(' No se ha ingresado nueva fecha de Cese ', mtInformation, [mbOk], 0);
    dbdtpfecces.SetFocus;
    Exit;
  End;
  If dbdtpfecnom.Date >= dbdtpfecces.Date Then
  Begin
    Beep;
    MessageDlg(' La fecha de resolución de nombramiento es mayor a la del cese ', mtInformation, [mbOk], 0);
    dbdtpfecnom.SetFocus;
    Exit;
  End;
  // Revisando si la forma de pago ingresada es la correcta
  If rgCobAso.ItemIndex = 0 Then  //cobra asociado
  Begin
    //Verificando si ingreso la forma de pago
    If dblcdforpag.text = '' Then
    Begin
      MessageDlg('Ingrese la forma de pago', mtInformation, [mbOk], 0);
      dblcdforpag.SetFocus;
      Exit;
    End;
    //Si es cheque
    If dblcdforpag.text = '01' Then
    Begin
      If dblcdBanco.Text = '' Then
      Begin
        MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
        dblcdBanco.SetFocus;
        Exit;
      End;
      dblcagegir.Text := '';
      meagengir.Text  := '';
      measoncta.Text  := '';
    End;
    //Si es giros a agencias
    If dblcdforpag.text = '05' Then
    Begin
      If dblcdBanco.Text = '' Then
      Begin
        MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
        dblcdBanco.SetFocus;
        Exit;
      End;
      If dblcagegir.Text = '' Then
      Begin
        MessageDlg('Ingrese la agencia del banco', mtInformation, [mbOk], 0);
        dblcagegir.SetFocus;
        Exit;
      End;
        measoncta.Text  := '';
    End;
    //Si es abono en cuenta
    If dblcdforpag.text = '06' Then
    Begin
      // Verificando si se ingreo el banco
      If dblcdBanco.Text = '' Then
      Begin
        MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
        dblcdBanco.SetFocus;
        Exit;
      End;
      // verificando que exista cuenta
      If meAsoncta.Text = '' Then
      Begin
        MessageDlg('Ingrese el número de la cuenta del banco', mtInformation, [mbOk], 0);
        Exit;
      End;
      dblcagegir.Text := '';
      meagengir.Text  := '';
    End;
    //Si es abono en cuenta de ahorros
    If dblcdforpag.text = '11' Then
    Begin
      If dblcdBanco.Text = '' Then
      Begin
        MessageDlg('Ingrese el banco', mtInformation, [mbOk], 0);
        dblcdBanco.SetFocus;
        Exit;
      End;
      dblcagegir.Text := '';
      meagengir.Text  := '';
      measoncta.Text  := '';
    End;
  End  //cobra asociado
  Else
  Begin
    xSql := 'SELECT DSGNRO, DSGFREC, DSGESTAD, DSGFAPER, DSGVIG, ASOID, DSGOBS, DSGNOMBR, DSGAPEPAT, DSGAPEMAT, DSGNOMBRT, USUARIO, FREG, HREG, FECAPER, PVSEXPNRO, PVSNROLIQ, PVSFANUL, ANULADO, USUANU,'
    +' FECANU, PVSLBENNR, ASODNI, ASOAPENOMDNI, ASOCODMOD, USUAPE, CODOTRDOCIDE, NUMOTRDOCIDE, MOTANUCAR FROM PVS302 WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND DSGESTAD NOT IN ''13''';
    DM1.cdsMaestCartas.Close;
    DM1.cdsMaestCartas.DataRequest(xSql);
    DM1.cdsMaestCartas.Open;
    If DM1.cdsMaestCartas.RecordCount > 0 Then
    Begin
      xSql := ' SELECT * FROM PVS303 Where DSGNRO ='+QuotedStr(DM1.cdsMaestCartas.FieldByName('DSGNRO').AsString)
      +' AND ASOID ='+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
      DM1.cdsDetCartas.Close;
      DM1.cdsDetCartas.DataRequest(xSql);
      DM1.cdsDetCartas.Open;
      If DM1.cdsDetCartas.RecordCount = 0 Then
      Begin
        MessageDlg('El asociado tiene carta de designatario, pero no fue abierta', mtError, [mbOk], 0);
        Exit;
      End
      Else
      Begin
        DM1.cdsDetCartas.First;
        porcentanje := 0;
        While Not DM1.cdsDetCartas.Eof Do
        Begin
          porcentanje := porcentanje + DM1.cdsDetCartas.FieldByName('DSGPORC').AsFloat;
          DM1.cdsDetCartas.Next;
        End;
        If porcentanje <> 100 Then
        Begin
          MessageDlg('El total porcentaje de la carta de designación no es 100%', mtError, [mbOk], 0);
          Exit;
        End;
      End;
    End
    Else
    Begin
      xSql := ' SELECT * FROM APO203 WHERE ASOID ='+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
//Inicio PRE_202106_HPC
      +' AND NVL(ANULADO,''N'')<>''S'' '
//Fin PRE_202106_HPC
      +' AND FAMPORC IS NOT NULL AND FAMFLLQ ='+QuotedStr('S');
      DM1.cdsDFam.Close;
      DM1.cdsDFam.DataRequest(xSql);
      DM1.cdsDFam.Open;
      DM1.cdsDFam.First;
      porcentanje := 0;
      If DM1.cdsDFam.RecordCount > 0 Then
      Begin
        DM1.cdsDFam.First;
        While Not DM1.cdsDFam.Eof Do
        Begin
          porcentanje := porcentanje + DM1.cdsDFam.FieldByName('FAMPORC').AsCurrency;
          DM1.cdsDFam.Next;
        End;
        If DM1.Valores(FloatToStrF(porcentanje, ffNumber,15,2)) <> 100 Then
        Begin
          MessageDlg('El total porcentaje de los beneficiarios no es 100 %', mtError, [mbOk], 0);
          Exit;
        End;
      End
      Else
      Begin
        MessageDlg('El expediente de beneficios no cuenta con beneficiarios designados', mtError, [mbOk], 0);
        Exit;
      End;
    End;
  End;
  If MessageDlg('¿Desea Generar Re-liquidación?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
  Begin
    DM1.cdsExpLiq.Edit;
    DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString   := menumresnom.Text;
    DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString  := dbdtpfecnom.Text;
    DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString  := menumresces.Text;
    DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString := dbdtpfecces.Text;
    DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString   := dblcdforpag.Text;
    DM1.cdsExpLiq.FieldByName('BANCOID').AsString     := dblcdBanco.Text;
    DM1.cdsExpLiq.FieldByName('AGENBCOID').AsString   := dblcagegir.Text;
    If dblcdforpag.Text = '20' Then
    Begin
    DM1.cdsExpLiq.FieldByName('ASONCTA').AsString     := measoncta.Text;
       DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString := '';
    End;
    If dblcdforpag.Text = '22' Then
    Begin
       DM1.cdsExpLiq.FieldByName('ASONCTA').AsString    := '';
       DM1.cdsExpLiq.FieldByName('CTAAHO_BCP').AsString := measoncta.Text;
    End;
 //Inicio PRE_202201_HPC
    If dblcdforpag.Text='20' Then
    DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString   := mepre1ctaahocci.Text+ctacci.Text;
 //Fin PRE_202201_HPC
    DM1.xCnd := 'R';
    DM1.calculaliquidacion;
    If (DM1.liquidacionbeneficio - DM1.montoliquidacionanterior) <= 0 Then
    Begin
      MessageDlg('Monto de la nueva liquidación : S/. '+FloatToStrF(DM1.liquidacionbeneficio, ffNumber, 10,2)+
      ' Es menor que la liquidación original', mtCustom, [mbOk], 0);
      Exit;
    End;
    xultmesapo := Copy(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString, 1, 4) + Copy(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString, 6, 2);
    DM1.CalculaNivelacionesDevoluciones(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString, xultmesapo);
    DM1.calculacreditos(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
    DM1.calculafondosolidario(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
    DM1.xFlg := 'R';

    If DM1.MuestraAlerta('00002') Then bMsgCCI := True Else bMsgCCI := False;
    FPrevioLiquidacion := TFPrevioLiquidacion.Create(Self);
    With FPrevioLiquidacion Do
    Try
       FPrevioLiquidacion.Top := 0;
       FPrevioLiquidacion.lblMsgCCI.Visible:=bMsgCCI;
       FPrevioLiquidacion.Caption := FPrevioLiquidacion.Caption;
       ShowModal;
    Finally
       Free;
    End;    
    
    
//Inicio PRE_202003_HPC
    If DM1.xSgr = 'G' Then //Grabado la Reliquidación
    Begin
       If (menumresnom.Text<>xmenumresnom)   or
          (menumerocese.Text<>xmenumresces)  or
          (dbdtpfecnom.Date<>xdbdtpfecnom)   or
          (dbdtpfecces.Date<>xdbdtpfecces)   Then
       Begin
          xsql:='SELECT A.PVSLBENNR, TO_CHAR(A.PVSLFECBE, ''DD/MM/YYYY'') PVSLFECBE, B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.PVSTIPRET '+
                ' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D '+
                ' WHERE A.ASOID = '+ QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+
                '  AND A.ASOID = D.ASOID '+
                '  AND A.PVSLTIPBE = B.TIPBENEF(+) '+
                '  AND A.PVSESTLIQ = C.PVSESTDSG(+) '+
                '  AND C.PVSDOC = ''L'' AND PVSESTLIQ=''05'' '+
                ' ORDER BY A.PVSLFECBE DESC ';
            DM1.cdsEstCarta.Close;
            DM1.cdsEstCarta.DataRequest(XSQL);
            DM1.cdsEstCarta.Open;
           If DM1.cdsEstCarta.RecordCount>0 Then
           Begin

             xSql:=' BEGIN DB2ADMIN.SP_PRE_RELIQ_CAM_RES('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
                                        +QuotedStr(menumresnom.Text)+','
                                        +QuotedStr(dbdtpfecnom.Text)+','
                                        +QuotedStr(menumerocese.Text)+','
                                        +QuotedStr(dbdtpfecces.Text)+','
                                        +QuotedStr(dm1.wUsuario)+','
                                        +QuotedStr(dm1.cdsEstCarta.FieldByName('PVSLBENNR').AsString)+','
                                        +QuotedStr(dm1.cdsEstCarta.FieldByName('PVSLFECBE').AsString)+'); END; ';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
           End;
       End;
       btncerrarreliquidacion.OnClick(btncerrarreliquidacion);
    End;
//Fin PRE_202003_HPC    
  End;
end;

procedure TFReliquidacionBeneficios.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFReliquidacionBeneficios.rgCobAsoClick(Sender: TObject);
begin
   If rgCobAso.ItemIndex = 0 Then
   Begin
     gbforpag.Visible := True;
     gbforpag.Enabled := True;
     dblcdforpag.Setfocus;
   End
   Else
   Begin
     gbforpag.Visible := False;
     gbforpag.Visible := False;
   End;
   dblcdforpag.Text := '';
   meforpagodes.Text := '';
   dblcdBanco.Text := '';
   mebancodes.Text := '';
   meAsoncta.Text := '';
   mepre1ctaahocci.Text := '';
   ctacci.Text := '';
   dblcagegir.Text := '';
   meagengir.Text := '';
end;





procedure TFReliquidacionBeneficios.dblcagegirExit(Sender: TObject);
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
end;

procedure TFReliquidacionBeneficios.ctacciExit(Sender: TObject);
Var xSql, xAsoCta: STRING;
Begin
   xSql := 'SELECT REPLACE('''+TRIM(ctacci.Text)+''',''-'','''') CCI FROM DUAL ';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xsql);
   DM1.cdsQry.Open;
   ctacci.Text:= DM1.cdsQry.Fieldbyname('CCI').AsString;
   xAsoCta := copy(TRIM(DM1.cdsQry.Fieldbyname('CCI').AsString),6,10);
   If xAsoCta <> Trim(DM1.cdsAsociado.FieldByName('ASONCTA').AsString) then
   Begin
      ShowMessage('La cuenta CCI no coincide con la cta. de ahorros del asociado registrado en el MMA o el formato es diferente' );
      ctacci.Text:='';
      exit;
   End;
//Inicio PRE_202201_HPC
   DM1.cdsExpLiq.Edit;
   DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString :=  mepre1ctaahocci.Text+ctacci.Text;
//Fin PRE_202201_HPC
end;

procedure TFReliquidacionBeneficios.ctacciKeyPress(Sender: TObject;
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

procedure TFReliquidacionBeneficios.dblcdBancoExit(Sender: TObject);
Var xSql:String;
begin
  DM1.cdsBanco.Locate('BANCOID',dblcdBanco.Text, []);
  mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
  If Trim(dblcdBanco.Text) <> '' Then
  Begin
    xSql := 'SELECT * FROM TGE105 WHERE BANCOID = '+QuotedStr(dblcdBanco.Text);
    If DM1.verificaexiste(xSql) = False Then
    Begin
      MessageDlg('Código de banco no valido', mtInformation, [mbOk], 0);
      dblcdBanco.Text := '';
      dblcdBanco.SetFocus;
      Exit;
    End;
  End;
end;

procedure TFReliquidacionBeneficios.dblcdforpagExit(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsFPago.Locate('TIPDESEID', dblcdforpag.Text, []) Then
   Begin
      meforpagodes.Text := DM1.cdsFPago.FieldByName('TIPDESEDES').AsString;
      If DM1.cdsFPago.FieldByName('FLACOBPRE').AsString = 'B' Then
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''B'''
      Else
         xSql := 'SELECT BANCOID, BANCONOM, PRECODCCI FROM TGE105 WHERE FLAVIGPRE = ''S'' AND CLAUXID = ''C''';
      DM1.cdsBanco.Close;
      DM1.cdsBanco.DataRequest(xSql);
      DM1.cdsBanco.Open;
      If (dblcdforpag.Text = '01') Or (dblcdforpag.Text = '11') Or (dblcdforpag.Text = '16') Then
      Begin
         lblasoncta.Visible := False;
         pnlasoncta.Visible := False;
         lbldospuncueaho.Visible := False;
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         lbldospuncci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         dblcdBanco.Enabled := True;
         dblcdBanco.Text := '03';
         DM1.cdsBanco.Locate('BANCOID', dblcdBanco.Text, []);
         mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
         dblcagegir.Text := '';
         meAsoncta.Text := '';
         mepre1ctaahocci.Text := '';
         ctacci.Text := '';
      End;
      If (dblcdforpag.Text = '18') Or (dblcdforpag.Text = '19') Then
      Begin
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         lbldospuncci.Visible := False;
         lblagegir.Visible := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Visible := False;
         pnlagegir.Visible := False;
         If dblcdforpag.Text = '19' Then dblcdBanco.Text := '15'
         Else dblcdBanco.Text := '04';
         mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
         dblcdBanco.Enabled := True;
         dblcagegir.Text := '';
         measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         mepre1ctaahocci.Text := '';
         ctacci.Text := '';
      End;
      If (dblcdforpag.Text = '20') Then
      Begin
         dblcdBanco.Text := '04';
         DM1.cdsBanco.Locate('BANCOID',dblcdBanco.Text, []);
         mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
         dblcdBanco.Enabled := False;
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         lbldospuncueaho.Visible := True;
         lblctaahocci.Visible := True;
         pnlcci.Visible := True;
         lbldospuncci.Visible := True;
         dblcagegir.Text := '';
         measoncta.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;

         If Trim(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString) = '' Then
         Begin
            DM1.cdsBanco.Locate('BANCOID', dblcdBanco.Text, []);
            mepre1ctaahocci.Text := DM1.cdsBanco.FieldByName('PRECODCCI').AsString;
            ctacci.Text := DM1.cdsAsociado.FieldByName('ASONCTA').AsString;
         End
         Else
         Begin
            mepre1ctaahocci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,1,3);
            ctacci.Text := Copy(DM1.cdsExpLiq.FieldByName('CTAAHOCCI').AsString,4,17);
         End;
      End;
      If (dblcdforpag.Text = '05') Then
      Begin
         dblcdBanco.Text := '04';
         dblcagegir.Selected.Clear;
         dblcagegir.Selected.Add('AGENBCOID'#9'8'#9'Código'#9#9);
         dblcagegir.Selected.Add('AGENBCODES'#9'25'#9'Nombre de Agencia'#9#9);
         dblcagegir.Selected.Add('DPTODES'#9'20'#9'Departamento de Agencia'#9#9);
         xSql := 'SELECT A.AGENBCOID, A.AGENBCODES, B.DPTODES FROM COB102 A, APO158 B WHERE A.DPTOID = B.DPTOID(+) AND A.BANCOID = '+QuotedStr(dblcdBanco.Text)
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
         lblctaahocci.Visible := False;
         pnlcci.Visible := False;
         meAsoncta.Text := '';
         ctacci.Text := '';
         mepre1ctaahocci.Text := '';
      End;
      If (dblcdforpag.Text = '06') Then
      Begin
         lblagegir.Visible   := False;
         dblcagegir.Visible  := False;
         pnlagegir.Visible   := False;
         lbldospunagegir.Visible := False;
         dblcagegir.Text     := '';
         lblasoncta.Visible := True;
         pnlasoncta.Visible := True;
         lbldospuncueaho.Visible := False;
         lblasoncta.Left := 110;
         lblasoncta.Top  := 57;
         pnlasoncta.Left := 274;
         pnlasoncta.Top  := 57;
      End;
      // PRE_202207_HPC Transferencias en cuenta BCP
      If dblcdforpag.Text = '22' Then
      Begin
         lblasoncta.Visible := True;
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
         dblcdBanco.Text := '03';
         dblcdBanco.Enabled := False;
         meAsoncta.Text := '';
         meAsoncta.SetFocus;
      End;
   End
   Else
   Begin
      MessageDlg('Forma de pago no válida', mtInformation, [mbOk], 0);
      dblcdforpag.Text := '';
      dblcdforpag.SetFocus;
      Exit;
   End;
end;

procedure TFReliquidacionBeneficios.dblcdBancoChange(Sender: TObject);
begin
      DM1.cdsBanco.Locate('BANCOID',dblcdBanco.Text, []);
      mebancodes.Text := DM1.cdsBanco.FieldByName('BANCONOM').AsString;
//Fin PRE_201908_HPC
end;
//Inicio PRE_202003_HPC
procedure TFReliquidacionBeneficios.chkResNomClick(Sender: TObject);
begin
if chkResNom.Checked Then
Begin
  menumresnom.Enabled:= True;
  dbdtpfecnom.Enabled:= True;
End
Else
Begin
  menumresnom.Enabled:= False;
  dbdtpfecnom.Enabled:= False;
End;
end;

procedure TFReliquidacionBeneficios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 dm1.cdsEstCarta.Close;
 dm1.cdsEstCarta.Filter:='';
 dm1.cdsEstCarta.Filtered:=False;
 dm1.cdsEstCarta.IndexFieldNames:='';
 dm1.cdsEstCarta.Close;
end;
//Fin PRE_202003_HPC
end.

