unit PRE332;
// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : Fdetallelote
// Fecha de Creación : 01/12/2022
// Autor             : Sistemas
// Objetivo          : Edición de los lotes y generación de oficios.
// Actualizaciones
// ---------------
// HPC_202212_PRE : Creación.
// PRE_202301_HPC : Se modifica Qry que muestra detalle del lote.
//                  Se añade opción para actualizar DNI-RUC y núm.cheque de gerencia.  
// PRE_202302_HPC : Se modifica condición para actualizar detalle de lotes
// HPC_202501_PRE : Se modifica clientdataset con la finalidad de corregir error al momento de mostrar los datos
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, db, ExtCtrls, Mask,
  ppDB, ppDBPipe, ppDBBDE, ppCtrls, ppBands, ppVar, ppPrnabl, ppClass,
  ppCache, ppComm, ppRelatv, ppProd, ppReport;

type
  TFdetallelote = class(TForm)
    dbgdetallelote: TwwDBGrid;
    dbgformapago: TwwDBGrid;
    btncerrar: TBitBtn;
    btngeneraoficio: TBitBtn;
    btnaexcel: TBitBtn;
    dbgbotoninserta: TwwIButton;
    pnlretirareg: TPanel;
    gbregistro: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Panel1: TPanel;
    mednicob: TMaskEdit;
    Panel2: TPanel;
    meapenomcob: TMaskEdit;
    Panel3: TPanel;
    meforpagodes: TMaskEdit;
    Panel4: TPanel;
    mebancodes: TMaskEdit;
    Panel5: TPanel;
    memonto: TMaskEdit;
    btnretira: TBitBtn;
    bntncerrar: TBitBtn;
    dbgexporta: TwwDBGrid;
    btnimprimir: TBitBtn;
    pprTransBCP: TppReport;
    ppHeaderBand7: TppHeaderBand;
    ppShape3: TppShape;
    ppShape1: TppShape;
    ppLabel10: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel11: TppLabel;
    ppLabel24: TppLabel;
    ppLabel30: TppLabel;
    ppLabel47: TppLabel;
    ppImage7: TppImage;
    ppShape2: TppShape;
    ppLabel67: TppLabel;
    ppShape4: TppShape;
    ppLabel17: TppLabel;
    ppDetailBand7: TppDetailBand;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppDBText28: TppDBText;
    ppDBText29: TppDBText;
    ppSummaryBand7: TppSummaryBand;
    ppDBCalc13: TppDBCalc;
    ppDBCalc14: TppDBCalc;
    ppLine27: TppLine;
    ppLine28: TppLine;
    ppLabel48: TppLabel;
    ppLabel60: TppLabel;
    pprRepCCI: TppReport;
    ppHeaderBand6: TppHeaderBand;
    ppLabel56: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppLine20: TppLine;
    ppLabel61: TppLabel;
    ppLabel62: TppLabel;
    ppLabel63: TppLabel;
    ppLabel64: TppLabel;
    ppLabel65: TppLabel;
    ppLine21: TppLine;
    ppLabel66: TppLabel;
    ppImage6: TppImage;
    ppDetailBand6: TppDetailBand;
    ppDBText23: TppDBText;
    ppDBText24: TppDBText;
    ppDBText25: TppDBText;
    ppSummaryBand6: TppSummaryBand;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    ppLine22: TppLine;
    ppLine23: TppLine;
    ppLabel68: TppLabel;
    ppLabel69: TppLabel;
    ppbdereporte: TppBDEPipeline;
    pprahorros: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLine4: TppLine;
    ppLabel12: TppLabel;
    ppLabel14: TppLabel;
    ppLabel15: TppLabel;
    ppltitulo02: TppLabel;
    pplfecha02: TppLabel;
    ppLine5: TppLine;
    ppLabel19: TppLabel;
    ppImage1: TppImage;
    ppDetailBand2: TppDetailBand;
    ppDBText6: TppDBText;
    ppDBText8: TppDBText;
    ppDBText10: TppDBText;
    ppSummaryBand2: TppSummaryBand;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppLine6: TppLine;
    ppLine7: TppLine;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    pprcheger: TppReport;
    ppHeaderBand4: TppHeaderBand;
    ppLabel18: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLine12: TppLine;
    ppLabel31: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    ppLine13: TppLine;
    ppLabel42: TppLabel;
    ppLabel45: TppLabel;
    ppImage3: TppImage;
    ppDetailBand4: TppDetailBand;
    ppDBText9: TppDBText;
    ppDBText12: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppSummaryBand4: TppSummaryBand;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppLine14: TppLine;
    ppLine15: TppLine;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    pprDepCta: TppReport;
    ppHeaderBand5: TppHeaderBand;
    ppLabel46: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLine16: TppLine;
    ppLabel49: TppLabel;
    ppLabel50: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLine17: TppLine;
    ppLabel57: TppLabel;
    ppImage5: TppImage;
    ppDetailBand5: TppDetailBand;
    ppDBText19: TppDBText;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppSummaryBand5: TppSummaryBand;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppLabel58: TppLabel;
    ppLabel59: TppLabel;
    pprlibretas: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppLabel22: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLine8: TppLine;
    ppLabel25: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppltitulo03: TppLabel;
    pplfecha03: TppLabel;
    ppLine9: TppLine;
    ppLabel32: TppLabel;
    ppLabel13: TppLabel;
    ppLabel16: TppLabel;
    ppLabel26: TppLabel;
    ppLabel35: TppLabel;
    ppImage2: TppImage;
    ppDetailBand3: TppDetailBand;
    ppDBText11: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText7: TppDBText;
    ppSummaryBand3: TppSummaryBand;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    pprGiros: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppLabel96: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppLine25: TppLine;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppltitulo01: TppLabel;
    pplfecha01: TppLabel;
    ppLine1: TppLine;
    ppLabel6: TppLabel;
    ppImage4: TppImage;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    procedure btncerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dbgformapagoCellChanged(Sender: TObject);
    procedure btngeneraoficioClick(Sender: TObject);
    procedure btnaexcelClick(Sender: TObject);
    procedure dbgbotoninsertaClick(Sender: TObject);
    procedure dbgdetalleloteDblClick(Sender: TObject);
    procedure bntncerrarClick(Sender: TObject);
    procedure btnretiraClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
  private
    xChkCCI:String;
    xDNIRUC :String;
    xCtaAhoFlg :String;
    { Private declarations }
  public
     procedure actforpago;
     procedure actualizadetalle;
    { Public declarations }
  end;

var
  Fdetallelote: TFdetallelote;

implementation

uses PREDM, PRE333;

{$R *.dfm}

procedure TFdetallelote.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFdetallelote.actforpago;
Var xSql:String;
    xcantidad, xmonto:Double;
begin
   xSql := 'SELECT A.NROLOTE, A.TIPDESEID, B.TIPDESEABR, A.BANCOID, C.BANCOABR, COUNT(*) CANTIDAD, SUM(NVL(A.MONTO,0)) MONTO'
   +' FROM PVS_LOTES_DET A, CRE104 B, TGE105 C'
   +' WHERE A.NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
   +' AND A.TIPDESEID = B.TIPDESEID AND A.BANCOID = C.BANCOID'
   +' GROUP BY A.NROLOTE, A.TIPDESEID, B.TIPDESEABR, A.BANCOID, C.BANCOABR';
   DM1.cdsCabLote.Close;
   DM1.cdsCabLote.DataRequest(xSql);
   DM1.cdsCabLote.Open;
   xcantidad := 0;
   xmonto := 0;
   While Not DM1.cdsCabLote.Eof Do
   Begin
      xcantidad := xcantidad + DM1.cdsCabLote.FieldByName('CANTIDAD').AsFloat;
      xmonto := xmonto + DM1.cdsCabLote.FieldByName('MONTO').AsFloat;
      DM1.cdsCabLote.Next;
   End;
   DM1.cdsCabLote.First;
   dbgformapago.Selected.Clear;
   dbgformapago.Selected.Add('TIPDESEABR'#9'25'#9'Tipo~desembolso'#9#9);
   dbgformapago.Selected.Add('BANCOABR'#9'25'#9'Descripción~banco'#9#9);
   dbgformapago.Selected.Add('CANTIDAD'#9'10'#9'Cantidad'#9#9);
   dbgformapago.Selected.Add('MONTO'#9'15'#9'Monto~total'#9#9);
   dbgformapago.ApplySelected;
   TNumericField(DM1.cdsCabLote.FieldByName('CANTIDAD')).DisplayFormat := '#,##0';
   dbgformapago.ColumnByName('CANTIDAD').FooterValue := FormatFloat('#,##0',xcantidad);
   TNumericField(DM1.cdsCabLote.FieldByName('MONTO')).DisplayFormat := '###,###,##0.#0';
   dbgformapago.ColumnByName('MONTO').FooterValue := FormatFloat('###,###,##0.#0',xmonto);
   actualizadetalle;
end;

procedure TFdetallelote.FormActivate(Sender: TObject);
begin
   pnlretirareg.Visible := False;
   actforpago;
end;

procedure TFdetallelote.actualizadetalle;
Var xSql:String;
    xmonto:Double;
begin
   // Inicio: PRE_202302_HPC
   // Se modifica condición del Qry 
   xSql := 'SELECT B.PVSEXPNRO, A.ASOID, A.PVSLBENNR, A.DNICOB PVSLDNIBEN, A.APENOMCOB, A.MONTO, A.BANCOID, A.TIPDESEID,'
   +' C.CTAAHOCCI, C.CTAAHO_BCP FROM PVS_LOTES_DET A, PVS301 B, PVS307 C'
   +' WHERE A.NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
   +' AND A.TIPDESEID = '+QuotedStr(DM1.cdsCabLote.FieldByName('TIPDESEID').AsString)
   +' AND A.BANCOID = '+QuotedStr(DM1.cdsCabLote.FieldByName('BANCOID').AsString)
   +' AND A.PVSLBENNR = B.PVSLBENNR'
   // +' AND A.FILA = C.ROWID';
   +' AND A.PVSLBENNR = C.PVSLBENNR AND A.PVSLSEC = C.PVSLSEC';
   // Fin: PRE_202302_HPC   

   // Fin: PRE_202301
   DM1.cdsCuotas.Close;
   DM1.cdsCuotas.DataRequest(xSql);
   DM1.cdsCuotas.Open;
   xmonto := 0;
   While Not DM1.cdsCuotas.Eof Do
   Begin
      xmonto := xmonto + DM1.cdsCuotas.FieldByName('MONTO').AsFloat;
      DM1.cdsCuotas.Next;
   End;
   DM1.cdsCuotas.First;
   dbgdetallelote.Selected.Clear;
   dbgdetallelote.Selected.Add('PVSLBENNR'#9'11'#9'Número~beneficio'#9#9);
   dbgdetallelote.Selected.Add('PVSLDNIBEN'#9'8'#9'DNI~beneficiario'#9#9);
   dbgdetallelote.Selected.Add('APENOMCOB'#9'52'#9'Apellidos y nombres~beneficiario'#9#9);
   dbgdetallelote.Selected.Add('MONTO'#9'15'#9'Monto~desembolso'#9#9);
   dbgdetallelote.ApplySelected;
   TNumericField(DM1.cdsCuotas.FieldByName('MONTO')).DisplayFormat := '###,###,##0.#0';
   dbgdetallelote.ColumnByName('MONTO').FooterValue := FormatFloat('###,###,##0.#0',xmonto);
end;

procedure TFdetallelote.dbgformapagoCellChanged(Sender: TObject);
begin
   actualizadetalle;
end;

procedure TFdetallelote.btngeneraoficioClick(Sender: TObject);
Var xTipo, xSql, xnumerooficio:String;
   xfechaminima, xfechamaxima: TDate;
   // PRE_202301_HPC: Variables para actualizar DNI-RUC y Núm.cheque de gerencia.
   xtmp, xEstado, xcueban, xapenomrep: String;
   xcorr:Integer;
begin
   If Trim(DM1.cdsQry22.FieldByName('USUGEN').AsString) <> '' Then
   Begin
      MessageDlg('Lote no puede ser anulado, porque ya genero sus respectivos oficios de pago.', mtConfirmation, [mbOk], 0);
      Exit;
   End;
   If Trim(DM1.cdsQry22.FieldByName('USUANU').AsString) <> '' Then
   Begin
      MessageDlg('Lote se ecuentra anulado. No puede generar oficios.', mtConfirmation, [mbOk], 0);
      Exit;
   End;

   // Verificando información completa antes de generar los oficios
   DM1.cdsCabLote.First;
   While Not DM1.cdsCabLote.Eof Do
   Begin
      If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '20' Then
      Begin
         xChkCCI := 'S';
         DM1.cdsCuotas.First;
         While Not DM1.cdsCuotas.Eof Do
         Begin
            If Trim(DM1.cdsCuotas.FieldByName('CTAAHOCCI').AsString) = '' Then xChkCCI := 'N';
            DM1.cdsCuotas.Next;
         End;
         If xChkCCI <> 'S' Then
         Begin
            MessageDlg('Existe uno o mas registros sin cuenta CCI validos. Verifique y corrija antes de proceder a la generación', mtInformation, [mbOk], 0);
            Exit;
         End;
      End;
      If (DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '16') Then
      Begin
         xDNIRUC := 'S';
         DM1.cdsCuotas.First;
         While Not DM1.cdsCuotas.Eof Do
         Begin
            If Trim(DM1.cdsCuotas.FieldByName('PVSLDNIBEN').AsString) = '' Then  xDNIRUC := 'N';
            DM1.cdsCuotas.Next;
         End;
         If xDNIRUC <> 'S' Then
         Begin
            MessageDlg('Existe uno o mas registros sin número de DNI. Verifique y corrija antes de proceder.', mtInformation, [mbOk], 0);
            Exit;
         End;
      End;
      If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '22' Then
      Begin
         xDNIRUC := 'S';
         xCtaAhoFlg := 'K';
         DM1.cdsCuotas.First;
         While Not DM1.cdsCuotas.Eof Do
         Begin
            If Length(Trim(DM1.cdsCuotas.FieldByName('CTAAHO_BCP').AsString)) <> 14 Then xCtaAhoFlg := 'X';
            If Trim(DM1.cdsCuotas.FieldByName('PVSLDNIBEN').AsString) = '' Then  xDNIRUC := 'N';
            DM1.cdsCuotas.Next;
         End;
         If xCtaAhoFlg = 'X' Then
         Begin
            MessageDlg('Existe inconsistencia en uno o más cuentas de ahorros.', mtError, [mbCancel], 0);
            Exit;
         End;
         If xDNIRUC <> 'S' Then
         Begin
            MessageDlg('Existe uno o mas registros sin número de DNI. Verifique y corrija antes de proceder.', mtInformation, [mbOk], 0);
            Exit;
         End;
      End;
      DM1.cdsCabLote.Next;
   End;
   If MessageDlg('¿Seguro de generar sus correspondientes oficios del lote procesado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.cdsCabLote.First;
      While Not DM1.cdsCabLote.Eof Do
      Begin
         xSql := 'SELECT CORREANO||LPAD(NROFICIO+1,7,''0'') NUEOFI FROM CRE206 WHERE CREAREA = ''PRE'''
         +' AND CORREANO = TO_CHAR(SYSDATE,''YYYY'') AND TIPO = ''6''';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xnumerooficio := DM1.cdsQry.FieldByName('NUEOFI').AsString;
         If xnumerooficio = '' Then
         Begin
            MessageDlg('Error en la generación de numero de oficio.', mtError, [mbAbort], 0);
            Exit;
         End;
         xSql := 'UPDATE CRE206 SET NROFICIO = LPAD(NROFICIO+1,7,''0'') WHERE CREAREA = ''PRE'''
         +' AND CORREANO = TO_CHAR(SYSDATE,''YYYY'') AND TIPO = ''6''';
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         xSql := 'UPDATE DB2ADMIN.PVS307 SET PVSLNOFC = ' + QuotedStr(xnumerooficio)
         +', FECPAG = TRUNC(SYSDATE), USUPAG = '+QuotedStr(DM1.wUsuario)
         +' WHERE NROLOTE = '+QuotedStr(DM1.cdsCabLote.FieldByName('NROLOTE').AsString)
         +' AND FORPAGOID = '+QuotedStr(DM1.cdsCabLote.FieldByName('TIPDESEID').AsString)
         +' AND BANCOID = '+QuotedStr(DM1.cdsCabLote.FieldByName('BANCOID').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         // Fin: PRE_202302_HPC


         // Inicio: PRE_202301_HPC
         // Se añade proceso para actualizar DNI-RUC y Núm.cheque de gerencia.
         // Actualizando DNI-RUC
         If (DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '16') Or (DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '22') Then
         Begin
            xSql := 'SELECT ciaid, pvslbennr, pvsltipbe, pvslagrid, pvslsec, pvslconce, pvslmonto, usuario, freg, hreg, pvslnvou, credid, bancoid, forpagoid, pvslsaldo, pvsnombre,'
            +' pvspagado, flgvoucher, pvslnofc, agenbcoid, nrocheque, cntflag, pvslncta, pvsldniben, pordes, creamort, creinteres, creflat, intncob, tipdes, apenomtut, docidetut,'
            +' fecnacmen, fecpag, usupag, codrelcob, nomcob, apematcob, apepatcob, nomtut, apemattut, apepattut, salcreantliq, numcheger, dniruc, usuimpcheger, fechorimpcheger, codotrdocide,'
            +' numotrdocide, moncobdesgrav, dirdomcob, codzipcob, telfijcob, telmovcob, apecascob, fechoremail, fechormovil, emailcob, flaext, usuext, fecext, ofiext, flarep, usurep, fecrep,'
            +' codmotextdes, desotrmotextdes, fecopeextdes, numopeextdes,cobratut, APENOMCOB FROM PVS307 WHERE PVSLNOFC = ' + QuotedStr(xnumerooficio)+' ORDER BY PVSLBENNR';
            DM1.cdsDetLiq.Close;
            DM1.cdsDetLiq.DataRequest(xSql);
            DM1.cdsDetLiq.Open;
            xtmp := DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString;
            xcorr := 0;
            While Not DM1.cdsDetLiq.Eof Do
            Begin
               If xtmp = DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString Then
               Begin
                  xcorr := xcorr + 1;
               End
               Else
               Begin
                  xcorr := 1;
               End;
               xtmp := DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString;
               DM1.cdsDetLiq.Edit;
               DM1.cdsDetLiq.FieldByName('NUMCHEGER').AsString := Copy(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString, 3, 2) + Copy(DM1.cdsDetLiq.FieldByName('PVSLBENNR').AsString, 6, 6) + DM1.StrZero(IntToStr(xcorr), 2);
               If DM1.cdsDetLiq.FieldByName('cobratut').AsString='S' then
                  DM1.cdsDetLiq.FieldByName('DNIRUC').AsString := DM1.ObtenerDigitoChequeoNuevoRUC('10', DM1.cdsDetLiq.FieldByName('docidetut').AsString)
               Else
                  If DM1.cdsDetLiq.FieldByName('APENOMCOB').AsString = 'BANCO DE LA NACION' Then
                     DM1.cdsDetLiq.FieldByName('DNIRUC').AsString := '20100030595'
                  Else
                     DM1.cdsDetLiq.FieldByName('DNIRUC').AsString := DM1.ObtenerDigitoChequeoNuevoRUC('10', DM1.cdsDetLiq.FieldByName('PVSLDNIBEN').AsString);
               DM1.cdsDetLiq.ApplyUpdates(0);
               DM1.cdsDetLiq.Next;
            End;
         End;
         // Fin: PRE_202301_HPC
         xSql := 'SELECT MIN(B.PVSLFECBE) FECHAMINIMA, MAX(B.PVSLFECBE) FECHAMAXIMA FROM PVS307 A, PVS306 B'
         +' WHERE A.NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)+' AND A.PVSLBENNR = B.PVSLBENNR';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xfechaminima := DM1.cdsQry.FieldByName('FECHAMINIMA').AsDateTime;
         xfechamaxima := DM1.cdsQry.FieldByName('FECHAMAXIMA').AsDateTime;
         If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '05' Then xTipo := 'SG';
         If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '06' Then xTipo := 'SA';
         If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '11' Then xTipo := 'SA';
         xSql := 'SELECT REPNOM, CCBCOID FROM PVS108 WHERE BANCOID = '+QuotedStr(DM1.cdsCabLote.FieldByName('BANCOID').AsString)
         +' AND FLGCAR = ' + QuotedStr(xTipo);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xEstado := 'INICIAL';
         xcueban := DM1.cdsQry.FieldByName('CCBCOID').AsString;
         xapenomrep := DM1.cdsQry.FieldByName('REPNOM').AsString;
         xSql := 'INSERT INTO PVS203 (NOFID, CREANO, CREMES, FECINIC, FECFIN, BANCOID, TIPDESEID,'
         +' MONTOTOT, NUMREGOFI, MONTDES, FREG, HREG, CREUSER, MODOFIC, TMONID, CREMOD, CIAID, CCBCOVOUCH, OFIESTADO, CCBCOID, APENOMREPBAN)'
         +' VALUES('+QuotedStr(xnumerooficio)
         +', TO_CHAR(SYSDATE,''YYYY''), TO_CHAR(SYSDATE,''MM''),'
         +QuotedStr(DateToStr(xfechaminima))+','
         +QuotedStr(DateToStr(xfechamaxima))+','
         +QuotedStr(DM1.cdsCabLote.FieldByName('BANCOID').AsString)+','
         +QuotedStr(DM1.cdsCabLote.FieldByName('TIPDESEID').AsString)+','
         +DM1.cdsCabLote.FieldByName('MONTO').AsString+','
         +DM1.cdsCabLote.FieldByName('CANTIDAD').AsString+','
         +QuotedStr(Trim(DM1.NumtoStr(DM1.cdsCabLote.FieldByName('MONTO').AsFloat)))+','
         +' TRUNC(SYSDATE), SYSDATE,'
         +QuotedStr(DM1.wUsuario)+','
         +QuotedStr('PRE')+','
         +QuotedStr('S')+','
         +QuotedStr('PRE')+','
         +QuotedStr('02')+','
         +QuotedStr('06')+','
         +QuotedStr(xEstado)+','
         +QuotedStr(xcueban)+','
         +QuotedStr(xapenomrep)+')';
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         DM1.cdsCabLote.Next;
      End;
      xSql := 'UPDATE DB2ADMIN.PVS_LOTES_CAB SET FECGEN = SYSDATE, USUGEN = '+QuotedStr(DM1.wUsuario)
      +' WHERE NROLOTE = '+QuotedStr(DM1.cdsCabLote.FieldByName('NROLOTE').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      MessageDlg('Generación de oficios ha concluido correctamente.', mtInformation, [mbOk], 0);
      btncerrar.OnClick(btncerrar);
   End;
end;

procedure TFdetallelote.btnaexcelClick(Sender: TObject);
Var xSql:String;
begin
   xSql := 'SELECT TRUNC(A.FECCRE) FECCRE, A.USUCRE, A.NROLOTE, C.PVSLBENNR, C.PVSLFECBE, B.DNICOB, B.APENOMCOB,'
   +' B.MONTO, E.TIPDESEDES, D.BENEFDES'
   +' FROM PVS_LOTES_CAB A, PVS_LOTES_DET B, PVS306 C, TGE186 D, CRE104 E'
   +' WHERE A.NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
   +' AND A.NROLOTE = B.NROLOTE(+)'
   +' AND B.PVSLBENNR = C.PVSLBENNR(+)'
   +' AND C.PVSLTIPBE = D.TIPBENEF(+)'
   +' AND B.TIPDESEID = E.TIPDESEID(+)'
   +' ORDER BY B.TIPDESEID';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   dbgexporta.Selected.Clear;
   dbgexporta.Selected.Add('FECCRE'#9'10'#9'Fecha~creación'#9#9);
   dbgexporta.Selected.Add('USUCRE'#9'15'#9'Usuario~crea'#9#9);
   dbgexporta.Selected.Add('NROLOTE'#9'6'#9'Número~lote'#9#9);
   dbgexporta.Selected.Add('PVSLBENNR'#9'11'#9'Número~liquidación'#9#9);
   dbgexporta.Selected.Add('PVSLFECBE'#9'10'#9'Fecha~liquidación'#9#9);
   dbgexporta.Selected.Add('DNICOB'#9'8'#9'DNI~beneficiario'#9#9);
   dbgexporta.Selected.Add('APENOMCOB'#9'52'#9'Apellido y nombre(s)~beneficiario'#9#9);
   dbgexporta.Selected.Add('MONTO'#9'15'#9'Monto~desembolso'#9#9);
   dbgexporta.Selected.Add('TIPDESEDES'#9'25'#9'Tipo~desembolso'#9#9);
   dbgexporta.Selected.Add('BENEFDES'#9'15'#9'Tipo~de liquidación'#9#9);
   dbgexporta.ApplySelected;
   TNumericField(DM1.cdsQry.FieldByName('MONTO')).DisplayFormat := '###,###,##0.#0';
   DM1.ExportaGridExcel(dbgexporta, 'PRE_DET_LOTES');
end;

procedure TFdetallelote.dbgbotoninsertaClick(Sender: TObject);
begin
   If Trim(DM1.cdsQry22.FieldByName('USUANU').AsString) <> '' Then
   Begin
      MessageDlg('Lote se encuentra anulado. No se puede realizar modificaciones.', mtInformation, [mbOk], 0);
      Exit;
   End;
   Try
      Finsertaregistro := TFinsertaregistro.create(Self);
      Finsertaregistro.ShowModal;
   Finally
      Finsertaregistro.Free;
   End;
   actforpago;
end;

procedure TFdetallelote.dbgdetalleloteDblClick(Sender: TObject);
begin
   pnlretirareg.Visible := True;
   dbgformapago.Enabled := False;
   dbgdetallelote.Enabled := False;
   btnaexcel.Enabled := False;
   btngeneraoficio.Enabled := False;
   mednicob.Text     := DM1.cdsCuotas.FieldByName('PVSLDNIBEN').AsString;
   meapenomcob.Text  := DM1.cdsCuotas.FieldByName('APENOMCOB').AsString;
   meforpagodes.Text := DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', DM1.cdsCuotas.FieldByName('TIPDESEID').AsString);
   mebancodes.Text   := DM1.DevuelveValor('TGE105', 'BANCONOM', 'BANCOID', DM1.cdsCuotas.FieldByName('BANCOID').AsString);
   memonto.Text      := DM1.cdsCuotas.FieldByName('MONTO').AsString;
end;

procedure TFdetallelote.bntncerrarClick(Sender: TObject);
begin
   pnlretirareg.Visible := False;
   dbgformapago.Enabled := True;
   dbgdetallelote.Enabled := True;
   btnaexcel.Enabled := True;
   btngeneraoficio.Enabled := True;
end;

procedure TFdetallelote.btnretiraClick(Sender: TObject);
Var xSql:String;
begin
   If Trim(DM1.cdsQry22.FieldByName('USUANU').AsString) <> '' Then
   Begin
      MessageDlg('Lote se encuentra anulado. No se puede realizar modificaciones.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If Trim(DM1.cdsQry22.FieldByName('USUGEN').AsString) <> '' Then
   Begin
      MessageDlg('Lote ya genero oficio. No se puede realizar modificaciones.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('¿Seguro de retirar registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE DB2ADMIN.PVS307 SET NROLOTE = NULL WHERE NROLOTE = '+QuotedStr(DM1.cdsCabLote.FieldByName('NROLOTE').AsString)
      +' AND PVSLBENNR = '+QuotedStr(DM1.cdsCuotas.FieldByName('PVSLBENNR').AsString)
      +' AND APENOMCOB = '+QuotedStr(DM1.cdsCuotas.FieldByName('APENOMCOB').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'DELETE FROM PVS_LOTES_DET WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
      +' AND ASOID = '+QuotedStr(DM1.cdsCuotas.FieldByName('ASOID').AsString)
      +' AND APENOMCOB = '+QuotedStr(DM1.cdsCuotas.FieldByName('APENOMCOB').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'DELETE FROM PVS_LOTES_DET WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
      +' AND ASOID = '+QuotedStr(DM1.cdsCuotas.FieldByName('ASOID').AsString)
      +' AND APENOMCOB = '+QuotedStr(DM1.cdsCuotas.FieldByName('APENOMCOB').AsString);
      xSql := 'SELECT COUNT(*) CANTIDAD, SUM(NVL(MONTO,0)) MONTO FROM PVS_LOTES_DET WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xSql := 'UPDATE DB2ADMIN.PVS_LOTES_CAB  SET CANREG = '+DM1.cdsQry.FieldByName('CANTIDAD').AsString
      +', MONTO = '+DM1.cdsQry.FieldByName('MONTO').AsString
      +' WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('El registro fue retirado satisfactoriamente.', mtInformation, [mbOk], 0);
      actforpago;
   End;
   pnlretirareg.Visible := False;
   dbgformapago.Enabled := True;
   dbgdetallelote.Enabled := True;
   btnaexcel.Enabled := True;
   btngeneraoficio.Enabled := True;
end;

procedure TFdetallelote.btnimprimirClick(Sender: TObject);
Var xSql, xTitulo, xFecha :String;
begin
   xSql := 'SELECT ROWNUM REG, B.ASOID, B.PVSLBENNR, B.PVSEXPNRO, A.APENOMCOB PVSNOMBRE, A.PVSLDNIBEN, A.PVSLMONTO,'
   +' C.AGENBCODES, D.DPTODES, A.NUMCHEGER , A.DNIRUC, ''S'' MARCA, A.CTAAHOCCI, A.CTAAHO_BCP, A.FECNACMEN, A.APENOMTUT, A.DOCIDETUT'
   +' FROM PVS307 A, PVS306 B, COB102 C, APO158 D'
   +' WHERE A.NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
   +' AND A.FORPAGOID = '+QuotedStr(DM1.cdsCabLote.FieldByName('TIPDESEID').AsString)
   +' AND A.BANCOID = '+QuotedStr(DM1.cdsCabLote.FieldByName('BANCOID').AsString)
   +' AND A.PVSLBENNR = B.PVSLBENNR AND A.AGENBCOID = C.AGENBCOID(+) AND C.DPTOID = D.DPTOID(+)';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   xTitulo := 'REPORTE PREVIO DE GENERACION DE OFICIO POR :'+DM1.DevuelveValor('CRE104', 'TIPDESEDES', 'TIPDESEID', DM1.cdsCabLote.FieldByName('TIPDESEID').AsString);
   xFecha := 'BENEFICIOS OTORGADOS PROCESADO EN EL LOTE Nº: '+DM1.cdsQry22.FieldByName('NROLOTE').AsString;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '05' Then
   Begin
      ppltitulo01.Caption := xTitulo;
      pplfecha01.Caption := xFecha;
      pprGiros.Print;
      pprGiros.Stop;
   End;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '06' Then
   Begin
      ppltitulo02.Caption := xTitulo;
      pplfecha02.Caption := xFecha;
      pprahorros.Print;
      pprahorros.Stop;
   End;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '11' Then
   Begin
      ppltitulo03.Caption := xTitulo;
      pplfecha03.Caption := xFecha;
      pprlibretas.Print;
      pprlibretas.Stop;
   End;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '16' Then
   Begin
      ppLabel40.Caption := xTitulo;
      ppLabel41.Caption := xFecha;
      pprcheger.Print;
      pprcheger.Stop;
   End;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '19' Then
   Begin
      ppLabel54.Caption := xTitulo;
      ppLabel55.Caption := xFecha;
      pprDepCta.Print;
      pprDepCta.Stop;
   End;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '20' Then
   Begin
      ppLabel64.Caption := xTitulo;
      ppLabel65.Caption := xFecha;
      pprRepCCI.Print;
      pprRepCCI.Stop;
   End;
   If DM1.cdsCabLote.FieldByName('TIPDESEID').AsString = '22' Then
   Begin
      ppLabel24.Caption := xTitulo;
      ppLabel30.Caption := xFecha;
      pprTransBCP.Print;
      pprTransBCP.Stop;
   End;
end;

end.
