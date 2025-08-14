// Inicio Uso Estándares: 01/08/2011
// Unidad               : Previsión Social
// Formulario           : Fvalidacionliquidacion
// Fecha de Creación    : 01/08/2023
// Autor                : Sistemas
// Objetivo             : Proceso de validación de la liquidación.
// Actualizaciones:
// HPC_202304_PRE       : Creación
unit PRE226;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Mask, StdCtrls, Buttons, ppDB, ppDBPipe, ppDBBDE, ppBands,
  myChkBox, ppCtrls, jpeg, ppPrnabl, ppClass, ppCache, ppComm, ppRelatv,
  ppProd, ppReport, DB, DBClient, wwclient, Wwdatsrc;

type
  TFvalliqben = class(TForm)
    btncerrar: TBitBtn;
    btngrabareporte: TBitBtn;
    btnimprimir: TBitBtn;
    btnaceptar: TBitBtn;
    gbverificacion: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    edt_TEXTO_OTRAS_VALIDA: TEdit;
    chk_TIPO_BENEFICIO: TCheckBox;
    chk_FECHA_RES_NOMB: TCheckBox;
    chk_FECHA_RES_CESE: TCheckBox;
    chk_REQUE_X_TIPO_BENEF: TCheckBox;
    chk_CALC_BENEFICIO: TCheckBox;
    chk_BENEF_A_COBRAR: TCheckBox;
    chk_DESC_CALCULO: TCheckBox;
    chk_VALIDA_DATA_MINEDU: TCheckBox;
    chk_MODA_PAGO: TCheckBox;
    chk_OTRAS_VALIDAC: TCheckBox;
    gbdatosprincipal: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    metipobeneficio: TMaskEdit;
    measoapenomDNI: TMaskEdit;
    measoDNI: TMaskEdit;
    meusuarioverificado: TMaskEdit;
    mefechaaceptacion: TMaskEdit;
    pprimprime: TppReport;
    ppTitleBand1: TppTitleBand;
    ppImage1: TppImage;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLine1: TppLine;
    ppltipobeneficio: TppLabel;
    pplasoapenomdni: TppLabel;
    pplverificadopor: TppLabel;
    pplfechaaceptacion: TppLabel;
    pplasodni: TppLabel;
    ppDetailBand1: TppDetailBand;
    ppShape1: TppShape;
    ppLabel12: TppLabel;
    ppShape2: TppShape;
    ppLabel13: TppLabel;
    ppShape3: TppShape;
    ppLabel14: TppLabel;
    ppShape4: TppShape;
    ppLabel15: TppLabel;
    ppShape5: TppShape;
    ppLabel16: TppLabel;
    ppShape6: TppShape;
    ppLabel17: TppLabel;
    ppShape7: TppShape;
    ppLabel18: TppLabel;
    ppShape8: TppShape;
    ppLabel19: TppLabel;
    ppShape9: TppShape;
    ppLabel20: TppLabel;
    ppShape10: TppShape;
    ppLabel21: TppLabel;
    ppl_imp_TEXTO_OTRAS_VALIDA: TppLabel;
    ppSummaryBand1: TppSummaryBand;
    pplimpresopor: TppLabel;
    ppLine2: TppLine;
    ppBDEPipeline1: TppBDEPipeline;
    btnEditar: TBitBtn;
    btnCancela: TBitBtn;
    ppShape12: TppShape;
    ppl_TIPO_BENEFICIO: TppLabel;
    ppShape11: TppShape;
    ppl_FECHA_RES_NOMB: TppLabel;
    ppShape13: TppShape;
    ppl_FECHA_RES_CESE: TppLabel;
    ppShape14: TppShape;
    ppl_REQUE_X_TIPO_BENEF: TppLabel;
    ppShape15: TppShape;
    ppl_CALC_BENEFICIO: TppLabel;
    ppShape16: TppShape;
    ppl_DESC_CALCULO: TppLabel;
    ppShape17: TppShape;
    ppl_MODA_PAGO: TppLabel;
    ppShape18: TppShape;
    ppl_BENEF_A_COBRAR: TppLabel;
    ppShape19: TppShape;
    ppl_VALIDA_DATA_MINEDU: TppLabel;
    ppShape20: TppShape;
    ppl_OTRAS_VALIDAC: TppLabel;
    dsFSCcab: TwwDataSource;
    cdsFSCcab: TwwClientDataSet;
    procedure FormActivate(Sender: TObject);
    procedure chk_OTRAS_VALIDACClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnCancelaClick(Sender: TObject);
    procedure btngrabareporteClick(Sender: TObject);
  private
    { Private declarations }
  public
     xasoid, xpvsexpnro, xidtravirtual: String;  
     procedure carga;
     procedure llenaverificacion;
    { Public declarations }
  end;

var
  Fvalliqben: TFvalliqben;

implementation

uses PREDM, PRE309;

{$R *.dfm}

procedure TFvalliqben.FormActivate(Sender: TObject);
Var xSql:String;
begin
   carga;
   btngrabareporte.Visible:=false;
   btnEditar.Visible:=false;
   btnCancela.Visible:=false;
end;

procedure TFvalliqben.chk_OTRAS_VALIDACClick(
  Sender: TObject);
begin
   edt_TEXTO_OTRAS_VALIDA.Text := '';
   If chk_OTRAS_VALIDAC.Checked = True Then
   Begin
      edt_TEXTO_OTRAS_VALIDA.Enabled := True;
      edt_TEXTO_OTRAS_VALIDA.Color := clWhite;
   End
   Else
   Begin
      edt_TEXTO_OTRAS_VALIDA.Enabled := False;
      edt_TEXTO_OTRAS_VALIDA.Color := clMenuBar;
   End;
end;

procedure TFvalliqben.carga;
Var xSql: String;
begin
   If DM1.xFlgValLiq = 'E' Then
   Begin
      xasoid        := DM1.cdsExpLiq.FieldByName('ASOID').AsString;
      xpvsexpnro    := DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
      xidtravirtual := DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString;
   End;

   If DM1.xFlgValLiq = 'L' Then
   Begin
      xasoid        := DM1.cdsCabLiq.FieldByName('ASOID').AsString;
      xpvsexpnro    := DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString;
      xidtravirtual := DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString;
   End;

   xSql := 'SELECT B.*, A.ASODNI, A.ASOAPENOMDNI, A.IDTRAVIRTUAL, D.BENEFDES FROM PVS301 A, DB2ADMIN.PRE_PRO_VAL_LIQ B,  APO201 C, TGE186 D'
   +' WHERE A.ASOID = '+QuotedStr(xasoid)+' AND A.PVSEXPNRO = '+QuotedStr(xpvsexpnro)
   +' AND A.ASOID = B.ASOID(+) AND A.PVSEXPNRO = B.PVSEXPNRO(+) AND B.ESTADO(+) = ''S'''
   +' AND A.ASOID = C.ASOID AND A.PVSTIPBEN = D.TIPBENEF';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   If DM1.cdsQry2.RecordCount = 1 Then llenaverificacion;

   metipobeneficio.Text     := DM1.cdsQry2.FieldByName('BENEFDES').AsString;
   measoDNI.Text            := DM1.cdsQry2.FieldByName('ASODNI').AsString;
   measoapenomDNI.Text      := DM1.cdsQry2.FieldByName('ASOAPENOMDNI').AsString;
   meusuarioverificado.Text := DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.cdsQry2.FieldByName('USR_VALI_LIQUID').AsString)),'TGE006','USERNOM');
   mefechaaceptacion.Text   := DM1.cdsQry2.FieldByName('FEC_VALI_LIQUID').AsString;

   ppltipobeneficio.Caption   := metipobeneficio.Text;
   pplasodni.Caption          := measoDNI.Text;
   pplasoapenomdni.Caption    := measoapenomDNI.Text;
   pplverificadopor.Caption   := meusuarioverificado.Text;
   pplfechaaceptacion.Caption := mefechaaceptacion.Text;

   If DM1.xFlgValLiq = 'E' Then
   Begin
      btnEditar.Enabled := True;
      btnCancela.Enabled := False;
      btnaceptar.Enabled := True;
      btnimprimir.Enabled := True;
      If Trim(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) = '' Then
         btngrabareporte.Enabled := False
      Else
         btngrabareporte.Enabled := True;
         
      gbverificacion.Enabled := true;
      btnaceptar.Enabled:=true;
   End;

   If DM1.xFlgValLiq = 'L' Then
   Begin
      btnimprimir.Enabled := True;
      If Trim(xidtravirtual) <> '' Then btngrabareporte.Enabled := True Else btngrabareporte.Enabled := False;
      If DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString <> '' Then
      Begin
         btnEditar.Enabled   := False;
         btnCancela.Enabled  := False;
         btnaceptar.Enabled  := False;
      End
      Else
      Begin
         btnEditar.Enabled   := True;
         btnCancela.Enabled  := False;
         btnaceptar.Enabled  := False;
      End;
      If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '13') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '04') Then
      Begin
         btnEditar.Enabled       := False;
         btnCancela.Enabled      := False;
         btnaceptar.Enabled      := False;
         btnimprimir.Enabled     := False;
         btngrabareporte.Enabled := False;
         MessageDlg('Liquidación se encuentra anulada y/o extornada.', mtError, [mbOk], 0);
      End;
   End;
end;

procedure TFvalliqben.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFvalliqben.btnaceptarClick(Sender: TObject);
Var xSql, xitem, xTexto:String;
xResultado:Integer;
begin


   If Not chk_TIPO_BENEFICIO.Checked And Not chk_FECHA_RES_NOMB.Checked And Not chk_FECHA_RES_CESE.Checked And Not chk_REQUE_X_TIPO_BENEF.Checked And
      Not chk_CALC_BENEFICIO.Checked And Not chk_DESC_CALCULO.Checked And Not chk_MODA_PAGO.Checked And Not chk_BENEF_A_COBRAR.Checked And
      Not chk_VALIDA_DATA_MINEDU.Checked And Not chk_OTRAS_VALIDAC.Checked Then
   Begin
      MessageDlg('Debe seleccionar al menos una opción.', mtError, [mbOk], 0);
      Exit;
   End;
   
   If chk_OTRAS_VALIDAC.Checked = True Then
   Begin
      If Trim(edt_TEXTO_OTRAS_VALIDA.Text) = '' Then
      Begin
         MessageDlg('Debe especificar las otras validaciones.', mtError, [mbOk], 0);
         edt_TEXTO_OTRAS_VALIDA.SetFocus;
         Exit;
      End;
   End;
   If chk_TIPO_BENEFICIO.Checked = False Then
      xTexto := 'TIPO DE BENEFICIO'+#13;
   If chk_FECHA_RES_NOMB.Checked = False Then
      xTexto := xTexto + 'FECHA DE RESOL. NOMBRAMIENTO'+#13;
   If chk_FECHA_RES_CESE.Checked = False Then
      xTexto := xTexto + 'FECHA DE RESOL. DE CESE'+#13;
   If chk_REQUE_X_TIPO_BENEF.Checked = False Then
      xTexto := xTexto + 'REQUISITOS POR TIPO DE BENEF.'+#13;
   If chk_CALC_BENEFICIO.Checked = False Then
      xTexto := xTexto + 'CALCULO DE BENEFICIO'+#13;
   If chk_DESC_CALCULO.Checked = False Then
      xTexto := xTexto + 'DESCUENTOS DE CALCULO'+#13;
   If chk_MODA_PAGO.Checked = False Then
      xTexto := xTexto + 'MODALIDAD DE PAGO'+#13;
   If chk_BENEF_A_COBRAR.Checked = False Then
      xTexto := xTexto + 'BENEFICIARIO A COBRAR'+#13;
   If chk_VALIDA_DATA_MINEDU.Checked = False Then
      xTexto := xTexto + 'VALIDACION CON DATA MINEDU'+#13;
   If chk_OTRAS_VALIDAC.Checked = False Then
      xTexto := xTexto + 'OTRAS VALIDACIONES';
   If MessageDlg('¿Seguro de dejar en blanco algunas validaciones?'+#13+#13+xTexto, mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      If MessageDlg('¿Confirmar la validación de la liquidación?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
      Begin
         xSql := 'UPDATE DB2ADMIN.PRE_PRO_VAL_LIQ SET ESTADO = ''N'' WHERE ASOID = '+QuotedStr(xasoid)
         +' AND PVSEXPNRO = '+QuotedStr(xpvsexpnro);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'SELECT LPAD(NVL(MAX(ITEM),0)+1,2,''0'') ITEM FROM PRE_PRO_VAL_LIQ WHERE ASOID = '+QuotedStr(xasoid)
         +' AND PVSEXPNRO = '+QuotedStr(xpvsexpnro);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xitem := DM1.cdsQry.FieldByName('ITEM').AsString;
         xSql := 'INSERT INTO DB2ADMIN.PRE_PRO_VAL_LIQ(ASOID, ITEM, ESTADO, PVSEXPNRO, PVSLBENNR, IDTRAVIRTUAL, TIPO_BENEFICIO, FECHA_RES_NOMB, FECHA_RES_CESE,'
         +' REQUE_X_TIPO_BENEF, CALC_BENEFICIO, DESC_CALCULO, MODA_PAGO, BENEF_A_COBRAR, VALIDA_DATA_MINEDU, OTRAS_VALIDAC, TEXTO_OTRAS_VALIDA, USR_VALI_LIQUID, FEC_VALI_LIQUID)'
         +' VALUES ('+QuotedStr(xasoid)
         +','+QuotedStr(xitem)
         +','+QuotedStr('S')
         +','+QuotedStr(xpvsexpnro)
         +', NULL'
         +','+QuotedStr(xidtravirtual);
         If chk_TIPO_BENEFICIO.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_FECHA_RES_NOMB.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_FECHA_RES_CESE.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_REQUE_X_TIPO_BENEF.Checked = True Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_CALC_BENEFICIO.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_DESC_CALCULO.Checked = True       Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_MODA_PAGO.Checked = True          Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_BENEF_A_COBRAR.Checked = True     Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_VALIDA_DATA_MINEDU.Checked = True Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         If chk_OTRAS_VALIDAC.Checked = True      Then xSql := xSql + ', ''S''' Else xSql := xSql + ', NULL';
         xSql := xSql + ',' + QuotedStr(edt_TEXTO_OTRAS_VALIDA.Text);
         xSql := xSql + ',' + QuotedStr(DM1.wUsuario);
         xSql := xSql + ', SYSDATE )';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'UPDATE PVS301 SET USR_VALI_LIQUID = '+QuotedStr(DM1.wUsuario)+', FEC_VALI_LIQUID = SYSDATE'
         +' WHERE ASOID = '+QuotedStr(xasoid)+' AND PVSEXPNRO = '+QuotedStr(xpvsexpnro);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xSql := 'SELECT USR_VALI_LIQUID, FEC_VALI_LIQUID, ASOFRESCESE FROM PVS301 WHERE ASOID = '+QuotedStr(xasoid)+' AND PVSEXPNRO = '+QuotedStr(xpvsexpnro);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If DM1.xFlgValLiq = 'E' Then
         Begin
            DM1.cdsExpLiq.Edit;
            DM1.cdsExpLiq.FieldByName('USR_VALI_LIQUID').AsString := DM1.cdsQry.FieldByName('USR_VALI_LIQUID').AsString;
            DM1.cdsExpLiq.FieldByName('FEC_VALI_LIQUID').AsString := DM1.cdsQry.FieldByName('FEC_VALI_LIQUID').AsString;
            DM1.cdsExpLiq.Post;
         End;
         If xidtravirtual <> '' Then
         Begin
           xResultado:= DM1.GrabarDocumentosAntes(xidtravirtual,xASOID,DM1.wUsuario,xPVSEXPNRO);
           If xResultado > 0 Then
           Begin
             MessageDlg('Aceptación Ok', mtInformation, [mbOk], 0);
             carga;
           End;
         End
         Else
         Begin
           MessageDlg('validación Ok', mtInformation, [mbOk], 0);
           carga;
         End;
      End;
   End;

end;

procedure TFvalliqben.btnimprimirClick(Sender: TObject);
begin
   pprimprime.Print;
   pprimprime.Stop;
end;

procedure TFvalliqben.btnEditarClick(Sender: TObject);
begin
   If DM1.xFlgValLiq = 'L' Then
   Begin
      If (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '13') Or (DM1.cdsCabLiq.FieldByName('PVSESTLIQ').AsString = '04') Then
      Begin
        MessageDlg('Liquidación se encuentra anulada y/o extornada.', mtError, [mbOk], 0);
        Exit;
      End;
   End;
   btnEditar.Enabled := False;
   btnCancela.Enabled := True;
   btnaceptar.Enabled := True;
   gbverificacion.Enabled := True;
end;

procedure TFvalliqben.btnCancelaClick(Sender: TObject);
begin
   btnEditar.Enabled := True;
   btnCancela.Enabled := False;
   btnaceptar.Enabled := False;
   gbverificacion.Enabled := False;

end;

procedure TFvalliqben.btngrabareporteClick(Sender: TObject);
Var NombrePDF:String;
begin
   pprimprime.AllowPrintToFile := True;
   pprimprime.DeviceType       := 'PDFFile';
   NombrePDF := 'C:\SOLEXES\VALLIQ_'+xasoid+'.PDF';
   pprimprime.TextFileName    := NombrePDF;
   pprimprime.ShowPrintDialog := False;
   pprimprime.Print;
   pprimprime.Stop;
   Finsdocvirt.guardadocumento(xidtravirtual, '26', NombrePDF);
   pprimprime.AllowPrintToFile := False;
   pprimprime.ShowPrintDialog := True;
   pprimprime.DeviceType      :='Screen';
   pprimprime.TextFileName    := '';
end;

procedure TFvalliqben.llenaverificacion;
Var xSql:String;
begin
   If DM1.cdsQry2.FieldByName('TIPO_BENEFICIO').AsString = 'S' Then
   Begin
      chk_TIPO_BENEFICIO.Checked     := True;
      ppl_TIPO_BENEFICIO.Caption := 'X';
   End
   Else
   Begin
      chk_TIPO_BENEFICIO.Checked     := False;
      ppl_TIPO_BENEFICIO.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('FECHA_RES_NOMB').AsString = 'S' Then
   Begin
      chk_FECHA_RES_NOMB.Checked     := True;
      ppl_FECHA_RES_NOMB.Caption := 'X';
   End
   Else
   Begin
      chk_FECHA_RES_NOMB.Checked     := False;
      ppl_FECHA_RES_NOMB.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('FECHA_RES_CESE').AsString = 'S' Then
   Begin
      chk_FECHA_RES_CESE.Checked     := True;
      ppl_FECHA_RES_CESE.Caption := 'X';
   End
   Else
   Begin
      chk_FECHA_RES_CESE.Checked     := False;
      ppl_FECHA_RES_CESE.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('REQUE_X_TIPO_BENEF').AsString = 'S' Then
   Begin
      chk_REQUE_X_TIPO_BENEF.Checked := True;
      ppl_REQUE_X_TIPO_BENEF.Caption := 'X';
   End
   Else
   Begin
      chk_REQUE_X_TIPO_BENEF.Checked := False;
      ppl_REQUE_X_TIPO_BENEF.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('CALC_BENEFICIO').AsString = 'S' Then
   Begin
      chk_CALC_BENEFICIO.Checked := True;
      ppl_CALC_BENEFICIO.Caption := 'X';
   End
   Else
   Begin
      chk_CALC_BENEFICIO.Checked := False;
      ppl_CALC_BENEFICIO.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('DESC_CALCULO').AsString = 'S' Then
   Begin
      chk_DESC_CALCULO.Checked := True;
      ppl_DESC_CALCULO.Caption := 'X';
   End
   Else
   Begin
      chk_DESC_CALCULO.Checked := False;
      ppl_DESC_CALCULO.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('MODA_PAGO').AsString = 'S' Then
   Begin
      chk_MODA_PAGO.Checked := True;
      ppl_MODA_PAGO.Caption := 'X';
   End
   Else
   Begin
      chk_MODA_PAGO.Checked := False;
      ppl_MODA_PAGO.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('BENEF_A_COBRAR').AsString = 'S' Then
   Begin
      chk_BENEF_A_COBRAR.Checked := True;
      ppl_BENEF_A_COBRAR.Caption := 'X';
   End
   Else
   Begin
      chk_BENEF_A_COBRAR.Checked := False;
      ppl_BENEF_A_COBRAR.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('VALIDA_DATA_MINEDU').AsString = 'S' Then
   Begin
      chk_VALIDA_DATA_MINEDU.Checked := True;
      ppl_VALIDA_DATA_MINEDU.Caption := 'X';
   End
   Else
   Begin
      chk_VALIDA_DATA_MINEDU.Checked := False;
      ppl_VALIDA_DATA_MINEDU.Caption := '';
   End;
   If DM1.cdsQry2.FieldByName('OTRAS_VALIDAC').AsString = 'S' Then
   Begin
      chk_OTRAS_VALIDAC.Checked := True;
      ppl_OTRAS_VALIDAC.Caption := 'X';
   End
   Else
   Begin
      chk_OTRAS_VALIDAC.Checked := False;
      ppl_OTRAS_VALIDAC.Caption := '';
   End;
   edt_TEXTO_OTRAS_VALIDA.Text := DM1.cdsQry2.FieldByName('TEXTO_OTRAS_VALIDA').AsString;
   ppl_imp_TEXTO_OTRAS_VALIDA.Caption := edt_TEXTO_OTRAS_VALIDA.Text;
end;

end.

