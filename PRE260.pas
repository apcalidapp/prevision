// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : 
// Fecha de Creación : 03/05/2016
// Autor             : Sistemas
// Objetivo          : Modifica Forma de Pago
// Actualizaciones
// PRE_202207_HPC : Se modifica grid para mostrar liquidaciones antiguas.


unit PRE260;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid, ExtCtrls, DB,
  DBClient;

type
  TFMstLiqAnt = class(TForm)
    gbliqant: TGroupBox;
    dbgliqant: TwwDBGrid;
    lbladvertencia: TLabel;
    btncerrarliqant: TBitBtn;
    Timer2: TTimer;
    procedure Timer2Timer(Sender: TObject);
    procedure btncerrarliqantClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMstLiqAnt: TFMstLiqAnt;

implementation

uses PREDM;

{$R *.dfm}

Procedure TFMstLiqAnt.Timer2Timer(Sender: TObject);
Begin
  If lbladvertencia.Visible = True Then lbladvertencia.Visible := False Else lbladvertencia.Visible := True;
End;

Procedure TFMstLiqAnt.btncerrarliqantClick(Sender: TObject);
Begin
  FMstLiqAnt.Close;
End;

end.
