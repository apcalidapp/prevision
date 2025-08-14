// Unidad            : Previsión Social
// Formulario        : FNueSegExp
// Fecha de Creación : 08/01/2014
// Autor             : irevilla
// Objetivo          : Registras estados de los expedientes de beneficios (Pantalla principal)
// HPC_201307_PRE    : Creación
// SPP_201401_PRE    : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// SPP_201402_PRE    : Se añade al grid el campo "COMOBS".
// HPC_201709_PRE    : Se deshabilita el boton de insertar nuevo seguimiento
//                     si el expediente esta anulado
// HPC_201809_PRE    : Se modifica los campos de ingreso de datos para el seguimiento de expediente
// PRE_202401_HPC    : Se modifica el registros en el campo obervaciones de seguimiento de expediente

unit PRE292;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, wwriched, wwdbdatetimepicker, ExtCtrls,
  fcButton, fcImgBtn, fcShapeBtn, Buttons, Wwdbigrd, Grids, Wwdbgrid, Mask;

type
  TFNueSegExp = class(TForm)
    dbgSegExp: TwwDBGrid;
    dbgInsSegExpBen: TwwIButton;
    btncerrar: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    stNumExp: TStaticText;
    stFecreg: TStaticText;
    stUsuReg: TStaticText;
    Label4: TLabel;
    stasoapenom: TStaticText;
    pnlmostrar: TPanel;
    gbmostrar: TGroupBox;
    btncerrarpanel: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    mefecreg: TMaskEdit;
    meusureg: TMaskEdit;
    meespexp: TMaskEdit;
    mesitexp: TMaskEdit;
    memoobservacion: TMemo;
    dbgdetobservaciones: TwwDBGrid;
    procedure FormActivate(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure dbgInsSegExpBenClick(Sender: TObject);
    procedure btncerrarpanelClick(Sender: TObject);
    procedure dbgSegExpCellChanged(Sender: TObject);
    procedure dbgdetobservacionesDblClick(Sender: TObject);
  private
    procedure actualizadet;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FNueSegExp: TFNueSegExp;

implementation

uses PREDM, PRE235, PRE279, PRE253;

{$R *.dfm}

procedure TFNueSegExp.FormActivate(Sender: TObject);
Var xSql:String;
begin

   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Or
      (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '13') Then
      dbgInsSegExpBen.Enabled := False;
   stNumExp.Caption := DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString;
   stFecreg.Caption := DM1.cdsExpLiq.FieldByName('PVSFECEXP').AsString;
   stUsuReg.Caption := DM1.cdsExpLiq.FieldByName('USUCREEXP').AsString;
   stasoapenom.Caption := DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString;
   xSql := 'SELECT A.CODSEG, TRUNC(A.FECREG) FECREG, C.DPTODES, D.OFDESNOM, A.CODESTEXP, B.DESESTEXP, A.ASOID, A.PVSEXPNRO,  A.USUREG, A.OFDESID, A.DPTOID,  A.TIPBENID, E.BENEFDES'
   +' FROM PVSSEGEXPRES A, PVSSEGESTREF B, APO158 C, APO110 D, TGE186 E'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND A.PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
   +' AND A.CODESTEXP = B.CODESTEXP AND A.DPTOID = C.DPTOID AND A.OFDESID = D.OFDESID AND A.TIPBENID = E.TIPBENEF ORDER BY A.CODSEG';
   DM1.cdsFonSolDet.Close;
   DM1.cdsFonSolDet.DataRequest(xSql);
   DM1.cdsFonSolDet.Open;
   dbgSegExp.Selected.Clear;
   dbgSegExp.Selected.Add('CODSEG'#9'11'#9'Código~seguimiento'#9#9);
   dbgSegExp.Selected.Add('FECREG'#9'12'#9'Fecha~de creación'#9#9);
   dbgSegExp.Selected.Add('DPTODES'#9'15'#9'Departamento~de creación'#9#9);
   dbgSegExp.Selected.Add('OFDESNOM'#9'15'#9'Oficina~creación'#9#9);
   dbgSegExp.Selected.Add('CODESTEXP'#9'2'#9'Código~estado'#9#9);
   dbgSegExp.Selected.Add('DESESTEXP'#9'40'#9'Descripción~estado'#9#9);
   dbgSegExp.Selected.Add('USUREG'#9'15'#9'Usuario~que registra'#9#9);
   dbgSegExp.ApplySelected;
   actualizadet;
end;

procedure TFNueSegExp.btncerrarClick(Sender: TObject);
begin
   FnueSegExp.Close;
end;

procedure TFNueSegExp.dbgInsSegExpBenClick(Sender: TObject);
Var xSql: String;
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'dbgInsSegExpBen') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   xSql := 'SELECT MAX(CODSITEXP) CODSITEXP FROM PVSSEGEXPDET WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND NUMEXP = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)+' AND CODESTEXP = ''03''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;

   If DM1.cdsQry.FieldByName('CODSITEXP').AsString = '20' Then
   Begin
      MessageDlg('Expediente ya liquidado', mtInformation, [mbOk], 0);
      Exit;
   End;
   Try
      Fnueseg := TFnueseg.create(Self);
      Fnueseg.ShowModal;
   Finally
      Fnueseg.Free;
   End;
   FNueSegExp.FormActivate(Self);
end;



procedure TFNueSegExp.btncerrarpanelClick(Sender: TObject);
begin
   dbgSegExp.Enabled := True;
   dbgdetobservaciones.Enabled := True;
   btncerrar.Enabled := True;
   dbgInsSegExpBen.Enabled := True;
   pnlmostrar.Visible := False;
end;

procedure TFNueSegExp.dbgSegExpCellChanged(Sender: TObject);
begin
   actualizadet;
End;

procedure TFNueSegExp.actualizadet;
Var xSql:String;
begin
   xSql := 'SELECT LPAD(ROWNUM,2,''0'') ITEM, B.CODSITEXP, B.DESSITEXP, A.COMOBS, A.USUARIO, A.HREG'
   +' FROM PVSSEGEXPDET A, PVSSEGSITREF B'
   +' WHERE A.ASOID = '+QuotedStr(DM1.cdsFonSolDet.FieldByName('ASOID').AsString)+' AND A.NUMEXP = '+QuotedStr(DM1.cdsFonSolDet.FieldByName('PVSEXPNRO').AsString)
   +' AND A.CODSEG = '+QuotedStr(DM1.cdsFonSolDet.FieldByName('CODSEG').AsString)
   +' AND A.CODESTEXP = B.CODESTEXP AND A.CODSITEXP = B.CODSITEXP'
   +' ORDER BY A.ITEM';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   dbgdetobservaciones.Selected.Clear;
   dbgdetobservaciones.Selected.Add('ITEM'#9'2'#9'Item'#9#9);
   dbgdetobservaciones.Selected.Add('CODSITEXP'#9'2'#9'Código'#9#9);
   dbgdetobservaciones.Selected.Add('DESSITEXP'#9'45'#9'Descripción'#9#9);
   dbgdetobservaciones.Selected.Add('COMOBS'#9'42'#9'Comentario'#9#9);
   dbgdetobservaciones.Selected.Add('USUARIO'#9'15'#9'Usuario~que crea'#9#9);
   dbgdetobservaciones.Selected.Add('HREG'#9'18'#9'Fecha y hora~de registro'#9#9);
   dbgdetobservaciones.ApplySelected;
end;

procedure TFNueSegExp.dbgdetobservacionesDblClick(Sender: TObject);
begin
   mefecreg.Text := DM1.cdsQry.FieldByName('HREG').AsString;
   meusureg.Text := DM1.cdsQry.FieldByName('USUARIO').AsString;
   meespexp.Text := DM1.cdsFonSolDet.FieldByName('DESESTEXP').AsString;
   mesitexp.Text := DM1.cdsQry.FieldByName('DESSITEXP').AsString;
   memoobservacion.Text :=DM1.cdsQry.FieldByName('COMOBS').AsString;

   dbgSegExp.Enabled := False;
   dbgdetobservaciones.Enabled := False;
   btncerrar.Enabled := False;
   dbgInsSegExpBen.Enabled := False;

   pnlmostrar.Top := 200;
   pnlmostrar.Left := 203;
   pnlmostrar.Visible := True;
end;

end.
