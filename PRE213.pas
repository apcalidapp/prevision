// Inicio Uso Estándares: 01/08/2011
// Unidad               : Previsión Social
// Formulario           : TFanulacionexpediente
// Fecha de Creación    : 10/06/2013
// Autor                : Sistemas
// Objetivo             : Anulación Expediente de beneficios
// Actualizaciones:
// HPC_201304_PRE       : Anulación de expediente
// SPP_201305_PRE       : Se realiza el pase a producción a partir del HPC_201304_PRE
// HPC_201601_PRE		: CAMBIAR DE DO A CE AL GRABAR LA LIQUIDACION DE BENEFICIO
// HPC_201802_PRE       : Se modifica el Qry para anular los expedientes de beneficios 
// HPC_201810_PRE       : Se controla la anulación de expedientes de beneficio
//                      : Se limpia codigo de cargo en la tabla PVS301 al momento de anular el expediente 
// PRE_201812_HPC       : Se limpia el campo de fallecido al momento de anular el expediente, siempre y cuando la marca
//                        de fallecido lo puso el sistema de previsión social
// PRE_202211_HPC       : Se actualiza estado de solicitud de expediente de beneficios virtual para el caso de anular el expediente.
// PRE_202401_HPC       : Se añade procedimiento para guardar log de modificaciones de maestra de asociados 
unit PRE213;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TFanulacionexpediente = class(TForm)
    btnanular: TBitBtn;
    btnsalir: TBitBtn;
    memmotanu: TMemo;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtnumexp: TEdit;
    edtusucreexp: TEdit;
    Label3: TLabel;
    edttipobeneficio: TEdit;
    Label4: TLabel;
    edtasoapenomdni: TEdit;
    Label5: TLabel;
    edtfecexp: TEdit;
    Label6: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure btnanularClick(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fanulacionexpediente: TFanulacionexpediente;

implementation

uses PREDM;
{$R *.dfm}

procedure TFanulacionexpediente.FormActivate(Sender: TObject);
begin
  edtnumexp.Text        := Copy(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString,1,4)+'-'+Copy(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString,5,7);
  edttipobeneficio.Text := DM1.cdsExpLiq.FieldByName('BENEFDES').AsString;
  edtfecexp.Text        := DM1.cdsExpLiq.FieldByName('PVSFECEXP').AsString;
  edtusucreexp.Text     := UpperCase(DM1.DevuelveValor('TGE006', 'USERNOM', 'USERID', DM1.cdsExpLiq.FieldByName('USUCREEXP').AsString));
  edtasoapenomdni.Text  := DM1.cdsExpLiq.FieldByName('ASOAPENOMDNI').AsString;
end;

procedure TFanulacionexpediente.btnanularClick(Sender: TObject);
Var xReg, xSql, xApo201log:String;
begin
   If DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '13' Then
   Begin
      MessageDlg('El expediente se encuentra anulado.', mtError, [mbOk], 0);
      Exit;
   End;
   If (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '02') Or (DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString = '06') Or (DM1.cdsExpLiq.FieldByName('PVSLBENNR').AsString <> '') Then
   Begin
      MessageDlg('El expediente cuenta con liquidación.', mtError, [mbOk], 0);
      Exit;
   End;
   // Se controla que el asociado no tenga crédito cesate despues de la generación del expediente
   xSql := 'SELECT A.ASOID FROM PVS301 A, CRE301 B, CRE110 C WHERE A.ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
   +' AND A.ASOID = B.ASOID AND A.HREG < B.HREG AND B.CREESTID = ''02'' AND B.TIPCREID = C.TIPCREID AND C.ASOTIPID = ''CE''';
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSql);
   DM1.cdsQry.Open;
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      MessageDlg('El asociado solicito un crédito cesante después de generado su expediente.', mtError, [mbOk], 0);
      Exit;
   End;
   If memmotanu.Text = '' Then
   Begin
      MessageDlg('Ingrese el motivo de la anulación.', mtInformation, [mbOk], 0);
      Exit;
   End;
   If MessageDlg('Se va a proceder a anular el expediente.'+#13+'Al anular el expediente el asociado que se encuentra como Cesante volverá a Docente.'+#13+'¿Seguro de anular el expediente?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      // Inicio: PRE_202404_HPC
      // Se inserta procedimiento para guardar cambios del apo201 en la tabla apo201_log
      xSql := 'UPDATE DB2ADMIN.PVS301 SET CODCAREXP = NULL, PVSESTADO = ''13'', USU_ANU = '+QuotedStr(DM1.wUsuario)+', FEC_ANU = SYSDATE, COM_ANU = '+QuotedStr(Trim(memmotanu.Text))+' WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)
      +' AND PVSEXPNRO = '+QuotedStr(DM1.cdsExpLiq.FieldByName('PVSEXPNRO').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      xSql := 'UPDATE DB2ADMIN.APO201 SET FALLECIDO = ''N'', TIPO_FALL_ID = NULL WHERE ASOID = '+QuotedStr(DM1.cdsExpLiq.FieldByName('ASOID').AsString)+' AND TIPO_FALL_ID=''X LIQ.FALL''';
      xApo201log := 'BEGIN DB2ADMIN.SP_APO201_LOG('+QuotedStr(DM1.cdsAsociado.FieldByName('ASOID').AsString)+','+
      QuotedStr(xSql)+','+
      QuotedStr(DM1.wUsuario)+','+
      QuotedStr('PRE')
      +', ''S'' ); END;';
      DM1.DCOM1.AppServer.EjecutaSQL(xApo201log);
      // Fin: PRE_202404_HPC
      If (DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString) <> '' Then
      Begin
         // Actualizar el estado en el expediente virtual.
         xSql := 'UPDATE SIOPRE.SIO_SOLICITUD_BENEFICIO_CAB SET CODESTSOL = ''1'' WHERE CODSOL = '+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         // Primero borrar lo existentes
         xSql := 'DELETE FROM SIOPRE.SIO_SOLICITUD_BENEF_MOT_LIST WHERE CODSOL = '+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         // Luego insertar el nuevo motivo con un comentario
         xSql := 'INSERT INTO SIOPRE.SIO_SOLICITUD_BENEF_MOT_LIST (CODSOL, CODMOT, COMENTARIO, FECREG, USUREG, FECMOD, USUMOD)'
         +' VALUES ('+QuotedStr(DM1.cdsExpLiq.FieldByName('IDTRAVIRTUAL').AsString)+', ''16'',  '+QuotedStr(memmotanu.Text)+', SYSDATE, '+QuotedStr(DM1.wUsuario)+', NULL, NULL)';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      End;
      // Fin: PRE_202211_HPC
      DM1.cdsExpLiq.Edit;
      DM1.cdsExpLiq.FieldByName('PVSESTADO').AsString := '13';
      DM1.cdsExpLiq.FieldByName('PVSESTDES').AsString := 'ANULADA';
      DM1.cdsExpLiq.Post;
      MessageDlg('La anulación ha concluido.', mtInformation, [mbOk], 0);
      btnsalir.OnClick(btnsalir);
   End;
end;

procedure TFanulacionexpediente.btnsalirClick(Sender: TObject);
begin
   Fanulacionexpediente.Close;
end;

end.
