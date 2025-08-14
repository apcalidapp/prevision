// Inicio Uso Estándares: 01/08/2011
// Unidad               : PRE313
// Formulario           : Fmuestraliquidaciones
// Fecha de Creación    : 13/11/2017
// Autor                : Isaac Revilla
// Objetivo             : Mostrar liquidaciones antiguas
// PRE_202303_HPC : Creación
unit PRE313;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls;

type
  TFmuestraliquidaciones = class(TForm)
    BitBtn1: TBitBtn;
    gbliquidacion: TGroupBox;
    dbgliquidaciones: TwwDBGrid;
    Timer1: TTimer;
    lblmensaje: TLabel;
    procedure BitBtn1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fmuestraliquidaciones: TFmuestraliquidaciones;

implementation

uses PREDM;

{$R *.dfm}

procedure TFmuestraliquidaciones.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TFmuestraliquidaciones.Timer1Timer(Sender: TObject);
begin
 If lblmensaje.Visible = True Then
    lblmensaje.Visible := False
 Else
    lblmensaje.Visible := True;
end;

procedure TFmuestraliquidaciones.FormActivate(Sender: TObject);
begin
   dbgliquidaciones.Selected.Clear;
   dbgliquidaciones.Selected.Add('PVSLBENNR'#9'11'#9'Número de~liquidación'#9#9);
   dbgliquidaciones.Selected.Add('PVSLFECBE'#9'10'#9'Fecha de~liquidación'#9#9);
   dbgliquidaciones.Selected.Add('BENEFABR'#9'13'#9'Tipo~liquidación'#9#9);
   dbgliquidaciones.Selected.Add('ASODNI'#9'8'#9'Número~DNI'#9#9);
   dbgliquidaciones.Selected.Add('ASOAPENOMDNI'#9'42'#9'Apellido(s) y~Nombre(s)'#9#9);
   dbgliquidaciones.Selected.Add('ASOTIPID'#9'2'#9'Sit.act.~asociado'#9#9);
   dbgliquidaciones.ApplySelected;
end;

end.
