// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Finsdocvirt
// Fecha de Creación : 08/08/2011
// Autor : Isaac Revilla
// Objetivo : Formulario para mostrar doccumentos de expedientes virtuales.
// Actualizaciones
// PRE_202211_HPC: Creación
unit PRE312;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, OleCtrls, SHDocVw, ExtCtrls, idHTTP, idMultipartFormData;

type
  TFexpvirtual = class(TForm)
    pnlpanelWeb: TPanel;
    WebBrowser1: TWebBrowser;
    StaticText2: TStaticText;
    btncerrardoc: TBitBtn;
    procedure btncerrardocClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fexpvirtual: TFexpvirtual;

implementation

uses PREDM;

{$R *.dfm}

procedure TFexpvirtual.btncerrardocClick(Sender: TObject);
begin
   Close;
end;

procedure TFexpvirtual.FormActivate(Sender: TObject);
var
   xTexto, Response: String;
   HTTPClient: TidHTTP;
   ImageStream: TIdMultipartFormDataStream;
   Params: TStringList;
   xServerImg:String;
begin
   Try
      xServerImg:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
       Try
          // xTexto := xServerImg+'/SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsCabLiq.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsCabLiq.FieldByName('PVSLTIPBE').AsString;
          xTexto := xServerImg+'/SolicitudBeneficio/verArchivoDocuBeneficios?codsol='+DM1.cdsQry22.FieldByName('IDTRAVIRTUAL').AsString+'&TIPBENEF='+DM1.cdsQry22.FieldByName('PVSLTIPBE').AsString;
          WebBrowser1.Navigate(xTexto);
       Finally
       End;
   Except
      MessageDlg('HAY PROBLEMAS AL CONECTARSE CON EL SERVIDOR', mtWarning, [mbOk], 0);
   End;
end;

end.
