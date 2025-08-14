// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Finsdocvirt
// Fecha de Creación : 05/08/2011
// Autor : Isaac Revilla
// Objetivo : Formulario para la aprobación de liquidaciones
// Actualizaciones
// PRE_202211_HPC: Creación
// PRE_202212_HPC: Se modifica opción de aprobación de liquidaciones
//                 Se añade condición 
// PRE_202304_HPC: Se actualiza registro para control de DM-DIGITAL
unit PRE310;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, StdCtrls, Grids, Wwdbigrd, Wwdbgrid, DBGrids, DB,
   DBClient, fcpanel, fcButton, fcImgBtn, fcShapeBtn, Mask, fcLabel,
   ppPrnabl, ppClass, ppCtrls, ppBands, ppCache, ppDB, ppDBPipe, ppDBBDE,
   ppComm, ppRelatv, ppProd, ppReport, Buttons, ppStrtch, ppSubRpt,
   ppParameter, DBCtrls, ppVar, jpeg, IniFiles, IdBaseComponent,
   IdComponent, IdTCPConnection, IdTCPClient, IdFTP, wwdbdatetimepicker, ppBarCod,
   ppRegion, OleCtrls, SHDocVw,  idHTTP, idMultipartFormData, SIPSvcUTIL, uLkJSON,
  ppModule, daDataModule;




type
  TFaprobliquidaciones = class(TForm)
    gbfiltros: TGroupBox;
    gbfecha: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbdtpinicial: TwwDBDateTimePicker;
    dbdtpfinal: TwwDBDateTimePicker;
    gbcanal: TGroupBox;
    ChkPresencial: TCheckBox;
    ChkVirtual: TCheckBox;
    gbestado: TGroupBox;
    ChkAprob: TCheckBox;
    ChkxAprob: TCheckBox;
    btnfiltrar: TBitBtn;
    dbgLiquidaciones: TwwDBGrid;
    gbleyenda: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    btncerrar: TBitBtn;
    btnmartod: TBitBtn;
    btnaprobar: TBitBtn;
    btnquiapro: TBitBtn;
    btnimprimir: TBitBtn;
    btnaexcel: TBitBtn;
    ppBDEPreporte: TppBDEPipeline;
    pprreporte: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    daDataModule1: TdaDataModule;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppLabel21: TppLabel;
    pplfechasresumen: TppLabel;
    ppShape11: TppShape;
    ppShape13: TppShape;
    ppShape17: TppShape;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel29: TppLabel;
    ppShape12: TppShape;
    ppLabel19: TppLabel;
    ppShape15: TppShape;
    ppLabel20: TppLabel;
    ppShape16: TppShape;
    ppLabel26: TppLabel;
    ppImage2: TppImage;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel30: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppSystemVariable5: TppSystemVariable;
    ppSystemVariable4: TppSystemVariable;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel31: TppLabel;
    ppShape18: TppShape;
    ppLabel25: TppLabel;
    ppShape19: TppShape;
    ppLabel36: TppLabel;
    ppShape20: TppShape;
    ppLabel37: TppLabel;
    ppShape21: TppShape;
    ppLabel38: TppLabel;
    ppShape22: TppShape;
    ppLabel39: TppLabel;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppShape2: TppShape;
    ppLabel2: TppLabel;
    ppShape3: TppShape;
    ppLabel3: TppLabel;
    ppShape4: TppShape;
    ppLabel4: TppLabel;
    ppLine1: TppLine;
    pplimpresoporresumen: TppLabel;
    ppSummaryBand1: TppSummaryBand;
    pnlcanliquidaciones: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    pnlmontoliquidaciones: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    StaticText1: TStaticText;
    stxaprobar: TStaticText;
    staprobado: TStaticText;
    stcanliq: TStaticText;
    stmonliq: TStaticText;
    ppShape5: TppShape;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    pplcantidad: TppLabel;
    pplmonto: TppLabel;
    ppShape6: TppShape;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    pplxaprobar: TppLabel;
    pplaprobado: TppLabel;
    btndocvirt: TBitBtn;
    gbbuscaapellido: TGroupBox;
    pnlbuscar: TPanel;
    mebuscar: TMaskEdit;
    btnliqben: TBitBtn;
    procedure btncerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnfiltrarClick(Sender: TObject);
    procedure dbgLiquidacionesDblClick(Sender: TObject);
    procedure dbgLiquidacionesCalcCellColors(Sender: TObject;
      Field: TField; State: TGridDrawState; Highlight: Boolean;
      AFont: TFont; ABrush: TBrush);
    procedure btnaprobarClick(Sender: TObject);
    procedure btnmartodClick(Sender: TObject);
    procedure btnquiaproClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
    procedure mebuscarChange(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure mebuscarKeyPress(Sender: TObject; var Key: Char);
    procedure mebuscarExit(Sender: TObject);
    procedure btndocvirtClick(Sender: TObject);
    procedure btnliqbenClick(Sender: TObject);
  private
    Procedure Limpia;
    Procedure Actualiza;
    Function ver_chk(xchk:String): Boolean;
    { Private declarations }
  public
     xmarcado:Integer;
    { Public declarations }
  end;

var
  Faprobliquidaciones: TFaprobliquidaciones;
  xcanliq, xcanxapro, xcanapro, xmondes :Double;

implementation

uses PREDM, PRE001, PRE312, PRE241;

{$R *.dfm}

procedure TFaprobliquidaciones.btncerrarClick(Sender: TObject);
var XSQL: STRING;
begin

   XSQL:='SELECT * FROM PVS306 WHERE usuarioxaprobar='+QuotedStr(DM1.wUsuario);
   DM1.cdsQry.close;
   DM1.cdsQry.DataRequest(XSQL);
   DM1.cdsQry.Open;
   if DM1.cdsQry.RecordCount>0 Then
   begin
        If MessageDlg('Tiene registros marcados para aprobar,se procederá a quitar las marcas, ¿Seguro de salir?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
         Begin
            xsql:='UPDATE PVS306 SET usuarioxaprobar=NULL WHERE  usuarioxaprobar='+QuotedStr(DM1.wUsuario);
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         End;
   end;

   Close;
end;

procedure TFaprobliquidaciones.FormActivate(Sender: TObject);
begin
   btnmartod.Enabled := False;
   btnaprobar.Enabled := False;
   btnquiapro.Enabled := False;
   btnimprimir.Enabled := False;
   btnaexcel.Enabled := False;
   btndocvirt.Enabled := False;
   If DM1.cdsAprobLiq.Active = True Then DM1.cdsAprobLiq.Close;
   dbdtpinicial.Date := Now;
   dbdtpfinal.Date := Now;
   dbdtpinicial.SetFocus;
end;


procedure TFaprobliquidaciones.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
end;

procedure TFaprobliquidaciones.btnfiltrarClick(Sender: TObject);
begin
   If (ChkPresencial.Checked = False) And (ChkVirtual.Checked = False) Then
   Begin
      MessageDlg('Debe seleccionar al menos un canal.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If (ChkAprob.Checked = False) And (ChkxAprob.Checked = False) Then
   Begin
      MessageDlg('Debe seleccionar al menos un estado de aprobación.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If dbdtpinicial.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha inicial no puede ser mayor a la fecha de hoy.', mtInformation, [mbOk], 0);
      dbdtpinicial.SetFocus;
      Exit;
   End;
   If dbdtpfinal.Date > DM1.FechaSys Then
   Begin
      MessageDlg('Fecha final no puede ser mayor a la fecha de hoy.', mtInformation, [mbOk], 0);
      dbdtpfinal.SetFocus;
      Exit;
   End;
   If Trim(dbdtpinicial.Text) = '' Then
   Begin
      MessageDlg('Ingrese la fecha inicial', mtInformation, [mbOk], 0);
      dbdtpinicial.SetFocus;
      Exit;
   End;
   If Trim(dbdtpfinal.Text) = '' Then
   Begin
      MessageDlg('Ingrese la fecha final', mtInformation, [mbOk], 0);
      dbdtpfinal.SetFocus;
      Exit;
   End;
   If dbdtpinicial.Date > dbdtpfinal.Date Then
   Begin
      MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final', mtInformation, [mbOk], 0);
      dbdtpinicial.SetFocus;
      Exit;
   End;
   Limpia;
   Actualiza;
end;

procedure TFaprobliquidaciones.Limpia;
begin
  If DM1.cdsAprobLiq.Active = True Then
     DM1.cdsAprobLiq.Close;
end;

procedure TFaprobliquidaciones.dbgLiquidacionesDblClick(Sender: TObject);
Var xSql:String;
begin

   If DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'APROBADO' Then
   Begin
      xSql := 'SELECT PVSLNOFC, NROCHEQUE, NROLOTE FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
      +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'''
      +' AND (PVSLNOFC IS NOT NULL OR NROCHEQUE IS NOT NULL OR NROLOTE IS NOT NULL)';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount > 0 Then
      Begin
         MessageDlg('No se puede quitar marca de aprobado, porque liquidación ya cuenta con al menos un oficio o lote.', mtInformation, [mbOk],0);
         Exit;
      End;
   End;

    xSql := ' SELECT usuarioxaprobar FROM PVS306 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);//+' and  NVL(APROBADO,''X'') = ''X'' ';
    DM1.cdsQry.Close;
    DM1.cdsQry.DataRequest(xSql);
    DM1.cdsQry.Open;

    If  DM1.cdsQry.recordcount >0 Then
    Begin
    If (Length(trim(DM1.cdsQry.FieldByName('usuarioxaprobar').AsString))>0) and (DM1.cdsQry.FieldByName('usuarioxaprobar').AsString<>DM1.wUsuario) Then
    begin
        MessageDlg('Otro Usuario ha reservado el registro para su aprobación ('+TRIM(DM1.cdsQry.FieldByName('usuarioxaprobar').AsString)+')', mtInformation, [mbOk],0);
        DM1.cdsAprobLiq.edit;
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := DM1.cdsQry.FieldByName('usuarioxaprobar').AsString;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'N';
        DM1.cdsAprobLiq.Post;        
        Exit;
    end;

    If (Length(trim(DM1.cdsQry.FieldByName('usuarioxaprobar').AsString))=0) or
       (DM1.cdsQry.FieldByName('usuarioxaprobar').AsString=DM1.wUsuario)  Then
    begin
     If  DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString<>'S' Then
      begin
        DM1.cdsAprobLiq.Edit;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'S';
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := DM1.wUsuario;
        DM1.cdsAprobLiq.Post;

        xSql := 'UPDATE PVS306 SET  usuarioxaprobar  = '+QuotedStr(DM1.wUsuario)+' WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
        DM1.DCOM1.AppServer.EjecutaSQL(xSql);
       end
     else
      begin
        DM1.cdsAprobLiq.Edit;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := '';
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := '';
        DM1.cdsAprobLiq.Post;

        xSql := 'UPDATE PVS306 SET  usuarioxaprobar  =  null WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
        DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      end
    end;
   end;
{
   If DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString = 'S' Then
   Begin
      //LO QUIERO DESMCARAR
      // QUE SEA MIO
      // QUE NO SEA MIO

      xSql := 'SELECT usuarioxaprobar FROM PVS306 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      if (DM1.cdsQry.FieldByName('usuarioxaprobar').Asstring<>'') AND (DM1.cdsQry.FieldByName('usuarioxaprobar').Asstring=DM1.wUsuario) then
      begin
        DM1.cdsAprobLiq.Edit;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'N';
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := '';
        DM1.cdsAprobLiq.Post;

        xSql := 'UPDATE PVS306 SET  usuarioxaprobar  = null WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
        DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      end
      else
      begin
        DM1.cdsAprobLiq.Edit;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'S';
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := DM1.cdsQry.FieldByName('usuarioxaprobar').AsString;
        DM1.cdsAprobLiq.Post;
        MessageDlg('Otro Usuario ha reservado el registro para su aprobación', mtInformation, [mbOk],0);
        Exit;
      end;
   End
   Else
   Begin
      //CUANDO LO QUIERES MARCAR
      //1. CUANDO LO MARCAS SIN OTRO RESERVADO
      //2. CUANDO LO MARCAS Y OTRO LE QUITO LA RESERVA
      xSql := 'SELECT usuarioxaprobar FROM PVS306 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      if DM1.cdsQry.FieldByName('usuarioxaprobar').Asstring=''  then
      begin
        DM1.cdsAprobLiq.Edit;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'S';
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := DM1.wUsuario;
        DM1.cdsAprobLiq.Post;

        xSql := 'UPDATE PVS306 SET  usuarioxaprobar  = '+QuotedStr(DM1.wUsuario)+' WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
        DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      end
      else
      begin
        DM1.cdsAprobLiq.Edit;
        DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'S';
        DM1.cdsAprobLiq.FieldByName('usuarioxaprobar').AsString := DM1.cdsQry.FieldByName('usuarioxaprobar').AsString;
        DM1.cdsAprobLiq.Post;
        MessageDlg('Otro Usuario ha reservado el registro para su aprobación', mtInformation, [mbOk],0);
        Exit;
      end;
   End;
}
end;

procedure TFaprobliquidaciones.dbgLiquidacionesCalcCellColors(
  Sender: TObject; Field: TField; State: TGridDrawState;
  Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
  If TRIM(DM1.cdsAprobLiq.FieldByName('ESTADO').AsString) = 'APROBADO'  Then
     AFont.Color :=  clBlack
  Else
     AFont.Color :=  clRed;
end;

procedure TFaprobliquidaciones.btnaprobarClick(Sender: TObject);
Var xSql, xcodseg:String;
    xMarca: TBookMark;
begin
   If ver_chk('A') = False Then
   Begin
      MessageDlg('No existen registros marcados con check para su aprobación.', mtError, [mbOk],0);
      Exit;
   End;
   MessageDlg('Se va a proceder ha aprobar '+Trim(IntToStr(xmarcado))+' liquidacion(es) marcada(s) con check'+ #13 +'y que no cuenten con estado de aprobado.', mtInformation, [mbOk],0);
   If MessageDlg('¿ Seguro de aprobar las liquidaciones marcadas con check?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.cdsAprobLiq.First;
      While Not DM1.cdsAprobLiq.Eof Do
      Begin
         If (DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString = 'S') And (DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'POR APROBAR') Then
         Begin
            xSql := 'UPDATE PVS306 SET USUARIOXAPROBAR=NULL, APROBADO = ''S'', USR_APRUE = '+QuotedStr(DM1.wUsuario)+', FEC_APRUE = SYSDATE, USR_MOD_APROB = NULL, FEC_MOD_APROB = NULL WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);

            // SE AÑADE SEGUMIENTO APROBADO
            xcodseg := DM1.CodigoSeguimiento(DM1.cdsAprobLiq.FieldByName('ASOID').AsString, DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString);
            xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString)
            +', ''03'', ''22'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);

            If DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
            Begin
               xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''6'' WHERE CODSOL = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               DM1.Carga_cdsAsociado(DM1.cdsAprobLiq.FieldByName('ASOID').AsString);
               xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ,'
               +' A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID,'
               +' A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE,'
               +' A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, TRUNC(A.PVSLFECBE) PVSLFECBE,'
               +' B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
               +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
               +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+' AND A.PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
               +' AND A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = ''L'''
               +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+)';
               DM1.cdsCabLiq.Close;
               DM1.cdsCabLiq.DataRequest(xSql);
               DM1.cdsCabLiq.Open;
               DM1.montoDescuento:=0;
               DM1.liquidacionbeneficio:=0;
               DM1.montoDevolucion:=0;
               FPrincipal.cargadetalleliquidacion;
               FPrincipal.cargadetalledevoluciones;
               FPrincipal.cargadetalledescuentos;
               FPrincipal.cargadetalleformadepago;
               FPrincipal.cargadetalleretencionesjudiciales;
               FPrincipal.cargadetalleobservaciones;
               DM1.xFlgGrabDocExpVirt := 'S';
               DM1.xFlgImprimePDF := 'N';
               FPrincipal.imprimeliquidacion;
            End;
         End;
         DM1.cdsAprobLiq.Next;
      End;
      Actualiza;
   End;
end;

procedure TFaprobliquidaciones.Actualiza;
Var xSql:String;
begin

   xsql:='UPDATE PVS306 SET usuarioxaprobar=NULL WHERE  usuarioxaprobar='+QuotedStr(DM1.wUsuario);
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);

   xSql := 'SELECT A.usuarioxaprobar,'' '' XAPROBAR, A.ASOID, A.PVSEXPNRO, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE,  A.CANAL, A.ASODNI, A.ASOAPENOMDNI, A.ESTADO, A.BENEFABR,'
   +' A.MONPAG, A.USR_APRUE, A.FEC_APRUE, A.USR_MOD_APROB, A.FEC_MOD_APROB, A.APROBADO, A.IDTRAVIRTUAL, A.PVSESTLIQ, A.PVSUSUANUL, A.PVSFANUL, A.PVSTIPRET,'
   +' A.HREG, A.ASOTELF1, A.ASODIR, A.ZIPID, A.ASOCODMOD, A.ASODESLAB, A.USEID, A.UPAGOID, A.UPROID, A.ASODSTLABID, A.ASOFRESNOM, A.ASOFRESCESE, A.ASORESNOM,'
   +' A.ASORESCESE, A.PVSLULAP, A.PVSLTAAP, A.USUARIO, A.FORSOLBEN, A.FECHA_HOJ_CARGO'
   +' FROM (SELECT A.usuarioxaprobar,A.ASOID, A.PVSEXPNRO, A.PVSLBENNR, A.PVSLTIPBE, TRUNC(A.PVSLFECBE) PVSLFECBE, CASE WHEN A.IDTRAVIRTUAL IS NULL THEN ''PRESENCIAL'' ELSE ''VIRTUAL'' END CANAL,'
   +' A.ASODNI, A.ASOAPENOMDNI, CASE WHEN NVL(A.APROBADO,''X'') = ''S'' THEN ''APROBADO'' ELSE ''POR APROBAR'' END ESTADO, B.BENEFABR, NVL(A.MONLIQBEN,0)+NVL(A.MONDEV,0)-NVL(A.MONDES,0) MONPAG,'
   +' A.USR_APRUE, TRUNC(A.FEC_APRUE) FEC_APRUE, A.USR_MOD_APROB, TRUNC(A.FEC_MOD_APROB) FEC_MOD_APROB, A.APROBADO, A.IDTRAVIRTUAL, A.PVSESTLIQ,'
   +' A.PVSUSUANUL, A.PVSFANUL, A.PVSTIPRET, A.HREG, A.ASOTELF1, A.ASODIR, A.ZIPID, A.ASOCODMOD, A.ASODESLAB, A.USEID, A.UPAGOID, A.UPROID,'
   +' A.ASODSTLABID, A.ASOFRESNOM, A.ASOFRESCESE, A.ASORESNOM, A.ASORESCESE, A.PVSLULAP, A.PVSLTAAP, A.USUARIO, A.FORSOLBEN,'
   +' TO_CHAR(Y.FECHA,''DD/MM/YYYY'') FECHA_HOJ_CARGO, Y.FECHA FECHA_CARGO, DECODE(Y.FECHA, NULL, 1, 0) ORDEN '
   +' FROM PVS306 A, TGE186 B, DB2ADMIN.PRE_CARGO_EXPEDIENTE_MOV X, DB2ADMIN.PRE_CARGO_EXPEDIENTE_EST_MOV Y WHERE A.PVSESTLIQ NOT IN (''04'',''13'')'
   +' AND TRUNC(A.PVSLFECBE) >= '+QuotedStr(dbdtpinicial.Text)+' AND TRUNC(A.PVSLFECBE) <= '+QuotedStr(dbdtpfinal.Text)
   +' AND A.PVSLTIPBE = B.TIPBENEF '
   +' AND A.ASOID = X.ASOID(+) AND X.CODCAREXPEST(+) = ''PENDIENTE'' AND X.CODCAREXP = Y.CODCAREXP(+) ';
   If (ChkAprob.Checked = True) And (ChkxAprob.Checked = False) Then
      xSql := xSql + ' AND A.APROBADO IS NOT NULL';
   If (ChkAprob.Checked =  False) And (ChkxAprob.Checked = True) Then
      xSql := xSql + ' AND A.APROBADO IS NULL';
   If (ChkPresencial.Checked = True) And (ChkVirtual.Checked = False) Then
      xSql := xSql + ' AND A.IDTRAVIRTUAL IS NULL';
   If (ChkPresencial.Checked =  False) And (ChkVirtual.Checked = True) Then
      xSql := xSql + ' AND A.IDTRAVIRTUAL IS NOT NULL';
   {xSql := xSql + ' ORDER BY CASE WHEN NVL(A.APROBADO,''X'') = ''S'' THEN ''APROBADO'' ELSE ''POR APROBAR'' END, A.PVSLBENNR}
   xSql := xSql + ' ) A ORDER BY ORDEN, FECHA_CARGO';
   DM1.cdsAprobLiq.Close;
   DM1.cdsAprobLiq.DataRequest(xSql);
   DM1.cdsAprobLiq.Open;
   dbgLiquidaciones.Selected.Clear;
   dbgLiquidaciones.Selected.Add('XAPROBAR'#9'1'#9'Aprobación'#9#9);
   dbgLiquidaciones.SetControlType('XAPROBAR', fctCheckBox, 'S;N');
   dbgLiquidaciones.Selected.Add('USUARIOXAPROBAR'#9'15'#9'Usuario~x aprobar'#9#9);
   dbgLiquidaciones.Selected.Add('FECHA_HOJ_CARGO'#9'15'#9'Fecha~hoja cargo'#9#9);
   dbgLiquidaciones.Selected.Add('USUARIO'#9'15'#9'Usuario~que liquida'#9#9);
   dbgLiquidaciones.Selected.Add('PVSLBENNR'#9'11'#9'Número~liquidación'#9#9);
   dbgLiquidaciones.Selected.Add('PVSLFECBE'#9'10'#9'Fecha~liquidación'#9#9);
   dbgLiquidaciones.Selected.Add('CANAL'#9'12'#9'canal'#9#9);
   dbgLiquidaciones.Selected.Add('ASODNI'#9'8'#9'DNI~asociado'#9#9);
   dbgLiquidaciones.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellidos y~nombre(s) del asociado'#9#9);
   dbgLiquidaciones.Selected.Add('MONPAG'#9'14'#9'Monto a~pagar'#9#9);
   dbgLiquidaciones.Selected.Add('ESTADO'#9'13'#9'Estado'#9#9);
   dbgLiquidaciones.Selected.Add('BENEFABR'#9'14'#9'Tipo de~beneficio'#9#9);
   TNumericField(DM1.cdsAprobLiq.FieldByName('MONPAG')).DisplayFormat := '###,###,##0.00';
   dbgLiquidaciones.Selected.Add('USR_APRUE'#9'20'#9'Usuario~que aprueba'#9#9);
   dbgLiquidaciones.Selected.Add('FEC_APRUE'#9'10'#9'Fecha~aprobación'#9#9);
   dbgLiquidaciones.Selected.Add('USR_MOD_APROB'#9'20'#9'Usuario que~modifica aprobación'#9#9);
   dbgLiquidaciones.Selected.Add('FEC_MOD_APROB'#9'10'#9'Fecha que~modifica aprobación'#9#9);
   dbgLiquidaciones.ApplySelected;
   xcanliq := 0;
   xcanxapro:= 0;
   xcanapro := 0;
   xmondes:= 0;
   DM1.cdsAprobLiq.First;
   While Not DM1.cdsAprobLiq.Eof Do
   Begin
      xcanliq := xcanliq + 1;
      xmondes := xmondes + DM1.cdsAprobLiq.FieldByName('MONPAG').AsFloat;
      If DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'POR APROBAR' Then
         xcanxapro := xcanxapro + 1
      Else
         xcanapro := xcanapro + 1;
      DM1.cdsAprobLiq.Next;
   End;
   stxaprobar.Caption := FloatToStrF(xcanxapro,ffNumber,5,0);
   staprobado.Caption := FloatToStrF(xcanapro,ffNumber,5,0);
   stcanliq.Caption := FloatToStrF(xcanliq,ffNumber,5,0);
   stmonliq.Caption := FloatToStrF(xmondes,ffNumber,10,2);
   If DM1.cdsAprobLiq.RecordCount = 0 Then
   Begin
      btnmartod.Enabled := False;
      btnaprobar.Enabled := False;
      btnquiapro.Enabled := False;
      btnimprimir.Enabled := False;
      btnaexcel.Enabled := False;
      btndocvirt.Enabled := False;
   End
   Else
   Begin
      //btnmartod.Enabled := True;
      btnmartod.Enabled := False;
      btnaprobar.Enabled := True;
      btnquiapro.Enabled := True;
      btnimprimir.Enabled := True;
      btnaexcel.Enabled := True;
      btndocvirt.Enabled := True;
   End;
   DM1.cdsAprobLiq.First;
   dbgLiquidaciones.SetFocus;
end;

procedure TFaprobliquidaciones.btnmartodClick(Sender: TObject);
begin
   DM1.cdsAprobLiq.First;
   While Not DM1.cdsAprobLiq.Eof Do

   Begin
      DM1.cdsAprobLiq.Edit;
      DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString := 'S';
      DM1.cdsAprobLiq.Post;
      DM1.cdsAprobLiq.Next;
   End;
   DM1.cdsAprobLiq.First;
end;

procedure TFaprobliquidaciones.btnquiaproClick(Sender: TObject);
Var xSql, xcodseg:String;
begin
   If ver_chk('Q') = False Then
   Begin
      MessageDlg('No existen registros marcados con check para quitar la aprobación.', mtError, [mbOk],0);
      Exit;
   End;
   MessageDlg('Se va a proceder ha retirar la aprobación de '+Trim(IntToStr(xmarcado))+' liquidaciones marcadas con check'+ #13 +'y que cuenten con estado de aprobado.', mtInformation, [mbOk],0);
   If MessageDlg('¿ Seguro de retirar la aprobación de las liquidaciones marcadas con check?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.cdsAprobLiq.First;
      While Not DM1.cdsAprobLiq.Eof Do
      Begin
         If (DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString = 'S') And (DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'APROBADO') Then
         Begin
            xSql := 'SELECT COUNT(*) CUENTA FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
            +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'' AND (PVSLNOFC IS NOT NULL OR NROCHEQUE IS NOT NULL)';
            DM1.cdsQry.Close;
            DM1.cdsQry.DataRequest(xSql);
            DM1.cdsQry.Open;
            If DM1.cdsQry.FieldByName('CUENTA').AsInteger = 0 Then
            Begin
               xSql := 'UPDATE PVS306 SET APROBADO = NULL, USR_APRUE = NULL, FEC_APRUE = NULL, USR_MOD_APROB = '+QuotedStr(DM1.wUsuario)+', FEC_MOD_APROB = SYSDATE WHERE PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               xcodseg := DM1.CodigoSeguimiento(DM1.cdsAprobLiq.FieldByName('ASOID').AsString, DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString);
               xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSEXPNRO').AsString)
               +', ''03'', ''23'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);

               If DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString <> '' Then
               Begin
                  xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''5'' WHERE CODSOL = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('IDTRAVIRTUAL').AsString);
                  DM1.DCOM1.AppServer.EjecutaSQL(xSql);
                  DM1.Carga_cdsAsociado(DM1.cdsAprobLiq.FieldByName('ASOID').AsString);

                 xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ,'
                 +' A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID,'
                 +' A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE,'
                 +' A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, TRUNC(A.PVSLFECBE) PVSLFECBE,'
                 +' B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
                 +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
                 +' WHERE A.ASOID = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('ASOID').AsString)+' AND A.PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
                 +' AND A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = ''L'''
                 +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+)';
                 DM1.cdsCabLiq.Close;
                 DM1.cdsCabLiq.DataRequest(xSql);
                 DM1.cdsCabLiq.Open;
                 DM1.montoDescuento:=0;
                 DM1.liquidacionbeneficio:=0;
                 DM1.montoDevolucion:=0;
                 FPrincipal.cargadetalleliquidacion;
                 FPrincipal.cargadetalledevoluciones;
                 FPrincipal.cargadetalledescuentos;
                 FPrincipal.cargadetalleformadepago;
                 FPrincipal.cargadetalleretencionesjudiciales;
                 FPrincipal.cargadetalleobservaciones;
                 DM1.xFlgGrabDocExpVirt := 'S';
                 DM1.xFlgImprimePDF := 'N';
                 DM1.cdsCabLiq.Edit;
                 DM1.cdsCabLiq.FieldByName('USR_APRUE').AsString :='';
                 DM1.cdsCabLiq.Post;
                 FPrincipal.imprimeliquidacion;
               End;
            End
            Else
               MessageDlg('La liquidación Nº '+DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString+' no podra ser actualizado.', mtInformation, [mbOk],0);
         End;
         DM1.cdsAprobLiq.Next;
      End;
      Actualiza;
   End;
end;


procedure TFaprobliquidaciones.btnimprimirClick(Sender: TObject);
begin
   pplfechasresumen.Caption := 'DEL '+dbdtpinicial.Text+' AL '+dbdtpfinal.Text;
   pplimpresoporresumen.Caption := 'Impreso por: ' + DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.wUsuario);
   pplcantidad.Caption := stcanliq.Caption;
   pplmonto.Caption := stmonliq.Caption;
   pplxaprobar.Caption := stxaprobar.Caption;
   pplaprobado.Caption := staprobado.Caption;
   pprreporte.Print;
   pprreporte.Stop;
end;

function TFaprobliquidaciones.ver_chk(xchk: String): Boolean;
Var xconfirma:Boolean;
begin
   xmarcado := 0;
   If xchk = 'A' Then
   Begin
      xconfirma := False;
      DM1.cdsAprobLiq.First;
      While Not DM1.cdsAprobLiq.Eof Do
      Begin
         If (DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString = 'S') And (DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'POR APROBAR') Then
         Begin
            xconfirma := True;
            xmarcado := xmarcado + 1;
         End;
         DM1.cdsAprobLiq.Next;
      End;
      DM1.cdsAprobLiq.First;
   End;
   If xchk = 'Q' Then
   Begin
      xconfirma := False;
      DM1.cdsAprobLiq.First;
      While Not DM1.cdsAprobLiq.Eof Do
      Begin
         If (DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString = 'S') And (DM1.cdsAprobLiq.FieldByName('ESTADO').AsString = 'APROBADO') Then
         Begin
            xconfirma := True;
            xmarcado := xmarcado + 1;
         End;
         DM1.cdsAprobLiq.Next;
      End;
      DM1.cdsAprobLiq.First;
   End;
   Result := xconfirma;
end;

procedure TFaprobliquidaciones.mebuscarChange(Sender: TObject);
begin
   If Length(Trim(mebuscar.Text))>0 Then
      DM1.cdsAprobLiq.Locate('ASOAPENOMDNI', VarArrayOf([TRIM(mebuscar.Text)]), [loPartialKey]);
end;

procedure TFaprobliquidaciones.btnaexcelClick(Sender: TObject);
begin
   If DM1.cdsAprobLiq.Active = True Then
   Begin
      If DM1.cdsAprobLiq.RecordCount = 0 Then
      Begin
         MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
         Exit;
      End;
      DM1.ExportaGridExcel(dbgLiquidaciones, 'PRE_LIQAPROB');
   End
   Else
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
end;

procedure TFaprobliquidaciones.mebuscarKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key=#13 Then
 Begin
    If Length(Trim(mebuscar.Text))>0 Then
    Begin
      mebuscar.Text := '';
      dbgLiquidaciones.SetFocus;
    End
    Else
    Begin
      MessageDlg('Debe Digitar El Nombre Del Asociado, Para Iniciar La Busqueda', mtError,[mbOk], 0 );
      mebuscar.SetFocus;
    End;
  End;
end;

procedure TFaprobliquidaciones.mebuscarExit(Sender: TObject);
begin
   dbgLiquidaciones.SetFocus;
end;

procedure TFaprobliquidaciones.btndocvirtClick(Sender: TObject);
begin
   If Trim(DM1.cdsAprobLiq.FieldByName('CANAL').AsString) <> 'VIRTUAL' Then
   Begin
      MessageDlg('Debe seleccionar un expediente virtual', mtInformation,[mbOk], 0 );
      Exit;
   End;
   Try
      Fexpvirtual := TFexpvirtual.create(Self);
      Fexpvirtual.ShowModal;
   Finally
      Fexpvirtual.Free;
   End;
end;



procedure TFaprobliquidaciones.btnliqbenClick(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsAprobLiq.FieldByName('XAPROBAR').AsString <> 'S' Then
   Begin
      MessageDlg('Debe seleccionar el registro antes de poder mostrar la liquidación.', mtError, [mbAbort], 0);
      Exit;
   End;

   xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO, A.USUARIO, A.FREG,'
   +' A.HREG, A.PVSESTLIQ, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI, A.TIPDOCCOD, A.ASODOCNUM, A.USEID,'
   +' A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID, A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID,A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN,'
   +' A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, A.AUTDESAPO, A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI,'
   +' A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES, B.FORSOLBEN, B.OFIORIEXP, B.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
   +' FROM PVS306 A, PVS301 B WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsAprobLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = B.PVSLBENNR(+)';
   DM1.cdsCabLiq.Close;
   DM1.cdsCabLiq.DataRequest(xSql);
   DM1.cdsCabLiq.Open;
   DM1.xFlgAprobar := 'S';
   Try
      FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
      FLiquidacionBeneficio.ShowModal;
   Finally
      FLiquidacionBeneficio.Free;
   End;
   Actualiza;
end;

end.

