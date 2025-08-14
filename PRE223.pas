// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FTipoEnvio
// Fecha de Creación : 29/04/2019
// Autor : Sistemas
// Objetivo : Selecionar el Tipo de envío de SMS por segunda vez
// Actualizaciones
// PRE_201901_HPC    :  Pase a producción para modificar movil del beneficiario para envio de SMS
// PRE_202101_HPC    : Cambio de mensaje por tipo de oficio
// PRE_202102_HPC    : Cambio de metodo de envio de SMS
//Inicio PRE_201901_HPC
//Se realiza pase a producción
// PRE_202302_HPC : Se añade mensaje para envio SMS para forma de pago 22
unit PRE223;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  TFTipoEnvio = class(TForm)
    pnlTipoRecepcion: TPanel;
    rgTipEnv: TRadioGroup;
    btnAceptarEnvioSMS: TBitBtn;
    btnCerrarTipEnv: TBitBtn;
    procedure btnAceptarEnvioSMSClick(Sender: TObject);
    procedure btnCerrarTipEnvClick(Sender: TObject);
  private
     procedure Nuevamentetodos;
     procedure Solocelularesnorecep;
     procedure Solocelularesmodificados;
     procedure Envianuevosregistros;
  public
    { Public declarations }
  end;

var
  FTipoEnvio: TFTipoEnvio;

implementation

uses PREDM;

{$R *.dfm}

procedure TFTipoEnvio.btnAceptarEnvioSMSClick(Sender: TObject);
begin
   If rgTipEnv.ItemIndex = -1 Then
   Begin
      MessageDlg('Debe seleccionar una opción.', mtInformation, [mbOk], 0);
      rgTipEnv.SetFocus;
      Exit;
   End;
   
   If rgTipEnv.ItemIndex = 0 Then nuevamenteTodos;
   If rgTipEnv.ItemIndex = 1 Then Solocelularesnorecep;
   If rgTipEnv.ItemIndex = 2 Then Solocelularesmodificados;
end;

procedure TFTipoEnvio.Nuevamentetodos;
Var xSql: String;
begin
   If MessageDlg('¿Seguro de registrar nuevamente todos los registros para envío de SMS?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin
      xSql := 'UPDATE PRE_REG_SMS_HIS SET FECGENSMS = TO_DATE(SYSDATE), HORGENSMS = SYSDATE,FECHORENVSMS = NULL, FLGENVIO = NULL, USUGENSMS = '+QuotedStr(DM1.wUsuario)
      +',FECINSSMS=NULL,HORINSSMS=NULL '
      +' WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString);
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      Envianuevosregistros;
      MessageDlg('Se ha registrado nuevamente los envios SMS', mtError, [mbOk], 0);
      Close;
   End;
end;

procedure TFTipoEnvio.Solocelularesmodificados;
Var xSql:String;
begin

   If MessageDlg('¿Seguro de registrar nuevamente en envio de los SMS con moviles modificados?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
   Begin

     xSql := 'SELECT CELULAR, NOMCOB,TRIM(SUBSTR(NOMCOB,1,instr(NOMCOB||'' '','' '',1,1))) NOMCOB2, APEPATCOB, APEMATCOB, APECASCOB, PVSLNOFC, PVSLDNIBEN, ASOID, PVSLBENNR FROM'
     +' (SELECT A.PVSLTIPBE, CASE WHEN A.PVSCOBASO = ''S'' THEN C.ASOTELF1 ELSE B.TELMOVCOB END CELULAR, B.NOMCOB,'
     +' B.APEPATCOB, B.APEMATCOB, B.APECASCOB, B.PVSLNOFC, B.PVSLDNIBEN, A.ASOID, A. PVSLBENNR'
     +' FROM PVS306 A, PVS307 B, APO201 C WHERE B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
     +' AND B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID'
     +' ) WHERE CELULAR IS NOT NULL AND LENGTH(TRIM(CELULAR)) = 9 AND SUBSTR(CELULAR,1,1) = ''9'' AND TRANSLATE(CELULAR,''T 0123456789'',''T'') IS NULL';
     DM1.cdsQry2.Close;
     DM1.cdsQry2.DataRequest(xSql);
     DM1.cdsQry2.Open;

      //Primero elimino el que no existe
     xSQL:='DELETE PRE_REG_SMS_HIS D WHERE NOFID='+QuotedStr(DM1.cdsQry2.FieldByName('PVSLNOFC').AsString)
          +' AND FLGENVIO IS NULL AND NOT EXISTS(SELECT TELMOVCOB FROM PVS306 A, PVS307 B, APO201 C '
          +'                                      WHERE B.PVSLNOFC=D.NOFID AND '
          +'                                            B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID AND '
          +'                                            D.NOMCOB = B.NOMCOB  AND '
          +'                                           ((NVL(A.PVSCOBASO,''N'') = ''S'' AND C.ASOTELF1 IS NOT NULL) OR '
          +'                                            (NVL(A.PVSCOBASO,''N'') = ''N'' AND TRIM(TELMOVCOB) IS NOT NULL)) )';
     DM1.DCOM1.AppServer.EjecutaSQL(xSql);

      xSql := 'SELECT A.NOFID, A.ASOID, A.APEPATCOB, A.APEMATCOB, A.NOMCOB,B.CELULAR FROM PRE_REG_SMS_HIS A, (SELECT CELULAR, NOMCOB, APEPATCOB, APEMATCOB, APECASCOB, PVSLNOFC, PVSLDNIBEN, ASOID, PVSLBENNR FROM'
      +' (SELECT A.PVSLTIPBE, CASE WHEN A.PVSCOBASO = ''S'' THEN C.ASOTELF1 ELSE B.TELMOVCOB END CELULAR, B.NOMCOB,'
      +' B.APEPATCOB, B.APEMATCOB, B.APECASCOB, B.PVSLNOFC, B.PVSLDNIBEN, A.ASOID, A. PVSLBENNR'
      +' FROM PVS306 A, PVS307 B, APO201 C WHERE B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
      +' AND B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID)'
      +' WHERE CELULAR IS NOT NULL AND LENGTH(TRIM(CELULAR)) = 9 AND SUBSTR(CELULAR,1,1) = ''9'' AND TRANSLATE(CELULAR,''T 0123456789'',''T'') IS NULL'
      +' ) B WHERE A.NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+' AND A.NOFID = B.PVSLNOFC'
      +' AND A.ASOID = B.ASOID AND A.APEPATCOB = B.APEPATCOB AND A.APEMATCOB = B.APEMATCOB AND A.NOMCOB = B.NOMCOB AND A.NUMTEL <> B.CELULAR';
      DM1.cdsQry.Close;
      DM1.cdsQry.DataRequest(xSql);
      DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount = 0 Then
      Begin
         MessageDlg('No existen celulares modificados para registrar nuevamente los envios SMS.', mtConfirmation, [mbOk], 0);
         Exit;
      End;
      While Not DM1.cdsQry.Eof Do
      Begin
         xSql := 'UPDATE PRE_REG_SMS_HIS SET NUMTEL='+QuotedStr(DM1.cdsQry.Fieldbyname('CELULAR').AsString)+',FECGENSMS = TRUNC(SYSDATE), HORGENSMS = SYSDATE, FLGENVIO = NULL,FECHORENVSMS = NULL,FECINSSMS=NULL,HORINSSMS=NULL ,USUGENSMS = '+QuotedStr(DM1.wUsuario)
         +' WHERE NOFID = '+QuotedStr(DM1.cdsQry.FieldByName('NOFID').AsString)
         +' AND ASOID = '+QuotedStr(DM1.cdsQry.FieldByName('ASOID').AsString)
         +' AND APEPATCOB = '+QuotedStr(DM1.cdsQry.FieldByName('APEPATCOB').AsString)
         +' AND APEMATCOB = '+QuotedStr(DM1.cdsQry.FieldByName('APEMATCOB').AsString)
         +' AND NOMCOB = '+QuotedStr(DM1.cdsQry.FieldByName('NOMCOB').AsString);
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         DM1.cdsQry.Next;
      End;
      Envianuevosregistros;
      MessageDlg('Se ha registrado nuevamente los envios SMS de celulares modificados.', mtError, [mbOk], 0);
      Close;
   End;

end;

procedure TFTipoEnvio.Solocelularesnorecep;
Var xSql:String;
begin

     If MessageDlg('¿Seguro de registrar nuevamente los envios de SMS no enviados por el proveedor de mensajería?', mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
     Begin

       xSql := 'SELECT CELULAR, NOMCOB,TRIM(SUBSTR(NOMCOB,1,instr(NOMCOB||'' '','' '',1,1))) NOMCOB2, APEPATCOB, APEMATCOB, APECASCOB, PVSLNOFC, PVSLDNIBEN, ASOID, PVSLBENNR FROM'
       +' (SELECT A.PVSLTIPBE, CASE WHEN A.PVSCOBASO = ''S'' THEN C.ASOTELF1 ELSE B.TELMOVCOB END CELULAR, B.NOMCOB,'
       +' B.APEPATCOB, B.APEMATCOB, B.APECASCOB, B.PVSLNOFC, B.PVSLDNIBEN, A.ASOID, A. PVSLBENNR'
       +' FROM PVS306 A, PVS307 B, APO201 C WHERE B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
       +' AND B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID'
       +' ) WHERE CELULAR IS NOT NULL AND LENGTH(TRIM(CELULAR)) = 9 AND SUBSTR(CELULAR,1,1) = ''9'' AND TRANSLATE(CELULAR,''T 0123456789'',''T'') IS NULL';
       DM1.cdsQry2.Close;
       DM1.cdsQry2.DataRequest(xSql);
       DM1.cdsQry2.Open;

       //Primero elimino el que no existe
       xSQL:='DELETE PRE_REG_SMS_HIS D WHERE NOFID='+QuotedStr(DM1.cdsQry2.FieldByName('PVSLNOFC').AsString)
            +' AND FLGENVIO IS NULL AND NOT EXISTS(SELECT TELMOVCOB FROM PVS306 A, PVS307 B, APO201 C '
            +'                                      WHERE B.PVSLNOFC=D.NOFID AND '
            +'                                            B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID AND '
            +'                                            D.NOMCOB = B.NOMCOB  AND '
            +'                                           ((NVL(A.PVSCOBASO,''N'') = ''S'' AND C.ASOTELF1 IS NOT NULL) OR '
            +'                                            (NVL(A.PVSCOBASO,''N'') = ''N'' AND TRIM(TELMOVCOB) IS NOT NULL)) )';
       DM1.DCOM1.AppServer.EjecutaSQL(xSql);

       xsql:='SELECT NOFID,FECOFI,ASOID,ASOCODMOD,ASOAPENOM,OFIGENEXP, NVL(FLGENVIO,''0'') FLGENVIO '
            +'From PRE_REG_SMS_HIS A '
            +'WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)+ ' AND NVL(A.FLGENVIO,''0'')=''0''  ';
       DM1.cdsQry.Close;
       DM1.cdsQry.DataRequest(xSql);
       DM1.cdsQry.Open;

       If DM1.cdsQry.RecordCount = 0 Then
       Begin
           MessageDlg('No existen SMS no enviados por el proveedor de mensajería', mtConfirmation, [mbOk], 0);
           DM1.cdsQry.Close;
          Exit;
       End;

      xSql := 'UPDATE PRE_REG_SMS_HIS SET FECGENSMS = TO_DATE(SYSDATE), HORGENSMS = SYSDATE, FLGENVIO = NULL,FECHORENVSMS = NULL, FECINSSMS = NULL,HORINSSMS = NULL, USUGENSMS = '+QuotedStr(DM1.wUsuario)
      +' WHERE NOFID = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
      +' AND NVL(FLGENVIO,''0'') = ''0'' ';
      DM1.DCOM1.AppServer.EjecutaSQL(xSql);
      Envianuevosregistros;
      MessageDlg('Se ha registrado nuevamente los envios SMS no recepcionados', mtError, [mbOk], 0);
      Close;
   End;
end;

procedure TFTipoEnvio.btnCerrarTipEnvClick(Sender: TObject);
begin
   Close;
end;

procedure TFTipoEnvio.Envianuevosregistros;
//Inicio PRE_202101_HPC  
//Cambio de mensaje por tipo de oficio
//Inicio PRE_202102_HPC
Var xSql, xMensaje, xTitulo,xSql2,xNUMTEL:String;
//Final PRE_202102_HPC
//Fin PRE_2021_HPC
begin
   xTitulo  := 'Notificación de solicitud de beneficios';
   xSql := 'SELECT CELULAR, NOMCOB,TRIM(SUBSTR(NOMCOB,1,instr(NOMCOB||'' '','' '',1,1))) NOMCOB2, APEPATCOB, APEMATCOB, APECASCOB, PVSLNOFC, PVSLDNIBEN, ASOID, PVSLBENNR FROM'
   +' (SELECT A.PVSLTIPBE, CASE WHEN A.PVSCOBASO = ''S'' THEN C.ASOTELF1 ELSE B.TELMOVCOB END CELULAR, B.NOMCOB,'
   +' B.APEPATCOB, B.APEMATCOB, B.APECASCOB, B.PVSLNOFC, B.PVSLDNIBEN, A.ASOID, A. PVSLBENNR'
   +' FROM PVS306 A, PVS307 B, APO201 C WHERE B.PVSLNOFC  = '+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
   +' AND B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID'
   +' ) WHERE CELULAR IS NOT NULL AND LENGTH(TRIM(CELULAR)) = 9 AND SUBSTR(CELULAR,1,1) = ''9'' AND TRANSLATE(CELULAR,''T 0123456789'',''T'') IS NULL';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;

   //Primero elimino el que no existe
   xSQL:='DELETE PRE_REG_SMS_HIS D WHERE NOFID='+QuotedStr(DM1.cdsQry2.FieldByName('PVSLNOFC').AsString)
        +' AND FLGENVIO IS NULL AND NOT EXISTS(SELECT TELMOVCOB FROM PVS306 A, PVS307 B, APO201 C '
        +'                                      WHERE B.PVSLNOFC=D.NOFID AND '
        +'                                            B.PVSLBENNR = A.PVSLBENNR AND A.PVSESTLIQ IN (''02'',''05'', ''06'') AND A.ASOID = C.ASOID AND '
        +'                                            D.NOMCOB = B.NOMCOB  AND '
        +'                                           ((NVL(A.PVSCOBASO,''N'') = ''S'' AND C.ASOTELF1 IS NOT NULL) OR '
        +'                                            (NVL(A.PVSCOBASO,''N'') = ''N'' AND TRIM(TELMOVCOB) IS NOT NULL)) )';
   DM1.DCOM1.AppServer.EjecutaSQL(xSql);

   While Not DM1.cdsQry2.Eof Do
   Begin
      xSql := 'SELECT * FROM PRE_REG_SMS_HIS WHERE NOFID = '+QuotedStr(DM1.cdsQry2.FieldByName('PVSLNOFC').AsString)
      +' AND ASOID = '+QuotedStr(DM1.cdsQry2.FieldByName('ASOID').AsString)
      +' AND APEPATCOB = '+QuotedStr(DM1.cdsQry2.FieldByName('APEPATCOB').AsString)
      +' AND APEMATCOB = '+QuotedStr(DM1.cdsQry2.FieldByName('APEMATCOB').AsString)
      +' AND NOMCOB = '+QuotedStr(DM1.cdsQry2.FieldByName('NOMCOB').AsString);
      DM1.cdsQry3.Close;
      DM1.cdsQry3.DataRequest(xSql);
      DM1.cdsQry3.Open;
      xNUMTEL := DM1.cdsQry3.Fieldbyname('NUMTEL').Asstring;
      If DM1.cdsQry3.RecordCount = 0 Then
      Begin
         xSql := 'SELECT a.ASOID, a.OFIORIEXP, a.ASOCODMOD, a.ASOAPENOMDNI,b.ASOAPEPATDNI,TRIM(SUBSTR(b.ASONOMDNI,1,instr(b.ASONOMDNI||'' '','' '',1,1))) ASONOMDNI '
         +'        FROM PVS301 a,APO201 b WHERE a.ASOID = '+QuotedStr(DM1.cdsQry2.FieldByName('ASOID').AsString)
         +'            AND PVSLBENNR = '+QuotedStr(DM1.cdsQry2.FieldByName('PVSLBENNR').AsString)+' AND  a.ASOID=b.ASOID ';
         DM1.cdsQry.Close;
         DM1.cdsQry.DataRequest(xSql);
         DM1.cdsQry.Open;
         If dm1.wTipDeseId = '16' Then
            xMensaje := 'Derrama Mag. confirma y envia a su correo la atención a su solicitud de Beneficio, deberá acercarse a las ventanillas de las agencias del BCP con su DNI';
         If dm1.wTipDeseId = '11' Then
            xMensaje := 'Derrama Magisterial. confirma la atención a su Solicitud de Beneficio, se remitirá información a su correo';
         If dm1.wTipDeseId = '20' Then
            xMensaje := 'Derrama Magisterial, confirma y envia a su correo la atención a su solicitud de Beneficio, visualice el deposito en su cuenta del Bco Nación en 24 horas';
         // Inicio: PRE_202302_HPC
         // Se añade mensaje de texto para tipo de pago 22
         If dm1.wTipDeseId = '22' Then
         xMensaje := 'Estimado(a), '+Trim(DM1.cdsQry.FieldByName('ASONOMDNI').AsString)+' Derrama Magisterial confirma la atención a su solicitud, visualice el depósito en su cuenta del BCP, se remitirá información a su correo.';
         // Fin: PRE_202302_HPC
         xSql := 'INSERT INTO PRE_REG_SMS_HIS (NOFID, FECOFI, ASOID, ASOCODMOD, ASOAPENOM, OFIGENEXP, TITULO, MENSAJE, NUMTEL, USUGENSMS,'
         +' FECGENSMS, HORGENSMS, DNICOB, NOMCOB, APEPATCOB, APEMATCOB, APECASCOB)'
         +' VALUES ('+QuotedStr(DM1.cdsOficio.FieldByName('NOFID').AsString)
         +','+QuotedStr(DM1.cdsOficio.FieldByName('FREG').AsString)
         +','+QuotedStr(DM1.cdsQry.FieldByName('ASOID').AsString)
         +','+QuotedStr(DM1.cdsQry.FieldByName('ASOCODMOD').AsString)
         +','+QuotedStr(DM1.cdsQry.FieldByName('ASOAPEPATDNI').AsString+' '+DM1.cdsQry.FieldByName('ASONOMDNI').AsString )
         +','+QuotedStr(DM1.cdsQry.FieldByName('OFIORIEXP').AsString)
         +','+QuotedStr(xTitulo)
         +','+QuotedStr(xMensaje)
         +','+QuotedStr(DM1.cdsQry2.FieldByName('CELULAR').AsString)
         +','+QuotedStr(DM1.wUsuario)+', TO_DATE(SYSDATE), SYSDATE,'+QuotedStr(DM1.cdsQry2.FieldByName('PVSLDNIBEN').AsString)
         +','+QuotedStr(DM1.cdsQry2.FieldByName('NOMCOB').AsString)+','+QuotedStr(DM1.cdsQry2.FieldByName('APEPATCOB').AsString)
         +','+QuotedStr(DM1.cdsQry2.FieldByName('APEMATCOB').AsString)+','+QuotedStr(DM1.cdsQry2.FieldByName('APECASCOB').AsString)+')';
         DM1.DCOM1.AppServer.EjecutaSQL(xSql);
         xNUMTEL := DM1.cdsQry2.FieldByName('CELULAR').AsString;
     End
     Else xMensaje := DM1.cdsQry3.fieldByname('MENSAJE').AsString;

     DM1.EnviarSMS(xNUMTEL, xMensaje);
     Xsql:='UPDATE DB2ADMIN.PRE_REG_SMS_HIS  ' +
           'SET  FLGENVIO = ''1'',FECHORENVSMS=SYSDATE ' +
           'WHERE NUMTEL = '''+Trim(xNUMTEL)+''' AND NVL(FLGENVIO,''0'')=''0'' ';
     DM1.DCOM1.AppServer.EjecutaSQL(xSql);

     DM1.cdsQry2.Next;
   End;
end;

end.
