// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        :  
// Fecha de Creación : 15/04/2025
// Autor             : Sistemas
// Objetivo          : Anulación de oficios
//
// Actualizaciones
// HPC_202501_PRE : Creación. 

unit PRE316;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  TFAnulaOficio = class(TForm)
    btnAnula: TBitBtn;
    btnSalir: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    pnlusuanu: TPanel;
    edtusuanu: TEdit;
    pnlfecanu: TPanel;
    edtfecanu: TEdit;
    Panel3: TPanel;
    memotanu: TMemo;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    stnumofi: TStaticText;
    stfecgenofi: TStaticText;
    stusugenofi: TStaticText;
    procedure FormActivate(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure btnAnulaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FAnulaOficio: TFAnulaOficio;

implementation

uses PREDM;

{$R *.dfm}

procedure TFAnulaOficio.FormActivate(Sender: TObject);
Var xSql: String;
begin

   stnumofi.Caption := Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,1,4)+'-'+Copy(DM1.cdsOficio.FieldByName('NOFID').AsString,5,7);
   stfecgenofi.Caption := DM1.cdsOficio.FieldByName('FREG').AsString;
   stusugenofi.Caption := UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.cdsOficio.FieldByName('CREUSER').AsString));

   edtusuanu.Text := UpperCase(DM1.DevuelveValor('USERTABLE', 'USERNOM', 'USERID', DM1.wUsuario));
   edtfecanu.Text :=  DateToStr(now);

   btnAnula.Enabled := True;
   memotanu.Enabled := True;
   memotanu.SetFocus;

end;

procedure TFAnulaOficio.btnSalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFAnulaOficio.btnAnulaClick(Sender: TObject);
Var xSql:String;
begin
   If trim(memotanu.Text) = '' Then
   Begin
      MessageDlg('Debe registrar el motivo de la anuladión.', mtError, [mbOk], 0);
      memotanu.SetFocus;
      Exit;
   End;

   If MessageDlg('¿Seguro que desea anular el oficio?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      DM1.DCOM1.AppServer.SOLStartTransaction;
      Try
         xSql := 'BEGIN DB2ADMIN.SP_ANULA_OFICIO('+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+', '+QuotedStr(DM1.wUsuario)+', '+QuotedStr(memotanu.Text)+'); END;';
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         DM1.DCOM1.AppServer.SOLCommit;
         MessageDlg('El oficio ha sido anulado.', mtConfirmation, [mbOk], 0);
         DM1.cdsOficio.Edit;
         DM1.cdsOficio.FieldByName('OFIESTADO').AsString := 'ANULADO';
         DM1.cdsOficio.FieldByName('USUANU').AsString := DM1.wUsuario;
         DM1.cdsOficio.FieldByName('MOTANU').AsString := memotanu.Text;
         DM1.cdsOficio.FieldByName('FECANU').AsDateTime := Now;
         DM1.cdsOficio.Post;
      Except
         MessageDlg('Error al intentar anular oficio.', mtError, [mbOk], 0);
         DM1.DCOM1.AppServer.SOLRollBack;
         Exit;
      End;
      btnSalir.OnClick(btnSalir);
   End;
end;

end.
