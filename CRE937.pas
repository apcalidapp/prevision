unit CRE937;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, OleCtrls, SHDocVw, ExtCtrls;

type
  TFViewDocumento = class(TForm)
    WebBrowser1: TWebBrowser;
    pnl01: TPanel;
    Shape1: TShape;
    procedure FormActivate(Sender: TObject);
    procedure WebBrowser1DownloadComplete(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    xURL_VIEW_DOCUMENTO:String;
  end;

var
  FViewDocumento: TFViewDocumento;

implementation

{$R *.dfm}

procedure TFViewDocumento.FormActivate(Sender: TObject);
begin
   If xURL_VIEW_DOCUMENTO <> '' Then
   Begin
     try
        pnl01.Visible:=true;
        WebBrowser1.Navigate(xURL_VIEW_DOCUMENTO);
     except
        MessageDlg('HAY PROBLEMAS AL CONECTARSE CON EL SERVIDOR', mtWarning, [mbOk], 0);
     end;
  End;
end;

procedure TFViewDocumento.WebBrowser1DownloadComplete(Sender: TObject);
begin
   pnl01.Visible:=false;
end;

end.
