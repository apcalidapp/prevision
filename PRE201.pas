// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FModMoviles
// Fecha de Creación : 29/04/2019
// Autor : Sistemas
// Objetivo : Modificar Moviles para el oficio y envio de SMS
// Actualizaciones
// PRE_201901_HPC    :  Pase a producción para modificar movil del beneficiario para envio de SMS
// Inicio PRE_201901_HPC
// Se realiza pase a producción
// PRE_202207_HPC: Se reemplaza campo union de varios campos x APENOMCOB
unit PRE201;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, Buttons, StdCtrls, Mask, ExtCtrls;

type
  TFModMoviles = class(TForm)
    dbgModDatMov: TwwDBGrid;
    btncerrar: TBitBtn;
    pnlModifica: TPanel;
    btnGrabDatMoviles: TBitBtn;
    btnCancelar: TBitBtn;
    gbModMovil: TGroupBox;
    meMovCob: TMaskEdit;
    Label1: TLabel;
    Panel2: TPanel;
    edtApeNomCob: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure wwDBGrid1IButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGrabDatMovilesClick(Sender: TObject);
    procedure dbgModDatMovDblClick(Sender: TObject);
    procedure btneditaClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
     Procedure EditaMovil;
     Procedure ActulizaGridTelefono;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  FModMoviles: TFModMoviles;

implementation

uses PREDM;

{$R *.dfm}

procedure TFModMoviles.FormActivate(Sender: TObject);
Var xSql:String;
begin
   ActulizaGridTelefono;
   pnlModifica.Visible := False;
end;

procedure TFModMoviles.btncerrarClick(Sender: TObject);
begin
   pnlModifica.Visible := False;
   Close;
end;

procedure TFModMoviles.wwDBGrid1IButtonClick(Sender: TObject);
begin
   EditaMovil;
end;

procedure TFModMoviles.btnCancelarClick(Sender: TObject);
begin
   pnlModifica.Visible := False;
end;

procedure TFModMoviles.btnGrabDatMovilesClick(Sender: TObject);
Var xSql:String;
begin
   If (Length(trim(meMovCob.Text))<>0) and (Length(Trim(meMovCob.Text)) <> 9) Then
   Begin
      MessageDlg('El numero debe ser de nueve digitos.', mtCustom, [mbOk], 0);
      meMovCob.SetFocus;
      Exit;
   End;
   If (Length(trim(meMovCob.Text))<>0)and  (Copy(Trim(meMovCob.Text),1,1) <> '9') Then
   Begin
      MessageDlg('El numero debe iniciar con 9.', mtCustom, [mbOk], 0);
      meMovCob.SetFocus;
      Exit;
   End;
   If MessageDlg('¿ Seguro que desea modificar el numero de celular ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE PVS307  SET TELMOVCOB = '+QuotedStr(meMovCob.Text)
      +' WHERE PVSLBENNR = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString);
      If Trim(DM1.cdsReporte.FieldByName('PVSLDNIBEN').AsString) <> '' Then
         xSql := xSql + ' AND PVSLDNIBEN = '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLDNIBEN').AsString);
       xSql := xSql + ' AND APEPATCOB = '+QuotedStr(DM1.cdsReporte.FieldByName('APEPATCOB').AsString)
      +' AND APEMATCOB = '+QuotedStr(DM1.cdsReporte.FieldByName('APEMATCOB').AsString)
      +' AND NOMCOB = '+QuotedStr(DM1.cdsReporte.FieldByName('NOMCOB').AsString)
      +' AND PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N''';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'INSERT INTO PRE_MOD_MOV_HIS (ASOID, PVSLBENNR, APEPATCOB, APEMATCOB, APECASCOB, NOMCOB, PVSLDNIBEN, TELMOVCOB0, TELMOVCOB1, USUMOD, FECHORMOD)'
      +' VALUES ('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+','+QuotedStr(DM1.cdsReporte.FieldByName('PVSLBENNR').AsString)
      +', '+QuotedStr(DM1.cdsReporte.FieldByName('APEPATCOB').AsString)+', '+QuotedStr(DM1.cdsReporte.FieldByName('APEMATCOB').AsString)
      +', '+QuotedStr(DM1.cdsReporte.FieldByName('APECASCOB').AsString)+', '+QuotedStr(DM1.cdsReporte.FieldByName('NOMCOB').AsString)
      +', '+QuotedStr(DM1.cdsReporte.FieldByName('PVSLDNIBEN').AsString)+', '+QuotedStr(DM1.cdsReporte.FieldByName('TELMOVCOB').AsString)
      +', '+QuotedStr(meMovCob.Text)+', '+QuotedStr(DM1.wUsuario)+', SYSDATE)';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      ActulizaGridTelefono;
      MessageDlg('El numero de celular fue modificado satisfactoriamente.', mtInformation, [mbOk], 0);
   End;
   pnlModifica.Visible := False;
end;

procedure TFModMoviles.dbgModDatMovDblClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'dbgModDatMov') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   EditaMovil;
end;

procedure TFModMoviles.EditaMovil;
begin
   pnlModifica.Visible := True;
   edtApeNomCob.Text := DM1.cdsReporte.FieldByName('APENOMCOB').AsString;
   meMovCob.Text     := DM1.cdsReporte.FieldByName('TELMOVCOB').AsString;
   meMovCob.SetFocus;
end;

procedure TFModMoviles.btneditaClick(Sender: TObject);
begin
   EditaMovil;
end;

procedure TFModMoviles.ActulizaGridTelefono;
Var xSql:String;
begin
   xSql := 'SELECT A.PVSLBENNR, B.TIPDESEDES, C.BANCONOM, A.PVSLDNIBEN, A.APEPATCOB, A.APEMATCOB, A.APECASCOB, A.NOMCOB,'
   +' A.APENOMCOB, A.TELMOVCOB'
   +' FROM PVS307 A, CRE104 B, TGE105 C'
   +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString)
   +' AND A.PVSLAGRID = ''FPG'' AND A.FLGVOUCHER = ''N'' AND A.FORPAGOID = B.TIPDESEID AND A.BANCOID = C.BANCOID';
   DM1.cdsReporte.Close;
   DM1.cdsReporte.DataRequest(xSql);
   DM1.cdsReporte.Open;
   dbgModDatMov.Selected.Clear;
   dbgModDatMov.Selected.Add('TIPDESEDES'#9'18'#9'Tipo~desembolso'#9#9);
   dbgModDatMov.Selected.Add('BANCONOM'#9'18'#9'Nombre de~banco'#9#9);
   dbgModDatMov.Selected.Add('PVSLDNIBEN'#9'12'#9'DNI~beneficiario'#9#9);
   dbgModDatMov.Selected.Add('APENOMCOB'#9'42'#9'Apellidos y Nombre(s)~del beneficiario'#9#9);
   dbgModDatMov.Selected.Add('TELMOVCOB'#9'15'#9'Movil del~Beneficiario'#9#9);
   dbgModDatMov.ApplySelected;
end;

procedure TFModMoviles.FormKeyPress(Sender: TObject; var Key: Char);
begin
   If Key = #13 Then
   Begin
      Key := #0;
      Perform(CM_DIALOGKEY, VK_TAB, 0);
   End;
end;

end.
//Fin PRE_201901_HPC