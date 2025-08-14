// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : TFExpedientebeneficio
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Expediente de beneficios
// Actualizaciones
// HPC_201211_PRE  : Se Controla que la fecha de autorización de descuento de aportes sea menor que la fecha de cese.
//                      * Para los casos de Fallecimiento e Invalidez. Si la fecha de autorización de descuento de aportes es mayor a la fecha de cese
//                      * solo se pagara cuenta invididual (Tambien tomar en cuenta que para estos casos ya no se cobrara nivelación de Aportes
// DPP_201209_PRE  : Se realiza el pase a produccion a partir del HPC_201211_PRE
// HPC_201304_PRE  : Anulación del expediente (refresca el grid)
// SPP_201305_PRE  : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201305_PRE  : Se añade boton para la impresión de expedientes
// SPP_201306_PRE  : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201307_PRE  : Se añade flag para no mostrar registros que no han sido verificados por ofide.
// SPP_201401_PRE  : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201402_PRE  : Se retira los expedientes anulados de la busqueda.
// SPP_201403_PRE  : Se realiza el pase a producción a partir del pase HPC_201402_PRE
// HPC_201709_PRE  : Se modifica la cabecera el grid de la cabecera el expediente.
// HPC_201809_PRE  : Se añaden campos telefono, dirección y email del solicitante.
// PRE_201901_HPC  : Se añade el campo "CODCAUREN".
// PRE_201908_HPC  : Se añade campo cuenta de ahorros CCI.
// PRE_202104_HPC  : Se añade campo de causa de cese y se modifica la condición.
// PRE_202207_HPC  : Se añade campos en el Qry de busqueda de expedientes.
// PRE_202211_HPC  : Se modifica la opción de generación de los expedientes de beneficios.
//                   Se permite la busqueda la aprobación del expediente virtual de beneficios generado en la web, de igual
//                   manera continua la generación de los expedientes de beneficios en forma virtual.
// PRE_202404_HPC  : Se añade opción para filtrar expedientes aceptados.
//                   Se añade en busqueda de expedientes presenciales, la busqueda por estados.

unit PRE232;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Mask, ExtCtrls, Buttons, Msgdlgs,
  ComCtrls, wwdbdatetimepicker, wwdblook, Wwdbdlg,DB;
type
  TFExpedientebeneficio = class(TForm)
    pcexpbeneficios: TPageControl;
    tsExpPresencial: TTabSheet;
    tsExpVirtual: TTabSheet;
    dbgExpBenPresencial: TwwDBGrid;
    dbgInsNueExpBen: TwwIButton;
    GroupBox1: TGroupBox;
    rgFiltroExpPresencial: TRadioGroup;
    mebusca: TMaskEdit;
    // PRE_202404_HPC: Botón para busqueda del expediente presencial
    btnBuscarpre: TBitBtn;
    dbgExpBenVirtual: TwwDBGrid;
    btnimprimir: TBitBtn;
    btnCerrar: TBitBtn;
    btnAExcel: TBitBtn;
    rgFiltroExpVir: TRadioGroup;
    pnlfecha: TPanel;
    gbfiltrafecha: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbdtpinicial: TwwDBDateTimePicker;
    dbdtpfinal: TwwDBDateTimePicker;
    rgEstLiq: TRadioGroup;
    rgTipBen: TRadioGroup;
    pnldninombre: TPanel;
    gbdninombre: TGroupBox;
    medninombre: TMaskEdit;
    // Inicio: PRE_202404_HPC
    // Implementación de las bandejas de expedientes virtuales y presenciales. 
    rgestadopre: TRadioGroup;
    DBLTipoCanal: TwwDBLookupCombo;
    Label3: TLabel;
    Label4: TLabel;
    DBLUsuSolGesCanal: TwwDBLookupCombo;
    Label5: TLabel;
    DBLUsuCreExp: TwwDBLookupCombo;
    Label6: TLabel;
    Panel1: TPanel;
    edtNumreg: TEdit;
    chkObservado: TCheckBox;
    btnbuscarexpvirtual: TBitBtn;
    btndesbloquear02: TBitBtn;
    btndesbloquear01: TBitBtn;
    procedure btnBuscarpreClick(Sender: TObject);    
    procedure rgestadopreClick(Sender: TObject);
    procedure rgEstLiqClick(Sender: TObject);
    procedure rgTipBenClick(Sender: TObject);
    procedure dbdtpinicialChange(Sender: TObject);
    procedure dbdtpfinalChange(Sender: TObject);    
    // Fin: PRE_202404_HPC
    procedure FormActivate(Sender: TObject);
    procedure dbgInsNueExpBenClick(Sender: TObject);
    procedure rgFiltroExpPresencialClick(Sender: TObject);
    procedure btnCerrarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgExpBenPresencialDblClick(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);
    procedure mebuscaChange(Sender: TObject);
    procedure btnAExcelClick(Sender: TObject);
    procedure rgFiltroExpVirClick(Sender: TObject);
    procedure pcexpbeneficiosChange(Sender: TObject);
    procedure btnbuscarexpvirtualClick(Sender: TObject);
    procedure dbgExpBenVirtualCalcCellColors(Sender: TObject;
      Field: TField; State: TGridDrawState; Highlight: Boolean;
      AFont: TFont; ABrush: TBrush);
    procedure btndesbloquear01Click(Sender: TObject);
  private
    procedure inicializapresencial;
    procedure inicializavirtual;
    procedure actualizaseguimiento;
    // PRE_202404_HPC: Procedimiento que inicializa el grid para mostrar los expedientes
    Procedure limpiagrid;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  FExpedientebeneficio: TFExpedientebeneficio;

implementation

uses PREDM, PRE233, PRE235, PRE287, PRE236A, PRE236;

{$R *.dfm}

procedure TFExpedientebeneficio.FormActivate(Sender: TObject);
Var xSql:String;
begin
   inicializapresencial;
   btndesbloquear01.Visible:=false;
   btndesbloquear02.Visible:=false;
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btndesbloquear') = 'OK' Then
   Begin
      btndesbloquear01.Visible:=true;
      btndesbloquear02.Visible:=true;
   End;
end;

procedure TFExpedientebeneficio.dbgInsNueExpBenClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'dbgInsNueExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
  Try
    FNueExpben := TFNueExpben.create(Self);
    FNueExpben.ShowModal;
  Finally
    FNueExpben.Free;
  end;
  If DM1.xCnd = 'I' Then
  Begin
    Try
      FModExpben := TFModExpben.create(Self);
      FModExpben.ShowModal;
    Finally
      FModExpben.Free;
    End;
  End;
end;

procedure TFExpedientebeneficio.rgFiltroExpPresencialClick(Sender: TObject);
begin
   limpiagrid;
   mebusca.Visible := True;
   If rgFiltroExpPresencial.ItemIndex = 0 Then
   Begin
      mebusca.Width := 300;
      mebusca.MaxLength := 40;
   End
   Else If rgFiltroExpPresencial.ItemIndex = 1 Then
   Begin
      mebusca.Width := 100;
      mebusca.MaxLength := 10;
   End
   Else If rgFiltroExpPresencial.ItemIndex = 2 Then
   Begin
      mebusca.Width := 80;
      mebusca.MaxLength := 8;
   End;
   mebusca.SetFocus;
   mebusca.Text := '';
end;

procedure TFExpedientebeneficio.btnBuscarpreClick(Sender: TObject);
Var xSql, xBusca, xbuscaestadopre:String;
begin
   If (rgestadopre.ItemIndex = -1) Or (rgestadopre.ItemIndex = 2) Then
   Begin
      If rgFiltroExpPresencial.ItemIndex = -1  Then
      Begin
         MessageDlg('Debe seleccionar un tipo de busqueda.', mtError, [mbOk], 0);
         rgFiltroExpPresencial.SetFocus;
         Exit;
      End;
      If Trim(mebusca.Text) = '' Then
      Begin
         MessageDlg('Debe ingresar un texto a buscar.', mtError, [mbOk], 0);
         mebusca.SetFocus;
         Exit;
      End;
   End;
   xBusca := '';
   If rgFiltroExpPresencial.ItemIndex <> -1 Then
   Begin
      If Trim(mebusca.Text) = '' Then
      Begin
         MessageDlg('Debe ingresar un texto a buscar.', mtError, [mbOk], 0);
         mebusca.SetFocus;
         Exit;
      End;
      If rgFiltroExpPresencial.ItemIndex = 0 Then
         xBusca := ' A.ASOAPENOMDNI LIKE '+QuotedStr(Trim(mebusca.Text)+'%')+' AND ';
      If rgFiltroExpPresencial.ItemIndex = 1 Then
         xBusca := ' A.ASOCODMOD =  '+QuotedStr(Trim(mebusca.Text))+' AND ';
      If rgFiltroExpPresencial.ItemIndex = 2 Then
      Begin
         mebusca.Text :=  DM1.strzero(DM1.FormatoEntero(Trim(mebusca.Text)),8);
         xBusca := ' A.ASODNI =  '+QuotedStr(Trim(mebusca.Text))+' AND ';
      End;
   End;

   If ((DM1.xCnd = 'I') Or (DM1.xCnd = 'M')) Then
      If DM1.cdsExpLiq.Active Then
         xBusca := ' A.PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByname('PVSEXPNRO').AsString)+' AND ';

   xbuscaestadopre := '';
   If rgestadopre.ItemIndex = 0 Then
      xbuscaestadopre := ' A.PVSESTADO IN (''01'',''05'') AND A.USR_VERI_ACEPTA IS NULL AND ';
   If rgestadopre.ItemIndex = 1 Then
      xbuscaestadopre := ' A.PVSESTADO IN (''01'',''05'') AND A.USR_VERI_ACEPTA IS NOT NULL AND ';
   If rgestadopre.ItemIndex = 2 Then
      xbuscaestadopre := ' A.PVSESTADO IN (''02'',''06'') AND ';
   If rgestadopre.ItemIndex = 3 Then
      xbuscaestadopre := ' A.PVSESTADO = ''13'' AND ';
   Screen.Cursor := crHourGlass;
   xSql := 'SELECT A.CIAID, A.PVSEXPNRO, A.PVSTIPBEN, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSESTADO, A.PVSCAUSA, A.FORPAGOID, A.BANCOID, A.PVSULTAPO, A.USUARIO, A.FREG, A.HREG, A.AGENBCOID, A.REPRID,'
   +' A.PVSCOBASO, A.ASOAPENOMDNI, A.ASONCTA, A.PVSLBENNR, A.PVSLFECBE, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI, A.ASOFECINV, A.ASOFECFAL,'
   +' A.OFDESIDORI, A.DISORIEXP, A.USU_ANU, A.FEC_ANU, A.COM_ANU, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, TO_DATE(A.PVSFECEXP) PVSFECEXP, A.USUCREEXP, A.APENOMSOL, A.DNISOL, A.VINPARSOL, A.FORSOLBEN, A.PVSTIPRET,'
   +' A.GENPORWEB, A.VERSEDE, A.CONOFIDE, A.COD_ERR_DNI, A.OBS_MEMO_ACTUAL, A.TIPBENEF, NVL(A.CODCAUCES,''XXXX'') CODCAUCES, A.DEPORIEXP, A.OFIORIEXP, A.FECRECEXP, A.CODCAREXP, A.DIRSOL, A.EMAILSOL,'
   +' A.TELEFONOSOL, A.ZIPIDSOL, A.CODCAUREN, A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.ESTTRAEXPVIR, TO_DATE(A.FECTRAEXPVIRT) FECTRAEXPVIRT, A.USUTRAEXPVIRT, A.IDTRAVIRTUAL, F.TIPDOCDES, D.BENEFDES,'
   +' C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.AUTDESAPO, B.FECAUTDESAPO,'
   +' A.TELEFONOSOL, A.USR_VERI_ACEPTA, A.FEC_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID,'
   +' TRIM(C.PVSESTDES)|| CASE WHEN A.PVSESTADO IN (''01'',''05'') AND  A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO,'
   +' A.OBSERVADO '
   +' FROM APO201 B, PVS301 A, PVS102 C, TGE186 D, COB201 E, TGE159 F'
   +' WHERE '+xBusca
   +xbuscaestadopre
   +' A.IDTRAVIRTUAL IS NULL'
   +' AND A.ASOID = B.ASOID And A.PVSESTADO = C.PVSESTDSG AND A.PVSTIPBEN = D.TIPBENEF  AND A.TIPDOCCOD = F.TIPDOCCOD(+)'
   +' AND A.REPRID = E.REPRID(+) And C.PVSDOC = ''E''  ORDER BY A.FREG DESC';
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   dbgExpBenPresencial.Selected.Clear;
   dbgExpBenPresencial.Selected.Add('PVSFECEXP'#9'10'#9'Fecha creación~ del expediente'#9#9);
   dbgExpBenPresencial.Selected.Add('PVSEXPNRO'#9'11'#9'Número de~expediente'#9#9);
   dbgExpBenPresencial.Selected.Add('ESTADO'#9'22'#9'Estado del~expediente'#9#9);
   dbgExpBenPresencial.Selected.Add('BENEFDES'#9'20'#9'Tipo de~beneficio'#9#9);
   dbgExpBenPresencial.Selected.Add('ASOID'#9'10'#9'Identificación~del asociado'#9#9);
   dbgExpBenPresencial.Selected.Add('ASOCODMOD'#9'10'#9'Código~modular'#9#9);
   dbgExpBenPresencial.Selected.Add('ASOAPENOMDNI'#9'40'#9'Apellido(s) y~nombre(s)'#9#9);
   dbgExpBenPresencial.Selected.Add('ASODNI'#9'10'#9'Número~ de DNI'#9#9);
   dbgExpBenPresencial.Selected.Add('REPRAPENOM'#9'25'#9'Origen del~expediente'#9#9);
   dbgExpBenPresencial.ApplySelected;
   Screen.Cursor := CrDefault;
   DM1.xCnd := '';
end;

procedure TFExpedientebeneficio.btnCerrarClick(Sender: TObject);
begin
   FExpedientebeneficio.Close;
end;

procedure TFExpedientebeneficio.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  If Key = #13 Then
    begin
     Key := #0;
     Perform(CM_DIALOGKEY, VK_TAB, 0);
    end;
end;

Procedure TFExpedientebeneficio.dbgExpBenPresencialDblClick(Sender: TObject);
Var xSql, xBusca, xPvsNroExp: String;
    xMarcaPRE2 : boolean;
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

   DM1.numeroexpediente := DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
   actualizaseguimiento;
   xPvsNroExp := DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
   DM1.xSgr := 'N';
   xMarcaPRE2 := False;
   If DM1.IndicaAsociadoEnAct(DM1.cdsExpLiq.FieldByName('ASOID').AsString) then
   Begin
      ErrorMsg('Módulo de Previsión', 'Existe otra opción que puede estar actualizando datos del Asociado'+chr(13)
                                            +'no se puede ejecutar en simultáneo con esta Opción');
      Exit;
   End;
   xSql := 'Begin '
          +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
                                   +quotedstr(DM1.wModulo)+', ' + QuotedStr(DM1.wUsuario) + '); '
          +'End; ';
   DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
   xMarcaPRE2 := True;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '01') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '05') Then
      If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'btnEditarExpBen') = 'OK' Then
         DM1.actualizapvs301(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
   Try
      FModExpben := TFModExpben.create(Self);
      FModExpben.ShowModal;
   Finally
      FModExpben.Free;
      If xMarcaPRE2 then
      Begin
         xSql := 'Begin '
              +'  SP_ACT_PROC_ACT_MAE('+quotedstr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','
                                       +quotedstr('XXX')+', ' + QuotedStr(DM1.wUsuario) + '); '
              +'End; ';
         DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
      End;
   End;
   If pcexpbeneficios.TabIndex = 0 Then
   Begin
      DM1.cdsExpLiq.Locate('PVSEXPNRO', xPvsNroExp, []);
      If rgFiltroExpPresencial.ItemIndex = 0 Then
         xBusca := ' A.ASOAPENOMDNI LIKE '+QuotedStr(Trim(mebusca.Text)+'%');
      If rgFiltroExpPresencial.ItemIndex = 1 Then
         xBusca := ' A.ASOCODMOD =  '+QuotedStr(Trim(mebusca.Text));
      If rgFiltroExpPresencial.ItemIndex = 2 Then
         xBusca := ' A.ASODNI =  '+QuotedStr(Trim(mebusca.Text));
      If DM1.xSgr = 'G' Then
      Begin
         xSql := 'SELECT A.CIAID, A.PVSEXPNRO, A.PVSTIPBEN, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSESTADO, A.PVSCAUSA, A.FORPAGOID, A.BANCOID, A.PVSULTAPO, A.USUARIO, A.FREG, A.HREG, A.AGENBCOID, A.REPRID,'
         +' A.PVSCOBASO, A.ASOAPENOMDNI, A.ASONCTA, A.PVSLBENNR, A.PVSLFECBE, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI, A.ASOFECINV, A.ASOFECFAL,'
         +' A.OFDESIDORI, A.DISORIEXP, A.USU_ANU, A.FEC_ANU, A.COM_ANU, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, TO_DATE(A.PVSFECEXP) PVSFECEXP, A.USUCREEXP, A.APENOMSOL, A.DNISOL, A.VINPARSOL, A.FORSOLBEN, A.PVSTIPRET,'
         +' A.GENPORWEB, A.VERSEDE, A.CONOFIDE, A.COD_ERR_DNI, A.OBS_MEMO_ACTUAL, A.TIPBENEF, NVL(A.CODCAUCES,''XXXX'') CODCAUCES, A.DEPORIEXP, A.OFIORIEXP, A.FECRECEXP, A.CODCAREXP, A.DIRSOL, A.EMAILSOL, A.ZIPIDSOL,'
         +' A.CODCAUREN, A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.ESTTRAEXPVIR, TO_DATE(A.FECTRAEXPVIRT) FECTRAEXPVIRT, A.USUTRAEXPVIRT,  A.IDTRAVIRTUAL, F.TIPDOCDES, D.BENEFDES, C.PVSESTDES,'
         +' DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.AUTDESAPO, B.FECAUTDESAPO, A.TELEFONOSOL, A.USR_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID,A.OBSERVADO '
         +' FROM APO201 B, PVS301 A, PVS102 C, TGE186 D, COB201 E, TGE159 F'
         +' WHERE '+xBusca
         +' AND A.IDTRAVIRTUAL IS NULL'
         +' AND A.PVSESTADO NOT IN (''04'',''13'') AND A.ASOID = B.ASOID And A.PVSESTADO = C.PVSESTDSG AND A.PVSTIPBEN = D.TIPBENEF  AND A.TIPDOCCOD = F.TIPDOCCOD(+)'
         +' AND A.REPRID = E.REPRID(+) And C.PVSDOC = ''E''  ORDER BY A.FREG DESC';
         DM1.cdsExpLiq.Close;
         DM1.cdsExpLiq.DataRequest(xSql);
         DM1.cdsExpLiq.Open;
         DM1.cdsExpLiq.Locate('PVSEXPNRO', xPvsNroExp, []);
      End;
   End;


      //dESbloquea asociado rmz
      xSql := 'UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);

// btnbuscarexpvirtualClick(SELF);

End;

procedure TFExpedientebeneficio.btnimprimirClick(Sender: TObject);
begin
   Try
      Frepexpben := TFrepexpben.create(Self);
      Frepexpben.ShowModal;
   Finally
      Frepexpben.Free;
   End;
end;

procedure TFExpedientebeneficio.mebuscaChange(Sender: TObject);
begin
 DM1.xCnd := 'B';
end;

Procedure TFExpedientebeneficio.btnAExcelClick(Sender: TObject);
Begin
   If DM1.cdsExpLiq.Active = True Then
   Begin
      Try
         If DM1.cdsExpLiq.RecordCount = 0 Then
         Begin
            MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
            Exit;
         End;
         If pcexpbeneficios.TabIndex = 0 Then
            DM1.ExportaGridExcel(dbgExpBenPresencial, 'PRE_EXPLIQBEN')
         Else
            DM1.ExportaGridExcel(dbgExpBenVirtual, 'PRE_EXPLIQBEN');
      Except
         MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
      End;
   End
   Else
      MessageDlg('No existe información para mostrar', mtCustom, [mbOk], 0);
End;

procedure TFExpedientebeneficio.rgFiltroExpVirClick(Sender: TObject);
begin
   limpiagrid;
   If rgFiltroExpVir.ItemIndex = 0 Then
   Begin
      pnlfecha.Top := 5;
      pnlfecha.Left := 132;
      pnlfecha.Visible := True;
      pnldninombre.Visible := False;
      btnbuscarexpvirtual.Top := 6;
      btnbuscarexpvirtual.Left := 760;
      dbdtpinicial.SetFocus;
      dbdtpinicial.Date := Now;
      dbdtpfinal.Date :=  Now;
   End;
   If rgFiltroExpVir.ItemIndex = 1 Then
   Begin
      pnldninombre.Top := 5;
      pnldninombre.Left := 132;
      pnlfecha.Visible := False;
      pnldninombre.Visible := True;
      gbdninombre.Caption := ' DNI ';
      medninombre.MaxLength := 8;
      medninombre.Width := 68;
      gbdninombre.Width := 79;
      pnldninombre.Width := 93;
      btnbuscarexpvirtual.Top := 6;
      btnbuscarexpvirtual.Left := 230;
      medninombre.Text := '';
   End;
   If rgFiltroExpVir.ItemIndex = 2 Then
   Begin
      pnldninombre.Top := 5;
      pnldninombre.Left := 132;
      pnlfecha.Visible := False;
      pnldninombre.Visible := True;
      gbdninombre.Caption := ' Apellidos y nombre(s) ';
      medninombre.MaxLength := 32;
      medninombre.Width := 232;
      gbdninombre.Width := 242;
      pnldninombre.Width := 251;
      btnbuscarexpvirtual.Top := 6;
      btnbuscarexpvirtual.Left := 387;
      medninombre.Text := '';
   End;
end;

procedure TFExpedientebeneficio.pcexpbeneficiosChange(Sender: TObject);
begin
edtNumreg.Text := '0';
If pcexpbeneficios.TabIndex = 0 Then
   inicializapresencial;
If pcexpbeneficios.TabIndex = 1 Then
   inicializavirtual;
   rgFiltroExpVir.ItemIndex := 0;
   rgEstLiq.ItemIndex:=0;
   dbdtpinicial.Date := Now;
   dbdtpfinal.Date :=  Now;
end;

procedure TFExpedientebeneficio.btnbuscarexpvirtualClick(Sender: TObject);
Var xSql, xBusca,xOrder:String;
begin
   If rgFiltroExpVir.ItemIndex = -1 Then
   Begin
      MessageDlg('Debe seleccionar una de las opciones del filtro.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If rgFiltroExpVir.ItemIndex = 0 Then
   Begin
      If Trim(dbdtpInicial.Text) = '' Then
      Begin
         MessageDlg('Ingrese la fecha inicial.', mtInformation, [mbOk], 0);
         dbdtpInicial.SetFocus;
         Exit;
      End;
      If Trim(dbdtpFinal.Text) = '' Then
      Begin
         MessageDlg('Ingrese la fecha final.', mtInformation, [mbOk], 0);
         dbdtpFinal.SetFocus;
         Exit;
      End;
      If dbdtpInicial.Date > dbdtpFinal.Date Then
      Begin
         MessageDlg('Ingrese una fecha inicial menor o igual a la fecha final.', mtInformation, [mbOk], 0);
         dbdtpInicial.SetFocus;
         Exit;
      End;
      If dbdtpInicial.Date > DM1.FechaSys Then
      Begin
         MessageDlg('La fecha inicial no debe ser mayor que el dia de hoy.', mtInformation, [mbOK], 0);
         dbdtpInicial.SetFocus;
         Exit;
      End;
      If dbdtpFinal.Date > DM1.FechaSys Then
      Begin
         MessageDlg('La fecha final no debe ser mayor que el dia de hoy.', mtInformation, [mbOK], 0);
         dbdtpFinal.SetFocus;
         Exit;
      End;
      xBusca := 'A.FREG >= '+QuotedStr(dbdtpinicial.Text)+' AND A.FREG <= '+QuotedStr(dbdtpfinal.Text);
      If rgEstLiq.ItemIndex = 0 Then // 0 = En tramite
      begin
         xBusca := xBusca + ' AND A.PVSESTADO IN (''01'',''05'') AND A.USR_VERI_ACEPTA IS NULL';
      end;
      If rgEstLiq.ItemIndex = 1 Then // 1 = Aceptado
      Begin
         xBusca := xBusca + ' AND A.PVSESTADO IN (''01'',''05'') AND A.USR_VERI_ACEPTA IS NOT NULL';
      End;
      If rgEstLiq.ItemIndex = 2 Then // 2 = Liquidado
         xBusca := xBusca + ' AND A.PVSESTADO IN (''02'',''06'')';
      If rgEstLiq.ItemIndex = 3 Then // 3 = Anulado
         xBusca := xBusca + ' AND A.PVSESTADO IN (''04'',''13'')';
      // If rgEstLiq.ItemIndex = 4 Then // 4 = Todos
      //   xBusca := xBusca + '';
      // 0 = Todos
      If rgTipBen.ItemIndex = 1 Then // 1 = Retiro
         xBusca := xBusca + ' AND A.PVSTIPBEN IN (''01'')';
      If rgTipBen.ItemIndex = 2 Then // 2 = Invalidez
         xBusca := xBusca + ' AND A.PVSTIPBEN IN (''03'')';
      If rgTipBen.ItemIndex = 3 Then // 3 = Fallecimiento
         xBusca := xBusca + ' AND A.PVSTIPBEN IN (''02'')';

      IF TRIM(DBLTipoCanal.Text)<>'TODOS' Then
      begin
      IF Length(TRIM(DBLTipoCanal.Text))>0 then
          xBusca := xBusca + ' AND  H.TIPOCANALDES='+QuotedStr(TRIM(DBLTipoCanal.Text));
      end;

    IF TRIM(DBLUsuCreExp.Text)<>'TODOS' Then
    begin
     IF Length(TRIM(DBLUsuCreExp.Text))>0 then
        xBusca := xBusca + ' AND  G.USUACEPTA='+QuotedStr(TRIM(DBLUsuCreExp.Text));
    end;

    IF TRIM(DBLUsuSolGesCanal.Text)<>'TODOS' Then
    begin
     IF Length(TRIM(DBLUsuSolGesCanal.Text))>0 then

        xBusca := xBusca + ' AND G.USUREG='+QuotedStr(TRIM(DBLUsuSolGesCanal.Text));
    end;

   End;
   If rgFiltroExpVir.ItemIndex = 1 Then
   Begin
      If Trim(medninombre.Text) <> '' Then
         xBusca := ' A.ASODNI = '+QuotedStr(DM1.strzero(DM1.FormatoEntero(Trim(medninombre.Text)),8));
   End;
   If rgFiltroExpVir.ItemIndex = 2 Then
   Begin
      If Trim(medninombre.Text) <> '' Then
         xBusca := 'A.ASOAPENOMDNI LIKE '+QuotedStr(Trim(medninombre.Text)+'%');
   End;

   xOrder := ') A ORDER BY A.ORDEN, FECHA_CARGO ';
   Screen.Cursor := crHourGlass;

   xSql := 'SELECT * FROM (SELECT H.TIPOCANALDES, A.CIAID, A.PVSEXPNRO, A.PVSTIPBEN,B.UPROID,B.UPAGOID,B.USEID,A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSESTADO, A.PVSCAUSA, A.FORPAGOID,'
   +' A.BANCOID, A.PVSULTAPO, A.USUARIO, A.FREG,G.USUACEPTA,G.CARGOOFDESID,K.OFDESNOM,'
   +' A.HREG, A.AGENBCOID, A.REPRID, A.PVSCOBASO, A.ASOAPENOMDNI, A.ASONCTA, A.PVSLBENNR, A.PVSLFECBE, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASOFECNAC, A.TIPDOCCOD,A.USR_VERI_ACEPTA,A.USUCREEXP,'
   +' A.ASODOCNUM, A.ASODNI, A.ASOFECINV, A.ASOFECFAL, A.OFDESIDORI, A.DISORIEXP, A.USU_ANU, A.FEC_ANU, A.COM_ANU, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, TO_DATE(A.PVSFECEXP) PVSFECEXP,'
   +' A.APENOMSOL, A.DNISOL, A.VINPARSOL, A.FORSOLBEN, A.PVSTIPRET, A.GENPORWEB, A.VERSEDE, A.CONOFIDE, A.COD_ERR_DNI, A.OBS_MEMO_ACTUAL, A.TIPBENEF, NVL(A.CODCAUCES,''XXXX'') CODCAUCES,'
   +' A.DEPORIEXP, A.OFIORIEXP, A.FECRECEXP, A.CODCAREXP, A.DIRSOL, A.EMAILSOL, A.TELEFONOSOL, A.ZIPIDSOL, A.CODCAUREN, A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.ESTTRAEXPVIR,'
   +' TO_DATE(A.FECTRAEXPVIRT) FECTRAEXPVIRT, A.USUTRAEXPVIRT,  A.IDTRAVIRTUAL, F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM,'
   +' B.AUTDESAPO, B.FECAUTDESAPO, A.FEC_VERI_ACEPTA, TRIM(C.PVSESTDES)||CASE WHEN A.PVSESTADO IN (''01'',''05'') AND  A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO,'
   +' G.FECMOD FECACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID,A.OBSERVADO, G.USUREG, TO_CHAR(J.FECHA,''DD/MM/YYYY'') FECHA_HOJ_CARGO, J.FECHA FECHA_CARGO, DECODE(J.FECHA, NULL, 1, 0) ORDEN '
   +' FROM APO201 B, PVS301 A, PVS102 C, TGE186 D, COB201 E, TGE159 F, SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB G, '
   +' CRE_TIPO_CANAL_MAE H, PRE_CARGO_EXPEDIENTE_MOV I,PRE_CARGO_EXPEDIENTE_EST_MOV J,APO110 K '
   +' WHERE '+xBusca
   +' AND A.IDTRAVIRTUAL IS NOT NULL'
   +' AND A.ASOID = B.ASOID And A.PVSESTADO = C.PVSESTDSG AND A.PVSTIPBEN = D.TIPBENEF  AND A.TIPDOCCOD = F.TIPDOCCOD(+)'
   +' AND A.REPRID = E.REPRID(+) And C.PVSDOC = ''E'''
   +' AND A.IDTRAVIRTUAL = G.CODSOL AND  G.TIPOCANALCOD = H.TIPOCANALCOD(+) '       //(+)
   +' AND A.ASOID = I.ASOID(+) AND I.CODCAREXPEST(+) = ''PENDIENTE'' AND  I.CODCAREXP = J.CODCAREXP(+)'
   +' AND G.CARGOOFDESID = K.OFDESID(+) '
   + xOrder;

   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   edtNumreg.Text := inttostr(DM1.cdsExpLiq.RecordCount);
   dbgExpBenVirtual.Selected.Clear;
   dbgExpBenVirtual.Selected.Add('IDTRAVIRTUAL'#9'6'#9'ID~Solicitud'#9#9);
   dbgExpBenVirtual.Selected.Add('TIPOCANALDES'#9'15'#9'Tipo~canal'#9#9);
   dbgExpBenVirtual.Selected.Add('ASODNI'#9'8'#9'DNI'#9#9);
   dbgExpBenVirtual.Selected.Add('ASOAPENOMDNI'#9'40'#9'Apellido(s) y~Nombre(s)'#9#9);
   dbgExpBenVirtual.Selected.Add('FECHA_HOJ_CARGO'#9'10'#9'Fecha ~hoja de cargo'#9#9);
   dbgExpBenVirtual.Selected.Add('FECACEPTA'#9'10'#9'Fecha~aceptación'#9#9);
   dbgExpBenVirtual.Selected.Add('USUACEPTA'#9'10'#9'Usuario~aceptación'#9#9);    //rmz
   dbgExpBenVirtual.Selected.Add('PVSEXPNRO'#9'11'#9'Número de~Expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSFECEXP'#9'10'#9'Fecha creación~expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSLBENNR'#9'10'#9'Número de~liquidación'#9#9);
   dbgExpBenVirtual.Selected.Add('BENEFDES'#9'17'#9'Tipo de~Beneficio'#9#9);
   dbgExpBenVirtual.Selected.Add('ESTADO'#9'22'#9'Estado de~la solicitud'#9#9);
   dbgExpBenVirtual.Selected.Add('USUREG'#9'15'#9'Usu. creación~Solicitud'#9#9);
   dbgExpBenVirtual.Selected.Add('OFDESNOM'#9'15'#9'Oficina~Hoja Cargo'#9#9);  //rmz
   dbgExpBenVirtual.Selected.Add('OBSERVADO'#9'1'#9'Observado'#9#9);  //rmz



   dbgExpBenVirtual.ApplySelected;
   Screen.Cursor := crDefault;
   DM1.xCnd := '';


end;


procedure TFExpedientebeneficio.inicializapresencial;
Var xSql:String;
begin
   rgEstLiq.ItemIndex :=  2;
   pcexpbeneficios.TabIndex := 0;
   rgFiltroExpPresencial.ItemIndex := 0;
   chkObservado.Visible := False;
   chkObservado.Checked := False;   
   dbgExpBenPresencial.Selected.Clear;
   dbgExpBenPresencial.Selected.Add('PVSFECEXP'#9'10'#9'Fecha creación~del expediente'#9#9);
   dbgExpBenPresencial.Selected.Add('PVSEXPNRO'#9'11'#9'Número de~expediente'#9#9);
   dbgExpBenPresencial.Selected.Add('ESTADO'#9'22'#9'Estado del~expediente'#9#9);
   dbgExpBenPresencial.Selected.Add('BENEFDES'#9'20'#9'Tipo de~beneficio'#9#9);
   dbgExpBenPresencial.Selected.Add('ASOID'#9'10'#9'Identificación~del asociado'#9#9);
   dbgExpBenPresencial.Selected.Add('ASOCODMOD'#9'10'#9'Código~modular'#9#9);
   dbgExpBenPresencial.Selected.Add('ASOAPENOMDNI'#9'40'#9'Apellido(s) y~nombre(s)'#9#9);
   dbgExpBenPresencial.Selected.Add('ASODNI'#9'10'#9'Número~de DNI'#9#9);
   dbgExpBenPresencial.Selected.Add('REPRAPENOM'#9'25'#9'Origen del~expediente'#9#9);
   dbgExpBenPresencial.ApplySelected;

   xSql := 'SELECT A.CIAID, A.PVSEXPNRO, A.PVSTIPBEN, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSESTADO, A.PVSCAUSA, A.FORPAGOID, A.BANCOID, A.PVSULTAPO, A.USUARIO, A.FREG, A.HREG, A.AGENBCOID,'
   +' A.REPRID, A.PVSCOBASO, A.ASOAPENOMDNI, A.ASONCTA, A.PVSLBENNR, A.PVSLFECBE, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI,'
   +' A.ASOFECINV, A.ASOFECFAL, A.OFDESIDORI, A.DISORIEXP, A.USU_ANU, A.FEC_ANU, A.COM_ANU, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, TO_DATE(A.PVSFECEXP) PVSFECEXP, A.USUCREEXP, A.APENOMSOL, A.DNISOL,'
   +' A.VINPARSOL, A.FORSOLBEN, A.PVSTIPRET, A.GENPORWEB, A.VERSEDE, A.CONOFIDE, A.COD_ERR_DNI, A.OBS_MEMO_ACTUAL, A.TIPBENEF, NVL(A.CODCAUCES,''XXXX'') CODCAUCES, A.DEPORIEXP, A.OFIORIEXP,'
   +' A.FECRECEXP, A.CODCAREXP, A.DIRSOL, A.EMAILSOL, A.TELEFONOSOL, A.ZIPIDSOL, A.CODCAUREN, A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.ESTTRAEXPVIR, TO_DATE(A.FECTRAEXPVIRT) FECTRAEXPVIRT,'
   +' A.USUTRAEXPVIRT, A.IDTRAVIRTUAL, F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.AUTDESAPO, B.FECAUTDESAPO,'
   +' TRIM(C.PVSESTDES)|| CASE WHEN A.PVSESTADO IN (''01'',''05'') AND  A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO, A.USR_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID,A.OBSERVADO '
   +' FROM APO201 B, PVS301 A, PVS102 C, TGE186 D, COB201 E, TGE159 F'
   +' WHERE  A.ASOID = '''' AND A.IDTRAVIRTUAL IS NULL'
   +' AND A.ASOID = B.ASOID And A.PVSESTADO = C.PVSESTDSG AND A.PVSTIPBEN = D.TIPBENEF'
   +' AND A.TIPDOCCOD = F.TIPDOCCOD(+) AND A.REPRID = E.REPRID(+) And C.PVSDOC = ''E''  ORDER BY A.FREG DESC';
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   rgFiltroExpPresencial.ItemIndex := 0;
   mebusca.Width := 300;
   mebusca.SetFocus;

 // HPC_202501_PRE: Se añade esquema DB2ADMIN a la tabla CRE_TIPO_CANAL_MAE
 xSql:='Select rownum linea, tipocanalcod,tipocanaldes from DB2ADMIN.CRE_TIPO_CANAL_MAE A where EXISTS(SELECT X.TIPOCANALCOD FROM  SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB X WHERE X.TIPOCANALCOD = A.TIPOCANALCOD)';
 DM1.cdsMotivo.Close;
 DM1.cdsMotivo.DataRequest(xSql);
 DM1.cdsMotivo.Open;
  DBLTipoCanal.LookupTable := DM1.CdsMotivo;
  DBLTipoCanal.LookupField := 'tipocanaldes';
 DM1.cdsMotivo.Insert;
 DM1.cdsMotivo.Fieldbyname('linea').AsInteger:=0;
 DM1.cdsMotivo.Fieldbyname('tipocanalcod').AsString:='0';
 DM1.cdsMotivo.Fieldbyname('tipocanaldes').AsString:='TODOS';


// xsql:='SELECT rownum linea,USERID,USERNOM FROM USERTABLE WHERE AREA IN (''PRE'',''ASO'') ';

 xsql:='SELECT rownum linea,ID_USUARIO USERID, NOMBRE_COMPLETO USERNOM FROM SEGURIDAD.M_USUARIO A '
 +' WHERE EXISTS( SELECT X.USUREG FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB X WHERE X.USUREG = A.ID_USUARIO)  '
 +' ORDER BY NOMBRE_COMPLETO   ';

 DM1.cdsUser.Close;
 DM1.cdsUser.DataRequest(XSQL);
 DM1.cdsUser.Open;
 DBLUsuSolGesCanal.LookupTable := DM1.cdsUser;
 DBLUsuSolGesCanal.LookupField := 'USERID';
  DM1.cdsUser.Insert;
 DM1.cdsUser.Fieldbyname('linea').AsInteger:=0;
 DM1.cdsUser.Fieldbyname('USERID').AsString:='TODOS';
 DM1.cdsUser.Fieldbyname('USERNOM').AsString:='TODOS';

 xsql:='SELECT rownum linea,ID_USUARIO USERID, NOMBRE_COMPLETO USERNOM FROM SEGURIDAD.M_USUARIO A   '
  +' WHERE EXISTS( SELECT X.USUACEPTA FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB X WHERE X.USUACEPTA = A.ID_USUARIO)  '
 +' ORDER BY NOMBRE_COMPLETO';
 DM1.cdsUbigeo.Close;
 DM1.cdsUbigeo.DataRequest(XSQL);
 DM1.cdsUbigeo.Open;
 DBLUsuCreExp.LookupTable := DM1.cdsUbigeo;
 DBLUsuCreExp.LookupField := 'USERID';
 DM1.cdsUbigeo.Insert;
 DM1.cdsUbigeo.Fieldbyname('linea').AsInteger:=0;
 DM1.cdsUbigeo.Fieldbyname('USERID').AsString:='TODOS';
 DM1.cdsUbigeo.Fieldbyname('USERNOM').AsString:='TODOS';
end;

procedure TFExpedientebeneficio.inicializavirtual;
Var xSql:String;
begin
   rgEstLiq.ItemIndex := 0;
   xSql := 'SELECT A.CIAID, A.PVSEXPNRO, A.PVSTIPBEN, A.ASOID, A.ASOCODMOD, A.ASOCODAUX, A.PVSESTADO, A.PVSCAUSA, A.FORPAGOID, A.BANCOID, A.PVSULTAPO, A.USUARIO, A.FREG, A.HREG, A.AGENBCOID,'
   +' A.REPRID, A.PVSCOBASO, A.ASOAPENOMDNI, A.ASONCTA, A.PVSLBENNR, A.PVSLFECBE, A.ASORESNOM, A.ASOFRESNOM, A.ASORESCESE, A.ASOFRESCESE, A.ASOFECNAC, A.TIPDOCCOD, A.ASODOCNUM, A.ASODNI, A.ASOFECINV,'
   +' A.ASOFECFAL, A.OFDESIDORI, A.DISORIEXP, A.USU_ANU, A.FEC_ANU, A.COM_ANU, A.CODOTRDOCIDE, A.NUMOTRDOCIDE, TO_DATE(A.PVSFECEXP) PVSFECEXP, A.USUCREEXP, A.APENOMSOL, A.DNISOL, A.VINPARSOL,'
   +' A.FORSOLBEN, A.PVSTIPRET, A.GENPORWEB, A.VERSEDE, A.CONOFIDE, A.COD_ERR_DNI, A.OBS_MEMO_ACTUAL, A.TIPBENEF, NVL(A.CODCAUCES,''XXXX'') CODCAUCES, A.DEPORIEXP, A.OFIORIEXP, A.FECRECEXP, A.CODCAREXP,'
   +' A.DIRSOL, A.EMAILSOL, A.TELEFONOSOL, A.ZIPIDSOL, A.CODCAUREN, A.CAURENOTR, A.CTAAHOCCI, A.CTAAHO_BCP, A.ESTTRAEXPVIR, TO_DATE(A.FECTRAEXPVIRT) FECTRAEXPVIRT, A.USUTRAEXPVIRT, A.IDTRAVIRTUAL,'
   +' F.TIPDOCDES, D.BENEFDES, C.PVSESTDES, DECODE(E.REPRAPENOM, NULL, ''SEDE CENTRAL'', E.REPRAPENOM) REPRAPENOM, B.AUTDESAPO, B.FECAUTDESAPO,'
   +' TRIM(C.PVSESTDES)|| CASE WHEN A.PVSESTADO IN (''01'',''05'') AND  A.USR_VERI_ACEPTA IS NOT NULL THEN ''/ACEPTADO'' ELSE NULL END ESTADO, A.USR_VERI_ACEPTA, A.USR_VALI_LIQUID, A.FEC_VALI_LIQUID,A.OBSERVADO '
   +' FROM APO201 B, PVS301 A, PVS102 C, TGE186 D, COB201 E, TGE159 F'
   +' WHERE A.ASOID IS NULL'
   +' AND A.IDTRAVIRTUAL IS NOT NULL'
   +' AND A.ASOID = B.ASOID And A.PVSESTADO = C.PVSESTDSG AND A.PVSTIPBEN = D.TIPBENEF  AND A.TIPDOCCOD = F.TIPDOCCOD(+)'
   +' AND A.REPRID = E.REPRID(+) And C.PVSDOC = ''E'' ORDER BY A.IDTRAVIRTUAL DESC';
   DM1.cdsExpLiq.Close;
   DM1.cdsExpLiq.DataRequest(xSql);
   DM1.cdsExpLiq.Open;
   dbgExpBenVirtual.Selected.Add('IDTRAVIRTUAL'#9'6'#9'ID~Solicitud'#9#9);
   dbgExpBenVirtual.Selected.Add('TIPOCANALDES'#9'15'#9'Tipo~canal'#9#9);
   dbgExpBenVirtual.Selected.Add('ASODNI'#9'8'#9'DNI'#9#9);
   dbgExpBenVirtual.Selected.Add('ASOAPENOMDNI'#9'40'#9'Apellido(s) y~Nombre(s)'#9#9);
   dbgExpBenVirtual.Selected.Add('FECTRAEXPVIRT'#9'10'#9'Fecha de~solicitud'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSEXPNRO'#9'11'#9'Número de~Expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('PVSFECEXP'#9'10'#9'Fecha creación~expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('BENEFDES'#9'17'#9'Tipo de~Beneficio'#9#9);
   dbgExpBenVirtual.Selected.Add('ESTADO'#9'22'#9'Estado de~la solicitud'#9#9);
   dbgExpBenVirtual.Selected.Add('REPRAPENOM'#9'15'#9'Origen del~Expediente'#9#9);
   dbgExpBenVirtual.Selected.Add('USUCREEXP'#9'15'#9'Usu. crea ~Expediente'#9#9);

   dbgExpBenVirtual.ApplySelected;
   DM1.xCnd := '';
end;

procedure TFExpedientebeneficio.actualizaseguimiento;
Var xcodseg, xSql:String;
begin
   If Trim(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString) = '' Then
   Begin
      // REGISTRADO
      xSql := 'SELECT ASOID FROM PVSSEGEXPDET WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
      +' AND NUMEXP = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+' AND CODESTEXP = ''01'' AND CODSITEXP = ''01''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount = 0 Then
      Begin
         xcodseg := DM1.CodigoSeguimiento(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
         +', ''01'', ''01'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL,'+QuotedStr(xcodseg)+'); End;';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;
      // VERIFICADO
      xSql := 'SELECT ASOID FROM PVSSEGEXPDET WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
      +' AND NUMEXP = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+' AND CODESTEXP = ''02'' AND CODSITEXP = ''01''';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount = 0 Then
      Begin
         xcodseg := DM1.CodigoSeguimiento(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
         xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
         +', ''02'', ''01'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+', NULL, '+QuotedStr(xcodseg)+'); End;';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;
   End;
end;

procedure TFExpedientebeneficio.rgestadopreClick(Sender: TObject);
begin
  mebusca.Text := '';
  mebusca.Visible := False;
  rgFiltroExpPresencial.ItemIndex := -1;
  limpiagrid;
end;

procedure TFExpedientebeneficio.limpiagrid;
begin
   chkObservado.Visible := False;
   chkObservado.Checked := False;
   If rgEstLiq.ItemIndex = 0 Then chkObservado.Visible := True;
   If DM1.cdsExpLiq.Active = True Then
      DM1.cdsExpLiq.Close;

end;

procedure TFExpedientebeneficio.rgEstLiqClick(Sender: TObject);
begin
  limpiagrid;
end;

procedure TFExpedientebeneficio.rgTipBenClick(Sender: TObject);
begin
  limpiagrid;
end;

procedure TFExpedientebeneficio.dbdtpinicialChange(Sender: TObject);
begin
  limpiagrid;
end;

procedure TFExpedientebeneficio.dbdtpfinalChange(Sender: TObject);
begin
  limpiagrid;
end;

procedure TFExpedientebeneficio.dbgExpBenVirtualCalcCellColors(
  Sender: TObject; Field: TField; State: TGridDrawState;
  Highlight: Boolean; AFont: TFont; ABrush: TBrush);
begin
   if DM1.cdsExpLiq.FieldDefs.IndexOf('OBSERVADO') > 0 then
     If (DM1.cdsExpLiq.FieldByName('OBSERVADO').AsString = 'S') Then
     Begin
        AFont.Color  := clRED;
     End;
end;

procedure TFExpedientebeneficio.btndesbloquear01Click(Sender: TObject);
var xSQL:String;
begin
   try
      xSQL:='SELECT USU_BLOQUEA FROM DB2ADMIN.PVS301 WHERE ASOID ='+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO='+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If (DM1.cdsQry.RecordCount > 0) Then
      begin
        If DM1.cdsQry.FieldByName('USU_BLOQUEA').AsString='' Then
        Begin
           MessageDlg('Registro ya se encuentra liberado', mtInformation, [mbOk], 0);
           exit;
        End;
        If MessageDlg('¿Está seguro de desbloquear el registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
        Begin
          If DM1.cdsExpLiq.RecordCount > 0 Then
          Begin
             xSQL:='UPDATE DB2ADMIN.PVS301 SET USU_BLOQUEA = NULL WHERE ASOID ='+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO='+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
             DM1.DCOM1.AppServer.EjecutaSQL(xSql);
             MessageDlg('Registro liberado', mtInformation, [mbOk], 0);
          End;
        End;
      End;
   except
      on E: Exception do
      begin
         MessageDlg('Error al liberar el registro:'+e.Message, mtError,[mbOk],0);
      end;
   end;
end;

End.
