// Inicio Uso Estándares: 01/08/2011
// Unidad		          : PRE254.pas
// Formulario		      : FModdeudos
// Fecha de Creación	: 17/08/2022
// Autor			        : Área de Desarrollo de Sistemas
// Objetivo		        : Modificar las formas de pago de los beneficiarios.
// PRE_202211_HPC     : Modifica la actualización del grid.
unit PRE254;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons;

type
  TFModdeudos = class(TForm)
    dbgdeudos: TwwDBGrid;
    btncerrar: TBitBtn;
    procedure btncerrarClick(Sender: TObject);
    procedure dbgdeudosDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
  private
    // Inicio: PRE_202211_HPC
    // Procedimiento que actualiza el grid
    procedure actualiza;
    // Fin: PRE_202211_HPC
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FModdeudos: TFModdeudos;

implementation

uses PREDM, PRE255;

{$R *.dfm}

procedure TFModdeudos.btncerrarClick(Sender: TObject);
begin
  FModdeudos.Close;
end;

procedure TFModdeudos.dbgdeudosDblClick(Sender: TObject);
begin
  If DM1.cdsDFam.RecordCount > 0 Then
  Begin
    Try
      Fmodforpagdeu := TFmodforpagdeu.Create(Self);
      Fmodforpagdeu.ShowModal;
    Finally
      Fmodforpagdeu.Free;
    End;
  End;
  // Inicio: PRE_202211_HPC
  // Ejecuta procedimiento que actualiza el grid.
  actualiza;
  // Fin: PRE_202211_HPC
end;

procedure TFModdeudos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

// Inicio: PRE_202209
// Procedimiento que actualiza grid.
procedure TFModdeudos.actualiza;
Var xSql:String;
begin
   FModdeudos.Top := 185;
   FModdeudos.Left := 89;
   xSql := 'SELECT A.PVSLNVOU, A.FORPAGOID, B.TIPDESEABR, A.BANCOID, D.BANCONOM, A.AGENBCOID, C.AGENBCODES, A.CTAAHO_BCP, A.CTAAHOCCI, A.PVSLNCTA,'
   +' A.FECHOREMAIL, A.FECHORMOVIL, A.PVSLSALDO, A.COBRATUT, A.FECNACMEN, A.CODRELCOB, E.PARENDES, A.DIRDOMCOB, A.CODZIPCOB, A.TELMOVCOB, A.EMAILCOB,'
   +' A.PVSLDNIBEN, A.PORDES, A.PVSAPEPAT_BEN, A.PVSAPEMAT_BEN, A.PVSAPECAS_BEN,  A.PVSNOMBRE, A.PVSAPENOM_BEN, A.PVSDIRECC_BEN, A.DOCIDETUT,'
   +' A.APEPATTUT, A.APEMATTUT, A.APECASTUT, A.NOMTUT, A.APENOMTUT'
   +' FROM PVS307 A, CRE104 B, COB102 C, TGE105 D, TGE149 E'
   +' WHERE A.PVSLBENNR = '+QuotedStr(DM1.numeroLiquidacion) +' AND A.PVSLAGRID = ''FPG'' AND A.FLGVOUCHER = ''N'''
   +' AND (A.PVSLNOFC IS NULL AND A.NROCHEQUE IS NULL)'
   +' AND A.FORPAGOID = B.TIPDESEID(+)'
   +' AND A.BANCOID = D.BANCOID(+)'
   +' AND A.AGENBCOID = C.AGENBCOID(+)'
   +' AND A.CODRELCOB = E.PARENID(+)'
   +' ORDER BY PVSLSEC';
   DM1.cdsDFam.Close;
   DM1.cdsDFam.DataRequest(xSql);
   DM1.cdsDFam.Open;
   If DM1.cdsDFam.RecordCount = 0 Then
   Begin
      MessageDlg(' No se han encontrado deudos a modificar ', mtCustom, [mbOk], 0);
      Exit;
   End;
   dbgdeudos.Selected.Clear;
   dbgdeudos.Selected.Add('PVSLDNIBEN'#9'8'#9'D.N.I.'#9);
   dbgdeudos.Selected.Add('PVSAPENOM_BEN'#9'35'#9'Apellido y nombre(s)~del beneficiario'#9);
   dbgdeudos.Selected.Add('BANCONOM'#9'18'#9'Nombre del~banco'#9);
   dbgdeudos.Selected.Add('TIPDESEDES'#9'18'#9'Tipo de~desembolso'#9);
   dbgdeudos.Selected.Add('TIPDESEABR'#9'18'#9'Nombre de~la agencia'#9);
   dbgdeudos.Selected.Add('PVSLSALDO'#9'10'#9'Monto~desembolsar'#9);
   dbgdeudos.ApplySelected;
end;
// Fin: PRE_202209

// Inicio: PRE_202211_HPC
// Procedimiento que actualiza grid.
procedure TFModdeudos.FormActivate(Sender: TObject);
begin
   actualiza;
end;
// Fin: PRE_202211_HPC


end.
