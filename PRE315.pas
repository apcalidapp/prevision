unit PRE315;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, db;

type
  Tfbonpenpag = class(TForm)
    btgenpagsalir: TBitBtn;
    btngenerapago: TBitBtn;
    GroupBox1: TGroupBox;
    dbgCabecera: TwwDBGrid;
    GroupBox2: TGroupBox;
    dbgDetalle: TwwDBGrid;
    procedure FormActivate(Sender: TObject);
    procedure dbgCabeceraCellChanged(Sender: TObject);
    procedure btgenpagsalirClick(Sender: TObject);
    procedure btngenerapagoClick(Sender: TObject);
  private
  procedure actualizadetalle;
  procedure actualizacabecera;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fbonpenpag: Tfbonpenpag;

implementation

uses PREDM, Math;

{$R *.dfm}



procedure Tfbonpenpag.actualizacabecera;
Var xSql:String;
begin

   xSql := 'SELECT B.PVSLBENNR, B.PVSLFECBE, B.PVSLTIPBE, C.BENEFABR, B.ASODNI, B.ASOAPENOMDNI, A.PVSLMONTO'
   +' FROM PVS307 A, PVS306 B, TGE186 C'
   +' WHERE A.PVSLAGRID = ''DSC'' AND A.TIPDES = ''BP'' AND NVL(A.PVSLMONTO,0) > 0'
   +' AND A.PVSLBENNR = B.PVSLBENNR AND B.PVSESTLIQ NOT IN (''04'',''13'') AND NVL(B.PAGBONPEN,''N'') = ''N'''
   +' AND A.PVSLTIPBE = C.TIPBENEF'
   +' ORDER BY B.PVSLBENNR';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   dbgCabecera.Selected.Clear;
   dbgCabecera.Selected.Add('PVSLBENNR'#9'12'#9'Número~liquidación'#9#9);
   dbgCabecera.Selected.Add('PVSLFECBE'#9'12'#9'Fecha~liquidación'#9#9);
   dbgCabecera.Selected.Add('BENEFABR'#9'15'#9'Tipo~beneficio'#9#9);
   dbgCabecera.Selected.Add('ASODNI'#9'10'#9'DNI~asociado'#9#9);
   dbgCabecera.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellidos y nombre(s)~del asociado'#9#9);
   dbgCabecera.Selected.Add('PVSLMONTO'#9'12'#9'Bonus pend.~x pagar'#9#9);
   TNumericField(DM1.cdsReporte.FieldByName('PVSLMONTO')).DisplayFormat := '##,##0.00';
   dbgCabecera.ApplySelected;
   
end;

procedure Tfbonpenpag.actualizadetalle;
Var xSql:String;
xmonto:Double;
begin
   GroupBox2.Caption := ' Liquidaciones pendientes de la liquidación Nº '+DM1.cdsReporte.FieldByName('PVSLBENNR').AsString+' ';
   xSql := 'SELECT A.PVSLCONCE, B.TIPDESEABR, C.BANCOABR, A.PORDES, A.PVSLMONTO, A.PVSLNVOU'
   +' FROM PVS307 A, CRE104 B, TGE105 C WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString)
   +' AND A.PVSLAGRID = ''FPG'' AND NVL(A.FLGVOUCHER,''X'') = ''N'''
   +' AND A.FORPAGOID = B.TIPDESEID AND A.BANCOID = C.BANCOID';
   DM1.cdsQry22.Close;
   DM1.cdsQry22.DataRequest(xSql);
   DM1.cdsQry22.Open;
   dbgDetalle.Selected.Clear;
   dbgDetalle.Selected.Add('PVSLCONCE'#9'90'#9'Beneficiario'#9#9);
   dbgDetalle.Selected.Add('TIPDESEABR'#9'20'#9'Tipo~desembolso'#9#9);
   dbgDetalle.Selected.Add('BANCOABR'#9'10'#9'Banco'#9#9);
   dbgDetalle.Selected.Add('PORDES'#9'10'#9'Porcentaje'#9#9);
   dbgDetalle.Selected.Add('PVSLMONTO'#9'10'#9'Monto'#9#9);
   TNumericField(DM1.cdsQry22.FieldByName('PVSLMONTO')).DisplayFormat := '##,##0.00';
   TNumericField(DM1.cdsQry22.FieldByName('PORDES')).DisplayFormat := '##0.00';
   dbgDetalle.ApplySelected;
   xmonto := 0;
   While Not DM1.cdsQry22.Eof Do
   Begin
      DM1.cdsQry22.Edit;
      DM1.cdsQry22.FieldByName('PVSLMONTO').AsFloat :=  SimpleRoundTo(DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat * (DM1.cdsQry22.FieldByName('PORDES').AsFloat / 100));
      xmonto := xmonto + SimpleRoundTo(DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat * (DM1.cdsQry22.FieldByName('PORDES').AsFloat / 100));
      DM1.cdsQry22.Post;
      DM1.cdsQry22.Next;
   End;
   DM1.cdsQry22.First;
   If DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat <> xmonto Then
   Begin
      DM1.cdsQry22.Edit;
      DM1.cdsQry22.FieldByName('PVSLMONTO').AsFloat := DM1.cdsQry22.FieldByName('PVSLMONTO').AsFloat + (DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat -xmonto);
      DM1.cdsQry22.Post;
   End;
end;

procedure Tfbonpenpag.FormActivate(Sender: TObject);
Var xSql:String;
begin
   actualizacabecera;
   actualizadetalle;
end;

procedure Tfbonpenpag.dbgCabeceraCellChanged(Sender: TObject);
begin
actualizadetalle;
end;

procedure Tfbonpenpag.btgenpagsalirClick(Sender: TObject);
begin
   Close;
end;

procedure Tfbonpenpag.btngenerapagoClick(Sender: TObject);
Var xSql, xAno, xVoucher: String;
    xpvslsec:Integer;
    xpvslmonto:Double;
begin
   If MessageDlg('¿ Seguro que desea generar pagos del Bonus pendiente de la liquidación Nº'+DM1.cdsReporte.FieldByName('PVSLBENNR').AsString+'?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xAno := Copy(DateToStr(date),7,4);
      xSql := 'SELECT MAX(PVSLSEC)+1 PVSLSEC FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      xpvslsec := DM1.cdsQry.FieldByName('PVSLSEC').AsInteger;

      xSql := 'INSERT INTO PVS307 (CIAID, PVSLBENNR, PVSLTIPBE, PVSLAGRID, PVSLSEC, PVSLCONCE, PVSLMONTO, USUARIO, FREG, HREG, PVSLSALDO, TIPDES)'
      +' VALUES (''02'', '+ QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString) +', '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLTIPBE').AsString)+', ''DEV'' ,'
      +IntToStr(xpvslsec)+','+QuotedStr('(*) Reintegro Bonus Marzo-Junio 2024')+','+FloatToStr(DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat)+','+QuotedStr(DM1.wUsuario)
      +', TRUNC(SYSDATE), SYSDATE, '+FloatToStr(DM1.cdsReporte.FieldByName('PVSLMONTO').AsFloat)+', ''BP'' )';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xpvslsec := xpvslsec + 1;

      DM1.cdsQry22.First;
      While Not DM1.cdsQry22.Eof Do
      Begin
         xSql := 'SELECT PVSLBENNR, PVSLNVOU, PVSLSEC, FLGVOUCHER FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString)+' AND PVSLNVOU = '+QuotedStr(DM1.cdsQry22.FieldByName('PVSLNVOU').AsString)+' ORDER BY PVSLSEC';
         DM1.cdsQry1.Close;
         DM1.cdsQry1.DataRequest(xSql);
         DM1.cdsQry1.Open;

         xSql := 'SELECT LPAD(VARIOS+1, 7, ''0'') VOUCHER FROM CRE206 WHERE CREAREA = ''PRE'' AND TIPO = ''V'' AND CORREANO  = ' + QuotedStr(xAno);
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         xVoucher := DM1.cdsQry.FieldByName('VOUCHER').AsString;
         xSql := 'UPDATE DB2ADMIN.CRE206 SET VARIOS = LPAD(VARIOS+1, 7, ''0'') WHERE CREAREA = ''PRE'' AND TIPO = ''V'' AND CORREANO  = '+QuotedStr(xAno);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);

         While Not DM1.cdsQry1.Eof Do
         Begin
            If DM1.cdsQry1.FieldByName('FLGVOUCHER').AsString = 'N' Then
               xpvslmonto := DM1.cdsQry22.FieldByName('PVSLMONTO').AsFloat
            Else
               xpvslmonto := 0;

            xSql := 'INSERT INTO DB2ADMIN.PVS307 (CIAID, PVSLBENNR, PVSLTIPBE, PVSLAGRID, PVSLSEC, PVSLCONCE, PVSLMONTO, USUARIO, FREG, HREG, PVSLNVOU, CREDID,  BANCOID, FORPAGOID, PVSLSALDO, PVSNOMBRE, PVSPAGADO,'
            +' FLGVOUCHER, PVSLNOFC, AGENBCOID, NROCHEQUE, CNTFLAG, PVSLNCTA, PVSLDNIBEN, PORDES, CREAMORT, CREINTERES, CREFLAT, INTNCOB, TIPDES, APENOMTUT, DOCIDETUT, FECNACMEN, FECPAG, USUPAG, CODRELCOB, NOMCOB,'
            +' APEMATCOB, APEPATCOB, NOMTUT, APEMATTUT, APEPATTUT, SALCREANTLIQ, NUMCHEGER, DNIRUC, USUIMPCHEGER, FECHORIMPCHEGER, CODOTRDOCIDE, NUMOTRDOCIDE, MONCOBDESGRAV, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB,'
            +' APECASCOB, FECHOREMAIL, FECHORMOVIL, EMAILCOB, FLAEXT, USUEXT, FECEXT, OFIEXT, FLAREP, USUREP, FECREP, CODMOTEXTDES, DESOTRMOTEXTDES, FECOPEEXTDES, NUMOPEEXTDES, CTAAHOCCI, COBRATUT, PVSAPEPAT_BEN,'
            +' PVSAPEMAT_BEN, PVSAPENOM_BEN, PVSDIRECC_BEN, DNICOB, APECASTUT, PVSAPECAS_BEN, CTAAHO_BCP, APENOMCOB, NROLOTE, CODREP)'
            +' SELECT CIAID, PVSLBENNR, PVSLTIPBE, PVSLAGRID, '+IntToStr(xpvslsec) +', ''(*) ''||PVSLCONCE, '+FloatToStr(xpvslmonto) +' , '+QuotedStr(DM1.wUsuario)+', TRUNC(SYSDATE), SYSDATE, '+QuotedStr(xVoucher)+', CREDID,  BANCOID, FORPAGOID, '+ FloatToStr(xpvslmonto)+', PVSNOMBRE, PVSPAGADO,'
            +' FLGVOUCHER, NULL, AGENBCOID, NROCHEQUE, NULL, PVSLNCTA, PVSLDNIBEN, PORDES, CREAMORT, CREINTERES, CREFLAT, INTNCOB, TIPDES, APENOMTUT, DOCIDETUT, FECNACMEN, NULL, NULL, CODRELCOB, NOMCOB,'
            +' APEMATCOB, APEPATCOB, NOMTUT, APEMATTUT, APEPATTUT, SALCREANTLIQ, NULL, NULL, USUIMPCHEGER, FECHORIMPCHEGER, CODOTRDOCIDE, NUMOTRDOCIDE, MONCOBDESGRAV, DIRDOMCOB, CODZIPCOB, TELFIJCOB, TELMOVCOB,'
            +' APECASCOB, FECHOREMAIL, FECHORMOVIL, EMAILCOB, FLAEXT, USUEXT, FECEXT, OFIEXT, FLAREP, USUREP, FECREP, CODMOTEXTDES, DESOTRMOTEXTDES, FECOPEEXTDES, NUMOPEEXTDES, CTAAHOCCI, COBRATUT, PVSAPEPAT_BEN,'
            +' PVSAPEMAT_BEN, PVSAPENOM_BEN, PVSDIRECC_BEN, DNICOB, APECASTUT, PVSAPECAS_BEN, CTAAHO_BCP, APENOMCOB, NULL, CODREP FROM PVS307 WHERE PVSLBENNR = '+QuotedStr(DM1.cdsQry1.FieldByName('PVSLBENNR').AsString)
            +' AND PVSLNVOU = '+QuotedStr(DM1.cdsQry1.FieldByName('PVSLNVOU').AsString)+' AND PVSLSEC = '+QuotedStr(DM1.cdsQry1.FieldByName('PVSLSEC').AsString);
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);

            xpvslsec := xpvslsec + 1;
            DM1.cdsQry1.Next;
         End;
         DM1.cdsQry22.Next;
      End;

      xSql := 'INSERT INTO DB2ADMIN.PVS307 (CIAID, PVSLBENNR, PVSLTIPBE, PVSLAGRID, PVSLSEC, PVSLCONCE, USUARIO, FREG, HREG)'
      +' VALUES (''02'', '+ QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString) +', '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLTIPBE').AsString)+', ''OBS'' ,'
      +IntToStr(xpvslsec)+','+QuotedStr('(*) LIQUIDACION MODIFICADA EL '+DateToStr(DM1.FechaSys)+' POR PAGO DE REINTEGRO BONUS MARZO-JUNIO 2024')+','+QuotedStr(DM1.wUsuario)
      +', TRUNC(SYSDATE), SYSDATE)';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'UPDATE DB2ADMIN.PVS306 SET PAGBONPEN = ''S'', USUREGPAGBONPEN = '+QuotedStr(DM1.wUsuario)+', FECREGPAGBONPEN = HREG'
      +' WHERE PVSLBENNR = '+QuotedStr(dm1.cdsReporte.FieldByName('PVSLBENNR').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      MessageDlg('El pago fue añadido a la liquidación Nº '+DM1.cdsReporte.FieldByName('PVSLBENNR').AsString, mtInformation, [mbOk], 0);

      actualizacabecera;
      actualizadetalle;

   End;

end;

end.

