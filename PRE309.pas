// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : Finsdocvirt
// Fecha de Creación : 10/08/2011
// Autor : Isaac Revilla
// Objetivo : Insertar documentos del expediente virtual
// Actualizaciones
// PRE_202211_HPC: Creación
// PRE_202212_HPC: Se añade grabación de nuevos documentos.
// PRE_202304_HPC: Se añade poder adjuntar 3 documentos.

unit PRE309;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  StdCtrls, Mask, wwdbedit, ExtCtrls, Buttons, Grids, Wwdbigrd, Wwdbgrid ,
  Dialogs,  DBTables,DB,jpeg, fcImager,         OleCtrls,
   idHTTP, uLkJSON,IdComponent, IdTCPConnection, IdTCPClient, IdFTP,idMultipartFormData, SHDocVw;
type


  TFinsdocvirt = class(TForm)
    pnlAdjuntar: TPanel;
    Shape1: TShape;
    lblTitulo: TLabel;
    bbtnAdjuntarDoc: TBitBtn;
    btnSalir: TBitBtn;
    dbeArchivo22: TwwDBEdit;
    btnExaminar22: TBitBtn;
    Label5: TLabel;
    dbeArchivo23: TwwDBEdit;
    dbeArchivo24: TwwDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    btnExaminar23: TBitBtn;
    btnExaminar24: TBitBtn;
    pnlprincipal: TPanel;
    dbgdocumentos: TwwDBGrid;
    dbgInsDocVirtuales: TwwIButton;
    btncerrar: TBitBtn;
    OpenDialog1: TOpenDialog;
    procedure btnSalirClick(Sender: TObject);
    procedure bbtnAdjuntarDocClick(Sender: TObject);
    procedure btnExaminar22Click(Sender: TObject);
    procedure btnExaminar23Click(Sender: TObject);
    procedure btnExaminar24Click(Sender: TObject);
    procedure dbgInsDocVirtualesClick(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    procedure actualizagrid; 
    { Private declarations }
  public
    { Public declarations }
     xcodsol:String;
     function sendImage(codsol, ruta22, ruta23, ruta24:String) :String;
     function guardadocumento(codsol, tipdoc, ruta:String): String;
  End;


var
  Finsdocvirt: TFinsdocvirt;

implementation

uses PREDM;

{$R *.dfm}


procedure TFinsdocvirt.btnSalirClick(Sender: TObject);
begin
   pnlAdjuntar.Visible := False;
   pnlprincipal.Enabled := True;
end;

procedure TFinsdocvirt.bbtnAdjuntarDocClick(Sender: TObject);
Var xcodsol :String;
Begin
  If (length(dbeArchivo22.Text) < 1) And (length(dbeArchivo23.Text) < 1) And (length(dbeArchivo24.Text) < 1) Then
  Begin
     MessageDlg('¡Debe seleccionar al menos un archivo!', mtError, [mbOk], 0);
     Exit;
  End;
  Screen.Cursor := crHourGlass;
  xcodsol := DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString;
  sendImage(xcodsol, dbeArchivo22.Text, dbeArchivo23.Text, dbeArchivo24.Text);
  Screen.Cursor := crDefault;
  actualizagrid;
  btnSalir.OnClick(btnSalir);
end;

function TFinsdocvirt.sendImage(codsol, ruta22, ruta23, ruta24: String): String;
var
  response,xMensaje,xIcono: String;
  HTTPClient: TidHTTP;
  ImageStream: TIdMultipartFormDataStream;
  xServerImg: String;
  jsonBase:TlkJSONbase;
  obj:TlkJSONobject;
  xcodsol: String;
begin
  try
    HTTPClient := TidHTTP.Create(self);
    HTTPClient.Request.ContentEncoding := 'UTF-8';
    xServerImg:=DM1.CrgDescrip('COD_PAR = ' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
    xcodsol := codsol;
    try
      ImageStream := TIdMultiPartFormDataStream.Create;
      try
         ImageStream.AddFormField('codsol',xcodsol);
         If length(ruta22) > 0 then
         Begin
            If UpperCase(ExtractFileExt(ruta22)) = '.PDF' Then
               ImageStream.AddFile('22',ruta22,'application/pdf')
            Else
               ImageStream.AddFile('22',ruta22,'image/jpeg');
         End;
         If length(ruta23) > 0 then
         Begin
            If UpperCase(ExtractFileExt(ruta23)) = '.PDF' Then
               ImageStream.AddFile('23',ruta23,'application/pdf')
            Else
               ImageStream.AddFile('23',ruta23,'image/jpeg');
         End;
         If length(ruta24) > 0 then
         Begin
            If UpperCase(ExtractFileExt(ruta24)) = '.PDF' Then
               ImageStream.AddFile('24',ruta24,'application/pdf')
            Else
               ImageStream.AddFile('24',ruta24,'image/jpeg');
         End;
         response := HTTPClient.Post(xServerImg+'SolicitudBeneficio/grabarDocumentosTramite', ImageStream);
         jsonBase := TlkJSON.ParseText(response);
         TlkJSONBase(obj) := TlkJSONobject(jsonBase);
         xMensaje := obj.Field['MENSAJE'].Value;
         xIcono:= obj.Field['ICONO'].Value;
         If xIcono='1' then
            MessageDlg(xMensaje, mtInformation, [mbOk], 0)
         Else
            MessageDlg(xMensaje, mtError, [mbOk], 0);
      finally
         ImageStream.Free;
      end;
    finally
      HTTPClient.Free;
    end;
  except
    MessageDlg('Hay problemas al conectarse con el servidor.', mtWarning, [mbOk], 0);
  end;
  result:= response;
end;


procedure TFinsdocvirt.btnExaminar22Click(Sender: TObject);
Var
  openDialog : topendialog;
begin
  openDialog := TOpenDialog.Create(self);
  try
    openDialog.InitialDir := GetCurrentDir;
    openDialog.Filter :=  'Permitidos|*.PDF;*.JPG;*.JPEG;*.BMP';
    if openDialog.Execute then
    begin
      dbeArchivo22.Text := openDialog.FileName;
    end;
  finally
      openDialog.Free;
  end;
end;

procedure TFinsdocvirt.btnExaminar23Click(Sender: TObject);
Var
  openDialog : topendialog;
begin
  openDialog := TOpenDialog.Create(self);
  try
    openDialog.InitialDir := GetCurrentDir;
    openDialog.Filter :=  'Permitidos|*.PDF;*.JPG;*.JPEG;*.BMP';
    if openDialog.Execute then
    begin
      dbeArchivo23.Text := openDialog.FileName;
    end;
  finally
      openDialog.Free;
  end;
end;

procedure TFinsdocvirt.btnExaminar24Click(Sender: TObject);
Var
  openDialog : topendialog;
begin
  openDialog := TOpenDialog.Create(self);
  try
    openDialog.InitialDir := GetCurrentDir;
    openDialog.Filter :=  'Permitidos|*.PDF;*.JPG;*.JPEG;*.BMP';
    if openDialog.Execute then
    begin
      dbeArchivo24.Text := openDialog.FileName;
    end;
  finally
      openDialog.Free;
  end;
end;



function TFinsdocvirt.guardadocumento(codsol, tipdoc, ruta:String): String;
var
  xSql, response, xMensaje, xIcono: String;
  HTTPClient: TidHTTP;
  ImageStream: TIdMultipartFormDataStream;
  xServerImg: String;
  jsonBase:TlkJSONbase;
  obj:TlkJSONobject;
  xcodsol: String;
Begin
   Try
      HTTPClient := TidHTTP.Create(self);
      HTTPClient.Request.ContentEncoding := 'UTF-8';
      xServerImg := DM1.CrgDescrip('COD_PAR = ' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SER_IMG');
      xcodsol := codsol;
      Try
         ImageStream := TIdMultiPartFormDataStream.Create;
         Try
            ImageStream.AddFormField('codsol',xcodsol);
            If length(TRIM(ruta)) > 0 Then
            Begin
               If UpperCase(ExtractFileExt(ruta)) = '.PDF' Then
                  ImageStream.AddFile(tipdoc,ruta,'application/pdf')
               Else
                  ImageStream.AddFile(tipdoc,ruta,'image/jpeg');
               response := HTTPClient.Post(xServerImg+'SolicitudBeneficio/grabarDocumentosTramite', ImageStream);
               jsonBase := TlkJSON.ParseText(response);
               TlkJSONBase(obj) := TlkJSONobject(jsonBase);
               xMensaje := obj.Field['MENSAJE'].Value;
               xIcono:= obj.Field['ICONO'].Value;
               if xIcono='1' then
               begin
                  xSql := 'select nomdoc from siopre.sio_ben_tipo_documento WHERE CODDOC = '+QuotedStr(tipdoc);
                  DM1.cdsQry.Close;
                  DM1.cdsQry.DataRequest(xSql);
                  DM1.cdsQry.Open;
                  MessageDlg('Se ha adjuntado el documento correctamente.'+#13+DM1.cdsQry.FieldByName('nomdoc').AsString, mtInformation, [mbOk], 0);
               End
               else
               Begin
                  MessageDlg(xMensaje, mtError, [mbOk], 0);
               End;
           End;
         finally
            ImageStream.Free;
         end;
      finally
         HTTPClient.Free;
      end;
   except
      on E: Exception do
      begin
          MessageDlg('Hay problemas al conectarse con el servidor.'+e.Message, mtWarning, [mbOk], 0);
          ImageStream.Free;
          HTTPClient.Free;
      end;
   end;
   result:= response;
end;

procedure TFinsdocvirt.dbgInsDocVirtualesClick(Sender: TObject);
begin
   If DM1.ConsultaAcceso(DM1.wGrupo, DM1.wModulo, '1', 'dbgInsDocVirtuales') <> 'OK' Then
   Begin
      MessageDlg('Acceso no permitido', mtError, [mbOk],0);
      Exit;
   End;
   pnlprincipal.Enabled:= False;
   pnlAdjuntar.Visible := True;
   pnlAdjuntar.Left := 46;
   pnlAdjuntar.Top := 21;
end;

procedure TFinsdocvirt.btncerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFinsdocvirt.FormActivate(Sender: TObject);
Var xSql:String;
begin
   pnlAdjuntar.Visible := False;
   actualizagrid;
   xSql := 'SELECT NVL(APROBADO,''X'') APROBADO FROM PVS306 WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND PVSLBENNR = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.FieldByName('APROBADO').AsString <> 'S' Then
   Begin
      dbgInsDocVirtuales.Enabled := True;
   End
   Else
   Begin
      dbgInsDocVirtuales.Enabled := False;
   End;
end;


procedure TFinsdocvirt.actualizagrid;
Var xSql:String;
begin
   xSql := 'SELECT CODADJ, CODSOL, CODDOC, NOMARC, FILEBYTES, ESTARC, FECREG, USUREG, FECMOD, USUMOD'
   +' FROM SIOPRE.SIO_SOLICITUD_BENEFICIO_ADJ'
   +' WHERE CODSOL = '+DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString+' ORDER BY CODDOC';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   dbgdocumentos.Selected.Clear;
   dbgdocumentos.Selected.Add('CODDOC'#9'6'#9'ID~Doc.'#9#9);
   dbgdocumentos.Selected.Add('NOMARC'#9'40'#9'Descripción~documento'#9#9);
   dbgdocumentos.ApplySelected;
end;

end.
