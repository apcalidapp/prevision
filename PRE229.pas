// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FCalculoLiquidacion
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Calculo de la liquidación
// Actualizaciones
// HPC_201305_PRE  : Se modifica la funcion verificaretenciones judiciales (usa tabla desactualizada)
// SPP_201306_PRE  : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201504_PRE  : Descuentos por aplicaciones de CCI
// HPC_201601_PRE		: CAMBIAR DE DO A CE AL GRABAR LA LIQUIDACION DE BENEFICIO
// HPC_201609_PRE  : Se modifica la lectura de datos en la tabla de Carta de Designación.
//                   Solo se leee los que tienen con estado "02 = Activos".
// HPC_201703_PRE : Se Modifica procedimiento de calculo de nivelaciones y/o devoluciones 
// HPC_201704_PRE : Se modifica el Qry para que solo busque cartas de beneficiarios abiertas
// HPC_201802_PRE : Se modifica la forma de calculo de la liquidación de beneficio, de tal manera
//                  que se pueda validar las liquidaciones sin oficio
// HPC_201809_PRE : Se controla que existe carta de beneficiarios con datos
// PRE_202003_PRE : Regla temporal por falleciiento covid 
// PRE_202104_HPC : Se añade campo de causa de cese en el select 
// PRE_202106_HPC : Se adiciona filtro que el beneficiario no este anulado
// PRE_202201_HPC : Se modifica filtro de las cartatas de designatarios para los que vienen de CANALES
// PRE_202203_HPC : Se adiciona una nueva regla para Liquidación por Invalidez, no se considera la nivelación de aportes
// PRE_202211_HPC : Se añade nueva regla para las nivelaciones de aportes COVID-19
//                  Se corrige inconsistencia para validar datos. Se retira espacios adicionales.
//                  Se añade opción para visualizar documentos de los expedientes virtuales. 
// PRE_202404_HPC : Se modifica Qry. Se retira la condición que solo muestre para aquellos con el campo canal nulo.
Unit PRE229;

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, fcButton, fcImgBtn, fcShapeBtn, StdCtrls, Mask,
   wwdbdatetimepicker, Grids, DBGrids, Wwdbigrd, Wwdbgrid, DB, DBClient,
   ppPrnabl, ppClass, ppCtrls, ppDB, ppBands, ppCache, ppProd, ppReport,
   ppComm, ppRelatv, ppDBPipe, Buttons, ExtCtrls, OleCtrls, SHDocVw,  idHTTP, idMultipartFormData, MsgDlgs;

Type
   TFCalculoLiquidacion = Class(TForm)
      btncalliquidacion: TBitBtn;
      btncerrar: TBitBtn;
    btndocvirt: TBitBtn;
    gbcalliq: TGroupBox;
    Label1: TLabel;
    pnlasoid: TPanel;
    measoid: TMaskEdit;
    Label2: TLabel;
    pnlasocodmod: TPanel;
    measocodmod: TMaskEdit;
    Label3: TLabel;
    pnlasoapenom: TPanel;
    measoapenomdni: TMaskEdit;
    Label4: TLabel;
    meNumResNom: TMaskEdit;
    Label5: TLabel;
    DBDTPFecResNom: TwwDBDateTimePicker;
    Label6: TLabel;
    meNumResCes: TMaskEdit;
    Label7: TLabel;
    DBDTPFecResCes: TwwDBDateTimePicker;
    pnlpanelWeb: TPanel;
    WebBrowser1: TWebBrowser;
    StaticText2: TStaticText;
    // PRE_202404_HPC: Se añade botón para visualizar el seguimiento del expediente
    btnnueseg: TBitBtn;
    btnVisualizarNavegador: TBitBtn;
      Procedure FormActivate(Sender: TObject);
      Procedure FormKeyPress(Sender: TObject; Var Key: Char);
      Procedure btncalliquidacionClick(Sender: TObject);
      Procedure btncerrarClick(Sender: TObject);
      Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
      // PRE_202211_HPC, se añade botón para visualizar expediente virtual.
      procedure btndocvirtClick(Sender: TObject);
    // PRE_202404_HPC: Procemiento para mostrar el seguimiento del expediente
    procedure btnnuesegClick(Sender: TObject);
    procedure btnVisualizarNavegadorClick(Sender: TObject);
   Private
   // Inicio  HPC_201504_PRE  : Descuentos por aplicaciones de CCI
      bMsgCCI : Boolean;
   // Fin     HPC_201504_PRE  : Descuentos por aplicaciones de CCI
   Public
      Function verificaDesignatarios(): Boolean;
      Function verificadatosdelasociado(): Boolean;
      Function verificaRetencionesJudiciales(): Boolean;
  //  function verificadatosliquidacion():Boolean;
      Function verificasicobraelasociado(): Boolean;
   End;
Var
   FCalculoLiquidacion: TFCalculoLiquidacion;

Implementation

// PRE_202404_HPC: Se añade unidad para mostrar el seguimiento del expediente
// Uses DateUtils, PRE230, PREDM;    
Uses DateUtils, PRE230, PREDM, PRE292;

{$R *.dfm}

Procedure TFCalculoLiquidacion.FormActivate(Sender: TObject);
Var xSql: String;
Begin
   If DM1.IndicaAsociadoEnAct(DM1.cdsExpLiq.FieldByName('ASOID').AsString) then
   Begin
      ErrorMsg('Módulo de Previsión', 'Existe otra opción que puede estar actualizando datos del Asociado.'+chr(13)+'Esta opción no puede ser ejecutado en simultaneo.');
      Exit;
   End;
   xSql := 'Begin'
   +' SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
   +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + ');'
   +'End; ';
   DM1.DCOM1.AppServer.EjecutaSQL(xSQL);

   // Inicio: PRE_202211_HPC
   // Se añade la visualización de los documentos de los expedientes virtuales. 
   If DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
      btndocvirt.Enabled := True
   Else
      btndocvirt.Enabled := False;

   FCalculoLiquidacion.ClientHeight := 154;
   FCalculoLiquidacion.Top := trunc((1080 - FCalculoLiquidacion.ClientHeight)/2);
   FCalculoLiquidacion.ClientWidth := 1037;
   FCalculoLiquidacion.Left :=  trunc((1920 - FCalculoLiquidacion.ClientWidth)/2);

   // Fin: PRE_202211_HPC
   if DM1.MuestraAlerta('00002') then
      bMsgCCI:=True
   else
      bMsgCCI:=False;
   measocodmod.Text := DM1.cdsExpLiq.FieldByName('ASOCODMOD').AsString;
   measoid.Text := DM1.cdsExpLiq.FieldByName('ASOID').AsString;
   measoapenomdni.Text := DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString;
   meNumResNom.Text := DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString;
   DBDTPFecResNom.Date := DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsDateTime;
   if meNumResCes.Enabled then meNumResCes.SetFocus;
// Fin  HPC_201504_PRE  : Descuentos por aplicaciones de CCI
End;

Procedure TFCalculoLiquidacion.FormKeyPress(Sender: TObject;
   Var Key: Char);
Begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
End;

Function TFCalculoLiquidacion.verificaDesignatarios;
Var
   xSql: String;
   porcentanje: Double;
Begin
   xSql := 'SELECT DSGNRO, DSGFREC, DSGESTAD, DSGFAPER, DSGVIG, ASOID, DSGOBS, DSGNOMBR, DSGAPEPAT, DSGAPEMAT, DSGNOMBRT, USUARIO, FREG, HREG, FECAPER, PVSEXPNRO, PVSNROLIQ, PVSFANUL, ANULADO, USUANU, FECANU, PVSLBENNR,'
   // Inicio: PRE_202401_HPC
   // Se modifica Qry. Se retira la condición que solo muestre para aquellos con el campo canal nulo.
   //        +' ASODNI, ASOAPENOMDNI, ASOCODMOD, USUAPE, CODOTRDOCIDE, NUMOTRDOCIDE, MOTANUCAR,TIPOCANAL,CODCARBEN,CODCARBENHISVIGE FROM PVS302 WHERE ASOID =' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString) + ' AND DSGESTAD = ''02'' AND TIPOCANAL IS NULL';
             +' ASODNI, ASOAPENOMDNI, ASOCODMOD, USUAPE, CODOTRDOCIDE, NUMOTRDOCIDE, MOTANUCAR,TIPOCANAL,CODCARBEN,CODCARBENHISVIGE FROM PVS302 WHERE ASOID =' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString) + ' AND DSGESTAD = ''02''';
   // Fin: PRE_202401_HPC
   DM1.cdsMaestCartas.Close;
   DM1.cdsMaestCartas.DataRequest(xSql);
   DM1.cdsMaestCartas.Open;
   If DM1.cdsMaestCartas.RecordCount > 0 Then
   Begin
      xSql := ' SELECT * FROM PVS303 Where DSGNRO =' + QuotedStr(DM1.cdsMaestCartas.FieldByName('DSGNRO').AsString)
         + ' AND ASOID =' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
      DM1.cdsDetCartas.Close;
      DM1.cdsDetCartas.DataRequest(xSql);
      DM1.cdsDetCartas.Open;
      If DM1.cdsDetCartas.RecordCount = 0 Then
      Begin
         MessageDlg('El asociado tiene carta de designatario, pero no fue abierta', mtError, [mbOk], 0);
         Result := False;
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
            Result := False;
            Exit;
         End
         Else
         Begin
            Result := True;
            Exit;
         End;
      End;
   End
   Else
   Begin
      xSql := ' SELECT * FROM APO203 WHERE ASOID =' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
//Inicio PRE_202106_HPC
         + ' AND FAMPORC IS NOT NULL AND FAMFLLQ =' + QuotedStr('S')
         + ' AND NVL(ANULADO,''N'')<>''S'' ';
//Fin PRE_202106_HPC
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
         If DM1.Valores(FloatToStrF(porcentanje, ffNumber, 15, 2)) = 100 Then
         Begin
            Result := True;
            Exit;
         End
         Else
         Begin
            MessageDlg('El total porcentaje de los beneficiarios no es 100 %', mtError, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End
      Else
      Begin
         MessageDlg('El expediente de beneficios no cuenta con beneficiarios designados', mtError, [mbOk], 0);
         Result := False;
         Exit;
      End;
   End;
End;

Function TFCalculoLiquidacion.verificaRetencionesJudiciales: Boolean;
Var
   xSql: String;
Begin
   DM1.cdsDetRetJud.Close;
   DM1.cdsDetRetJud.DataRequest(xSql);
   // Inicio: SPP_201306_PRE Se modifica la verificación de las retenciones judiciales. La tabla PVS304 ha quedado desactualizada (no se usa)
   // xSql := 'SELECT ROWID, A.* FROM PVS304 A WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+ 'AND PVSLBENNR IS NULL AND NVL(ANULADO,''N'') = ''N'' ';
   xSql := 'SELECT ROWID, A.* FROM PVS305 A WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+ 'AND PVSLBENNR IS NULL AND NVL(ANULADO,''N'') = ''N'' ';
   // Fin: SPP_201306_PRE
   DM1.cdsDetRetJud.Open;
   If DM1.cdsDetRetJud.RecordCount = 1 Then
      Result := True
   Else
      If DM1.cdsDetRetJud.RecordCount > 1 Then
      Begin
         MessageDlg(' Verifique las retenciones judiciales', mtError, [mbOk], 0);
         Result := False;
      End
      Else
         Result := False;
End;

Procedure TFCalculoLiquidacion.btncalliquidacionClick(Sender: TObject);
Var
   xSql, xultmesapo: String;
Begin
   // Inicio: PRE_202211_HPC
   // Se retiran espacios en las variables en caso que los hubiere.
   {
   xSql := 'SELECT * FROM APO201 WHERE ASOID = ' + QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
   DM1.cdsAsociado.Close;
   DM1.cdsAsociado.DataRequest(xSql);
   DM1.cdsAsociado.Open;
   }
   DM1.Carga_cdsAsociado(DM1.cdsExpLiq.FieldByName('ASOID').AsString);  
   DecodeDate(Now, DM1.anoHoy, DM1.mesHoy, DM1.diaHoy);
   If Trim(DM1.cdsExpLiq.FieldByName('ASORESNOM').AsString) <> TRIM(meNumResNom.Text) Then
   Begin
      Beep;
      MessageDlg('Resolución de Nombramiento mal ingresada', mtInformation, [mbOk], 0);
      meNumResNom.SetFocus;
      Exit;
   End;
   If Trim(DM1.cdsExpLiq.FieldByName('ASOFRESNOM').AsString) <> TRIM(DBDTPFecResNom.Text) Then
   Begin
      Beep;
      MessageDlg('Fecha de Resolución de Nombramiento mal ingresada', mtInformation, [mbOk], 0);
      DBDTPFecResNom.SetFocus;
      Exit;
   End;
   If Trim(DM1.cdsExpLiq.FieldByName('ASORESCESE').AsString) <> TRIM(meNumResCes.Text) Then
   Begin
      Beep;
      MessageDlg('Resolución de Cese mal ingresada', mtInformation, [mbOk], 0);
      meNumResCes.SetFocus;
      Exit;
   End;
   If Trim(DM1.cdsExpLiq.FieldByName('ASOFRESCESE').AsString) <> TRIM(DBDTPFecResCes.Text) Then
   Begin
      Beep;
      MessageDlg('Fecha de Resolución de Cese mal ingresada', mtInformation, [mbOk], 0);
      DBDTPFecResCes.SetFocus;
      Exit;
   End;
   // Fin: PRE_202211_HPC
   If DM1.cdsExpLiq.FieldByName('FORSOLBEN').AsString = 'S' Then
   Begin
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = '' Then
      Begin
         MessageDlg('No se ha seleccionado quien cobra la liquidación', mtInformation, [mbOk], 0);
         Exit;
      End;
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'N' Then
      Begin
         If Not verificaDesignatarios Then
         Begin
            MessageDlg('Existe un error en el registro de los designatarios', mtInformation, [mbOk], 0);
            Exit;
         End;
      End;
      // Verifica si cobra el asociado
      If DM1.cdsExpLiq.FieldByName('PVSCOBASO').AsString = 'S' Then
      Begin
      // Verificando si cobra el asociado
         If Not verificasicobraelasociado Then
         Begin
            MessageDlg('Existe un error en la forma de pago del asociado', mtInformation, [mbOk], 0);
            Exit;
         End;
      End;
   End
   Else DM1.cdsForPag.EmptyDataSet;
   If Not verificadatosdelasociado Then
   Begin
      MessageDlg('Datos del asociado no se han registrado correctamente', mtInformation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('Desea Generar Liquidación?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.montoliquidacionanterior := 0;
      DM1.calculaliquidacion;  // Calcula Cuenta Individual
      xultmesapo := Copy(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString, 1, 4) + Copy(DM1.cdsExpLiq.FieldByName('PVSULTAPO').AsString, 6, 2);
      DM1.CalculaNivelacionesDevoluciones(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString, xultmesapo);
      DM1.calcularetencion(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
      DM1.calculaCreditoCCI(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
      // Inicio: PRE_202211_HPC
      // Se añade nueva regla para las nivelaciones de aportes COVID-19
      If (((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString = '0895') And
          ((DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime < StrToDate('16/03/2020')) Or (DM1.cdsExpLiq.FieldByName('ASOFECFAL').AsDateTime > StrToDate('30/04/2022'))))
            Or ((DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString = '02') And (DM1.cdsExpLiq.FieldByName('CODCAUCES').AsString <> '0895'))
            Or (DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString <> '02')) Then
      Begin
         DM1.calculacreditos(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
         DM1.calculafondosolidario(DM1.cdsExpLiq.FieldByName('ASOID').AsString);
      End;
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
      If DM1.xSgr = 'G' Then
         btncerrar.OnClick(btncerrar);
   End;
End;

Procedure TFCalculoLiquidacion.btncerrarClick(Sender: TObject);
Var xSql: String;
Begin
   xSql := 'Begin'
   +' SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
   +quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + ');'
   +' End; ';
   DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
   FCalculoLiquidacion.Close;
End;

Function TFCalculoLiquidacion.verificadatosdelasociado: Boolean;
Begin
   If DM1.cdsAsociado.FieldByName('ASOAPENOMDNI').AsString = '' Then
   Begin
      MessageDlg('Ingrese los apellidos y nombre(s) del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If DM1.cdsAsociado.FieldByName('ASODNI').AsString = '' Then
   Begin
      MessageDlg('Ingrese el DNI del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If DM1.cdsAsociado.FieldByName('ASODIR').AsString = '' Then
   Begin
      MessageDlg('Ingrese la dirección del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If DM1.cdsAsociado.FieldByName('ZIPID').AsString = '' Then
   Begin
      MessageDlg('Ingrese el ubigeo del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If DM1.cdsAsociado.FieldByName('ASOCODMOD').AsString = '' Then
   Begin
      // INICIO: HPC_201704_PRE
      // Se añade tilde a la palabra "codigo"
      // MessageDlg('Ingrese el codigo modular del asociado', mtInformation, [mbOk], 0);
      MessageDlg('Ingrese el código modular del asociado', mtInformation, [mbOk], 0);
      // FIN: HPC_201704_PRE
      Result := False;
      Exit;
   End;

   If (DM1.cdsAsociado.FieldByName('USEID').AsString = '') Then
   Begin
      MessageDlg('Ingrese la ugel del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If (DM1.cdsAsociado.FieldByName('UPAGOID').AsString = '') Then
   Begin
      MessageDlg('Ingrese la unidad de pago del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   If (DM1.cdsAsociado.FieldByName('UPROID').AsString = '') Then
   Begin
      MessageDlg('Ingrese la unidad de proceso del asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End;
   Result := True;
End;

Function TFCalculoLiquidacion.verificasicobraelasociado: Boolean;
Begin
   If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '' Then
   Begin
      MessageDlg('Ingrese la forma de pago al asociado', mtInformation, [mbOk], 0);
      Result := False;
      Exit;
   End
   Else
   Begin
    // Si es por cheque
      If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '01' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('BANCOID').AsString <> '03' Then
         Begin
            MessageDlg('Banco errado para la forma de pago', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End;
    // Si es por Giro
      If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '05' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('BANCOID').AsString <> '04' Then
         Begin
            MessageDlg('Banco errado para la forma de pago', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
         If DM1.cdsExpLiq.FieldByName('AGENBCOID').AsString = '' Then
         Begin
            MessageDlg('Ingrese el código de agencia del banco de la nación', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End;
    // Si es por abono en cuenta
      If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '06' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('BANCOID').AsString <> '04' Then
         Begin
            MessageDlg('Banco errado para la forma de pago', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
         If DM1.cdsAsociado.FieldByName('ASONCTA').AsString = '' Then
         Begin
            MessageDlg('Ingrese el número de cuenta del banco de la nación del asociado', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End;
    // Si es por libreta de ahorros
      If DM1.cdsExpLiq.FieldByName('FORPAGOID').AsString = '11' Then
      Begin
         If DM1.cdsExpLiq.FieldByName('BANCOID').AsString <> '03' Then
         Begin
            MessageDlg('Banco errado para la forma de pago', mtInformation, [mbOk], 0);
            Result := False;
            Exit;
         End;
      End;
   End;
   Result := True;
End;

Procedure TFCalculoLiquidacion.FormClose(Sender: TObject;
   Var Action: TCloseAction);
Begin
   Action := caFree;
End;

// Inicio: PRE_202404_HPC
// Se valida inconsistencia al momento de mostrar el expediente virtual.
procedure TFCalculoLiquidacion.btndocvirtClick(Sender: TObject);
var
   xTexto, Response: String;
   HTTPClient: TidHTTP;
   ImageStream: TIdMultipartFormDataStream;
   Params: TStringList;
   xServerImg:String;
begin

   If btndocvirt.Caption = 'Ver doc. virtual' Then
   Begin
      btndocvirt.Caption := 'Cerrar doc. virtual';
      FCalculoLiquidacion.ClientHeight := 949;
      FCalculoLiquidacion.Top := trunc((1080 - FCalculoLiquidacion.ClientHeight)/2);
      FCalculoLiquidacion.ClientWidth := 1037;
      FCalculoLiquidacion.Left :=  trunc((1920 - FCalculoLiquidacion.ClientWidth)/2);
   End
   Else
   Begin
      btndocvirt.Caption := 'Ver doc. virtual';
      FCalculoLiquidacion.ClientHeight := 154;
      FCalculoLiquidacion.Top := trunc((1080 - FCalculoLiquidacion.ClientHeight)/2);
      FCalculoLiquidacion.ClientWidth := 1037;
      FCalculoLiquidacion.Left :=  trunc((1920 - FCalculoLiquidacion.ClientWidth)/2);
   End;

   Try
      xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
     Try
        xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString;
        WebBrowser1.Navigate(xTexto);
     Finally
     End;
   Except
      MessageDlg('HAY PROBLEMAS AL CONECTARSE CON EL SERVIDOR', mtWarning, [mbOk], 0);
   End;

end;
// Fin: PRE_202404_HPC

// Inicio: PRE_202404_HPC - Procedimiento para mostrar seguimiento de expedientes
procedure TFCalculoLiquidacion.btnnuesegClick(Sender: TObject);
begin
   If (DM1.cdsExpLiq.FieldByName('GENPORWEB').AsString = 'S')  And (DM1.cdsExpLiq.FieldByName('VERSEDE').AsString <> 'S') Then
   Begin
      MessageDlg('Expediente generado por Web. Debe tener flag de verificado por Sede Central.', mtInformation, [mbOk], 0);
      Exit;
   End;
   DM1.xFlgSeguimiento := '3';
   Try
      FNueSegExp := TFNueSegExp.Create(Self);
      FNueSegExp.ShowModal;
   Finally
      FNueSegExp.Free;
   End;
   btncerrar.OnClick(btncerrar);
end;
// Fin: PRE_202404_HPC - Procedimiento para mostrar seguimiento de expedientes



procedure TFCalculoLiquidacion.btnVisualizarNavegadorClick(
  Sender: TObject);
  var xServerImg,xTexto:String;
begin
   xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
   Try
      xTexto := xServerImg+'SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsExpLiq.FieldByName('PVSTIPBEN').AsString;
      DM1.AbreNavegador(xTexto);
   Finally
   End;

end;

End.

