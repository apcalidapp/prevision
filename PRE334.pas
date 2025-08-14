unit PRE334;
// Inicio Uso Estándares: 01/08/2011
// Unidad            : Previsión Social
// Formulario        : Fdocumentosvirtuales
// Fecha de Creación : 01/12/2022
// Autor             : Sistemas
// Objetivo          : Mantenimiento de los documentos virtuales.
// Actualizaciones
// ---------------
// HPC_202212_PRE : Creación.



interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid;

type
  TFdocumentosvirtuales = class(TForm)
    dbgdocumentos: TwwDBGrid;
    btnsubirdoc: TBitBtn;
    btnsalir: TBitBtn;
    btnborrar: TBitBtn;
    procedure btnsalirClick(Sender: TObject);
    procedure btnsubirdocClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnborrarClick(Sender: TObject);
  private
    procedure actualizadoc; 
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fdocumentosvirtuales: TFdocumentosvirtuales;

implementation

uses PRE309, PREDM;

{$R *.dfm}

procedure TFdocumentosvirtuales.actualizadoc;
Var xSql:String;
begin
   xSql := 'SELECT CODDOC, NOMARC FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_ADJ'
   +' WHERE CODSOL = '+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString)
   +' AND CODDOC IN (SELECT CODDOC FROM SIOPRE.SIO_BEN_TIPO_DOCUMENTO WHERE TIPODOC = ''T'')'
   +' ORDER BY CODDOC';
   DM1.cdsQry26.Close;
   DM1.cdsQry26.DataRequest(xSql);
   DM1.cdsQry26.Open;
   dbgdocumentos.Selected.Clear;
   dbgdocumentos.Selected.Add('CODDOC'#9'15'#9'Código~documento'#9#9);
   dbgdocumentos.Selected.Add('NOMARC'#9'50'#9'Descripción~documento'#9#9);
   dbgdocumentos.ApplySelected;
end;

procedure TFdocumentosvirtuales.btnsalirClick(Sender: TObject);
begin
   Close;
end;

procedure TFdocumentosvirtuales.btnsubirdocClick(Sender: TObject);
begin
   Try
      Finsdocvirt := TFinsdocvirt.create(Self);
      Finsdocvirt.ShowModal;
   Finally
      Finsdocvirt.Free;
   End;
   actualizadoc;
end;

procedure TFdocumentosvirtuales.FormActivate(Sender: TObject);
begin
   If Trim(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString) = '' Then
   Begin
      btnsubirdoc.Enabled := True;
      btnborrar.Enabled := True;
   End
   Else
   Begin
      btnsubirdoc.Enabled := False;
      btnborrar.Enabled := False;
   End;
   actualizadoc;
end;

procedure TFdocumentosvirtuales.btnborrarClick(Sender: TObject);
Var xSql, xtexto:String;
begin
   xtexto := '¿Seguro que desear eliminar el documento '+Trim(DM1.cdsQry26.FieldByName('NOMARC').AsString)+'?';
   If MessageDlg(xtexto, mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'DELETE FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_ADJ WHERE CODSOL = '+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString)
      +' AND CODDOC = '+QuotedStr(DM1.cdsQry26.FieldByName('CODDOC').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      MessageDlg('El documento ha sido borrado del repositorio de documentos.', mtInformation, [mbOk], 0);
      actualizadoc;
   End;
end;

end.
