unit PRE330;
// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : Floteprincipal
// Fecha de Creación : 01/12/2022
// Autor             : Sistemas
// Objetivo          : Mostrar los lotes creados y acceder a la creación, edición y anulación de lotes.
// Actualizaciones
// ---------------
// HPC_202212_PRE : Creación.
// PRE_202301_HPC : Se mejora la presentación de la forma.
//                  Se controla los botones y colores de las lineas del grid.
// PRE_202303_HPC : Se mueve el procedimiento para inicializar el grid al evento Create.
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, Wwdbigrd, Grids, Wwdbgrid, ComCtrls, StdCtrls, db,
  Mask, ExtCtrls, wwdblook, Wwdbdlg, wwdbdatetimepicker;




type
  TFloteprincipal = class(TForm)
    dbgloteprincipal: TwwDBGrid;
    dbgbinserlotes: TwwIButton;
    btncerrar: TBitBtn;
    btnanular: TBitBtn;
    pnlanula: TPanel;
    GroupBox1: TGroupBox;
    btnaceptar: TBitBtn;
    btncierraanula: TBitBtn;
    memotivoanulacion: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    mefechagenera: TMaskEdit;
    Panel3: TPanel;
    meusuariogenera: TMaskEdit;
    Label3: TLabel;
    btneditar: TBitBtn;
    procedure dbgbinserlotesClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    // procedure dbgloteprincipalDblClick(Sender: TObject);
    procedure btnanularClick(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure btncierraanulaClick(Sender: TObject);
    procedure dbgloteprincipalCalcCellColors(Sender: TObject;
      Field: TField; State: TGridDrawState; Highlight: Boolean;
      AFont: TFont; ABrush: TBrush);
    procedure btneditarClick(Sender: TObject);
    procedure dbgloteprincipalCellChanged(Sender: TObject);
    procedure dbgloteprincipalDrawDataCell(Sender: TObject;
      const Rect: TRect; Field: TField; State: TGridDrawState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure inicializa;
    procedure botones;
  public
    { Public declarations }
  end;

var
  Floteprincipal: TFloteprincipal;

implementation

uses PRE331, PREDM, PRE332;

{$R *.dfm}

procedure TFloteprincipal.dbgbinserlotesClick(Sender: TObject);
begin
   Try
      Fpreviolote := TFpreviolote.create(Self);
      Fpreviolote.ShowModal;
   Finally
      Fpreviolote.Free;
   End;
   inicializa;
end;

procedure TFloteprincipal.btncerrarClick(Sender: TObject);
begin
   Close;
end;


procedure TFloteprincipal.inicializa;
Var xSql:String;
begin
   xSql := 'SELECT NROLOTE, CASE WHEN USUANU IS NOT NULL THEN ''ANULADO'' WHEN USUGEN IS NOT NULL THEN ''GENERADO'' ELSE ''CREADO'' END ESTADO,'
   +' CANREG, MONTO, USUCRE, FECCRE, USUGEN, FECGEN, USUANU, FECANU, MOTANU FROM DB2ADMIN.PVS_LOTES_CAB'
   +' ORDER BY NROLOTE DESC';
   DM1.cdsQry22.IndexFieldNames := '';
   DM1.cdsQry22.Filter := '';
   DM1.cdsQry22.Filtered := False;
   DM1.cdsQry22.Close;
   DM1.cdsQry22.DataRequest(xSql);
   DM1.cdsQry22.Open;
   dbgloteprincipal.Selected.Clear;
   dbgloteprincipal.Selected.Add('NROLOTE'#9'6'#9'Número~lote'#9#9);
   dbgloteprincipal.Selected.Add('ESTADO'#9'10'#9'Estado~del lote'#9#9);
   dbgloteprincipal.Selected.Add('CANREG'#9'6'#9'Cantidad~registro'#9#9);
   dbgloteprincipal.Selected.Add('MONTO'#9'12'#9'Monto~total'#9#9);
   dbgloteprincipal.Selected.Add('USUCRE'#9'15'#9'Usuario~que crea'#9#9);
   dbgloteprincipal.Selected.Add('FECCRE'#9'10'#9'Fecha~creación'#9#9);
   dbgloteprincipal.Selected.Add('USUGEN'#9'15'#9'Usuario~gen.ofi.'#9#9);
   dbgloteprincipal.Selected.Add('FECGEN'#9'10'#9'Fecha~gen.ofi.'#9#9);
   dbgloteprincipal.Selected.Add('USUANU'#9'15'#9'Usuario~anula'#9#9);
   dbgloteprincipal.Selected.Add('FECANU'#9'10'#9'Fecha~anula'#9#9);
   dbgloteprincipal.Selected.Add('MOTANU'#9'25'#9'Motivo~anulación'#9#9);
   dbgloteprincipal.ApplySelected;
   TNumericField(DM1.cdsQry22.FieldByName('CANREG')).DisplayFormat := '#,##0';
   TNumericField(DM1.cdsQry22.FieldByName('MONTO')).DisplayFormat := ' ###,##0.#0';
   botones;
end;

procedure TFloteprincipal.FormActivate(Sender: TObject);
begin
   // inicializa;
   pnlanula.Visible := False;
end;

procedure TFloteprincipal.btnanularClick(Sender: TObject);
begin
   If Trim(DM1.cdsQry22.FieldByName('USUGEN').AsString) <> '' Then
   Begin
      MessageDlg('Lote no puede ser anulado, porque ya genero sus respectivos oficios de pago.', mtConfirmation, [mbOk], 0);
      Exit;
   End;
   If Trim(DM1.cdsQry22.FieldByName('USUANU').AsString) <> '' Then
   Begin
      MessageDlg('Lote ya fue anulado.', mtConfirmation, [mbOk], 0);
      Exit;
   End;
   pnlanula.Visible := True;
   dbgloteprincipal.Enabled := False;
   btnanular.Enabled := False;
   btncerrar.Enabled := False;
   memotivoanulacion.Text := '';
   mefechagenera.Text := DM1.cdsQry22.FieldByName('FECCRE').AsString;
   meusuariogenera.Text := DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.cdsQry22.FieldByName('USUCRE').AsString);
end;

procedure TFloteprincipal.btnaceptarClick(Sender: TObject);
Var xSql:String;
begin
   If Trim(memotivoanulacion.Text) = '' Then
   Begin
      MessageDlg('Debe registrar el motivo de la anulación.', mtConfirmation, [mbOk], 0);
      memotivoanulacion.SetFocus;
      Exit;
   End;
   If MessageDlg('¿Seguro que desea anular el lote completo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE DB2ADMIN.PVS_LOTES_CAB SET USUANU = '+QuotedStr(DM1.wUsuario)
      +', FECANU = SYSDATE, MOTANU = '+QuotedStr(memotivoanulacion.Text)+' WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'UPDATE DB2ADMIN.PVS307 SET NROLOTE = NULL WHERE NROLOTE = '+QuotedStr(DM1.cdsQry22.FieldByName('NROLOTE').AsString)
      +' AND (PVSLNOFC IS NULL AND NROCHEQUE IS NULL)';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('El lote ha sido anulado correctamente.', mtConfirmation, [mbOk], 0);
      inicializa;
   End;
   pnlanula.Visible := False;
   dbgloteprincipal.Enabled := True;
   btnanular.Enabled := True;
   btncerrar.Enabled := True;
end;

procedure TFloteprincipal.btncierraanulaClick(Sender: TObject);
begin
   pnlanula.Visible := False;
   dbgloteprincipal.Enabled := True;
   btnanular.Enabled := True;
   btncerrar.Enabled := True;
end;


procedure TFloteprincipal.dbgloteprincipalCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  If TRIM(DM1.cdsQry22.FieldByName('ESTADO').AsString) = 'ANULADO'  Then
  Begin
     AFont.Color :=  clRed;
  End;
  If TRIM(DM1.cdsQry22.FieldByName('ESTADO').AsString) = 'GENERADO'  Then
     AFont.Color :=  clBlue;
end;

procedure TFloteprincipal.btneditarClick(Sender: TObject);
begin
   Try
      Fdetallelote := TFdetallelote.create(Self);
      Fdetallelote.ShowModal;
   Finally
      Fdetallelote.Free;
   End;
   inicializa;
end;

procedure TFloteprincipal.botones;
begin
   btneditar.Enabled := True;
   btnanular.Enabled := True;
   If (DM1.cdsQry22.FieldByName('ESTADO').AsString = 'ANULADO') Or (DM1.cdsQry22.FieldByName('ESTADO').AsString = 'GENERADO') Then
   Begin
      btneditar.Enabled := False;
      btnanular.Enabled := False;
   End;
end;

procedure TFloteprincipal.dbgloteprincipalCellChanged(Sender: TObject);
begin
  botones;
end;

procedure TFloteprincipal.dbgloteprincipalDrawDataCell(Sender: TObject;
  const Rect: TRect; Field: TField; State: TGridDrawState);
begin
   If (gdSelected in State) Then
      dbgloteprincipal.Canvas.font.Color := clWhite;
   dbgloteprincipal.DefaultDrawDataCell(Rect,Field,State);
end;

procedure TFloteprincipal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   DM1.cdsQry22.IndexFieldNames := '';
   DM1.cdsQry22.Filter := '';
   DM1.cdsQry22.Filtered := False;
   DM1.cdsQry22.Close;
end;

procedure TFloteprincipal.FormCreate(Sender: TObject);
begin
   inicializa;
end;

end.

