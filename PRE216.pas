// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE216
// Formulario           : FExtRepDes
// Fecha de Creación    : 26/06/2017
// Autor                : Area de desarrollo de sistemas.
// Objetivo             : Extorno y reprog. de desembolso.
// Actualizaciones
// HPC_201705_PRE : Creación
// HPC_201809_PRE : Se añade el campo oficina de origen
// PRE_202207_HPC : Se añade opción para anular reprogramaciones.
// PRE_202211_HPC : Se añade campo IDTRAVIRTUAL en los Qry que busca las liquidaciones virtuales.
//                  Se reemplaza campo (apellidos y nombres del beneficiario x apellidos y nombres del que cobra)
// PRE_202302_HPC : Se corrige error de sintaxis.
// PRE_202404_HPC : Se retira botón no usado (btnextornar)
unit PRE216;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, ExtCtrls, Buttons, Mask, DB,
  wwdblook, Wwdbdlg, ComCtrls, wwdbdatetimepicker;

type
  TFExtRepDes = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Panel1: TPanel;
    edtNunBen: TEdit;
    Panel2: TPanel;
    edtApeNom: TEdit;
    Panel3: TPanel;
    edtTipBen: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Panel4: TPanel;
    edtFecben: TEdit;
    GroupBox3: TGroupBox;
    rgbusca: TRadioGroup;
    mebusca: TMaskEdit;
    btnBuscar: TBitBtn;
    gbtitdesgenxliq: TGroupBox;
    dbgdesembolsos: TwwDBGrid;
    btnextorna: TBitBtn;
    btnrepdepagoext: TBitBtn;
    btnimprimeliq: TBitBtn;
    btnsalir: TBitBtn;
    // PRE_202207_HPC : Botón para anular reprogramaciones
    btnAnulaReprog: TBitBtn;
    procedure rgbuscaClick(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    // PRE_202401_HPC : Se retira botón no usado.
    // procedure btnextornarClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure btnrepdepagoextClick(Sender: TObject);
    procedure btnextornaClick(Sender: TObject);
    procedure dbgdesembolsosDrawDataCell(Sender: TObject;
      const Rect: TRect; Field: TField; State: TGridDrawState);
    procedure btnimprimeliqClick(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    // PRE_202207_HPC : Procedimiento para anular reprogramaciones
    procedure btnAnulaReprogClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure actualizagrid;  
    { Public declarations }
  end;

var
  FExtRepDes: TFExtRepDes;

implementation

uses PREDM, PRE217, PRE218, PRE241, PRE220;

{$R *.dfm}

procedure TFExtRepDes.rgbuscaClick(Sender: TObject);
begin
  If DM1.cdsEstCarta.Active = True Then DM1.cdsEstCarta.Close;
  If rgbusca.ItemIndex = 0 Then
  Begin
    mebusca.Width := 353;
    mebusca.MaxLength := 42;
    mebusca.SetFocus;
    btnBuscar.Left := 520;
    mebusca.Text := '';
  End;
  If rgbusca.ItemIndex = 1 Then
  Begin
    mebusca.Width := 89;
    mebusca.MaxLength := 11;
    mebusca.SetFocus;
    btnBuscar.Left := 256;
    mebusca.Text := '';
  End;
  If rgbusca.ItemIndex = 2 Then
  Begin
    mebusca.Width := 78;
    mebusca.MaxLength := 10;
    mebusca.SetFocus;
    btnBuscar.Left := 247;
    mebusca.Text := '';
  End;
end;

procedure TFExtRepDes.btnBuscarClick(Sender: TObject);
Var xSql, xtexto:String;
begin
   xtexto := 'A.ASOID, A.PVSLBENNR, A.ASOAPENOMDNI, A.PVSLTIPBE, C.BENEFDES, A.PVSLFECBE, B.ASONCTA, A.PVSESTLIQ, A.CNTFLAG, A.PVSTIPRET, A.PVSEXPNRO,'
   +' A.ASODNI, A.ASODIR, A.ZIPID, A.ASOCODMOD, A.ASODESLAB, A.ASODSTLABID, A.USEID, A.UPAGOID, A.UPROID, A.ASOFRESNOM, A.ASOTELF1,'
   +' A.ASOFRESCESE, A.ASORESNOM, A.ASORESCESE, A.PVSLULAP, A.PVSLTAAP, A.PVSLFECBE, A.FECDIFLIQ, D.FORSOLBEN, A.DIFERIDO, A.HREG, A.USUARIO, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE, A.FEC_APRUE';
   If rgbusca.ItemIndex = 0 Then
      xSql := 'SELECT '+xtexto+' FROM PVS306 A, APO201 B, TGE186 C, PVS301 D WHERE B.ASOAPENOMDNI LIKE '+QuotedStr(Trim(mebusca.Text)+'%')+' AND B.ASOID = A.ASOID AND A.PVSLTIPBE = C.TIPBENEF';
   If rgbusca.ItemIndex = 1 Then
      xSql := 'SELECT '+xtexto+' FROM PVS306 A, APO201 B, TGE186 C, PVS301 D WHERE A.PVSLBENNR = '+QuotedStr(mebusca.Text)+' AND A.ASOID = B.ASOID AND A.PVSLTIPBE = C.TIPBENEF';
   If rgbusca.ItemIndex = 2 Then
      xSql := 'SELECT '+xtexto+' FROM PVS306 A, APO201 B, TGE186 C, PVS301 D WHERE B.ASOCODMOD = '+QuotedStr(mebusca.Text)+' AND A.ASOID = B.ASOID AND A.PVSLTIPBE = C.TIPBENEF';
   xSql := xSql + ' AND A.PVSLTIPBE = C.TIPBENEF AND A.ASOID = D.ASOID AND A.PVSLBENNR = D.PVSLBENNR';
   xSql := xSql + ' ORDER BY A.PVSLFECBE DESC';
   // Fin: PRE_202211_HPC
   DM1.cdsCabLiq.Close;
   DM1.cdsCabLiq.DataRequest(xSql);
   DM1.cdsCabLiq.Open;
   gbtitdesgenxliq.Caption := 'Desembolso(s) generado(s) por la liquidación Nº '+DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   If DM1.cdsCabLiq.RecordCount = 0 Then
   Begin
      MessageDlg('No existe ninguna liquidación con estos datos.', mtInformation, [mbOk], 0);
      actualizagrid;
      mebusca.SetFocus;
      Exit;
   End;

   btnextorna.Enabled := true;
   btnrepdepagoext.Enabled := true;
   btnimprimeliq.Enabled := true;
   // PRE_202404_HPC: Se habilita botón de anular
   btnAnulaReprog.Enabled := true;
   DM1.xFlg := 'S';
   If DM1.cdsCabLiq.RecordCount > 1 Then
   Begin
      DM1.xFlg := 'N';
      Try
         Fbuscaliqext := TFbuscaliqext.Create(self);
         Fbuscaliqext.Showmodal;
      Finally
         Fbuscaliqext.Free;
      End;
   End;
   If DM1.xFlg = 'S' Then
      actualizagrid
   Else
   Begin
      mebusca.SetFocus;
      Exit;
   End;
   actualizagrid;
end;


procedure TFExtRepDes.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
end;

procedure TFExtRepDes.actualizagrid;
Var xSql:String;
begin
   edtNunBen.Text := DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString;
   edtFecben.Text := DM1.cdsCabLiq.FieldByName('PVSLFECBE').AsString;
   edtApeNom.Text := DM1.cdsCabLiq.FieldByName('ASOAPENOMDNI').AsString;
   edtTipBen.Text := DM1.cdsCabLiq.FieldByName('BENEFDES').AsString;
   xSql := 'SELECT A.ROWID FILA, A.PVSLAGRID, A.FLGVOUCHER, A.PVSLBENNR, A.PVSLNVOU, A.APENOMCOB PVSAPENOM_BEN, A.PVSLMONTO,'
   +' B.BANCONOM, C.TIPDESEDES, A.PVSLNOFC, A.FECPAG, A.FLAEXT, A.FLAREP,'
   +' CASE WHEN A.PVSLNOFC IS NULL AND A.FLAEXT IS NULL THEN       ''POR PAGAR'''
   +'      WHEN A.PVSLNOFC IS NOT NULL THEN                        ''PAGADO'''
   +'      WHEN A.FLAEXT IS NOT NULL AND A.FLAREP IS NULL THEN     ''EXTORNADO'''
   +'      WHEN A.FLAEXT IS NOT NULL AND A.FLAREP IS NOT NULL THEN ''EXTORN./REPROG.'' END ESTADO'
   +' FROM PVS307 A, TGE105 B, CRE104 C'
   +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.PVSLAGRID = ''FPG'''
   +' AND A.FLGVOUCHER = ''N'''
   +' AND A.BANCOID = B.BANCOID AND A.FORPAGOID = C.TIPDESEID';
   DM1.cdsEstCarta.Close;
   DM1.cdsEstCarta.DataRequest(xSql);
   DM1.cdsEstCarta.Open;
   dbgdesembolsos.Selected.Clear;
   dbgdesembolsos.Selected.Add('PVSAPENOM_BEN'#9'42'#9'Apellido y nombre~del beneficiario'#9#9);
   dbgdesembolsos.Selected.Add('BANCONOM'#9'20'#9'Banco de~desembolso'#9#9);
   dbgdesembolsos.Selected.Add('TIPDESEDES'#9'28'#9'Forma de pago~de desembolso'#9#9);
   dbgdesembolsos.Selected.Add('PVSLMONTO'#9'12'#9'Monto~desembolsado'#9#9);
   dbgdesembolsos.Selected.Add('PVSLNOFC'#9'11'#9'Oficio~generado'#9#9);
   dbgdesembolsos.Selected.Add('FECPAG'#9'10'#9'Fecha de~oficio'#9#9);
   dbgdesembolsos.Selected.Add('ESTADO'#9'17'#9'Estado del~desembolso'#9#9);
   dbgdesembolsos.ApplySelected;
end;

procedure TFExtRepDes.Button3Click(Sender: TObject);
begin
   Try
      Freprogdesembolso := TFreprogdesembolso.Create(self);
      Freprogdesembolso.Showmodal;
   Finally
      Freprogdesembolso.Free;
   End;
end;

procedure TFExtRepDes.btnrepdepagoextClick(Sender: TObject);
Var xSql:String;
begin
  xSql := 'SELECT PVSLDNIBEN FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByname('PVSLBENNR').AsString)+' AND NVL(FLAEXT,''N'') = ''S'' AND NVL(FLAREP,''N'') = ''N''';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSql);
  DM1.cdsQry.Open;
  If DM1.cdsQry.RecordCount > 0 Then
  Begin
     Try
        Freprogdesembolso := TFreprogdesembolso.Create(self);
        Freprogdesembolso.Showmodal;
     Finally
        Freprogdesembolso.Free;
     End;
  End
  Else
     MessageDlg('Debe existir al menos un pago extornado y no reprogramado'+#13+'para poder proceder a la reprogramación.', mtInformation, [mbOk], 0);


end;

procedure TFExtRepDes.btnextornaClick(Sender: TObject);
begin
   If Trim(DM1.cdsEstCarta.FieldByName('PVSLNOFC').AsString) = '' Then
   Begin
      MessageDlg('No se puede extornar desembolso no pagado.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DM1.cdsEstCarta.FieldByName('FLAEXT').AsString  = 'S' Then
   Begin
      MessageDlg('Este desembolso ya se encuentra extornado.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DM1.cdsEstCarta.FieldByName('FLAREP').AsString = 'S' Then
   Begin
      MessageDlg('Este desembolso ya se encuentra reprogramado.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If DM1.cdsEstCarta.RecordCount = 0 Then
   Begin
      MessageDlg('No existe formas de pago para extornar.', mtInformation, [mbOk], 0);
      Exit;
   End;
   Try
      Fextornodesembolso := TFextornodesembolso.Create(self);
      Fextornodesembolso.Showmodal;
   Finally
      Fextornodesembolso.Free;
   End;

   actualizagrid;

end;

procedure TFExtRepDes.dbgdesembolsosDrawDataCell(Sender: TObject; const Rect: TRect; Field: TField; State: TGridDrawState);
begin
   If DM1.cdsEstCarta.Active = True Then
   Begin
      If (DM1.cdsEstCarta.FieldByName('ESTADO').AsString = 'EXTORNADO') Or (DM1.cdsEstCarta.FieldByName('ESTADO').AsString = 'EXTORN./REPROG.') Then
      Begin
        dbgdesembolsos.Canvas.Font.Color := clRed;
        dbgdesembolsos.DefaultDrawDataCell(Rect, Field, State);
      End;
   End;
end;

procedure TFExtRepDes.btnimprimeliqClick(Sender: TObject);
Var xSql:String;
begin
   xSql := 'SELECT ASOID, PVSLBENNR FROM PVS301 WHERE ASOID = '+DM1.cdsCabLiq.FieldByName('ASOID').AsString+' AND pvslbennr = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   DM1.xFlg := 'R';
   DM1.xFlgAprobar := 'N';   
   Try
      FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
      FLiquidacionBeneficio.ShowModal;
   Finally
      FLiquidacionBeneficio.Free;
   End;
end;

procedure TFExtRepDes.btnsalirClick(Sender: TObject);
begin
   DM1.cdsEstCarta.Close;
   DM1.cdsCabLiq.Close;
   DM1.cdsExpLiq.Close;
   Close;
end;

procedure TFExtRepDes.FormActivate(Sender: TObject);
begin
   rgbusca.ItemIndex := 0;
   mebusca.SetFocus;
   If DM1.cdsEstCarta.Active = True Then DM1.cdsEstCarta.Close;
end;

// PRE_202207_HPC : Inicio (Procedimiento para anular reprogramaciones)
procedure TFExtRepDes.btnAnulaReprogClick(Sender: TObject);
Var xSql: String;
    // PRE_202211_HPC: Variable para guardar monto total a pagar de la liquidación.
    xmonpag:Double;
begin
   xSql := 'SELECT COUNT(1) CUENTA FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsEstCarta.FieldByName('PVSLBENNR').AsString)
   +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'' AND NVL(FLAEXT,''N'') = ''N'' AND (NROCHEQUE IS NOT NULL OR PVSLNOFC IS NOT NULL)';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('CUENTA').AsInteger > 0 Then
   Begin
      MessageDlg('Reprogramación no puede ser anulada porque ya existe oficio(s) y/o cheque(s) generados.', mtInformation, [mbOk], 0);
      Exit;
   End;
   xSql := 'SELECT COUNT(1) CUENTA FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsEstCarta.FieldByName('PVSLBENNR').AsString)
   +' AND PVSLNVOU = '+QuotedStr(DM1.cdsEstCarta.FieldByName('PVSLNVOU').AsString)+' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'''
   +' AND (PVSLNOFC IS NULL OR NROCHEQUE IS NULL) AND FLAEXT IS NULL AND NVL(FLAREP,''N'') <> ''S''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('CUENTA').AsInteger > 0 Then
   Begin
      MessageDlg('No puede ser anulado, porque no es un pago reprogramado.', mtInformation, [mbOk], 0);
      Exit;
   End
   Else
   Begin
      If MessageDlg('¿ Seguro de anular la reprogramación ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         xSql := 'DELETE FROM DB2ADMIN.PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsEstCarta.FieldByName('PVSLBENNR').AsString)
         +' AND PVSLAGRID = ''FPG'' AND (PVSLNOFC IS NULL OR NROCHEQUE IS NULL) AND FLAEXT IS NULL AND NVL(FLAREP,''N'') = ''S''';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS306 SET DIFERIDO = NULL, FECDIFLIQ = NULL WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'DELETE FROM DB2ADMIN.PVS308 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsEstCarta.FieldByName('PVSLBENNR').AsString)
         +' AND DSGDNI IN (SELECT PVSLDNIBEN FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsEstCarta.FieldByName('PVSLBENNR').AsString)
         +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'' AND (PVSLNOFC IS NULL OR NROCHEQUE IS NULL) AND FLAEXT IS NULL AND NVL(FLAREP,''N'') = ''S'')';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'DELETE FROM DB2ADMIN.PVS_CHE_GEN_CAB WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         +' AND DOCIDEBEN IN (SELECT PVSLDNIBEN FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'' AND (PVSLNOFC IS NULL OR NROCHEQUE IS NULL) AND FLAEXT IS NULL AND NVL(FLAREP,''N'') = ''S'')';
         // Inicio: PRE_202211_HPC: Se actualiza el monto a pagar de la liquidación
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'SELECT SUM(NVL(PVSLMONTO,0)) PVSLMONTO FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString)
         +' AND PVSLAGRID IN (''FPG'',''RET'') AND FLGVOUCHER = ''N'' AND NVL(FLAEXT,''X'') <> ''S''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xmonpag := DM1.cdsQry.FieldByName('PVSLMONTO').AsFloat;
         // Inicio: PRE_202302_HPC
         // Se corrige error de sintaxis
         // xSql := 'UPDATE PVS306 SET MONPAG = '+FloatToStr(xmonpag)+' WHERE PVSLVENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);         
         xSql := 'UPDATE PVS306 SET MONPAG = '+FloatToStr(xmonpag)+' WHERE PVSLBENNR = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSLBENNR').AsString);
         // Fin: PRE_202302_HPC         
         // Fin: PRE_202211_HPC
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         MessageDlg('Reprogramación fue anulado correctamente.', mtInformation, [mbOk], 0);
      End;
   End;
End;
// PRE_202207_HPC : Fin

end.
