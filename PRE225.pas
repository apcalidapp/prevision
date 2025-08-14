// Inicio Uso Estándares: 01/08/2011
// Unidad               : Previsión Social
// Formulario           : Fexpedientesliquidaciones
// Fecha de Creación    : 01/08/2023
// Autor                : Sistemas
// Objetivo             : Liquidación virtual.
// Actualizaciones:
// HPC_202304_PRE       : Creación
// HPC_202501_PRE       : Se añade panel para mostrar el comentarios de las liquidaciones anuladas.

unit PRE225;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, wwdbdatetimepicker, StdCtrls, ExtCtrls, Buttons, Mask, Wwdbigrd,
  Grids, Wwdbgrid, ComCtrls, db, wwdblook;

type
  TFexpedientesliquidaciones = class(TForm)
    gbfechas: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbdtpiniciovir: TwwDBDateTimePicker;
    dbdtpfinalvir: TwwDBDateTimePicker;
    rgtipbenefvir: TRadioGroup;
    btnfiltrarvir: TBitBtn;
    btnlimpiavir: TBitBtn;
    GroupBox2: TGroupBox;
    rgbuscavir: TRadioGroup;
    mebuscavir: TMaskEdit;
    btnbuscavir: TBitBtn;
    dbgExpBenVirtual: TwwDBGrid;
    btncerrar: TBitBtn;
    rgestexp: TRadioGroup;
    btnAExcel: TBitBtn;
    lblNumReg: TLabel;
    lblRegistros: TLabel;
    GroupBox1: TGroupBox;
    dblUsuarioLiquida: TwwDBLookupCombo;
    cbAccionAnteriorAnulado: TCheckBox;
    BitBtn1: TBitBtn;
    // HPC_202501_PRE: Se añaden componentes para mostrar información de la anulación de la liquidación.
    pnlanula: TPanel;
    gbanulado: TGroupBox;
    lblusuanu: TLabel;
    lblfecanu: TLabel;
    Label5: TLabel;
    Panel1: TPanel;
    meusuanu: TMaskEdit;
    Panel2: TPanel;
    mefecanu: TMaskEdit;
    Panel3: TPanel;
    memoobsanu: TMemo;
    // Fin.
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
    procedure rgestexpvirClick(Sender: TObject);
    procedure rgtipbenefvirClick(Sender: TObject);
    procedure btnfiltrarvirClick(Sender: TObject);
    procedure btnlimpiavirClick(Sender: TObject);
    procedure btnbuscavirClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure dbgExpBenVirtualDblClick(Sender: TObject);
    procedure rgbuscavirClick(Sender: TObject);
    procedure btnAExcelClick(Sender: TObject);
    procedure LlenarUsuariosLiquida;
    procedure dbgExpBenVirtualCalcCellColors(Sender: TObject;
      Field: TField; State: TGridDrawState; Highlight: Boolean;
      AFont: TFont; ABrush: TBrush);
    // HPC_202501_PRE: Procedimiento para mostrar información de la anulación de la liquidación.
    procedure dbgExpBenVirtualCellChanged(Sender: TObject);
  private
    { Private declarations }
  public
    xFiltro, xBusca, xSqlFiltroExp, xSqlFilroLiq:String;
    { Public declarations }
  end;

var
  Fexpedientesliquidaciones: TFexpedientesliquidaciones;

implementation

uses PREDM, PRE241, PRE229;

{$R *.dfm}




procedure TFexpedientesliquidaciones.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
end;

procedure TFexpedientesliquidaciones.FormActivate(Sender: TObject);
begin
   dbdtpiniciovir.Color := clScrollBar;
   dbdtpfinalvir.Color  := clScrollBar;
   gbfechas.Enabled := False;
   dbdtpiniciovir.Enabled := False;
   dbdtpfinalvir.Enabled := False;
   If DM1.cdsExpLiq.Active = True Then DM1.cdsExpLiq.Close;
   LlenarUsuariosLiquida;
   cbAccionAnteriorAnulado.Visible:=false;
   btnfiltrarvir.OnClick(btnfiltrarvir);
   rgestexp.ItemIndex   := 1;
   rgbuscavir.ItemIndex := 0;
   mebuscavir.Width := 318;
end;



procedure TFexpedientesliquidaciones.rgestexpvirClick(Sender: TObject);
begin
   If DM1.cdsExpLiq.Active = True Then DM1.cdsExpLiq.Close;
end;

procedure TFexpedientesliquidaciones.rgtipbenefvirClick(Sender: TObject);
begin
   lblRegistros.Caption:='0';
   dbdtpiniciovir.Enabled := True;
   dbdtpfinalvir.Enabled := True;
   dbdtpiniciovir.Color := clWindow;
   dbdtpfinalvir.Color  := clWindow;
   If DM1.cdsExpLiq.Active = True Then DM1.cdsExpLiq.Close;
   If rgestexp.ItemIndex = 0 Then
   Begin
      dbdtpiniciovir.Text := '';
      dbdtpfinalvir.Text := '';
      dbdtpiniciovir.Color := clScrollBar;
      dbdtpfinalvir.Color  := clScrollBar;
      gbfechas.Enabled := False;
      dbdtpiniciovir.Enabled := False;
      dbdtpfinalvir.Enabled := False;
   End;
   If rgestexp.ItemIndex = 1 Then
   Begin
      gbfechas.Caption := ' Fechas del expediente ';
      gbfechas.Enabled := True;
      dbdtpiniciovir.SetFocus;
   End;
   If rgestexp.ItemIndex = 2 Then
   Begin
      gbfechas.Caption := ' Fechas de la liquidación ';
      gbfechas.Enabled := True;
      dbdtpiniciovir.SetFocus;
   End;
   cbAccionAnteriorAnulado.Visible:=(rgestexp.itemindex=2);
end;

procedure TFexpedientesliquidaciones.btnfiltrarvirClick(Sender: TObject);
Var xfechas:String;
begin
   // Verificando si se incluye fechas
   If (Trim(dbdtpiniciovir.Text) <> '') Or (Trim(dbdtpfinalvir.Text) <> '') Then
   Begin
      If Trim(dbdtpiniciovir.Text) = '' Then
      Begin
         MessageDlg('Debe registrar fecha de incio.', mtError, [mbRetry], 0);
         dbdtpiniciovir.SetFocus;
         Exit;
      End;
      If Trim(dbdtpfinalvir.Text) = '' Then
      Begin
         MessageDlg('Debe registrar fecha final.', mtError, [mbRetry], 0);
         dbdtpfinalvir.SetFocus;
         Exit;
      End;
      If dbdtpfinalvir.Date > DM1.FechaSys Then
      Begin
         MessageDlg('Fecha final no puede ser mayor al día de hoy.', mtError, [mbRetry], 0);
         dbdtpfinalvir.SetFocus;
         Exit;
      End;
      If dbdtpiniciovir.Date > dbdtpfinalvir.Date Then
      Begin
         MessageDlg('Fecha inicial no puede ser mayor que fecha final.', mtError, [mbRetry], 0);
         dbdtpfinalvir.SetFocus;
         Exit;
      End;
   End;

   xSqlFiltroExp := 'SELECT * FROM (  '
      +' SELECT I.TIPOCANALDES, A.PVSESTADO, A.ASOID, A.PVSEXPNRO, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE,  A.PVSTIPBEN, A.PVSULTAPO,'
      +' A.FORPAGOID, A.BANCOID, A.AGENBCOID, A.ASONCTA, A.REPRID, A.FREG, A.DEPORIEXP, A.OFIORIEXP, TRUNC(A.FECRECEXP) FECRECEXP, NVL(A.CODCAUCES,''XXXX'') CODCAUCES,'
      +' B.ASOAPENOMDNI, B.ASOCODMOD, B.USEID, B.UPAGOID, B.UPROID,'
      +' CASE WHEN INSTR(B.ASODIR,CHR(39))>0 THEN REPLACE(B.ASODIR,CHR(39),'' '')  ELSE '
      +' CASE WHEN INSTR(B.ASODIR,CHR(34))>0 THEN REPLACE(B.ASODIR,CHR(34),'' '')  ELSE  B.ASODIR END END ASODIR, '
      +' B.ZIPID, B.ASODNI, A.PVSLBENNR, '
      +' CASE WHEN H.NROCTA<>A.CTAAHOCCI AND A.CTAAHOCCI IS NOT NULL THEN A.CTAAHOCCI ELSE H.NROCTA END CTAAHOCCI ,'
      +' F.TIPDOCDES, D.BENEFDES, D.BENEFABR, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.AUTDESAPO, B.FECAUTDESAPO,'
      +' A.CTAAHOCCI EXCTAAHOCCI, A.CTAAHO_BCP, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.TIPBENEF, TRUNC(A.PVSFECEXP) PVSFECEXP,'
      +' A.USUCREEXP, A.PVSCOBASO, A.FORSOLBEN, A.PVSTIPRET, A.VERSEDE, A.ASOCODAUX, A.ASOFECFAL,A.OBSERVADO, A.PVSLFECBE,'
      +' A.IDTRAVIRTUAL, C.PVSESTDES, A.USR_VERI_ACEPTA, A.FEC_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID, A.GENPORWEB, A.CODCAREXP, A.USUARIO, '
      // HPC_202501_PRE: Se añaden columnas para mostrar información de la anulación de la liquidación.
      // +' J.USUARIO USUARIO_LIQUIDA,NVL(J.APROBADO,''N'')APROBADO , J.ACCION_ANTERIOR, TO_CHAR(Y.FECHA,''DD/MM/YYYY'') FECHA_HOJ_CARGO, Y.FECHA FECHA_CARGO, DECODE(Y.FECHA, NULL, 1, 0) ORDEN '      
      +' J.USUARIO USUARIO_LIQUIDA, NVL(J.APROBADO,''N'') APROBADO , J.ACCION_ANTERIOR, TO_CHAR(Y.FECHA,''DD/MM/YYYY'') FECHA_HOJ_CARGO, Y.FECHA FECHA_CARGO, DECODE(Y.FECHA, NULL, 1, 0) ORDEN,'
      +' J.PVSESTLIQ, J.PVSFANUL, J.PVSUSUANUL, J.PVSMOTANUL'
      // Fin
      +' FROM PVS301 A, APO201 B, PVS102 C, TGE186 D, COB201 E, TGE159 F, SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB H, CRE_TIPO_CANAL_MAE I, PVS306 J, DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV X, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV Y '
      +' WHERE A.USR_VERI_ACEPTA IS NOT NULL'
      +' AND A.IDTRAVIRTUAL = H.CODSOL AND H.TIPOCANALCOD = I.TIPOCANALCOD'
      +' AND A.IDTRAVIRTUAL IS NOT NULL'
      +' AND A.ASOID = B.ASOID AND A.ASOID = B.ASOID'
      +' AND A.PVSESTADO = C.PVSESTDSG AND C.PVSDOC = ''E'' AND A.PVSTIPBEN = D.TIPBENEF'
      +' AND A.TIPDOCCOD = F.TIPDOCCOD(+) AND A.REPRID = E.REPRID(+)'
      +' AND J.CIAID(+)=A.CIAID AND J.PVSEXPNRO(+)=A.PVSEXPNRO '
      +' AND A.ASOID = X.ASOID(+) AND X.CODCAREXPEST(+) = ''PENDIENTE'' AND X.CODCAREXP = Y.CODCAREXP(+) ';

      If dbdtpiniciovir.Text <> '' Then
      Begin
         If rgestexp.ItemIndex = 1 Then // Aceptado
            xSqlFiltroExp := xSqlFiltroExp + ' AND TRUNC(A.FEC_VERI_ACEPTA) >= '+QuotedStr(dbdtpiniciovir.Text)+' AND TRUNC(A.FEC_VERI_ACEPTA) <= '+QuotedStr(dbdtpfinalvir.Text);
         If rgestexp.ItemIndex = 2 Then // Liquidado
            xSqlFiltroExp := xSqlFiltroExp + ' AND TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpiniciovir.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpfinalvir.Text);
      End;


   If rgtipbenefvir.ItemIndex = 1 Then
      xSqlFiltroExp := xSqlFiltroExp + 'AND A.PVSTIPBEN = ''01''';
   If rgtipbenefvir.ItemIndex = 2 Then
      xSqlFiltroExp := xSqlFiltroExp + 'AND A.PVSTIPBEN = ''02''';

   If rgestexp.ItemIndex = 1 Then
      xSqlFiltroExp := xSqlFiltroExp + 'AND A.PVSESTADO IN (''01'', ''05'')';
   If rgestexp.ItemIndex = 2 Then
      xSqlFiltroExp := xSqlFiltroExp + 'AND A.PVSESTADO IN (''02'', ''06'')';
   If rgestexp.ItemIndex = 3 Then
      xSqlFiltroExp := xSqlFiltroExp + 'AND NVL(J.APROBADO,''N'') = ''S''';

   If Trim(dblUsuarioLiquida.text)<>'' then
   begin
     xSqlFiltroExp := xSqlFiltroExp + ' AND J.USUARIO='+QuotedStr(dblUsuarioLiquida.text);
   end;

   if cbAccionAnteriorAnulado.visible and cbAccionAnteriorAnulado.Checked then
   begin
     xSqlFiltroExp := xSqlFiltroExp + ' AND J.ACCION_ANTERIOR='+QuotedStr('ANULADO');
   end;
   {
   if rgestexp.ItemIndex=1 then //ACEPTADO
   begin
     xSqlFiltroExp := xSqlFiltroExp + ' ORDER BY A.PVSFECEXP,A.PVSEXPNRO ';
   end
   else
   begin
     xSqlFiltroExp := xSqlFiltroExp + ' ORDER BY Y.FECHA DESC';
   end;}
   xSqlFiltroExp := xSqlFiltroExp + ') ORDER BY ORDEN, FECHA_CARGO';


   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSqlFiltroExp);
   DM1.cdsExpLiq.Open;

   lblRegistros.Caption:=IntToStr(DM1.cdsExpLiq.RecordCount);
   dbgExpBenVirtual.Selected.Clear;
   dbgExpBenVirtual.Selected.Add('FECHA_HOJ_CARGO'#9'15'#9'Fecha~hoja cargo'#9#9);
   dbgExpBenVirtual.Selected.Add('TIPOCANALDES'#9'20'#9'Tipo~canal'#9#9);
   dbgExpBenVirtual.Selected.Add('ASODNI'#9'9'#9'DNI del~asociado'#9#9);
   dbgExpBenVirtual.Selected.Add('ASOCODMOD'#9'10'#9'Código~modular'#9#9);
   dbgExpBenVirtual.Selected.Add('ASOAPENOMDNI'#9'45'#9'Apellidos y nombre(s)~del asociado'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSEXPNRO'#9'12'#9'Número del~expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSFECEXP'#9'11'#9'Fecha~expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSLBENNR'#9'15'#9'N°~Liquidación'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSLFECBE'#9'10'#9'Fecha~liquidación'#9#9);   
   dbgExpBenVirtual.Selected.Add('BENEFABR'#9'16'#9'Tipo de~beneficio'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSESTDES'#9'16'#9'Estado del~expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('USUARIO_LIQUIDA'#9'10'#9'Usuario~liquida'#9#9);
   dbgExpBenVirtual.Selected.Add('APROBADO'#9'8'#9'Aprobado'#9#9);
   dbgExpBenVirtual.Selected.Add('ACCION_ANTERIOR'#9'10'#9'Acción~Anterior'#9#9);

   dbgExpBenVirtual.ApplySelected;
   dbgExpBenVirtual.DataSource := DM1.dsExpLiq;

end;

procedure TFexpedientesliquidaciones.btnlimpiavirClick(Sender: TObject);
begin
   rgtipbenefvir.ItemIndex := 0;
   rgbuscavir.ItemIndex := 0;
   mebuscavir.Text := '';
   dblUsuarioLiquida.text := '';
   lblRegistros.Caption:='0';
   If DM1.cdsExpLiq.Active = True Then DM1.cdsExpLiq.Close;
end;

procedure TFexpedientesliquidaciones.btnbuscavirClick(Sender: TObject);
begin
   If DM1.cdsExpLiq.Active = True Then
   Begin
      If rgbuscavir.ItemIndex = -1 Then
      Begin
         MessageDlg('Seleccione una opción antes de dar click en Buscar.', mtInformation, [mbOk], 0);
         mebuscavir.SetFocus;
         Exit;
      End;
      If Trim(mebuscavir.Text) = '' Then
      Begin
         MessageDlg('Debe digitar texto a buscar.', mtInformation, [mbOk], 0);
         mebuscavir.SetFocus;
         Exit;
      End;
      If rgbuscavir.ItemIndex = 0 Then
      Begin
         If Not DM1.cdsExpLiq.Locate('ASOAPENOMDNI',VarArrayof([mebuscavir.Text]),[loPartialKey]) Then
         Begin
            MessageDlg('No se ha ubicado el texto que desea buscar.', mtInformation, [mbOk], 0);
            mebuscavir.SetFocus;
            Exit;
         End;
      End;
      If rgbuscavir.ItemIndex = 1 Then
      Begin
         If Not DM1.cdsExpLiq.Locate('ASOCODMOD',VarArrayof([mebuscavir.Text]),[loPartialKey]) Then
         Begin
            MessageDlg('No se ha ubicado el texto que desea buscar.', mtInformation, [mbOk], 0);
            mebuscavir.SetFocus;
            Exit;
         End;
      End;
      If rgbuscavir.ItemIndex = 2 Then
      Begin
         If Not DM1.cdsExpLiq.Locate('ASODNI',VarArrayof([mebuscavir.Text]),[loPartialKey]) Then
         Begin
            MessageDlg('No se ha ubicado el texto que desea buscar.', mtInformation, [mbOk], 0);
            mebuscavir.SetFocus;
            Exit;
         End;
      End;
   End
   Else
   Begin
      If rgbuscavir.ItemIndex = -1 Then
      Begin
         MessageDlg('Seleccione una opción antes de dar click en Buscar.', mtInformation, [mbOk], 0);
         rgbuscavir.SetFocus;
         Exit;
      End;
      If Trim(mebuscavir.Text) = '' Then
      Begin
         MessageDlg('Debe digitar texto a buscar.', mtInformation, [mbOk], 0);
         mebuscavir.SetFocus;
         Exit;
      End;
   End;
end;

procedure TFexpedientesliquidaciones.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFexpedientesliquidaciones.dbgExpBenVirtualDblClick(Sender: TObject);
Var xSql, xasoid, xpvsexpnro: String;
begin
   xasoid := DM1.cdsExpLiq.FieldByName('ASOID').AsString;
   xpvsexpnro := DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
   If ((DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05'))
      And (Trim(DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString) <> '') Then
   Begin
      // Inicio: PRE_202304_HPC : Controla y bloquea aplicación temporal para el caso de creación de liquidación
      xSql := 'SELECT USU_BLOQUEA FROM DB2ADMIN.PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
              +' AND USU_BLOQUEA <> '+QuotedStr(DM1.wUsuario) ;
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount>0 Then
      Begin
      If DM1.cdsQry.FieldByName('USU_BLOQUEA').AsString <> '' Then
      Begin
         MessageDlg('Proceso de liquidación esta siendo ejecutado por otro usuario ('+TRIM(DM1.cdsQry.Fieldbyname('USU_BLOQUEA').AsString)+'), vuelva a ejecutar en unos minutos.', mtInformation, [mbOk], 0);
         Exit;
      End;
      End;
      //bloquea asociado rmz
      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = '+QuotedStr(DM1.wUsuario)+' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      DM1.actualizapvs301(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      Try
         FCalculoLiquidacion := TFCalculoLiquidacion.Create(Self);
         FCalculoLiquidacion.ShowModal;
      Finally
         FCalculoLiquidacion.Free;
      End;
      //DESbloquea asociado rmz
      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
   End;

   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Then
   Begin


      // Inicio: PRE_202304_HPC : Controla y bloquea aplicación temporal para el caso de creación de liquidación
      xSql := 'SELECT USU_BLOQUEA FROM DB2ADMIN.PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
              +' AND USU_BLOQUEA <> '+QuotedStr(DM1.wUsuario) ;
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount>0 Then
      Begin
      If DM1.cdsQry.FieldByName('USU_BLOQUEA').AsString <> '' Then
      Begin
         MessageDlg('Proceso de liquidación esta siendo ejecutado por otro usuario ('+TRIM(DM1.cdsQry.Fieldbyname('USU_BLOQUEA').AsString)+'), vuelva a ejecutar en unos minutos.', mtInformation, [mbOk], 0);
         Exit;
      End;
      End;

      //bloquea asociado rmz
      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = '+QuotedStr(DM1.wUsuario)+' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO,'
      +' A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI,'
      +' A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID, A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM,'
      +' A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, A.AUTDESAPO,'
      +' A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES,'
      +' TRUNC(A.PVSLFECBE) PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
      +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
      +' WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
      +' and A.PVSLBENNR='+Quotedstr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString)
      +' AND A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = ''L'''
      +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+) ORDER BY A.PVSLFECBE DESC';
      DM1.cdsCabLiq.Close;
      DM1.cdsCabLiq.DataRequest(xSql);
      DM1.cdsCabLiq.Open;
      DM1.xFlgAprobar := 'N';
      Try
         FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
         FLiquidacionBeneficio.ShowModal;
      Finally
         FLiquidacionBeneficio.Free;
      End;

      //DESbloquea asociado rmz
      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);      

   End;

   btnfiltrarvir.OnClick(btnfiltrarvir);
end;

procedure TFexpedientesliquidaciones.rgbuscavirClick(Sender: TObject);
begin
   dbgExpBenVirtual.SetFocus;
   If rgbuscavir.ItemIndex = 0 Then mebuscavir.Width := 318;
   If rgbuscavir.ItemIndex = 1 Then mebuscavir.Width := 74;
   If rgbuscavir.ItemIndex = 2 Then mebuscavir.Width := 56;
   // mebuscavir.SetFocus;
end;


procedure TFexpedientesliquidaciones.btnAExcelClick(Sender: TObject);
Var xarchivo:String;
begin
   xarchivo := 'PRE_LIQ_VIRTUALES';
   If DM1.cdsExpLiq.RecordCount = 0 Then
   Begin
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
      Exit;
   End;
   DM1.ExportaGridExcel(dbgExpBenVirtual, xarchivo);
end;

procedure TFexpedientesliquidaciones.LlenarUsuariosLiquida;
var xSQL:string;
begin
  xSQL:='SELECT USERID,USERNOM FROM USERTABLE WHERE AREA IN (''PRE'',''ASO'') ';
  DM1.cdsQry27.Close;
  DM1.cdsQry27.DataRequest(xSQL);
  DM1.cdsQry27.Open;
  dblUsuarioLiquida.LookupField:='USERID';
  dblUsuarioLiquida.LookupTable:=DM1.cdsQry27;



end;

procedure TFexpedientesliquidaciones.dbgExpBenVirtualCalcCellColors(
  Sender: TObject; Field: TField; State: TGridDrawState;
  Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
  if DM1.cdsExpLiq.FieldByName('ACCION_ANTERIOR').AsString='ANULADO' then
   begin
     AFont.Color:=clRed;
   end; 

end;

// HPC_202501_PRE: Objeto para mostrar información de la anulación de la liquidación
procedure TFexpedientesliquidaciones.dbgExpBenVirtualCellChanged(
  Sender: TObject);
begin
  If DM1.cdsExpLiq.Active = True Then
  Begin
     If (DM1.cdsExpLiq.FieldByName('PVSESTLIQ').AsString = '04') Or
        (DM1.cdsExpLiq.FieldByName('PVSESTLIQ').AsString = '13') Then
     Begin
        If DM1.cdsExpLiq.FieldByName('PVSESTLIQ').AsString = '04' Then
           gbanulado.Caption := ' DATOS DEL EXTORNO '
        Else
           gbanulado.Caption := ' DATOS DE LA ANULACIÓN ';
        pnlanula.Visible := True;
        Fexpedientesliquidaciones.ClientHeight := 561;
        Fexpedientesliquidaciones.Height := 600;
        meusuanu.Text := DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsExpLiq.FieldByName('PVSUSUANUL').AsString);
        mefecanu.Text := DM1.cdsExpLiq.FieldByName('PVSFANUL').AsString;
        memoobsanu.Text := DM1.cdsExpLiq.FieldByName('PVSMOTANUL').AsString;
     End
     Else
     Begin
        pnlanula.Visible := False;
        Fexpedientesliquidaciones.ClientHeight := 463;
        Fexpedientesliquidaciones.Height := 502;
     End;
  End
  Else
  Begin
     pnlanula.Visible := False;
     Fexpedientesliquidaciones.ClientHeight := 463;
     Fexpedientesliquidaciones.Height := 502;
  End;
End;
// Fin

end.
