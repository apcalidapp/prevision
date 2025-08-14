// Actualizaciones:
// HPP_200903_PRE - realizado por IREVILLA : SE QUITA EL XWHERE Y SE COLOCA EN DURA QUE BUSQUE A LA LIQUIDACION RECIEN GENERADA.
// SAR-2009-0984   : SE AÑADE EL CAMPO AUTDESAPO
// HCP_201211_PRE  : Se Controla que la fecha de autorización de descuento de aportes sea menor que la fecha de cese.
//                      * Para los casos de Fallecimiento e Invalidez. Si la fecha de autorización de descuento de aportes es mayor a la fecha de cese
//                      * solo se pagara cuenta invididual (Tambien tomar en cuenta que para estos casos ya no se cobrara nivelación de Aportes
// DPP_201209_PRE  : Se realiza el pase a produccion a partir del HPC_201211_PRE
// HPC_201305_PRE  : Se añade campo FORSOLBEN en el Client cdsExpLiq.
// SPP_201306_PRE  : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201306_PRE  : Se modifica el client cdsExpLiq. Se añade campo que maneja el tipo de liquidación de retiro (PVSTIPRET)
// SPP_201307_PRE  : Se realiza el pase a producción a partir del HPC_201306_PRE.
// HPC_201307_PRE  : Se modifica el client cdsCabLiq que muestra los datos de la liquidación. (se añade nuevos campos)
// SPP_201401_PRE  : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// SPP_201402_PRE  : Se modifica la busqueda de liquidaciones de beneficio, con la finalidad que tambien se muestren las liquidaciones anuladas.
// HPC_201607_PRE  : Se añaden los campos departamento de origen del expediente, oficina de origen del expediente (DEPORIEXP, OFIORIEXP)
// HPC_201609_PRE  : Se añaden los campos forma de solicitud del expediente
// HPC_201802_PRE  : Se modifica Qry de busqueda del expediente de liquidación
// HPC_201809_PRE  : Se añade el campo oficina del expediente
// HPC_201810_PRE  :  Se añade el campo oficina del expediente cuando el la liquidacion es anulada
// PRE_201812_HPC  : Se corrige error en la sentencia Sql. Se añade un Select
// PRE_201908_HPC  : Se añade campo cuenta de ahorros CCI
// PRE_202104_HPC  : Se añade campo de causa de cese en el select
// PRE_202207_HPC  : Se modifica Qry para exportación a excel.
// PRE_202211_HPC  : Se añade el campo fecha de fallecimiento con la finalidad de controlar fallecimientos covid-19.
//                   Se añaden campos de la cabecera de liquidación (D.IDTRAVIRTUAL, APROBADO, USR_APRUE)
//                   Se añaden campos para el control de aprobación de liquidaciones. 
// PRE_202404_HPC  : Se añade botón de expedientes virtuales.
unit PRE227;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, Grids, Wwdbigrd, Wwdbgrid,
  StdCtrls, Buttons, ExtCtrls, Mask;

type
  TFBuscaLiqBeneficios = class(TForm)
    dbgLiquidacionBeneficios: TwwDBGrid;
    dbgExpLiquidacionIButton: TwwIButton;
    GroupBox1: TGroupBox;
    rgbusca: TRadioGroup;
    mebusca: TMaskEdit;
    btnBuscar: TBitBtn;
    btncerrar: TBitBtn;
    // Inicio: PRE_202404_HPC - Botón de expediente virtual
    btnexpvirtual: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure dbgExpLiquidacionIButtonClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgLiquidacionBeneficiosDblClick(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure rgbuscaClick(Sender: TObject);
    // Inicio: PRE_202404_HPC - Procediennto para ingresar al expediente virtual
    procedure btnexpvirtualClick(Sender: TObject);
  private
    { Private declarations }
  public
     xWhere:String;
    { Public declarations }
  end;

var
  FBuscaLiqBeneficios: TFBuscaLiqBeneficios;

implementation
// Inicio: PRE_202402 - Se añade unidad para mostrar los expedientes virtuales
uses PREDM, PRE228, PRE241, PRE225;

{$R *.dfm}

Procedure TFBuscaLiqBeneficios.FormActivate(Sender: TObject);
Var xSql:String;
Begin
  dbgLiquidacionBeneficios.Selected.Clear;
  dbgLiquidacionBeneficios.Selected.Add('PVSLBENNR'#9'11'#9'Número de~Liquidación'#9);
  dbgLiquidacionBeneficios.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellidos y~Nombres'#9);
  dbgLiquidacionBeneficios.Selected.Add('ASOCODMOD'#9'10'#9'Código~Modular'#9);
  dbgLiquidacionBeneficios.Selected.Add('PVSLFECBE'#9'10'#9'Fecha de~Beneficio'#9);
  dbgLiquidacionBeneficios.Selected.Add('BENEFDES'#9'18'#9'Tipo de~Liquidación'#9);
  dbgLiquidacionBeneficios.Selected.Add('PVSESTDES'#9'18'#9'Estado de la~Liquidación'#9);
  dbgLiquidacionBeneficios.ApplySelected;
  rgbusca.ItemIndex := 0;
  mebusca.Width := 353;
  mebusca.MaxLength := 42;
  mebusca.SetFocus;
  btnBuscar.Left := 520;
  mebusca.Text := '';
  xSql := 'select a.ciaid, a.pvslbennr, a.pvsltipbe, a.asoid, a.asocodmod, a.asocodaux, a.pvslulap, a.pvsltaap, a.pvslestad, a.pvsexpnro,'
  +' a.usuario, a.freg, a.hreg, a.pvsestliq, a.pvsfanul, a.pvsusuanul, a.pvsmotanul, a.cntanomm, a.tipocont, a.cntflag, a.pvscobaso, a.asoapenomdni,'
  +' a.tipdoccod, a.asodocnum, a.useid, a.upagoid, a.uproid, a.asodir, a.zipid, a.asodeslab, a.asodirlab, a.asodstlabid, a.asoresnom, a.asofresnom,'
  +' a.asorescese, a.asofrescese, a.asoncta, a.monliqben, a.mondes, a.mondev, a.monpag, a.asodni, a.asotelf1, a.codotrdocide, a.numotrdocide, a.autdesapo,'
  +' a.fecautdesapo, a.pvstipret, a.numopeban, a.fecopeban, a.numbenori, a.diferido, a.fecdifliq, TO_CHAR(a.pvslfecbe, ''DD/MM/YYYY'') pvslfecbe,'
     +' b.benefdes, c.pvsestdes, d.forsolben, d.ofioriexp, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
  +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
  +' WHERE A.PVSLBENNR = '''' AND'
  +'       A.PVSLTIPBE = B.TIPBENEF AND '
  +'       A.PVSESTLIQ = C.PVSESTDSG AND '
  +'       A.ASOID = D.ASOID AND A.PVSEXPNRO = D.PVSEXPNRO AND '
  +'       C.PVSDOC    = ''L''';
  DM1.cdsCabLiq.Close;
  DM1.cdsCabLiq.DataRequest(xSql);
  DM1.cdsCabLiq.Open;
End;

procedure TFBuscaLiqBeneficios.dbgExpLiquidacionIButtonClick(
  Sender: TObject);
Var xSql:String;
begin
   xSql := 'SELECT A.ASOID, A.PVSEXPNRO, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, NVL(A.CODCAUCES,''XXXX'')CODCAUCES,'
   +' A.PVSCOBASO, F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, A.OFIORIEXP, A.FECRECEXP, A.FECRECEXP, A.ASOFECFAL,'
   +' DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.ASOAPENOMDNI, B.AUTDESAPO, B.FECAUTDESAPO, A.PVSTIPRET,'
   +' B.ASOCODMOD, B.USEID, B.UPAGOID, B.UPROID,'
   +' CASE WHEN INSTR(B.ASODIR,CHR(39))>0 THEN REPLACE(B.ASODIR,CHR(39),'' '')  ELSE '
   +' CASE WHEN INSTR(B.ASODIR,CHR(34))>0 THEN REPLACE(B.ASODIR,CHR(34),'' '')  ELSE  B.ASODIR END END ASODIR, '
   +' B.ZIPID, B.ASOTELF1, A.FORSOLBEN, A.CTAAHOCCI, A.CTAAHO_BCP, A.ASOFECNAC,'
   +' A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI, A.ASONCTA, A.TIPBENEF, A.PVSFECEXP, A.USUCREEXP, A.PVSCOBASO, A.FORSOLBEN, A.PVSTIPRET,'
   +' A.VERSEDE, A.DEPORIEXP, A.OFIORIEXP, A.BANCOID, A.ASONCTA, A.ASOCODAUX, A.IDTRAVIRTUAL, A.USR_VERI_ACEPTA, A.FEC_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID, A.CODCAREXP,'
   +' A.USUARIO, A.PVSLBENNR '
   +' FROM PVS301 A, APO201 B,  PVS102 C, TGE186 D, COB201 E, TGE159 F'
   +' WHERE A.ASOID = '''''
   +' AND A.PVSESTADO IN (''01'', ''05'') AND USR_VERI_ACEPTA IS NOT NULL'
   +' AND A.ASOID = B.ASOID AND A.ASOID = B.ASOID AND A.PVSESTADO = C.PVSESTDSG AND C.PVSDOC = ''E'''
   +' AND A.PVSTIPBEN = D.TIPBENEF AND A.TIPDOCCOD = F.TIPDOCCOD(+) AND A.REPRID = E.REPRID(+)'
   +' ORDER BY PVSEXPNRO';
  DM1.cdsExpLiq.Close;
  DM1.cdsExpLiq.DataRequest(xSql);
  DM1.cdsExpLiq.Open;
  Try
    FBuscaExpediente := TFBuscaExpediente.Create(Self);
    FBuscaExpediente.Top := 210;
    FBuscaExpediente.Left := 40;
    FBuscaExpediente.ShowModal;
  Finally
    FBuscaExpediente.Free;
  End;
  If DM1.xSgr = 'G' Then
  Begin
    xSql := 'Select a.ciaid, a.pvslbennr, a.pvsltipbe, a.asoid, a.asocodmod, a.asocodaux, a.pvslulap, a.pvsltaap, a.pvslestad, a.pvsexpnro,'
    +' a.usuario, a.freg, a.hreg, a.pvsestliq, a.pvsfanul, a.pvsusuanul, a.pvsmotanul, a.cntanomm, a.tipocont, a.cntflag, a.pvscobaso, a.asoapenomdni,'
    +' a.tipdoccod, a.asodocnum, a.useid, a.upagoid, a.uproid, a.asodir, a.zipid, a.asodeslab, a.asodirlab, a.asodstlabid, a.asoresnom, a.asofresnom,'
    +' a.asorescese, a.asofrescese, a.asoncta, a.monliqben, a.mondes, a.mondev, a.monpag, a.asodni, a.asotelf1, a.codotrdocide, a.numotrdocide, a.autdesapo,'
    +' a.fecautdesapo, a.pvstipret, a.numopeban, a.fecopeban, a.numbenori, a.diferido, a.fecdifliq, TO_CHAR(a.pvslfecbe, ''DD/MM/YYYY'') pvslfecbe,'
    +' b.benefdes, c.pvsestdes, d.forsolben, d.ofioriexp, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
    +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
    +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.numeroLiquidacion)+' AND A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND '
    +' C.PVSDOC = ''L'' AND A.ASOID = D.ASOID AND A.PVSEXPNRO = D.PVSEXPNRO';
    DM1.cdsCabLiq.Close;
    DM1.cdsCabLiq.DataRequest(xSql);
    DM1.cdsCabLiq.Open;
    DM1.xFlgAprobar := 'N';
    // Inicio: PRE_202304_HPC : Controla y bloquea aplicación temporal para el caso de creación de liquidación
    xSql := 'SELECT USU_BLOQUEA FROM DB2ADMIN.PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString)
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
    xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = '+QuotedStr(DM1.wUsuario)+' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString);
    DM1.DCOM1.AppServer.EjecutaSQL(xSql);

    Try
      FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
      FLiquidacionBeneficio.ShowModal;
    Finally
      FLiquidacionBeneficio.Free;
    End;

    //DESbloquea asociado rmz
    xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString);
    DM1.DCOM1.AppServer.EjecutaSQL(xSql)

  End;
End;

procedure TFBuscaLiqBeneficios.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
 If Key = #13 Then
    begin
     Key := #0;
     Perform(CM_DIALOGKEY, VK_TAB, 0);
    end;
end;

Procedure TFBuscaLiqBeneficios.dbgLiquidacionBeneficiosDblClick(Sender: TObject);
Var xSql:String;
Begin
  If DM1.cdsCabLiq.RecordCount = 0 Then
  Begin
   MessageDlg('No existe ninguna liquidación para mostrar', mtInformation, [mbOk], 0);
   Exit;
  End;

  // Inicio: PRE_202304_HPC : Controla y bloquea aplicación temporal para el caso de creación de liquidación
  xSql := 'SELECT USU_BLOQUEA FROM DB2ADMIN.PVS301 WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString)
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
  xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = '+QuotedStr(DM1.wUsuario)+' WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString);
  DM1.DCOM1.AppServer.EjecutaSQL(xSql);

  DM1.xFlgAprobar := 'N';
  Try
    FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
    FLiquidacionBeneficio.ShowModal;
  Finally
    FLiquidacionBeneficio.Free;
  End;

  If DM1.xSgr = 'G' Then
  Begin
    // Inicio: HPC_201810_PRE
    // xSql := 'SELECT A.*, TO_CHAR(A.PVSLFECBE, ''DD/MM/YYYY'') PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.PVSTIPRET'
    xSql := 'select a.ciaid, a.pvslbennr, a.pvsltipbe, a.asoid, a.asocodmod, a.asocodaux, a.pvslulap, a.pvsltaap, a.pvslestad, a.pvsexpnro,'
    +' a.usuario, a.freg, a.hreg, a.pvsestliq, a.pvsfanul, a.pvsusuanul, a.pvsmotanul, a.cntanomm, a.tipocont, a.cntflag, a.pvscobaso, a.asoapenomdni,'
    +' a.tipdoccod, a.asodocnum, a.useid, a.upagoid, a.uproid, a.asodir, a.zipid, a.asodeslab, a.asodirlab, a.asodstlabid, a.asoresnom, a.asofresnom,'
    +' a.asorescese, a.asofrescese, a.asoncta, a.monliqben, a.mondes, a.mondev, a.monpag, a.asodni, a.asotelf1, a.codotrdocide, a.numotrdocide, a.autdesapo,'
    +' a.fecautdesapo, a.pvstipret, a.numopeban, a.fecopeban, a.numbenori, a.diferido, a.fecdifliq, TO_CHAR(a.pvslfecbe, ''DD/MM/YYYY'') pvslfecbe,'
    // Inicio: PRE_202211_HPC
    // Se añaden campos de la cabecera de liquidación (APROBADO, USR_APRUE)
    // +' b.benefdes, c.pvsestdes, d.forsolben, d.ofioriexp, D.IDTRAVIRTUAL'
       +' b.benefdes, c.pvsestdes, d.forsolben, d.ofioriexp, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
    // Fin: PRE_202211_HPC
    +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
    +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.numeroLiquidacion)+' AND A.PVSLTIPBE  = B.TIPBENEF'
    +' AND A.ASOID = D.ASOID AND A.PVSEXPNRO = D.PVSEXPNRO'
    +' AND A.PVSESTLIQ = C.PVSESTDSG'
    +' AND C.PVSDOC    = ''L'''
    +' ORDER BY A.PVSLFECBE DESC';
    // Fin: HPC_201810_PRE
    DM1.cdsCabLiq.Close;
    DM1.cdsCabLiq.DataRequest(xSql);
    DM1.cdsCabLiq.Open;
    dbgLiquidacionBeneficios.Refresh;
    If DM1.xanula = 'S' Then
    Begin
      // Inicio: HPC_201810_PRE
      // xSql := 'SELECT A.*, TO_CHAR(A.PVSLFECBE, ''DD/MM/YYYY'') PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.PVSTIPRET'
      xSql := 'select a.ciaid, a.pvslbennr, a.pvsltipbe, a.asoid, a.asocodmod, a.asocodaux, a.pvslulap, a.pvsltaap, a.pvslestad, a.pvsexpnro,D.PVSFECEXP,'
      +' a.usuario, a.freg, a.hreg, a.pvsestliq, a.pvsfanul, a.pvsusuanul, a.pvsmotanul, a.cntanomm, a.tipocont, a.cntflag, a.pvscobaso, a.asoapenomdni,'
      +' a.tipdoccod, a.asodocnum, a.useid, a.upagoid, a.uproid, a.asodir, a.zipid, a.asodeslab, a.asodirlab, a.asodstlabid, a.asoresnom, a.asofresnom,'
      +' a.asorescese, a.asofrescese, a.asoncta, a.monliqben, a.mondes, a.mondev, a.monpag, a.asodni, a.asotelf1, a.codotrdocide, a.numotrdocide, a.autdesapo,'
      +' a.fecautdesapo, a.pvstipret, a.numopeban, a.fecopeban, a.numbenori, a.diferido, a.fecdifliq, TO_CHAR(a.pvslfecbe, ''DD/MM/YYYY'') pvslfecbe,'
      // Inicio: PRE_202211_HPC
      // Se añaden campos de la cabecera de liquidación (APROBADO, USR_APRUE)
      // +' b.benefdes, c.pvsestdes, d.forsolben, d.ofioriexp, D.IDTRAVIRTUAL'      
         +' b.benefdes, c.pvsestdes, d.forsolben, d.ofioriexp, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
      // Fin: PRE_202211_HPC
      +'  FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
      +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.numeroLiquidacion)+' AND '
      +' A.ASOID = D.ASOID AND A.PVSEXPNRO = D.PVSEXPNRO AND '
      +'       A.PVSLTIPBE = B.TIPBENEF AND '
      +'       A.PVSESTLIQ = C.PVSESTDSG AND '
      +'       C.PVSDOC    = ''L'' ';
      // Fin: HPC_201810_PRE
      DM1.cdsCabLiq.Close;
      DM1.cdsCabLiq.DataRequest(xSql);
      DM1.cdsCabLiq.Open;
      DM1.xFlgAprobar := 'N';
         
      {RMZTry
        FLiquidacionBeneficio := TFLiquidacionBeneficio.create(Self);
        FLiquidacionBeneficio.ShowModal;
      Finally
        FLiquidacionBeneficio.Free;
      End; }
      DM1.xanula := 'N';
    End;
    //Fin: SPP_201401_PRE
  End;

   //DESbloquea asociado rmz
      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsCabLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsCabLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql)
End;

// Inicio: PRE_202404_HPC
// Se retiran columnas no usadas
Procedure TFBuscaLiqBeneficios.btnBuscarClick(Sender: TObject);
Var xSql, xTexto :String;
Begin
   If rgbusca.ItemIndex = -1 Then
   Begin
      MessageDlg('Seleccione un tipo de busqueda.', mtWarning, [mbOk], 0);
      rgbusca.SetFocus;
      Exit;
   End;
   If Trim(mebusca.Text) = '' Then
   Begin
      MessageDlg('Debe digitar '+ Trim(rgbusca.Items[rgbusca.ItemIndex])+' del asociado.', mtError, [mbRetry], 0);
      Exit;
   End;
   If rgbusca.ItemIndex = 0 Then xWhere := ' AND A.ASOAPENOMDNI LIKE '+QuotedStr(Trim(mebusca.Text)+'%');
   If rgbusca.ItemIndex = 1 Then xWhere := ' AND A.ASODNI = '+QuotedStr(Trim(mebusca.Text));
   If rgbusca.ItemIndex = 2 Then xWhere := ' AND A.ASOCODMOD = '+QuotedStr(Trim(mebusca.Text));
   If rgbusca.ItemIndex = 3 Then xWhere := ' AND A.PVSLBENNR = '+QuotedStr(Trim(mebusca.Text));
   xSql := 'SELECT A.CIAID, A.PVSLBENNR, A.PVSLTIPBE, A.PVSLFECBE, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSLULAP, A.PVSLTAAP, A.PVSLESTAD, A.PVSEXPNRO,D.PVSFECEXP,'
   +' A.USUARIO, A.FREG, A.HREG, A.PVSESTLIQ, A.PVSFANUL, A.PVSUSUANUL, A.PVSMOTANUL, A.CNTANOMM, A.TIPOCONT, A.CNTFLAG, A.PVSCOBASO, A.ASOAPENOMDNI,'
   +' A.TIPDOCCOD, A.ASODOCNUM, A.USEID, A.UPAGOID, A.UPROID, A.ASODIR, A.ZIPID, A.ASODESLAB, A.ASODIRLAB, A.ASODSTLABID, A.ASORESNOM, A.ASOFRESNOM,'
   +' A.ASORESCESE, A.ASOFRESCESE, A.ASONCTA, A.MONLIQBEN, A.MONDES, A.MONDEV, A.MONPAG, A.ASODNI, A.ASOTELF1, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, A.AUTDESAPO,'
   +' A.FECAUTDESAPO, A.PVSTIPRET, A.NUMOPEBAN, A.FECOPEBAN, A.NUMBENORI, A.DIFERIDO, A.FECDIFLIQ, A.FORSOLBEN, A.FLADES, A.USUDES, A.FECDES,'
   +' TRUNC(A.PVSLFECBE) PVSLFECBE,  B.BENEFDES, C.PVSESTDES, D.FORSOLBEN, D.OFIORIEXP, D.IDTRAVIRTUAL, A.APROBADO, A.USR_APRUE'
   +' FROM PVS306 A, TGE186 B, PVS102 C, PVS301 D'
   +' WHERE A.PVSLTIPBE = B.TIPBENEF AND A.PVSESTLIQ = C.PVSESTDSG AND C.PVSDOC = '+QuotedStr('L')
   +xWhere
   +' AND A.ASOID = D.ASOID(+) AND A.PVSEXPNRO = D.PVSEXPNRO(+) ORDER BY A.PVSLFECBE DESC';
   DM1.cdsCabLiq.Close;
   DM1.cdsCabLiq.DataRequest(xSql);
   DM1.cdsCabLiq.Open;
End;
// Fin: PRE_202404_HPC

procedure TFBuscaLiqBeneficios.btncerrarClick(Sender: TObject);
begin
  FBuscaLiqBeneficios.Close;
end;

// Inicio: PRE_202404_HPC
procedure TFBuscaLiqBeneficios.rgbuscaClick(Sender: TObject);
begin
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
      mebusca.Width := 73;
      mebusca.MaxLength := 8;
      mebusca.SetFocus;
      btnBuscar.Left := 245;
      mebusca.Text := '';
   End;
   If rgbusca.ItemIndex = 2 Then
   Begin
      mebusca.Width := 80;
      mebusca.MaxLength := 10;
      mebusca.SetFocus;
      btnBuscar.Left := 256;
      mebusca.Text := '';
   End;
   If rgbusca.ItemIndex = 3 Then
   Begin
      mebusca.Width := 87;
      mebusca.MaxLength := 11;
      mebusca.SetFocus;
      btnBuscar.Left := 252;
      mebusca.Text := '';
   End;
End;

procedure TFBuscaLiqBeneficios.btnexpvirtualClick(Sender: TObject);
begin
   If DM1.cdsExpLiq.Active = True Then DM1.cdsExpLiq.Close;
   Try
      Fexpedientesliquidaciones := TFexpedientesliquidaciones.create(Self);
      Fexpedientesliquidaciones.ShowModal;
   Finally
      Fexpedientesliquidaciones.Free;
   End;
end;
// Fin: PRE_202404_HPC

End.
