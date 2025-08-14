// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : TFmancardes
// Fecha de Creación : 08/08/2011
// Autor : Sistemas
// Objetivo : Mantenimiento de carta de designatario.
// Actualizaciones  :
// HPC_201304_PRE   : Anulación de carta de designatario.
// SPP_201305_PRE   : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201305_PRE   : Se añade boton para llamar a la forma que imprime cartas de designación.
// SPP_201306_PRE   : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201602_PRE : APERTURA DE CARTA DE BENEFICIARIO
// HPC_201609_PRE  : Se modifica la lectura de datos en la tabla de Carta de Designación.
//                   Solo se leee los que tienen con estado "02 = Activos".
// HPC_201709_PRE  : Se actualizan las busquedas por Apellidos y nombres, codigo modular y DNI
// PRE_202106_PRE  : Se adiciona condición de tipo de Canal
// HPC_202201_PRE  : Se adiciona la variable xCanal='N' cuando TIPOCANEL es nulo
unit PRE259;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
//Inicio PRE_202106_HPC
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, Mask, ExtCtrls,DB;
//Fin PRE_202106_HPC

type
  TFmancardes = class(TForm)
    dbgcardes: TwwDBGrid;
    GroupBox1: TGroupBox;
    rgbusca: TRadioGroup;
    mebusca: TMaskEdit;
    btnBuscar: TBitBtn;
    wwDBGrid1IButton: TwwIButton;
    btncerrar: TBitBtn;
    btnanular: TBitBtn; // SPP_201305_PRE
//Inicio PRE_202106_HPC
    btnimprimir: TBitBtn;
    SpeedButton1: TSpeedButton; // SPP_201306_PRE
//Fin PRE_202106_HPC
    procedure btncerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure rgbuscaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure wwDBGrid1IButtonClick(Sender: TObject);
    procedure dbgcardesDblClick(Sender: TObject);
    procedure btnanularClick(Sender: TObject); // SPP_201305_PRE
//Inicio PRE_202106_HPC
    procedure btnimprimirClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure dbgcardesCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush); // SPP_201306_PRE
//Fin PRE_202106_HPC
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fmancardes: TFmancardes;

implementation

uses PREDM, PRE263, PRE264, PRE214, PRE289;  // SPP_201306_PRE Se añade fuente para la impresión de carta de designatario

{$R *.dfm}

procedure TFmancardes.btncerrarClick(Sender: TObject);
begin
  Fmancardes.Close;
end;

procedure TFmancardes.FormActivate(Sender: TObject);
Var xSql:String;
begin
//Inicio PRE_202106_HPC
  xSql := 'SELECT A.ASOID, A.DSGNRO, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, DSGOBS,TIPOCANAL,CODCARBEN FROM PVS302 A, PVS102 B'
//Fin PRE_202106_HPC
  +' WHERE A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C'' AND ASOID = ''''';

// xSql := 'SELECT A.ASOID, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, DSGOBS FROM PVS302 A, PVS102 B'
// +' WHERE A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C'' AND ASOID = ''''';
  DM1.cdsMaestCartas.Close;
  DM1.cdsMaestCartas.DataRequest(xSql);
  DM1.cdsMaestCartas.Open;
  dbgcardes.Selected.Clear;
//Inicio PRE_202106_HPC
  dbgcardes.Selected.Add('DSGNRO'#9'11'#9'Número de~la carta'#9#9);
  dbgcardes.Selected.Add('CODCARBEN'#9'8'#9'Número~carta Web'#9#9);
//Fin PRE_202106_HPC
  dbgcardes.Selected.Add('DSGFREC'#9'10'#9'Fecha de~Recepción'#9#9);
  dbgcardes.Selected.Add('ASOID'#9'10'#9'Identificación~del asociado'#9#9);
  dbgcardes.Selected.Add('ASOCODMOD'#9'10'#9'Código~Modular'#9#9);
  dbgcardes.Selected.Add('ASODNI'#10'8'#9'DNI del~asociado'#9#9);
  dbgcardes.Selected.Add('ASOAPENOMDNI'#9'40'#9'Apellidos y~Nombre(s)'#9#9);
  dbgcardes.Selected.Add('PVSESTDES'#9'10'#9'Estado de la~carta'#9#9);
//Inicio PRE_202106_HPC
  dbgcardes.Selected.Add('TIPOCANALDES'#9'20'#9'Tipo Canal'#9#9);
  dbgcardes.Selected.Add('USUARIO'#9'15'#9'Usuario de~Registro'#9#9);
  dbgcardes.Selected.Add('FREG'#9'15'#9'Fecha de~Registro'#9#9);
  dbgcardes.Selected.Add('DSGOBS'#9'50'#9'Observaciones de la Carta'#9#9);
//Fin PRE_202106_HPC
  dbgcardes.ApplySelected;
  rgbusca.ItemIndex := 0;
  mebusca.SetFocus;
end;

// Inicio: HPC_201709_PRE
// Se actualizan las busquedas por codigo modular, apellidos y nombres, DNI
procedure TFmancardes.btnBuscarClick(Sender: TObject);
Var xSql:String;
begin
//Inicio PRE_202106_HPC
  If rgbusca.ItemIndex = 0 Then
    xSql := 'SELECT DSGFAPER, USUAPE, PVSLBENNR, A.DSGESTAD, A.ASOID, A.DSGNRO, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, A.PVSLBENNR, A.DSGOBS,'
           +' A.TIPOCANAL,C.TIPOCANALDES,A.DEPORICARDES,A.OFIORICARDES,A.CODCARBEN,D.CODSOL'
           +' FROM DB2ADMIN.PVS302 A, DB2ADMIN.PVS102 B, DB2ADMIN.CRE_TIPO_CANAL_MAE C,DB2ADMIN.SIO_CARTA_BEN_MOV D'
           +' WHERE A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C'' AND A.ASOAPENOMDNI LIKE '+QuotedStr(Trim(mebusca.Text)+'%')
           +' AND A.TIPOCANAL =C.TIPOCANALCOD(+)'
           +' AND A.CODCARBEN = D.CODCARBEN(+)'
  Else If rgbusca.ItemIndex = 1 Then
    xSql := 'SELECT DSGFAPER, USUAPE, PVSLBENNR, A.DSGESTAD, A.ASOID, A.DSGNRO, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, A.PVSLBENNR, A.DSGOBS,'
           +' A.TIPOCANAL,C.TIPOCANALDES,A.DEPORICARDES,A.OFIORICARDES,A.CODCARBEN,D.CODSOL'
           +' FROM DB2ADMIN.PVS302 A, DB2ADMIN.PVS102 B, DB2ADMIN.CRE_TIPO_CANAL_MAE C, DB2ADMIN.SIO_CARTA_BEN_MOV D'
           +' WHERE A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C'' AND A.ASOCODMOD = '+QuotedStr(Trim(mebusca.Text))
           +' AND A.TIPOCANAL =C.TIPOCANALCOD(+)'
           +' AND A.CODCARBEN = D.CODCARBEN(+)'
  Else If rgbusca.ItemIndex = 2 Then
    xSql := 'SELECT DSGFAPER, USUAPE, PVSLBENNR, A.DSGESTAD, A.ASOID, A.DSGNRO, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, A.PVSLBENNR, A.DSGOBS,'
           +' A.TIPOCANAL,C.TIPOCANALDES,A.DEPORICARDES,A.OFIORICARDES,A.CODCARBEN,D.CODSOL'
           +' FROM DB2ADMIN.PVS302 A, DB2ADMIN.PVS102 B, DB2ADMIN.CRE_TIPO_CANAL_MAE C, DB2ADMIN.SIO_CARTA_BEN_MOV D'
           +' WHERE A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C'' AND A.ASODNI = '+QuotedStr(Trim(mebusca.Text))
           +' AND A.TIPOCANAL =C.TIPOCANALCOD(+)'
           +' AND A.CODCARBEN = D.CODCARBEN(+)';
//Fin PRE_202106_HPC
  DM1.cdsMaestCartas.Close;
  DM1.cdsMaestCartas.DataRequest(xSql);
  DM1.cdsMaestCartas.Open;
end;

procedure TFmancardes.rgbuscaClick(Sender: TObject);
begin
  If rgbusca.ItemIndex = 0 Then
  Begin
    mebusca.Width := 300;
    mebusca.MaxLength := 40;
  End
  Else If rgbusca.ItemIndex = 1 Then
  Begin
   mebusca.Width := 100;
   mebusca.MaxLength := 10;
  End
  Else If rgbusca.ItemIndex = 2 Then
  Begin
   mebusca.Width := 80;
   mebusca.MaxLength := 8;
  End;
  mebusca.SetFocus;
  mebusca.Text := '';
end;

procedure TFmancardes.FormKeyPress(Sender: TObject; var Key: Char);
begin
If Key = #13 Then
    begin
     Key := #0;
     Perform(CM_DIALOGKEY, VK_TAB, 0);
    end;
end;

procedure TFmancardes.wwDBGrid1IButtonClick(Sender: TObject);
begin
  DM1.xSgr := 'N';
  Try
    Fnuecardes := TFnuecardes.create(Self);
    Fnuecardes.ShowModal;
  Finally
    Fnuecardes.Free;
  end;
end;

procedure TFmancardes.dbgcardesDblClick(Sender: TObject);
Var xSql:String;
begin
  If Trim(DM1.cdsMaestCartas.FieldByName('PVSESTDES').AsString) = 'ANULADA' Then
  Begin
    MessageDlg('Carta de beneficiario ANULADA', mtInformation, [mbOk], 0);
    Exit;
  End;
  {
  xSql := 'SELECT * FROM APO201 WHERE ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString);
  DM1.cdsAsociado.Close;
  DM1.cdsAsociado.DataRequest(xSql);
  DM1.cdsAsociado.Open;
  }
  DM1.Carga_cdsAsociado(DM1.cdsMaestCartas.FieldByName('ASOID').AsString);
  If DM1.cdsMaestCartas.RecordCount = 0 Then
  Begin
    MessageDlg('No se ha seleccionado ningun asociado', mtInformation, [mbOk], 0);
    Exit;
  End;
  If Length(TRIM(DM1.cdsMaestCartas.FieldByName('TIPOCANAL').AsString))=0 Then
  Begin
    DM1.xCanal := 'N';
    If DM1.FG_PORLIQUIDAR(DM1.cdsMaestCartas.FieldByName('ASOID').AsString) = 'N' Then
    Begin
       MessageDlg('Tiene que ser un asociado cesante para que pueda abrir carta de designatarios', mtInformation, [mbOk], 0);
       Exit;
    End;
    DM1.xFlg := 'N';
    Try
       Fapecardes := TFapecardes.create(Self);
       Fapecardes.ShowModal;
    Finally
       Fapecardes.Free;
    end;
    If DM1.xFlg = 'S' Then
    Begin
       xSql := 'SELECT A.DSGESTAD, A.ASOID, A.DSGNRO, A.ASOCODMOD, A.DSGFREC, A.ASOAPENOMDNI, B.PVSESTDES, A.USUARIO, A.FREG, A.ASODNI, A.PVSLBENNR, A.DSGOBS,A.TIPOCANAL'
       +' FROM DB2ADMIN.PVS302 A, DB2ADMIN.PVS102 B'
       +' WHERE A.DSGESTAD = B.PVSESTDSG AND B.PVSDOC = ''C'''
       +' AND A.ASOID = '+QuotedStr(DM1.cdsMaestCartas.FieldByName('ASOID').AsString);
       DM1.cdsMaestCartas.Close;
       DM1.cdsMaestCartas.DataRequest(xSql);
       DM1.cdsMaestCartas.Open;
       dbgcardes.Refresh;
    End;
    End
    Else
    Begin
       Try
          DM1.xCanal := 'S';
          Fapecardes := TFapecardes.create(Self);
          Fapecardes.ShowModal;
       Finally
          Fapecardes.Free;
       end;
    End;
End;

// Inicio: SPP_201305_PRE
procedure TFmancardes.btnanularClick(Sender: TObject);
begin
//Inicio PRE_202106_HPC
   If Trim(DM1.cdsMaestCartas.FieldByName('PVSESTDES').AsString) = 'ANULADA' Then
   Begin
     MessageDlg('Carta de beneficiario ANULADA', mtInformation, [mbOk], 0);
     Exit;
   End;

   If DM1.cdsMaestCartas.RecordCount = 0 Then
   Begin
     MessageDlg('No existe registros para anular', mtInformation, [mbOk], 0);
     Exit;
   End;

//Fin PRE_202106_HPC
   Try
      Fanucardesignatario := TFanucardesignatario.create(Self);
      Fanucardesignatario.ShowModal;
   Finally
      Fanucardesignatario.Free;
   End;
end;
// Fin: SPP_201305_PRE

// Inicio: SPP_201306_PRE
procedure TFmancardes.btnimprimirClick(Sender: TObject);
begin
   Try
      Frepcardes := TFrepcardes.create(Self);
      Frepcardes.ShowModal;
   Finally
      Frepcardes.Free;
   End;
end;
// Fin: SPP_201306_PRE
//Inicio PRE_202106_HPC
procedure TFmancardes.SpeedButton1Click(Sender: TObject);
var XSQL:STRING;
//-A.CODCARBEN,D.CODSOL '
begin
  IF Length(TRIM(DM1.cdsMaestCartas.FieldByName('CODSOL').AsString))>0 Then
        XSQL:='SELECT * FROM SIO_CARTA_BEN_DOC WHERE CODSOL='''+DM1.cdsMaestCartas.FieldByName('CODSOL').AsString+''' '
  Else  XSQL:='SELECT * FROM SIO_CARTA_BEN_DOC WHERE CODCARBEN='''+DM1.cdsMaestCartas.FieldByName('CODCARBEN').AsString+''' ';
  DM1.cdsEstCarta.Close;
  DM1.cdsEstCarta.DataRequest(XSQL);
  DM1.cdsEstCarta.Open;

  While NOT DM1.cdsEstCarta.Eof DO
  BEGIN
   


   DM1.cdsEstCarta.Next;
  END;

end;

procedure TFmancardes.dbgcardesCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
   If Trim(DM1.cdsMaestCartas.FieldByName('PVSESTDES').AsString) = 'ANULADA' Then
   Begin
    //ABrush.Color := $006FB7FF;
      AFont.Color := clRed;
   End;

end;
//Fin PRE_202106_HPC
end.
