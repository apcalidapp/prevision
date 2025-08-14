// Inicio Uso Estándares: 01/08/2011
// Unidad               : Previsión Social
// Formulario           : FProgDesembolso
// Fecha de Creación    : 22/01/2018
// Autor                : Sistemas
// Objetivo             : Nuevos desembolsos por liquidación por oficio
// Actualizaciones:
// HPC_201802_PRE       : Creación
// HPC_201809_PRE : Se añade el campo oficina de origen
// PRE_202207_HPC : Se modifica la busqueda de liquidaciones, se añade exportación a excel
// PRE_202211_HPC : Se añade en el Qry campo de expediente virtual (IDTRAVIRTUAL).
// PRE_202401_HPC : Se añade la columna Numero de expediente de la tabla de solicitudes de expediente.
unit PRE221;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, Wwdbigrd, Wwdbgrid, db,
  DBClient, DBGrids, wwdbdatetimepicker;

type
  TFProgDesembolso = class(TForm)
    gbGrid: TGroupBox;
    dbgliquidaciones: TwwDBGrid;
    rgestliq: TRadioGroup;
    btnSalir: TBitBtn;
    btnliqben: TBitBtn;
    btnAExcel: TBitBtn;
    dbgAExcel: TDBGrid;
    btnProcesar: TBitBtn;
    rgfecha: TRadioGroup;
    gbfecha: TGroupBox;
    dbdtpinicio: TwwDBDateTimePicker;
    dbdtpfin: TwwDBDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    btnAnudes: TBitBtn;
    gbbusca: TGroupBox;
    rgbuscar: TRadioGroup;
    pnlbuscar: TGroupBox;
    pnlasoapenomdni: TPanel;
    edtBuscarDet: TEdit;
    procedure edtBuscarDetKeyPress(Sender: TObject; var Key: Char);
    procedure edtBuscarDetChange(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure dbgliquidacionesDblClick(Sender: TObject);
    procedure btnliqbenClick(Sender: TObject);
    procedure bubuscarClick(Sender: TObject);
    procedure btnAExcelClick(Sender: TObject);
    procedure btnProcesarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rgfechaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnAnudesClick(Sender: TObject);
    procedure rgestliqClick(Sender: TObject);
    procedure limpiaGrid;
    procedure dbdtpinicioChange(Sender: TObject);
    procedure dbdtpfinChange(Sender: TObject);

  private


  public
    { Public declarations }
  end;

var
  FProgDesembolso: TFProgDesembolso;

implementation

uses PREDM, PRE222, PRE241;

{$R *.dfm}



procedure TFProgDesembolso.edtBuscarDetKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key=#13 Then
  Begin
    If Length(Trim(edtBuscarDet.Text))>0 Then
    Begin
      edtBuscarDet.Text := '';
      dbgliquidaciones.SetFocus;
    End
    Else
    Begin
      MessageDlg('Debe Digitar El Nombre Del Asociado, Para Iniciar La Busqueda', mtError,[mbOk], 0 );
      edtBuscarDet.SetFocus;
    End;
  End;
end;

procedure TFProgDesembolso.edtBuscarDetChange(Sender: TObject);
begin
If rgbuscar.ItemIndex = 0 Then
Begin
   If Length(Trim(edtBuscarDet.Text))>0 Then
   DM1.cdsCabLiq.Locate('ASOAPENOMDNI', VarArrayOf([TRIM(edtBuscarDet.Text)]), [loPartialKey]);
End;

If rgbuscar.ItemIndex = 1 Then
Begin
   If Length(Trim(edtBuscarDet.Text))>0 Then
   // Inicio: PRE_202207_HPC
   // DM1.cdsCabLiq.Locate('ASOCODMOD', VarArrayOf([TRIM(edtBuscarDet.Text)]), [loPartialKey]);
   DM1.cdsCabLiq.Locate('ASODNI', VarArrayOf([TRIM(edtBuscarDet.Text)]), [loPartialKey]);
   // Fin: PRE_202207_HPC   
End;

If rgbuscar.ItemIndex = 2 Then
Begin
   If Length(Trim(edtBuscarDet.Text))>0 Then
   DM1.cdsCabLiq.Locate('PVSLBENNR', VarArrayOf([TRIM(edtBuscarDet.Text)]), [loPartialKey]);
End;
 end;

procedure TFProgDesembolso.btnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFProgDesembolso.dbgliquidacionesDblClick(Sender: TObject);
begin
   If DM1.cdsCabLiq.FieldByName('FLADES').AsString = 'S' Then
   Begin
      MessageDlg('Liquidación ya cuenta con desembolso asignado', mtError,[mbOk], 0 );
      Exit;
   End;
   Try
      FProgramacionDesembolso := TFProgramacionDesembolso.Create(self);
      FProgramacionDesembolso.Showmodal;
   Finally
      FProgramacionDesembolso.Free;
   End;
   btnProcesar.OnClick(btnProcesar);
end;

procedure TFProgDesembolso.btnliqbenClick(Sender: TObject);
begin
   DM1.xFlgAprobar := 'N';
   Try
      FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
      FLiquidacionBeneficio.ShowModal;
   Finally
      FLiquidacionBeneficio.Free;
   End;
end;

procedure TFProgDesembolso.bubuscarClick(Sender: TObject);
begin
   If rgbuscar.ItemIndex = 0 Then
   Begin
      pnlbuscar.Caption := ' Buscar por apellidos y nombre(s) ';
      edtBuscarDet.Width := 373;
      pnlasoapenomdni.Width := 375;
      edtBuscarDet.Text := '';
      edtBuscarDet.MaxLength := 45;
   End;
   If rgbuscar.ItemIndex = 1 Then
   Begin
      pnlbuscar.Caption := ' Buscar por DNI ';
      edtBuscarDet.Width := 80;
      pnlasoapenomdni.Width := 82;
      edtBuscarDet.Text := '';
      edtBuscarDet.MaxLength := 10;
   End;
   If rgbuscar.ItemIndex = 2 Then
   Begin
      pnlbuscar.Caption := ' Buscar por número de beneficio ';
      edtBuscarDet.Width := 80;
      pnlasoapenomdni.Width := 82;
      edtBuscarDet.Text := '';
      edtBuscarDet.MaxLength := 11;                  
   End;
   edtBuscarDet.SetFocus;
end;

// PRE_202207_HPC Se modifica la busqueda de las liquidaciones.
// Se añade botón para exportar a excel. 
procedure TFProgDesembolso.btnAExcelClick(Sender: TObject);
begin
   DM1.HojaExcel('REPORTE', DM1.dsCabLiq, dbgAExcel);
end;

procedure TFProgDesembolso.btnProcesarClick(Sender: TObject);
Var xSql, xwhere, xfecha:String;
begin
   If dbdtpinicio.Text = '' Then
   Begin
      MessageDlg('Ingrese la fecha inicial del proceso', mtCustom, [mbOk], 0);
      dbdtpinicio.SetFocus;
      Exit;
   End;
   If dbdtpfin.Text = '' Then
   Begin
      MessageDlg('Ingrese la fecha final del proceso', mtCustom, [mbOk], 0);
      dbdtpfin.SetFocus;
      Exit;
   End;
   If dbdtpinicio.Date > dbdtpfin.Date Then
   Begin
      MessageDlg('La fecha incial es mayor que la fecha final', mtCustom, [mbOk], 0);
      dbdtpinicio.SetFocus;
      Exit;
   End;
   If dbdtpinicio.Date > DM1.FechaSys Then
   Begin
      MessageDlg('La fecha final no puede ser mayor al día de hoy.', mtInformation, [mbOk], 0);
      dbdtpfin.Text := '';
      dbdtpfin.SetFocus;
      Exit;
   End;
   xfecha := '';
   If rgfecha.ItemIndex = 0 Then
      xfecha := ' AND TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpinicio.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpfin.Text);
   If rgfecha.ItemIndex = 1 Then
      xfecha := ' AND TRUNC(A.FECDES) >= '+QuotedStr(dbdtpinicio.Text)+' AND TRUNC(A.FECDES) <= '+QuotedStr(dbdtpfin.Text);
   xwhere := '';
   If rgestliq.ItemIndex = 0 Then xwhere := ' AND NVL(A.FLADES,''N'') = ''N''';
   If rgestliq.ItemIndex = 1 Then xwhere := ' AND NVL(A.FLADES,''N'') = ''S''';
   xSql := 'SELECT C.ASODNI, C.ASONCTA, A.ASOID, A.ASOCODMOD, A.PVSLBENNR, A.PVSLFECBE, B.BENEFDES, A.ASOAPENOMDNI, MONLIQBEN, MONDEV, MONDES,'
   +' NVL(A.MONLIQBEN,0)+NVL(A.MONDEV,0)-NVL(A.MONDES,0) MONAPAG, CASE WHEN A.FLADES IS NULL THEN ''POR DESEMBOLSAR'' ELSE ''DESEMBOLSADO'' END ESTADO,'
   +' A.USUDES, A.FECDES, C.ASOAPENOMDNI, C.ASOAPEPATDNI, C.ASOAPEMATDNI, C.ASOAPECASDNI, C.ASONOMDNI, C.ASOTELF1, C.ASOAPECASDNI, A.PVSLTIPBE, A.FLADES,'
   +' A.PVSESTLIQ, A.CNTFLAG, A.ASODIR, A.ZIPID, A.ASOCODMOD, A.ASODESLAB, A.ASODSTLABID, A.USEID, A.UPAGOID, A.UPROID, A.ASOFRESNOM, A.ASOFRESCESE,'
   +' A.ASORESNOM, A.ASORESCESE, A.PVSLULAP, A.PVSLTAAP, A.FECDIFLIQ, A.FORSOLBEN, A.DIFERIDO, A.PVSTIPRET, A.HREG, A.USUARIO, A.PVSCOBASO,'
   // Inicio: PRE_202401_HPC
   // Se añade la columna PVSEXPNRO 
   // +' A.NUMBENORI, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE, A.FEC_APRUE'
   +' A.NUMBENORI, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE, A.FEC_APRUE, D.PVSEXPNRO'
   // Fin: PRE_202401_HPC
   +' FROM PVS306 A, TGE186 B, APO201 C, PVS301 D WHERE PVSESTLIQ NOT IN (''04'',''13'')'
   +xfecha
   +xwhere
   +' AND A.FORSOLBEN = ''O'' AND (NVL(A.MONLIQBEN,0)+NVL(A.MONDEV,0)-NVL(A.MONDES,0) > 0) AND A.PVSLTIPBE = B.TIPBENEF'
   +' AND A.ASOID = C.ASOID'
   +' AND A.ASOID = D.ASOID(+) AND A.PVSLBENNR = D.PVSLBENNR(+)';
   DM1.cdsCabLiq.Close;
   DM1.cdsCabLiq.DataRequest(xSql);
   DM1.cdsCabLiq.Open;
   If DM1.cdsCabLiq.RecordCount > 0 Then gbbusca.Enabled := True;
   dbgliquidaciones.Selected.Clear;
   dbgliquidaciones.Selected.Add('PVSLBENNR'#9'11'#9'Número~de liquidación'#9#9);
   dbgliquidaciones.Selected.Add('PVSLFECBE'#9'10'#9'Fecha~de liquidación'#9#9);
   dbgliquidaciones.Selected.Add('BENEFDES'#9'15'#9'Tipo de~beneficio'#9#9);
   dbgliquidaciones.Selected.Add('ASODNI'#9'8'#9'DNI'#9#9);
   dbgliquidaciones.Selected.Add('ASOAPENOMDNI'#9'48'#9'Apellidos y nombres del asociado'#9#9);
   dbgliquidaciones.Selected.Add('MONAPAG'#9'10'#9'Monto a~desembolsar'#9#9);
   dbgliquidaciones.Selected.Add('ESTADO'#9'18'#9'Estado del~desembolso'#9#9);
   dbgliquidaciones.Selected.Add('USUDES'#9'20'#9'Usuario que~desembolsa'#9#9);
   dbgliquidaciones.Selected.Add('FECDES'#9'10'#9'Fecha de~desembolso'#9#9);
   dbgliquidaciones.ColumnByName('PVSLBENNR').FooterValue := '# Registros';
   dbgliquidaciones.ColumnByName('PVSLFECBE').FooterValue := FloatToStrF(DM1.cdsCabLiq.RecordCount, ffNumber,5,0);
   dbgliquidaciones.ApplySelected;
   TNumericField(DM1.cdsCabLiq.FieldByName('MONAPAG')).DisplayFormat := '##,##0.00';
end;

procedure TFProgDesembolso.FormActivate(Sender: TObject);
begin
   If DM1.cdsCabLiq.Active Then DM1.cdsCabLiq.Close;
   rgfecha.ItemIndex := 0;
   gbfecha.Caption := 'Por fecha de liquidación';
   dbdtpinicio.SetFocus;
   rgestliq.ItemIndex := 0;
   btnAnudes.Enabled := False;
   gbbusca.Enabled := False;
end;

procedure TFProgDesembolso.rgfechaClick(Sender: TObject);
begin
   limpiaGrid;
   If rgfecha.ItemIndex = 0 Then
   Begin
      gbfecha.Caption := ' Por fecha de liquidación ';
      rgestliq.ItemIndex := 2;
      rgestliq.Enabled := True;
   End;
   If rgfecha.ItemIndex = 1 Then
   Begin
      gbfecha.Caption := ' Por fecha de pago ';
      rgestliq.ItemIndex := 1;
      rgestliq.Enabled := False;
   End;
   dbdtpinicio.SetFocus;
end;

procedure TFProgDesembolso.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFProgDesembolso.btnAnudesClick(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsCabLiq.FieldByName('FLADES').AsString = 'S' Then
   Begin
      xSql := 'SELECT COUNT(1) DESEMBOLSADO FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'' AND (PVSLNOFC IS NOT NULL OR NROCHEQUE IS NOT NULL)';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.FieldByName('DESEMBOLSADO').AsInteger > 0 Then
      Begin
         MessageDlg('Desembolso no puede ser anulado, porque Liquidación ya cuenta al menos con una generación de oficio y/o emisión de cheque', mtInformation, [mbOk], 0);
         Exit;
      End;
      If MessageDlg('¿Seguro de anular el desembolso ya generado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         xSql := 'UPDATE PVS306 SET FLADES = NULL, DIFERIDO = NULL, FECDIFLIQ = NULL, FECDES = NULL, USUDES = NULL WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)
         +' AND PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'DELETE FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)+' AND PVSLAGRID = ''FPG''';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         MessageDlg('Desembolso ha sido anulado.', mtInformation, [mbOk], 0);
      End;
   End
   Else
      MessageDlg('Liquidación no cuenta con desembolso.', mtInformation, [mbOk], 0);
End;      


procedure TFProgDesembolso.rgestliqClick(Sender: TObject);
begin
   limpiaGrid;
   If rgestliq.ItemIndex = 0 Then
      btnAnudes.Enabled := False
   Else
      btnAnudes.Enabled := True;
end;



procedure TFProgDesembolso.limpiaGrid;
begin
   If DM1.cdsCabLiq.Active Then
   Begin
      DM1.cdsCabLiq.Close;
      edtBuscarDet.Text := '';
      gbbusca.Enabled := False;
   End;
end;

procedure TFProgDesembolso.dbdtpinicioChange(Sender: TObject);
begin
   limpiaGrid;
end;

procedure TFProgDesembolso.dbdtpfinChange(Sender: TObject);
begin
   limpiaGrid;
end;

end.
