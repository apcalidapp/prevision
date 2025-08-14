// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : TFapecardes
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : APERTURA DE LA CARTA DE DESIGNATARIO
// Actualizaciones
// HPC_201302_PRE  : AÑADIR EN LA TABLA PVS303 LOS CAMPOS DIRECCION DEL DESIGNATARIO,  CODIGO ZIP DE LA DIRECCION DEL DESIGNATARIO,
//                   TELEFONO FIJO DE REFERENCIA DEL DESIGNATARIO Y TELEFONO CELULAR DE REFERENCIA DEL DESIGNATARIO.
// SPP_201303_PRE  : El pase a producción se realiza a partir del HPC_201302_PRE
// HPC_201304_PRE  : Se añade en el combo tipo de relación SOBRINOS Y OTROS PARA EL DETALLE DE LA CARTA DE DESIGNATARIO
// SPP_201305_PRE  : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201402_PRE  : Se añade al mantenimiento de cartas de designatarios el campo de apellido de casada.
// SPP_201403_PRE  : Se realiza el pase a producción a partir del pase HPC_201402_PRE.
// HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
// HPC_201703_PRE : Se graba email del designatario
// HPC_201809_PRE : Se modifica la opción de mantenimiento de beneficiarios de la carta de designación
// PRE_202104_HPC  : Se añade campo de causa de cese y se modifica la condición.
// PRE_202106_HPC  : Se adiciona filtro de ANULACIÓN, tambien Trasnferencia interbancaria para familiares que cobran y casos que vienen del canal web
// PRE_202201_HPC  : Se modifica para que el botón de insertar este deshabilitado cuando proviene de un CANAL
// PRE_202202_HPC  : Se adiciona columna de cuenta interbancaria
// PRE_202207_HPC : Se añaden campos para el manejo de la forma de pago 22.
// PRE_202211_HPC : Se añade campo para visualizar y actualizar apellido de casada del tutor.
// PRE_202401_HPC : Se retira modificaciones de los canales
unit PRE264;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, DB, DBClient, Mask,
  ExtCtrls, wwdbdatetimepicker, Buttons;

type
  TFapecardes = class(TForm)
    gbcartas: TGroupBox;
    Label1: TLabel;
    pnlasocodmod: TPanel;
    Label7: TLabel;
    Panel2: TPanel;
    meAsoDocNum: TMaskEdit;
    Label3: TLabel;
    Panel1: TPanel;
    meAsoApeNomDni: TMaskEdit;
    dbdtpfecape: TwwDBDateTimePicker;
    meobs: TMaskEdit;
    Label2: TLabel;
    Label4: TLabel;
    dbgdeudos: TwwDBGrid;
    dbgbinserta: TwwIButton;
    btnGrabar: TBitBtn;
    btnCerrar: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    meAsocodmod: TMaskEdit;
    Panel3: TPanel;
    medsgnro: TMaskEdit;
    Panel4: TPanel;
    medsgfrec: TMaskEdit;
    btnElimina: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure dbgbinsertaClick(Sender: TObject);
    procedure btnCerrarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    function validagrabacion:Boolean;
    procedure btnGrabarClick(Sender: TObject);
    procedure btnEliminaClick(Sender: TObject);
    procedure dbgdeudosDblClick(Sender: TObject);
  private
    { Private declarations }
// Inicio HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
    sModLiqR : String;
// Fin    HPC_201604_PRE : Contabilizar Extornos y Modificar forma de pago y Beneficios
//Inicio PRE_202106_HPC
     xCODCARBE: string;
//Fin PRE_202106_HPC
  public
    { Public declarations }
  end;

var
  Fapecardes: TFapecardes;

implementation
// Inicio: HPC_201809_PRE
// Se añade la unidad de mantenimiento de familiares
// uses PREDM, PRE265;
uses PREDM, PRE265, PRE240;
// Fin: HPC_201809_PRE

{$R *.dfm}

Procedure TFapecardes.FormActivate(Sender: TObject);
Var xSql:String;
    xporc :Double;
Begin
   xSQL := 'SELECT CIAID, PVSEXPNRO, PVSTIPBEN, ASOID, ASOCODMOD, ASOCODAUX, PVSESTADO,'
   +' PVSCAUSA, FORPAGOID, BANCOID, PVSULTAPO, USUARIO, FREG, HREG, AGENBCOID,NVL(CODCAUCES,''XXXX'')CODCAUCES,'
   +' REPRID, PVSCOBASO, ASOAPENOMDNI, ASONCTA, PVSLBENNR, PVSLFECBE, ASORESNOM,'
   +' ASOFRESNOM, ASORESCESE, ASOFRESCESE, ASOFECNAC, TIPDOCCOD, ASODOCNUM, ASODNI,'
   +' ASOFECINV, ASOFECFAL, DISORIEXP, USU_ANU, FEC_ANU, COM_ANU, CODOTRDOCIDE, NUMOTRDOCIDE,'
   +' PVSFECEXP, USUCREEXP, CODCAREXP'
   +' FROM DB2ADMIN.PVS301'
   +' WHERE ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString)
   +' AND FREG = (select max(FREG) from DB2ADMIN.PVS301 where ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString)+')';
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   DM1.xCnd := '';
   meobs.Text := DM1.cdsMaestCartas.FieldByName('DSGOBS').AsString;
   DM1.cdsdetcardes.EmptyDataSet;
   dbgdeudos.ColumnByName('DNI').FooterValue := 'TOTALES';
   dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',0);
   medsgnro.Text       := DM1.cdsMaestCartas.FieldByName('DSGNRO').AsString;
   medsgfrec.Text      := DM1.cdsMaestCartas.FieldByName('DSGFREC').AsString;
   meAsocodmod.Text    := DM1.cdsMaestCartas.FieldByName('ASOCODMOD').AsString;
   meAsoApeNomDni.Text := DM1.cdsMaestCartas.FieldByName('ASOAPENOMDNI').AsString;
   meAsoDocNum.Text    := DM1.cdsMaestCartas.FieldByName('ASODNI').AsString;
   dbdtpfecape.Date    := Date;
   // Inicio: PRE_202401_HPC
   // Se retira opcion de canales
   // If DM1.xCanal = 'S' Then
   //    xSql :='SELECT A.FAMAPEPAT DSGAPEPAT ,A.FAMAPEMAT DSGAPEMAT,A.FAMNOMBRE DSGNOMBR,A.FAMRELID DSGTREL,'
   //     +''' '' DSGOTRTIPREL, A.FAMFECNAC DSGFNAC,A.FAMSEXO DSGSEX,A.FAMNUMDOC DSGDNI,A.FAMPORC DSGPORC,'
   //     +'     A.FAMDIRECC DSGDIRDES,'' '' DSGZIPIDDES,'' ''DSGTELFIJDES, A.FAMTELF DSGTELMOVDES,A.CTAAHO,A.CTAAHOCCI,'
   //     +''' '' DSGTAPEP,'' ''DSGTAPEM,'' ''DSGTNOMB,'' ''DSGTDNI,'' ''FORPAGOID,'' '' BANCOID,'' '' AGENBCOID,'
   //     // Inicio: PRE_202211_HPC
   //     // Se añade campos COBRATUT, APECASTUT de la tabla de familiares
   //     // +'     B.PARENDES, '' '' DSGAPECAS, '' '' EMAILDES, '' '' MENEDAD,A.ROWID FILA '
   //     +'     B.PARENDES, '' '' DSGAPECAS, '' '' EMAILDES, '' '' MENEDAD,A.ROWID FILA, A.CTAAHO_BCP, A.COBRATUT, A.APECASTUT'
   //     // Fin: PRE_202211_HPC
   //     +' FROM APO203 A, TGE149 B WHERE A.ASOID = '+QuotedStr(DM1.cdsMaestCartas.Fieldbyname('ASOID').asstring)
   //     +'  AND A.CODCARBEN = '+QuotedStr(DM1.cdsMaestCartas.Fieldbyname('CODCARBEN').asstring)
   //     +'  AND NVL(A.ANULADO,''N'')<>''S'' '
   //     +'  AND A.FAMRELID = B.PARENID(+)'
   // Else
   // Fin: PRE_202401_HPC
   xSql := 'SELECT A.DSGAPEPAT, A.DSGAPEMAT, A.DSGNOMBR, A.DSGTREL, A.DSGOTRTIPREL,  A.DSGFNAC, A.DSGSEX, A.DSGDNI, A.DSGPORC, A.DSGDIRDES, A.DSGZIPIDDES, A.DSGTELFIJDES,'
   +' A.DSGTELMOVDES, A.DSGTAPEP,A.CTAAHO,A.CTAAHOCCI, A.CTAAHO_BCP, A.COBRATUT,'
   +' A.DSGTAPEM, A.DSGTNOMB, A.DSGTDNI, A.FORPAGOID, A.BANCOID, A.AGENBCOID, B.PARENDES, A.DSGAPECAS, A.EMAILDES, A.MENEDAD, A.ROWID FILA, A.CTAAHO_BCP'
   +' FROM PVS303 A, TGE149 B WHERE A.ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString)
   +' AND DSGNRO = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('DSGNRO').AsString)+' AND A.DSGTREL = B.PARENID(+)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   DM1.cdsdetcardes.EmptyDataSet;
   xporc := 0;
   While Not DM1.cdsQry.Eof Do
   Begin
      DM1.cdsdetcardes.Append;
      DM1.cdsdetcardes.FieldByName('APEPAT').AsString       := DM1.cdsQry.FieldByName('DSGAPEPAT').AsString;
      DM1.cdsdetcardes.FieldByName('APEMAT').AsString       := DM1.cdsQry.FieldByName('DSGAPEMAT').AsString;
      DM1.cdsdetcardes.FieldByName('APECAS').AsString       := DM1.cdsQry.FieldByName('DSGAPECAS').AsString; // SPP_201403_PRE
      DM1.cdsdetcardes.FieldByName('APENOM').AsString       := DM1.cdsQry.FieldByName('DSGNOMBR').AsString;
      DM1.cdsdetcardes.FieldByName('TIPREL').AsString       := DM1.cdsQry.FieldByName('DSGTREL').AsString;
      DM1.cdsdetcardes.FieldByName('EMAILDES').AsString       := DM1.cdsQry.FieldByName('EMAILDES').AsString;
      DM1.cdsdetcardes.FieldByName('PARENDES').AsString     := DM1.cdsQry.FieldByName('PARENDES').AsString;
      DM1.cdsdetcardes.FieldByName('DSGOTRTIPREL').AsString := DM1.cdsQry.FieldByName('DSGOTRTIPREL').AsString;
      DM1.cdsdetcardes.FieldByName('FECNAC').AsDateTime  := DM1.cdsQry.FieldByName('DSGFNAC').AsDateTime;
      DM1.cdsdetcardes.FieldByName('SEXO').AsString      := DM1.cdsQry.FieldByName('DSGSEX').AsString;
      DM1.cdsdetcardes.FieldByName('DNI').AsString       := DM1.cdsQry.FieldByName('DSGDNI').AsString;
      DM1.cdsdetcardes.FieldByName('PORC').AsFloat       := DM1.cdsQry.FieldByName('DSGPORC').AsFloat;
      xporc := xporc + DM1.cdsdetcardes.FieldByName('PORC').AsFloat;
      DM1.cdsdetcardes.FieldByName('DSGDIRDES').AsString    := DM1.cdsQry.FieldByName('DSGDIRDES').AsString;
      DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString  := DM1.cdsQry.FieldByName('DSGZIPIDDES').AsString;
      DM1.cdsdetcardes.FieldByName('DSGTELFIJDES').AsString := DM1.cdsQry.FieldByName('DSGTELFIJDES').AsString;
      DM1.cdsdetcardes.FieldByName('DSGTELMOVDES').AsString := DM1.cdsQry.FieldByName('DSGTELMOVDES').AsString;
      DM1.cdsdetcardes.FieldByName('APEPATTUT').AsString := DM1.cdsQry.FieldByName('DSGTAPEP').AsString;
      DM1.cdsdetcardes.FieldByName('APEMATTUT').AsString := DM1.cdsQry.FieldByName('DSGTAPEM').AsString;
      DM1.cdsdetcardes.FieldByName('NOMTUT').AsString    := DM1.cdsQry.FieldByName('DSGTNOMB').AsString;
      DM1.cdsdetcardes.FieldByName('DNITUT').AsString    := DM1.cdsQry.FieldByName('DSGTDNI').AsString;
      DM1.cdsdetcardes.FieldByName('FORPAGID').AsString  := DM1.cdsQry.FieldByName('FORPAGOID').AsString;
      DM1.cdsdetcardes.FieldByName('BANCOID').AsString   := DM1.cdsQry.FieldByName('BANCOID').AsString;
      DM1.cdsdetcardes.FieldByName('AGEBCOID').AsString  := DM1.cdsQry.FieldByName('AGENBCOID').AsString;
      DM1.cdsdetcardes.FieldByName('MENEDAD').AsString   := DM1.cdsQry.FieldByName('MENEDAD').AsString;
      DM1.cdsdetcardes.FieldByName('CTAAHO').AsString    := DM1.cdsQry.FieldByName('CTAAHO').AsString;
      DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString := DM1.cdsQry.FieldByName('CTAAHOCCI').AsString;
      // Inicio: PRE_202207_HPC
      DM1.cdsdetcardes.FieldByName('CTAAHO_BCP').AsString := DM1.cdsQry.FieldByName('CTAAHO_BCP').AsString;
      DM1.cdsdetcardes.FieldByName('COBRATUT').AsString := DM1.cdsQry.FieldByName('COBRATUT').AsString;
      // Fin: PRE_202207_HPC
      DM1.cdsdetcardes.FieldByName('FILA').AsString      := DM1.cdsQry.FieldByName('FILA').AsString;
      DM1.cdsdetcardes.Post;
      DM1.cdsQry.Next;
   End;
   dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',xporc);
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '02') And (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '06')  Then
   Begin
      btnElimina.Enabled  := True;
      btnGrabar.Enabled   := True;
      If DM1.xCanal = 'S' Then
         dbgbinserta.Enabled := False
      Else dbgbinserta.Enabled := True;
      dbdtpfecape.Enabled := True;
      meobs.Enabled       := True;
   End
   Else
   Begin
      dbdtpfecape.Enabled := False;
      meobs.Enabled       := False;
      btnElimina.Enabled  := False;
      btnGrabar.Enabled   := False;
      dbgbinserta.Enabled := False;
   End;
   xSql := 'SELECT a.pvslbennr FROM PVS306 a, PVS307 b '
        + 'WHERE ASOID = '''+DM1.cdsMaestCartas.FieldByName('ASOID').AsString+''' '
       +  ' and a.pvslbennr='''+DM1.cdsExpLiq.FieldByname('pvslbennr').AsString+''' and numbenori is not null '
       +  ' and a.pvslbennr = b.pvslbennr and pvslnofc is not null';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   sModLiqR := 'N';
   If DM1.cdsQry.RecordCount <= 0 then
   Begin
      btnElimina.Enabled  := True;
      btnGrabar.Enabled   := True;
      If DM1.xCanal = 'S' Then
         dbgbinserta.Enabled := False
      Else dbgbinserta.Enabled := True;
         dbdtpfecape.Enabled := True;
      meobs.Enabled       := True;
      sModLiqR := 'S';
   End;
   If DM1.cdsMaestCartas.FieldByName('DSGESTAD').AsString = '01' Then
   Begin
      dbdtpfecape.Enabled := True;
      meobs.Enabled := True;
   End
   Else
   Begin
      dbdtpfecape.Enabled := False;
      meobs.Enabled := False;
   End;
End;

Procedure TFapecardes.dbgbinsertaClick(Sender: TObject);
Var xpor:Double;
begin
   DM1.xSgr := 'D';
   DM1.xCnd := 'I';
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '02') And (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '06') Then
   Begin
      Try
         FManFami := TFManFami.create(Self);
         FManFami.ShowModal;
      Finally
         FManFami.Free;
      End;
      If DM1.xFlg = 'S' Then
      Begin
         xpor := 0;
         DM1.cdsdetcardes.First;
         While Not DM1.cdsdetcardes.Eof Do
         Begin
            xpor := xpor + DM1.cdsdetcardes.FieldByName('PORC').AsFloat;
           DM1.cdsdetcardes.Next;
         End;
         dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',xpor);
      End;
   End
   Else
      If sModLiqR='S' Then
      Begin
         Try
            FManFami := TFManFami.create(Self);
            FManFami.ShowModal;
         Finally
            FManFami.Free;
         End;
         If DM1.xFlg = 'S' Then
         Begin
            xpor := 0;
            DM1.cdsdetcardes.First;
            While Not DM1.cdsdetcardes.Eof Do
            Begin
               xpor := xpor + DM1.cdsdetcardes.FieldByName('PORC').AsFloat;
               DM1.cdsdetcardes.Next;
            End;
            dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',xpor);
         End;
      End;

End;

Procedure TFapecardes.btnCerrarClick(Sender: TObject);
Begin
  If DM1.xCnd = 'N' Then
  Begin
    If MessageDlg('¿ Seguro de salir sin actualizar la apertura de carta ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
    Begin
      Fapecardes.Close;
    End;
  End
  Else
    Fapecardes.Close;
End;

procedure TFapecardes.FormKeyPress(Sender: TObject; var Key: Char);
begin
If Key = #13 Then
    begin
     Key := #0;
     Perform(CM_DIALOGKEY, VK_TAB, 0);
    end;
end;

function TFapecardes.validagrabacion: Boolean;
Var totpor:Double;
begin
   DM1.cdsdetcardes.First;
   totpor := 0;
   If DM1.xCanal <> 'S' Then
   Begin
      While Not DM1.cdsdetcardes.Eof Do
      Begin
         totpor := totpor + DM1.cdsdetcardes.FieldByName('PORC').AsFloat;
         DM1.cdsdetcardes.Next;
      End;
      If totpor < 100 Then
      Begin
         MessageDlg('No se ha cubierto el 100%', mtInformation, [mbOk], 0);
         Result := False;
         btnCerrar.SetFocus;
         Exit;
      End;
      If totpor > 100 Then
      Begin
         MessageDlg('El total porcentaje ha excedido el 100%', mtInformation, [mbOk], 0);
         Result := False;
         btnCerrar.SetFocus;
         Exit;
      End;
   End;
   Result := True;
end;

procedure TFapecardes.btnGrabarClick(Sender: TObject);
Var xSql:String;
begin
   If  DM1.cdsdetcardes.RecordCount=0 Then
   Begin
      ShowMessage('No existe datos para grabar, verifique');
      exit;
   End;
   If validagrabacion Then
   Begin
      If MessageDlg('¿ Seguro de actualizar la carta de designación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         DM1.xCnd := 'S';
         xSql := 'DELETE PVS303 WHERE ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS302 SET DSGESTAD = '+QuotedStr('02')+', DSGFAPER= '+QuotedStr(dbdtpfecape.Text)+', USUAPE= '+QuotedStr(DM1.wUsuario)
             +', FECAPER = '+QuotedStr(dbdtpfecape.Text)+', DSGOBS = '+QuotedStr(meobs.Text)
             +'  WHERE ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString)+' AND DSGNRO = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('DSGNRO').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      // Inicio: PRE_202401_HPC
      // Se retira opción de canales
      // IF DM1.xCanal <> 'S' Then
      // Begin
      // Fin: PRE_202401_HPC
         DM1.cdsdetcardes.First;
         While Not DM1.cdsdetcardes.Eof Do
         Begin
            xSql := 'INSERT INTO PVS303 (CIAID, DSGNRO, ASOID, DSGTREL, DSGAPEPAT, DSGAPEMAT, DSGNOMBR, DSGFNAC, DSGSEX,'
            +' DSGPORC, DSGTAPEP, DSGTAPEM, DSGTNOMB, DSGTDNI, DSGDNI, FORPAGOID, BANCOID, AGENBCOID,CTAAHO,CTAAHOCCI, USUARIO, FREG, HREG, DSGDIRDES, DSGZIPIDDES,'
            +' DSGTELFIJDES, DSGTELMOVDES, DSGOTRTIPREL, DSGAPECAS, EMAILDES, MENEDAD, CTAAHO_BCP, COBRATUT, DSGTAPECAS)'
            +' VALUES (''02'','+QuotedStr(DM1.cdsMaestCartas.FieldByName('DSGNRO').AsString)+','+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('TIPREL').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('APEPAT').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('APEMAT').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('APENOM').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('FECNAC').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('SEXO').AsString)
            +','+DM1.cdsdetcardes.FieldByName('PORC').AsString+','+QuotedStr(DM1.cdsdetcardes.FieldByName('APEPATTUT').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('APEMATTUT').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('NOMTUT').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('DNITUT').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('DNI').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('FORPAGID').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('BANCOID').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('AGEBCOID').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('CTAAHO').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('CTAAHOCCI').AsString)+','+QuotedStr(DM1.wUsuario)+', TO_DATE(SYSDATE)'+', SYSDATE'
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('DSGDIRDES').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('DSGZIPIDDES').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('DSGTELFIJDES').AsString)+','+QuotedStr(DM1.cdsdetcardes.FieldByName('DSGTELMOVDES').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('DSGOTRTIPREL').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('APECAS').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('EMAILDES').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('MENEDAD').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('CTAAHO_BCP').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('COBRATUT').AsString)
            +','+QuotedStr(DM1.cdsdetcardes.FieldByName('APECASTUT').AsString)
            +' )';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            DM1.cdsdetcardes.Next;
         End;
      End;
      MessageDlg('Apertura de la carta Ok', mtInformation, [mbOk], 0);
      DM1.xFlg := 'S';
      Fapecardes.Close;
   End;
end;

procedure TFapecardes.btnEliminaClick(Sender: TObject);
Var xporc :Double;
begin
//Inicio PRE_202106_HPC
{  DM1.xCnd := 'N';
  DM1.cdsdetcardes.Delete;
  DM1.cdsdetcardes.First;
  xporc := 0;
  While Not DM1.cdsdetcardes.Eof Do
  Begin
    xporc := xporc + DM1.cdsdetcardes.fieldByName('PORC').AsFloat;
    DM1.cdsdetcardes.Next;
  End;
  dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',xporc); }
//Fin PRE_202106_HPC
end;

procedure TFapecardes.dbgdeudosDblClick(Sender: TObject);
Var xporc :Double;
    XSQL:String;
begin
   If  DM1.cdsdetcardes.RecordCount=0 Then
   Begin
      ShowMessage('No existe datos para actualizar, verifique');
      Exit;
   End;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '02') And (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString <> '06') Then
   Begin
      DM1.xSgr := 'D';
      DM1.xCnd := 'M';
      If DM1.cdsMaestCartas.FieldByName('PVSLBENNR').AsString = '' Then
      Begin
         Try
            FManFami := TFManFami.create(Self);
            FManFami.ShowModal;
         Finally
            FManFami.Free;
            If DM1.xSgr <> 'D' Then FormActivate(self);
         End;
      End;
      xporc := 0;
      DM1.cdsdetcardes.First;
      While Not DM1.cdsdetcardes.Eof Do
      Begin
         xporc := xporc + DM1.cdsdetcardes.FieldByName('PORC').AsFloat;
         DM1.cdsdetcardes.Next;
      End;
      dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',xporc);
   End
   Else
      If sModLiqR='S' Then
      Begin
         DM1.xCnd := 'N';
         DM1.xSgr := 'M';
         Try
            Fingdeucar := TFingdeucar.create(Self);
            Fingdeucar.ShowModal;
         Finally
            Fingdeucar.Free;
         End;
         xporc := 0;
         DM1.cdsdetcardes.First;
         While Not DM1.cdsdetcardes.Eof Do
         Begin
            xporc := xporc + DM1.cdsdetcardes.FieldByName('PORC').AsFloat;
            DM1.cdsdetcardes.Next;
         End;
         dbgdeudos.ColumnByName('PORC').FooterValue := FormatFloat('###,###,##0',xporc);
      End;
End;

end.
