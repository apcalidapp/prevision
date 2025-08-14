// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : Fedicionmensaje
// Fecha de Creación : 02/01/2023
// Autor             : Sistemas
// Objetivo          : Edición y actualizar mensaje que se mostrara en el reporte
//                     se hoja de cargo de solicitud de beneficio.
// PRE_202303        : Se añade tipo y tamaño de letra para el reporte
// Actualizaciones
// ---------------
// HPC_202301_PRE : Creación.
unit PRE335;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, wwriched, Buttons, ExtCtrls, fcCombo,
  fctreecombo, fcFontCombo, Spin, Mask;

type
  Tfedicionmensaje = class(TForm)
    reedicion: TRichEdit;
    btnactualizar: TBitBtn;
    btncerrar: TBitBtn;
    btnedita: TBitBtn;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    edtcancar: TEdit;
    GroupBox2: TGroupBox;
    setamaletra: TSpinEdit;
    GroupBox3: TGroupBox;
    fctipoletra: TfcFontCombo;
    rgtipobeneficio: TRadioGroup;
    gbwhatsapp: TGroupBox;
    gbcorreo: TGroupBox;
    mecorreo: TMaskEdit;
    mewhatsapp: TMaskEdit;
    procedure FormActivate(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure reedicionChange(Sender: TObject);
    procedure btnactualizarClick(Sender: TObject);
    procedure btneditaClick(Sender: TObject);
    procedure fctipoletraChange(Sender: TObject);
    procedure setamaletraChange(Sender: TObject);
    procedure rgtipobeneficioClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fedicionmensaje: Tfedicionmensaje;

implementation

uses PREDM;

{$R *.dfm}

procedure Tfedicionmensaje.FormActivate(Sender: TObject);
Var xSql:String;
begin
   If rgtipobeneficio.ItemIndex = 0 Then
      xSql := 'SELECT CODIGO, TITULO, MENSAJE, CORREO, WHATSAPP, TIPO_LETRA, TAMA_LETRA FROM DB2ADMIN.PVS_EDICION_MENSAJE WHERE CODIGO = ''01''';
   If rgtipobeneficio.ItemIndex = 1 Then
      xSql := 'SELECT CODIGO, TITULO, MENSAJE, CORREO, WHATSAPP, TIPO_LETRA, TAMA_LETRA FROM DB2ADMIN.PVS_EDICION_MENSAJE WHERE CODIGO = ''02''';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSql);
  DM1.cdsQry.Open;
  reedicion.Text  := DM1.cdsQry.FieldByName('MENSAJE').AsString;
  mecorreo.Text   := DM1.cdsQry.FieldByName('CORREO').AsString;
  mewhatsapp.Text := DM1.cdsQry.FieldByName('WHATSAPP').AsString;
  reedicion.Font.Name := DM1.cdsQry.FieldByName('TIPO_LETRA').AsString;
  reedicion.Font.Height := DM1.cdsQry.FieldByName('TAMA_LETRA').AsInteger;
  fctipoletra.Text := DM1.cdsQry.FieldByName('TIPO_LETRA').AsString;
  setamaletra.Value := DM1.cdsQry.FieldByName('TAMA_LETRA').AsInteger * -1;
  reedicion.Enabled := False;
  gbwhatsapp.Enabled := False;
  gbcorreo.Enabled := False;
  btnedita.Enabled := True;
  btnactualizar.Enabled := False;
  fctipoletra.Enabled:= False;
  setamaletra.Enabled := False;
end;

procedure Tfedicionmensaje.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure Tfedicionmensaje.reedicionChange(Sender: TObject);
begin
   edtcancar.Text := IntToStr(length(reedicion.Text));
end;

procedure Tfedicionmensaje.btnactualizarClick(Sender: TObject);
Var xSql:String;
begin
   If MessageDlg('¿Seguro de modificar formato de hoja de cargo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      If rgtipobeneficio.ItemIndex = 0 Then
         xSql := 'UPDATE DB2ADMIN.PVS_EDICION_MENSAJE SET'
         +' TIPO_LETRA = '+QuotedStr(fctipoletra.Text)
         +', TAMA_LETRA = '+IntToStr(setamaletra.Value*-1)
         +', MENSAJE = '+QuotedStr(Trim(reedicion.Text))
         +', WHATSAPP = '+QuotedStr(mewhatsapp.Text)
         +', CORREO = '+QuotedStr(mecorreo.Text)
         +' WHERE CODIGO = ''01''';
      If rgtipobeneficio.ItemIndex = 1 Then
         xSql := 'UPDATE DB2ADMIN.PVS_EDICION_MENSAJE SET'
         +' TIPO_LETRA = '+QuotedStr(fctipoletra.Text)
         +', TAMA_LETRA = '+IntToStr(setamaletra.Value*-1)
         +', MENSAJE = '+QuotedStr(Trim(reedicion.Text))
         +', WHATSAPP = '+QuotedStr(mewhatsapp.Text)
         +', CORREO = '+QuotedStr(mecorreo.Text)
         +' WHERE CODIGO = ''02''';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('Actualización fue realizado correctamente.', mtInformation, [mbOk], 0);
   End;
   reedicion.Enabled := False;
   btnedita.Enabled := True;
   fctipoletra.Enabled:= False;
   setamaletra.Enabled := False;
   btnactualizar.Enabled := False;
end;

procedure Tfedicionmensaje.btneditaClick(Sender: TObject);
begin
  reedicion.Enabled := True;
  gbwhatsapp.Enabled := True;
  gbcorreo.Enabled := True;
  btnedita.Enabled := False;
  btnactualizar.Enabled := True;
  fctipoletra.Enabled:= True;
  setamaletra.Enabled := True;
end;

procedure Tfedicionmensaje.fctipoletraChange(Sender: TObject);
begin
  reedicion.Font.Name := fctipoletra.Text;
end;

procedure Tfedicionmensaje.setamaletraChange(Sender: TObject);
begin
  reedicion.Font.Height := setamaletra.Value*-1;
end;

procedure Tfedicionmensaje.rgtipobeneficioClick(Sender: TObject);
Var xSql:String;
begin
   If rgtipobeneficio.ItemIndex = 0 Then
      xSql := 'SELECT CODIGO, TITULO, MENSAJE, CORREO, WHATSAPP, TIPO_LETRA, TAMA_LETRA FROM DB2ADMIN.PVS_EDICION_MENSAJE WHERE CODIGO = ''01''';
   If rgtipobeneficio.ItemIndex = 1 Then
      xSql := 'SELECT CODIGO, TITULO, MENSAJE, CORREO, WHATSAPP, TIPO_LETRA, TAMA_LETRA FROM DB2ADMIN.PVS_EDICION_MENSAJE WHERE CODIGO = ''02''';
  DM1.cdsQry.Close;
  DM1.cdsQry.DataRequest(xSql);
  DM1.cdsQry.Open;
  reedicion.Text  := DM1.cdsQry.FieldByName('MENSAJE').AsString;
  reedicion.Font.Name := DM1.cdsQry.FieldByName('TIPO_LETRA').AsString;
  reedicion.Font.Height := DM1.cdsQry.FieldByName('TAMA_LETRA').AsInteger;
  fctipoletra.Text := DM1.cdsQry.FieldByName('TIPO_LETRA').AsString;
  setamaletra.Value := DM1.cdsQry.FieldByName('TAMA_LETRA').AsInteger * -1;
  mecorreo.Text   := DM1.cdsQry.FieldByName('CORREO').AsString;
  mewhatsapp.Text := DM1.cdsQry.FieldByName('WHATSAPP').AsString;
end;

end.
