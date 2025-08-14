// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FvisLiqAntiguas
// Fecha de Creación : 11/05/2022
// Autor : Sistemas
// Objetivo : Registra fecha de desembolso de oficio generado
// Actualizaciones
// PRE_202211_HPC : Se actualiza estado de la solicitud de expediente virtual (desembolso).

unit PRE322;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, wwdbdatetimepicker, StdCtrls, Mask, ExtCtrls, Buttons;

type
  TFFecDesCaj = class(TForm)
    btnGrabar: TBitBtn;
    btnCerrar: TBitBtn;
    gbprincipal: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    gbfecdescaj: TGroupBox;
    Panel1: TPanel;
    menumofi: TMaskEdit;
    dbdtpfecgendes: TwwDBDateTimePicker;
    Panel2: TPanel;
    mefecgenofi: TMaskEdit;
    Panel3: TPanel;
    medestipdes: TMaskEdit;
    Panel4: TPanel;
    medesban: TMaskEdit;
    // PRE_202211_HPC Panel que muestra mensaje que el oficio ya fue desembolsado.
    pnlcuenta: TPanel;
    edtcuenta: TEdit;
    procedure btnGrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnCerrarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FFecDesCaj: TFFecDesCaj;

implementation

uses PREDM;

{$R *.dfm}

procedure TFFecDesCaj.btnGrabarClick(Sender: TObject);
Var xSql, xcodseg, xobservacion:String;
begin
   If dbdtpfecgendes.Date < DM1.cdsOficio.FieldByName('FREG').AsDateTime Then
   Begin
      MessageDlg('Fecha de desembolso de caja no puede ser menor a la fecha de generación del oficio.', mtInformation, [mbOk], 0);
      dbdtpfecgendes.Text := '';
      dbdtpfecgendes.SetFocus;
      Exit;
   End;
   If dbdtpfecgendes.Date > Date Then
   Begin
      MessageDlg('Fecha de desembolso de caja no puede ser mayor al día de hoy.', mtInformation, [mbOk], 0);
      dbdtpfecgendes.Text := '';
      dbdtpfecgendes.SetFocus;
      Exit;
   End;
   If MessageDlg('¿Seguro de registrar fecha de desembolso de caja?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
   // Inicio: PRE_202211_HPC
   // Se añade flag de desembolso en oficio.
   // xSql := 'UPDATE PVS203 SET FECDESOFICAJ = '+QuotedStr(dbdtpfecgendes.Text)
      xSql := 'UPDATE PVS203 SET FLGDESOFI = ''S'', FECDESOFICAJ = '+QuotedStr(dbdtpfecgendes.Text)
      +' WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString);
      DM1.DCOM1.AppServer.EjecutaSql(xSql);
      DM1.cdsOficio.Edit;
      DM1.cdsOficio.FieldByName('FECDESOFICAJ').AsDateTime := dbdtpfecgendes.Date;
      DM1.cdsOficio.FieldByName('FLGDESOFI').AsString := 'S';
      DM1.cdsOficio.Post;

      xSql := 'SELECT B.ASOID, B.PVSLBENNR, C.IDTRAVIRTUAL FROM PVS307 A, PVS306 B, PVS301 C'
      +' WHERE A.PVSLNOFC = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
      +' AND A.PVSLBENNR = B.PVSLBENNR AND B.ASOID = C.ASOID AND B.PVSLBENNR = C.PVSLBENNR'
      +' AND C.IDTRAVIRTUAL IS NOT NULL';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      While Not DM1.cdsQry.Eof Do
      Begin
         xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''7'' WHERE CODSOL = '+QuotedStr(DM1.cdsQry.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSql(xSql);
         DM1.cdsQry.Next;
      End;
      xSql := 'SELECT B.ASOID, A.PVSLBENNR, B.PVSEXPNRO, A.APENOMCOB FROM PVS307 A, PVS301 B'
      +' WHERE PVSLAGRID = ''FPG'' AND FLGVOUCHER = ''N'' AND PVSLNOFC = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
      +' AND A.PVSLBENNR = B.PVSLBENNR';
      DM1.cdsReporte.Close;
      DM1.cdsReporte.DataRequest(xSql);
      DM1.cdsReporte.Open;
      While Not DM1.cdsReporte.Eof Do
      Begin
         xobservacion := 'DESEMBOLSADO A:'+Trim(DM1.cdsReporte.FieldByName('APENOMCOB').AsString)+'; CON FECHA: '+dbdtpfecgendes.Text;
         xcodseg := DM1.CodigoSeguimiento(DM1.cdsReporte.FieldByName('ASOID').AsString, DM1.cdsReporte.FieldByName('PVSEXPNRO').AsString);
         xSql := 'Begin SP_PVS_SEG_EXP('+QuotedStr(DM1.cdsReporte.FieldByName('ASOID').AsString)+', '+QuotedStr(DM1.cdsReporte.FieldByName('PVSEXPNRO').AsString)
         +', ''04'', ''02'', TO_DATE(SYSDATE,''DD/MM/YYYY''), '+QuotedStr(DM1.wUsuario)+','+QuotedStr(xobservacion)+','+QuotedStr(xcodseg)+'); End;';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         DM1.cdsReporte.Next;
      End;
      MessageDlg('Fecha de desembolso de caja fue registrado con exito.', mtInformation, [mbOk], 0);
   End;
   Close;
end;

procedure TFFecDesCaj.FormActivate(Sender: TObject);
begin
   // Inicio: PRE_202211_HPC
   // Activa o desactiva el edit para el registro de fecha de desembolso, siempre y cuando
   // la fecha de desembolso no haya sido registrado.
   If Trim(DM1.cdsOficio.FieldByName('FECDESOFICAJ').AsString) <> '' Then
   Begin
      dbdtpfecgendes.Date := DM1.cdsOficio.FieldByName('FECDESOFICAJ').AsDateTime;
      gbfecdescaj.Enabled := False;
      pnlcuenta.Visible := True;
      btnGrabar.Enabled := False;
   End
   Else
   Begin
      pnlcuenta.Visible := False;
      gbfecdescaj.Enabled := True;
      btnGrabar.Enabled := True;
      dbdtpfecgendes.SetFocus;
   End;
   menumofi.Text := DM1.cdsOficio.FieldByName('NOFID').AsString;
   mefecgenofi.Text := DM1.cdsOficio.FieldByName('FREG').AsString;
   medestipdes.Text := DM1.cdsOficio.FieldByName('TIPDESEDES').AsString;
   medesban.Text := DM1.cdsOficio.FieldByName('BANCOABR').AsString;
   // dbdtpfecgendes.Text :=  DM1.cdsOficio.FieldByName('FLGDESOFI').AsString;
   // If Trim(DM1.cdsOficio.FieldByName('FLGDESOFI').AsString) <> '' Then
   // Begin
   //    btnGrabar.Enabled := False;
   //   gbfecdescaj.Enabled := False;
   //   Exit;
   // End;
   // dbdtpfecgendes.SetFocus;
   // Fin: PRE_202211_HPC
end;

procedure TFFecDesCaj.btnCerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFFecDesCaj.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
  begin
    Key := #0;
    Perform(CM_DIALOGKEY, VK_TAB, 0);
  end;
end;

end.
