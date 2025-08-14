// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FvisLiqAntiguas
// Fecha de Creación : 30/05/2022
// Autor : Sistemas
// Objetivo : Mostrar liquidaciones antiguas desde 1991 hasta el 2003
// Actualizaciones
// PRE_202208_HPC : Se modifica Qry. Se añade mostrar descripción de banco, fecha de nombramiento,
//                  datos del designatario, ciudad de giro.
// PRE_202211_HPC : Se modifica condición en Qry para que tome a los registros sin código de USE.
unit PRE307;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, Mask, ExtCtrls, DB;

type
  TFvisLiqAntiguas = class(TForm)
    rgBusx: TRadioGroup;
    dbgReporte: TwwDBGrid;
    btnDetalle: TBitBtn;
    BitBtn4: TBitBtn;
    gbBuscarx: TGroupBox;
    meBuscar: TMaskEdit;
    btnBuscar: TBitBtn;
    procedure btnBuscarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rgAnosClick(Sender: TObject);
    procedure rgBusxClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure btnDetalleClick(Sender: TObject);
    procedure dbgReporteDblClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
     procedure ActTitulo;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FvisLiqAntiguas: TFvisLiqAntiguas;

implementation

uses PREDM, PRE308;

{$R *.dfm}

procedure TFvisLiqAntiguas.ActTitulo;
begin
   gbBuscarx.Caption := '';
   meBuscar.Text := '';
   If rgBusx.ItemIndex = 0 Then
   Begin
      gbBuscarx.Caption := gbBuscarx.Caption + ' Código modular ';
      meBuscar.Width := 80;
      meBuscar.MaxLength := 10;
      meBuscar.SetFocus;

   End;
   If rgBusx.ItemIndex = 1 Then
   Begin
      gbBuscarx.Caption := gbBuscarx.Caption + ' Lib. Ele. o DNI ';
      meBuscar.Width := 60;
      meBuscar.MaxLength := 8;
      meBuscar.SetFocus;
   End;
   If rgBusx.ItemIndex = 2 Then
   Begin
      gbBuscarx.Caption := gbBuscarx.Caption + ' Apellidos y nombres ';
      meBuscar.MaxLength := 42;
      meBuscar.Width := 240;
      meBuscar.SetFocus;
   End;
end;


procedure TFvisLiqAntiguas.btnBuscarClick(Sender: TObject);
Var xSql, xWhere: String;
begin
   If rgBusx.ItemIndex = 0 Then
      xWhere := ' A.COD_MOD LIKE '+QuotedStr(Trim(meBuscar.Text)+'%');
   If rgBusx.ItemIndex = 1 Then
      xWhere := ' A.LIB_ELE LIKE '+QuotedStr(Trim(meBuscar.Text)+'%');
   If rgBusx.ItemIndex = 2 Then
      xWhere := ' A.NOM_GEN LIKE '+QuotedStr(Trim(meBuscar.Text)+'%');
   DM1.cdsLiquidacionesAntiguas.EmptyDataSet;
   xSql := 'SELECT A.COD_MOD, A.NRO_VEZ, A.COD_USE, C.DES_SUB, A.ANO_EXP, A.COD_BEN, A.NUM_EXP, A.NOM_GEN, A.LIB_ELE, A.FEC_EXP, A.DOC_001,'
   +' A.DOC_002, A.DOC_003, A.DOC_004, A.DOC_005, A.IMP_BEN, A.IMP_PAG, A.ANULADO, A.MEN_ANU, A.FEC_NOM, A.FEC_CAL, A.CIU_GIR, A.DESIGNA,'
   +' CASE WHEN COD_BCO = ''01'' THEN  ''BCO DE COMERCIO'' WHEN COD_BCO = ''02'' THEN ''BCO DE CREDITO'' WHEN COD_BCO = ''03'' THEN  ''BCO DE LA NACION'' WHEN COD_BCO = ''04'' THEN  ''BCO FINANCIERO'''
   +' WHEN COD_BCO = ''05'' THEN  ''FONDO FIJO-MIRAFLORES'' WHEN COD_BCO = ''06'' THEN  ''CONTINENTAL'' END BANCO,'
   +' CASE WHEN COD_BEN = ''01'' THEN  ''RETIRO'' WHEN COD_BEN = ''02'' THEN ''INVALIDEZ'' WHEN COD_BEN = ''03'' THEN  ''SEPELIO'' WHEN COD_BEN = ''04'' THEN  ''CAPITAL DE DEUDOS'' WHEN COD_BEN = ''05'' THEN  ''FALLECIMIENTO'' END BENEFDES'
   +' FROM MCABBEN0_1991 A, PRE_1999_TABLT01 C'
   +' WHERE '+xWhere
   +' AND A.COD_USE = C.COD_SUB(+) AND C.COD_TBL(+) = ''007''';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   While Not DM1.cdsReporte.Eof Do
   Begin
      DM1.cdsLiquidacionesAntiguas.Insert;
      DM1.cdsLiquidacionesAntiguas.FieldByName('ANO_EXP').AsString := DM1.cdsReporte.FieldByName('ANO_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NUM_EXP').AsString := DM1.cdsReporte.FieldByName('NUM_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_EXP').AsString := DM1.cdsReporte.FieldByName('FEC_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_BEN').AsString := DM1.cdsReporte.FieldByName('COD_BEN').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('BENEFDES').AsString := DM1.cdsReporte.FieldByName('BENEFDES').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_MOD').AsString := DM1.cdsReporte.FieldByName('COD_MOD').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NRO_VEZ').AsString := DM1.cdsReporte.FieldByName('NRO_VEZ').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('LIB_ELE').AsString := DM1.cdsReporte.FieldByName('LIB_ELE').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NOM_GEN').AsString := DM1.cdsReporte.FieldByName('NOM_GEN').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_USE').AsString := DM1.cdsReporte.FieldByName('COD_USE').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DES_SUB').AsString := DM1.cdsReporte.FieldByName('DES_SUB').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_001').AsString := DM1.cdsReporte.FieldByName('DOC_001').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_002').AsString := DM1.cdsReporte.FieldByName('DOC_002').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_003').AsString := DM1.cdsReporte.FieldByName('DOC_003').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_004').AsString := DM1.cdsReporte.FieldByName('DOC_004').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_005').AsString := DM1.cdsReporte.FieldByName('DOC_005').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_BEN').AsFloat := DM1.cdsReporte.FieldByName('IMP_BEN').AsFloat;
      DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_PAG').AsFloat := DM1.cdsReporte.FieldByName('IMP_PAG').AsFloat;
      DM1.cdsLiquidacionesAntiguas.FieldByName('ANULADO').AsString := DM1.cdsReporte.FieldByName('ANULADO').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('MEN_ANU').AsString := DM1.cdsReporte.FieldByName('MEN_ANU').AsString;
      If Trim(DM1.cdsReporte.FieldByName('FEC_NOM').AsString) <> '' Then
         DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_NOM').AsDateTime := DM1.cdsReporte.FieldByName('FEC_NOM').AsDateTime;
      If Trim(DM1.cdsReporte.FieldByName('FEC_CAL').AsString) <> '' Then
         DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_CAL').AsDateTime := DM1.cdsReporte.FieldByName('FEC_CAL').AsDateTime;
      DM1.cdsLiquidacionesAntiguas.FieldByName('CIU_GIR').AsString := DM1.cdsReporte.FieldByName('CIU_GIR').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DESIGNA').AsString := DM1.cdsReporte.FieldByName('DESIGNA').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('BANCO').AsString := DM1.cdsReporte.FieldByName('BANCO').AsString;
      DM1.cdsLiquidacionesAntiguas.Post;
      DM1.cdsReporte.Next;
   End;
   xSql := 'SELECT CASE WHEN A.TIP_PAG = ''04'' THEN ''LIBRETA DE AHORRO'' WHEN A.TIP_PAG = ''03'' THEN ''CHEQUE'''
   +' WHEN A.TIP_PAG = ''02'' THEN ''GIRO BANCARIO'' WHEN A.TIP_PAG = ''01'' THEN ''TELEAHORRO'' END TIPO_PAGO,'
   +' A.COD_MOD, A.NRO_VEZ, A.COD_USE, C.DES_SUB, A.ANO ANO_EXP, A.COD_BEN, B.BENEFDES, A.NUM_EXP, A.NOM_GEN, A.LIB_ELE, A.FEC_EXP,'
   +' A.DOC_001, A.DOC_002, A.DOC_003, A.DOC_004, A.OBSERVA DOC_005, A.BENEFIC IMP_BEN, A.MON_PAG IMP_PAG, A.ANULADO,'
   +' A.MOT_ANU1||'' ''||A.MOT_ANU2 MEN_ANU, A.FEC_NOM, A.FEC_CAL, A.CIU_GIR, CASE WHEN A.DESIGNA IS NULL THEN A.NOM_GEN ELSE A.DESIGNA END DESIGNA,'
   +' CASE WHEN COD_BCO = ''01'' THEN  ''BCO DE COMERCIO'' WHEN COD_BCO = ''01'' THEN  ''BCO DE COMERCIO'''
   +' WHEN COD_BCO = ''02'' THEN  ''BCO DE CREDITO'' WHEN COD_BCO = ''03'' THEN  ''BCO DE LA NACION'' WHEN COD_BCO = ''04'' THEN  ''BCO FINANCIERO'''
   +' WHEN COD_BCO = ''05'' THEN  ''FONDO FIJO-MIRAFLORES'' WHEN COD_BCO = ''06'' THEN  ''CONTINENTAL'' END BANCO'
   +' FROM MCABBEN0_2000 A, TGE186 B, PRE_1999_TABLT01 C'
   +' WHERE '+xWhere
   +' AND A.COD_BEN = B.TIPBENEF AND A.COD_USE = C.COD_SUB(+) AND C.COD_TBL(+) = ''007''';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   While Not DM1.cdsReporte.Eof Do
   Begin
      DM1.cdsLiquidacionesAntiguas.Insert;
      DM1.cdsLiquidacionesAntiguas.FieldByName('ANO_EXP').AsString := DM1.cdsReporte.FieldByName('ANO_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NUM_EXP').AsString := DM1.cdsReporte.FieldByName('NUM_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_EXP').AsString := DM1.cdsReporte.FieldByName('FEC_EXP').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_BEN').AsString := DM1.cdsReporte.FieldByName('COD_BEN').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('BENEFDES').AsString := DM1.cdsReporte.FieldByName('BENEFDES').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_MOD').AsString := DM1.cdsReporte.FieldByName('COD_MOD').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NRO_VEZ').AsString := DM1.cdsReporte.FieldByName('NRO_VEZ').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('LIB_ELE').AsString := DM1.cdsReporte.FieldByName('LIB_ELE').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('NOM_GEN').AsString := DM1.cdsReporte.FieldByName('NOM_GEN').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('COD_USE').AsString := DM1.cdsReporte.FieldByName('COD_USE').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DES_SUB').AsString := DM1.cdsReporte.FieldByName('DES_SUB').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_001').AsString := DM1.cdsReporte.FieldByName('DOC_001').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_002').AsString := DM1.cdsReporte.FieldByName('DOC_002').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_003').AsString := DM1.cdsReporte.FieldByName('DOC_003').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_004').AsString := DM1.cdsReporte.FieldByName('DOC_004').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DOC_005').AsString := DM1.cdsReporte.FieldByName('DOC_005').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_BEN').AsFloat := DM1.cdsReporte.FieldByName('IMP_BEN').AsFloat;
      DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_PAG').AsFloat := DM1.cdsReporte.FieldByName('IMP_PAG').AsFloat;
      DM1.cdsLiquidacionesAntiguas.FieldByName('ANULADO').AsString := DM1.cdsReporte.FieldByName('ANULADO').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('MEN_ANU').AsString := DM1.cdsReporte.FieldByName('MEN_ANU').AsString;
      If Trim(DM1.cdsReporte.FieldByName('FEC_NOM').AsString) <> '' Then
         DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_NOM').AsDateTime := DM1.cdsReporte.FieldByName('FEC_NOM').AsDateTime;
      If Trim(DM1.cdsReporte.FieldByName('FEC_CAL').AsString) <> '' Then
         DM1.cdsLiquidacionesAntiguas.FieldByName('FEC_CAL').AsDateTime := DM1.cdsReporte.FieldByName('FEC_CAL').AsDateTime;
      DM1.cdsLiquidacionesAntiguas.FieldByName('CIU_GIR').AsString := DM1.cdsReporte.FieldByName('CIU_GIR').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('DESIGNA').AsString := DM1.cdsReporte.FieldByName('DESIGNA').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('BANCO').AsString := DM1.cdsReporte.FieldByName('BANCO').AsString;
      DM1.cdsLiquidacionesAntiguas.FieldByName('TIPO_PAGO').AsString := DM1.cdsReporte.FieldByName('TIPO_PAGO').AsString;
      DM1.cdsLiquidacionesAntiguas.Post;
      DM1.cdsReporte.Next;
   End;
   TNumericField(DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_BEN')).DisplayFormat := '##,##0.00';
   TNumericField(DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_PAG')).DisplayFormat := '##,##0.00';

end;

procedure TFvisLiqAntiguas.FormActivate(Sender: TObject);
begin
   If DM1.cdsReporte.Active Then DM1.cdsReporte.Close;
   rgBusx.ItemIndex := 0;
   ActTitulo;
end;

procedure TFvisLiqAntiguas.rgAnosClick(Sender: TObject);
begin
   ActTitulo;
end;

procedure TFvisLiqAntiguas.rgBusxClick(Sender: TObject);
begin
   ActTitulo;
   meBuscar.SetFocus;
end;

procedure TFvisLiqAntiguas.BitBtn4Click(Sender: TObject);
begin
   Close;
end;

procedure TFvisLiqAntiguas.btnDetalleClick(Sender: TObject);
begin
   Try
      FdetalleLiquidacion := TFdetalleLiquidacion.Create(self);
      FdetalleLiquidacion.Showmodal;
   Finally
      FdetalleLiquidacion.Free;
   End;
end;

procedure TFvisLiqAntiguas.dbgReporteDblClick(Sender: TObject);
begin
   btnDetalle.OnClick(btnDetalle);
end;

procedure TFvisLiqAntiguas.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

end.
