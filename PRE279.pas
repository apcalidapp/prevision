// Unidad            : Previsión Social
// Formulario        : Fnueseg
// Fecha de Creación : 09/01/2014
// Autor             : irevilla
// Objetivo          : Ingreso de los estados y situaciones del expediente.
// HPC_201307_PRE    : Creación.
// SPP_201401_PRE    : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201610_PRE : CREAR Y MODIFICAR INDICADORES DE CALIDAD
// HPC_201809_PRE : Se pasa campo caja de texto a tipo memo para que acepte mas caracteres
// PRE_202401_HPC : Se cambia caja tipo memo a una de tipo texto.
//                  Se modifica la forma de seguimiento de expedientes.

unit PRE279;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, wwdblook, Wwdbdlg, Mask, ExtCtrls, Grids,
  Wwdbigrd, Wwdbgrid;

type
  TFnueseg = class(TForm)
    btngraba: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dblgEstExp: TwwDBLookupComboDlg;
    dbgSitEst: TwwDBLookupComboDlg;
    stDesSegExp: TStaticText;
    stDesSitExp: TStaticText;
    lbltitobs: TLabel;
    btncerrar: TBitBtn;
    mecomobs: TMaskEdit;
    gbregsituacion: TGroupBox;
    Panel1: TPanel;
    edtdesestexp: TEdit;
    dblcdcodestexp: TwwDBLookupComboDlg;
    GroupBox3: TGroupBox;
    dbgsegsitexp: TwwDBGrid;
    medescotros: TMaskEdit;
    procedure btngrabaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dbgSitEstChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btncerrarClick(Sender: TObject);
    procedure dblgEstExpExit(Sender: TObject);
    procedure dbgSitEstExit(Sender: TObject);
    procedure dblcdcodestexpExit(Sender: TObject);
    procedure dbgsegsitexpDblClick(Sender: TObject);
    procedure medescotrosExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fnueseg: TFnueseg;

implementation

uses PREDM;

{$R *.dfm}

procedure TFnueseg.btngrabaClick(Sender: TObject);
Var xSql, xcodseg, xgrabaobs:String;
begin
   // Verificar si se ingreso descripción de otros
   DM1.cdsSegSitExp.First;
   While Not DM1.cdsSegSitExp.Eof Do
   Begin
      If (DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString = 'S') And (DM1.cdsSegSitExp.FieldByName('EXIGE_TEXTO').AsString = 'S') Then
      Begin
         If Trim(medescotros.Text) = '' Then
         Begin
            MessageDlg('Debe especificar la descripción de "Otros".', mtError, [mbCancel], 0);
            Exit;
         End;
      End;
      DM1.cdsSegSitExp.Next;
   End;
   If MessageDlg('¿Seguro de registrar el(los) seguimiento(s)?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xcodseg := DM1.CodigoSeguimiento(DM1.cdsExpLiq.FieldByName('ASOID').AsString, DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.cdsSegSitExp.First;
      While Not DM1.cdsSegSitExp.Eof Do
      Begin
         If DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString = 'S' Then
         Begin
            If DM1.cdsSegSitExp.FieldByName('EXIGE_TEXTO').AsString = 'S' Then
               xgrabaobs := medescotros.Text
            Else
               xgrabaobs := '';
            xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString)
            +', '+QuotedStr(DM1.cdsSegSitExp.FieldByName('CODESTEXP').AsString)+', '+QuotedStr(DM1.cdsSegSitExp.FieldByName('CODSITEXP').AsString) +', TRUNC(SYSDATE), '+QuotedStr(DM1.wUsuario)+','+QuotedStr(xgrabaobs)+','+QuotedStr(xcodseg)+'); End;';
            DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            If (DM1.cdsSegSitExp.FieldByName('CODESTEXP').AsString = '05') Or (DM1.cdsSegSitExp.FieldByName('CODESTEXP').AsString = '06') Then
            Begin
               xSql := 'UPDATE DB2ADMIN.PVS301 SET USR_VERI_ACEPTA = NULL, FEC_VERI_ACEPTA = NULL, OBSERVADO=''S'' '
               +' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
               DM1.cdsExpLiq.Edit;
               DM1.cdsExpLiq.FieldByName('USR_VERI_ACEPTA').AsString := '';
               DM1.cdsExpLiq.FieldByName('FEC_VERI_ACEPTA').AsString := '';
               DM1.cdsExpLiq.Post;
               xSql := 'UPDATE DB2ADMIN.PRE_PRO_ACE_EXP SET ESTADO = ''N'''
               +' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            End
            Else
            Begin
               xSql := 'UPDATE DB2ADMIN.PVS301 SET OBSERVADO=NULL '
               +' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
               DM1.DCOM1.AppServer.EjecutaSQL(xSql);
            end;
         End;
         DM1.cdsSegSitExp.Next;
      End;
      MessageDlg('Se han registrado las situaciones especificadas.', mtConfirmation, [mbOK], 0);
   End;
   Fnueseg.Close;
end;

procedure TFnueseg.FormActivate(Sender: TObject);
Var xSql:String;
begin
   medescotros.Visible := False;
   If DM1.cdsSegSitExp.Active = True Then DM1.cdsSegSitExp.Close;


   If DM1.xFlgSeguimiento = '3' Then
      xSql := 'SELECT CODESTEXP, DESESTEXP FROM PVSSEGESTREF WHERE CODESTEXP >= ''06'' AND NVL(FLGMAN,''X'') = ''S'' ORDER BY CODESTEXP'
   Else
      xSql := 'SELECT CODESTEXP, DESESTEXP FROM PVSSEGESTREF WHERE NVL(FLGMAN,''X'') = ''S'' ORDER BY CODESTEXP';


   DM1.cdsSegEstExp.Close;
   DM1.cdsSegEstExp.DataRequest(xSql);
   DM1.cdsSegEstExp.Open;
   dblcdcodestexp.Selected.Clear;
   dblcdcodestexp.Selected.Add('CODESTEXP'#9'8'#9'Código'#9#9);
   dblcdcodestexp.Selected.Add('DESESTEXP'#9'50'#9'Descripicón'#9#9);
   dblcdcodestexp.SetFocus;
end;

procedure TFnueseg.dbgSitEstChange(Sender: TObject);
begin
   If (dblgEstExp.Text = '03') And (dbgSitEst.Text = '01') Then
   Begin
     lbltitobs.Visible := True;
     mecomobs.Visible := True;
   End
   Else
   Begin
     lbltitobs.Visible := False;
     mecomobs.Visible := False;
   End;
end;


procedure TFnueseg.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

procedure TFnueseg.btncerrarClick(Sender: TObject);
begin
   Fnueseg.Close;
end;

procedure TFnueseg.dblgEstExpExit(Sender: TObject);
Var xSql:String;
begin
   If Trim(dblgEstExp.Text) = '' Then Exit;
   If DM1.cdsSegEstExp.Locate('CODESTEXP',VarArrayof([dblgEstExp.text]),[]) Then
   Begin
      stDesSegExp.Caption := DM1.cdsSegEstExp.FieldByName('DESESTEXP').AsString;
      If DM1.wofides = '01' Then
         xSql := 'SELECT CODSITEXP, DESSITEXP FROM PVSSEGSITREF WHERE CODESTEXP = '+QuotedStr(DM1.cdsSegEstExp.FieldByName('CODESTEXP').AsString)+' AND NVL(FLGMAN,''N'') = ''S'' AND NVL(SEDE,''X'') = ''S'' ORDER BY CODSITEXP'
      Else
         xSql := 'SELECT CODSITEXP, DESSITEXP FROM PVSSEGSITREF WHERE CODESTEXP = '+QuotedStr(DM1.cdsSegEstExp.FieldByName('CODESTEXP').AsString)+' AND NVL(FLGMAN,''N'') = ''S'' AND NVL(OFICINAS,''X'') = ''S'' ORDER BY CODSITEXP';
      DM1.cdsSegSitExp.Close;
      DM1.cdsSegSitExp.DataRequest(xSql);
      DM1.cdsSegSitExp.Open;
      dbgSitEst.Selected.Clear;
      dbgSitEst.Selected.Add('CODSITEXP'#9'8'#9'Código'#9#9);
      dbgSitEst.Selected.Add('DESSITEXP'#9'25'#9'Descripicón'#9#9);
   End
   Else
   Begin
      MessageDlg('Código de estado no valido', mtInformation, [mbOk], 0);
      dblgEstExp.SetFocus;
      Exit;
   End;
end;

procedure TFnueseg.dbgSitEstExit(Sender: TObject);
begin
   If Trim(dbgSitEst.Text) = '' Then Exit;
   If DM1.cdsSegSitExp.Locate('CODSITEXP',VarArrayof([dbgSitEst.text]),[]) Then
      stDesSitExp.Caption := DM1.cdsSegSitExp.FieldByName('DESSITEXP').AsString
   Else
   Begin
      MessageDlg('Código de situación no valido', mtInformation, [mbOk], 0);
      dbgSitEst.SetFocus;
      Exit;
   End;
end;

procedure TFnueseg.dblcdcodestexpExit(Sender: TObject);
Var xSql:String;
begin
   If DM1.cdsSegEstExp.Locate('CODESTEXP', dblcdcodestexp.Text, []) Then
   Begin
      edtdesestexp.Text := DM1.cdsSegEstExp.FieldByName('DESESTEXP').AsString;
      xSql := 'SELECT '' '' XAPROBAR, CODESTEXP, CODSITEXP, DESSITEXP, NVL(EXIGE_TEXTO, ''N'') EXIGE_TEXTO FROM PVSSEGSITREF'
      +' WHERE CODESTEXP = '+QuotedStr(dblcdcodestexp.Text)+' AND NVL(FLGMAN,''N'') = ''S'' ORDER BY CODSITEXP';
      DM1.cdsSegSitExp.Close;
      DM1.cdsSegSitExp.DataRequest(xSql);
      DM1.cdsSegSitExp.Open;
      dbgsegsitexp.Selected.Clear;
      dbgsegsitexp.Selected.Add('XAPROBAR'#9'1'#9'Seleccione'#9#9);
      dbgsegsitexp.SetControlType('XAPROBAR', fctCheckBox, 'S;N');
      dbgsegsitexp.Selected.Add('CODSITEXP'#9'2'#9'Código'#9#9);
      dbgsegsitexp.Selected.Add('DESSITEXP'#9'52'#9'Descripción de la observación'#9#9);
      dbgsegsitexp.ApplySelected;
      If DM1.cdsSegSitExp.RecordCount = 1 Then
      Begin
         DM1.cdsSegSitExp.Edit;
         DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString := 'S';
         DM1.cdsSegSitExp.Post;
         dbgsegsitexp.Enabled := False;
         If (DM1.cdsSegSitExp.FieldByName('EXIGE_TEXTO').AsString = 'S') Then
         Begin
            medescotros.Visible := True;
            medescotros.SetFocus;
            Exit;
         End;
      End
      Else dbgsegsitexp.Enabled := True;
   End
   Else
   Begin
      MessageDlg('Código se seguimiento no valido.', mtError, [mbOk], 0);
      dblcdcodestexp.SetFocus;
      Exit;
   End;
end;

procedure TFnueseg.dbgsegsitexpDblClick(Sender: TObject);
begin
   If DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString = 'S' Then
   Begin
      DM1.cdsSegSitExp.Edit;
      DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString := 'N';
      DM1.cdsSegSitExp.Post;
   End
   Else
   Begin
      DM1.cdsSegSitExp.Edit;
      DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString := 'S';
      DM1.cdsSegSitExp.Post;
   End;
   If DM1.cdsSegSitExp.FieldByName('EXIGE_TEXTO').AsString = 'S' Then
   Begin
      medescotros.Text := '';
      If DM1.cdsSegSitExp.FieldByName('XAPROBAR').AsString = 'S' Then
      Begin
         medescotros.Visible := True;
         medescotros.SetFocus;
      End
      Else
      Begin
         medescotros.Text := '';
         medescotros.Visible := False;
      End;
   End;
end;

procedure TFnueseg.medescotrosExit(Sender: TObject);
begin
   If Trim(medescotros.Text) = '' Then
   Begin
      MessageDlg('Debe registrar algun valor, o retire de check.', mtInformation, [mbOk], 0);
   End;
end;

end.
