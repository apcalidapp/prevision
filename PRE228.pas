// Actualizaciones
// SAR-2009-0984  : SE AÑADE EL CAMPO AUTDESAPO
// HPC_201211_PRE : Se Controla que la fecha de autorización de descuento de aportes sea menor que la fecha de cese.
//                      * Para los casos de Fallecimiento e Invalidez. Si la fecha de autorización de descuento de aportes es mayor a la fecha de cese
//                      * solo se pagara cuenta invididual (Tambien tomar en cuenta que para estos casos ya no se cobrara nivelación de Aportes
// DPP_201209_PRE : Se realiza el pase a produccion a partir del HPC_201211_PRE
// HPC_201305_PRE : Se añade campo FORSOLBEN en el Client cdsExpLiq.
// SPP_201306_PRE : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201306_PRE : Se modifica el client cdsExpLiq. Se añade campo que maneja el tipo de liquidación de retiro (PVSTIPRET)
// SPP_201307_PRE : Se realiza el pase a producción a partir del HPC_201306_PRE.
// HPC_201607_PRE : Se añaden los campos departamento de origen del expediente, oficina de origen del expediente (DEPORIEXP, OFIORIEXP)
// PRE_201908_PRE : Se añade campo cuenta de ahorros CCI
// PRE_202104_HPC : Se añade campo de causa de cese en el select 
// PRE_202207_HPC : Se modifica Qry para exportación a excel.
// PRE_202211_HPC : Se añade el campo fecha de fallecimiento con la finalida de controlar fallecimientos covid-19.
//                  Se añade campos para controlar el expediente virtual.
// PRE_202404_HPC : Se añade busqueda por DNI. Se añade que la busqueda de expediente sea solo por
//                  Expedientes aceptados.
unit PRE228;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fcButton, fcImgBtn, fcShapeBtn, StdCtrls, Grids, Wwdbigrd,
  Wwdbgrid, Mask, Buttons, ExtCtrls;

type
  TFBuscaExpediente = class(TForm)
    dbgexpsolicitud: TwwDBGrid;
    GroupBox1: TGroupBox;
    rgbusca: TRadioGroup;
    mebusca: TMaskEdit;
    btnBuscar: TBitBtn;
    btncerrar: TBitBtn;
    procedure dbgexpsolicitudDblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure rgbuscaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBuscaExpediente: TFBuscaExpediente;

implementation

uses PREDM, PRE229;

{$R *.dfm}

procedure TFBuscaExpediente.dbgexpsolicitudDblClick(Sender: TObject);
Var xSql :String;
begin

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
    xSql := 'SELECT A.PVSESTADO, A.ASOID, A.PVSEXPNRO, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.PVSCOBASO, A.PVSTIPBEN, A.PVSULTAPO,A.PVSFECEXP,A.USUCREEXP,'
    +' NVL(A.CODCAUCES,''XXXX'') CODCAUCES, A.FORPAGOID, A.BANCOID, A.AGENBCOID, A.ASONCTA, A.REPRID, A.FREG, B.ASOAPENOMDNI, B.ASOCODMOD, B.USEID,'
    +' B.UPAGOID, B.UPROID,'
    +' CASE WHEN INSTR(B.ASODIR,CHR(39))>0 THEN REPLACE(B.ASODIR,CHR(39),'' '')  ELSE '
    +' CASE WHEN INSTR(B.ASODIR,CHR(34))>0 THEN REPLACE(B.ASODIR,CHR(34),'' '')  ELSE  B.ASODIR END END ASODIR, '
    +' B.ZIPID, B.ASODNI, F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM,'
    +' B.AUTDESAPO, B.FECAUTDESAPO, A.FORSOLBEN, A.PVSTIPRET, A.PVSTIPRET, A.DEPORIEXP, A.OFIORIEXP, A.FECRECEXP, A.CTAAHOCCI, A.CTAAHO_BCP, A.IDTRAVIRTUAL, A.ASOFECFAL,'
    +' A.USR_VERI_ACEPTA, A.FEC_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID, A.GENPORWEB, A.CODCAREXP, A.PVSLBENNR '
    +' FROM PVS301 A, APO201 B,  PVS102 C, TGE186 D, COB201 E, TGE159 F'
    +' WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
    +' AND A.PVSESTADO IN (''01'', ''05'') AND A.USR_VERI_ACEPTA IS NOT NULL AND A.ASOID = B.ASOID AND A.ASOID = B.ASOID'
    +' And A.PVSESTADO = C.PVSESTDSG AND C.PVSDOC = ''E'' AND A.PVSTIPBEN = D.TIPBENEF'
    +' AND A.TIPDOCCOD = F.TIPDOCCOD(+) AND A.REPRID = E.REPRID(+) ORDER BY PVSEXPNRO';
    DM1.cdsExpLiq.Close;
    DM1.cdsExpLiq.DataRequest(xSql);
    DM1.cdsExpLiq.Open;

    Try
       FCalculoLiquidacion := TFCalculoLiquidacion.Create(Self);
       FCalculoLiquidacion.ShowModal;
    Finally
       FCalculoLiquidacion.Free;
    End;

    //DESbloquea asociado rmz
    xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
    DM1.DCOM1.AppServer.EjecutaSQL(xSql);

    If DM1.xSgr = 'G' Then
      btncerrar.OnClick(btncerrar);
End;

Procedure TFBuscaExpediente.FormActivate(Sender: TObject);
Begin
  dbgexpsolicitud.Selected.Clear;
  dbgexpsolicitud.Selected.Add('PVSEXPNRO'#9'11'#9'Número de~Expediente'#9);
  dbgexpsolicitud.Selected.Add('ASOCODMOD'#9'10'#9'Código~Modular'#9);
  dbgexpsolicitud.Selected.Add('ASOAPENOMDNI'#9'45'#9'Apellido(s) y Nombre(s)~Del Asociado'#9);
  dbgexpsolicitud.Selected.Add('BENEFDES'#9'15'#9'Tipo de~Beneficio'#9);
  dbgexpsolicitud.Selected.Add('PVSESTDES'#9'15'#9'Estado del~Expediente'#9);
  dbgexpsolicitud.ApplySelected;
  rgbusca.ItemIndex := 0;
  mebusca.Text := '';
  mebusca.SetFocus;
End;

procedure TFBuscaExpediente.btnBuscarClick(Sender: TObject);
Var xSql, xWhere:String;
begin
   // Inicio: PRE_202404_HPC
   // Se añade busqueda por DNI y solo expedientes ACEPTADOS
   If rgbusca.ItemIndex = 0 Then xWhere := ' WHERE A.ASOAPENOMDNI LIKE '+QuotedStr(Trim(mebusca.Text)+'%');
   If rgbusca.ItemIndex = 1 Then xWhere := ' WHERE A.ASODNI = '+QuotedStr(Trim(mebusca.Text));
   If rgbusca.ItemIndex = 2 Then xWhere := ' WHERE A.ASOCODMOD = '+QuotedStr(Trim(mebusca.Text));
   // PRE_202211_HPC: Se añade campo para el manejo de los expedientes virtuales.
   xSql := 'SELECT  A.PVSESTADO, A.ASOID, A.PVSEXPNRO, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.PVSCOBASO, A.PVSTIPBEN, A.PVSULTAPO,'
   +' A.FORPAGOID, A.BANCOID, A.AGENBCOID, A.ASONCTA, A.REPRID, A.FREG, A.DEPORIEXP, A.OFIORIEXP, A.FECRECEXP,NVL(A.CODCAUCES,''XXXX'')CODCAUCES,'
   +' B.ASOAPENOMDNI, B.ASOCODMOD, B.USEID, B.UPAGOID, B.UPROID,'
   +' CASE WHEN INSTR(B.ASODIR,CHR(39))>0 THEN REPLACE(B.ASODIR,CHR(39),'' '')  ELSE '
   +' CASE WHEN INSTR(B.ASODIR,CHR(34))>0 THEN REPLACE(B.ASODIR,CHR(34),'' '')  ELSE  B.ASODIR END END ASODIR, '
   +' B.ZIPID, B.ASODNI,'
   +' F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.AUTDESAPO, B.FECAUTDESAPO,'
   +' A.FORSOLBEN, A.PVSTIPRET, A.CTAAHOCCI, A.CTAAHO_BCP, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI, A.ASONCTA, A.TIPBENEF, A.PVSFECEXP,'
   +' A.USUCREEXP, A.PVSCOBASO, A.FORSOLBEN, A.PVSTIPRET, A.VERSEDE, A.DEPORIEXP, A.OFIORIEXP, A.BANCOID, A.ASONCTA, A.ASOCODAUX, A.ASOFECFAL,'
   +' A.IDTRAVIRTUAL, A.USR_VERI_ACEPTA, A.FEC_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID, A.GENPORWEB, A.CODCAREXP, A.USUARIO'
   +' FROM PVS301 A, APO201 B,  PVS102 C, TGE186 D, COB201 E, TGE159 F'
   + xWhere
   +' AND A.PVSESTADO IN (''01'', ''05'') AND  A.USR_VERI_ACEPTA IS NOT NULL AND A.ASOID = B.ASOID AND A.ASOID = B.ASOID'
   +' And A.PVSESTADO = C.PVSESTDSG AND C.PVSDOC = ''E'' AND A.PVSTIPBEN = D.TIPBENEF'
   +' AND A.TIPDOCCOD = F.TIPDOCCOD(+) AND A.REPRID = E.REPRID(+) ORDER BY PVSEXPNRO';
   // Fin: PRE_202404_HPC
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
End;

procedure TFBuscaExpediente.btncerrarClick(Sender: TObject);
begin
  FBuscaExpediente.Close;
end;

Procedure TFBuscaExpediente.rgbuscaClick(Sender: TObject);
Begin
   If rgbusca.ItemIndex = 0 Then
   Begin
      mebusca.Width := 353;
      mebusca.MaxLength := 42;
      mebusca.SetFocus;
      btnBuscar.Left := 520;
      mebusca.Text := '';
   End;
   // Inicio: PRE_202404_HPC
   // Se modificar para la busqueda por DNI
   If rgbusca.ItemIndex = 1 Then
   Begin
      mebusca.Width := 66;
      mebusca.MaxLength := 8;
      mebusca.SetFocus;
      btnBuscar.Left := 231;
      mebusca.Text := '';
   End;
   If rgbusca.ItemIndex = 2 Then
   Begin
      mebusca.Width := 78;
      mebusca.MaxLength := 10;
      mebusca.SetFocus;
      btnBuscar.Left := 242;
      mebusca.Text := '';
   End;
   // Fin: PRE_202404_HPC
End;


procedure TFBuscaExpediente.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

end.
