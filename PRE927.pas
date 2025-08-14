unit PRE927;

// Actualizaciones
// HPC_201202_PRE 10/02/20002 Desactiva lectura de Foto y Firma de FTP, lee de archivo RENIEC
// DPP_201201_PRE : Se realiza el pase a producción de acuerdo al HPC_201202_PRE
// HPC_201305_PRE : Em el reporte liquidación de beneficio se añade eqtiqueta de forma de solicitud de beneficio
//                  Se modifica el margen de la liquidación.
//                  Se añade etiqueta de regimen de pension
// SPP_201306_PRE  : Se realiza el pase a producción a partir del HPC_201305_PRE
// HPC_201307_PRE  : Añadir imagen del nuevo logo institucional
// SPP_201401_PRE  : Se realiza el pase a producción a partir del pase HPC_201307_PRE
// HPC_201609_PRE : Se controla los registos que van a contabizar el total de la cuenta individual.
// HPC_201802_PRE : Se modifica en mensaje cuando la liquidación no cuenta con formas de pago
// HPC_201809_PRE : Se retira procedimiento de borar fotos del disco duro
// PRE_201911_HPC : Se añade sello del jefe de previsión social en los reportes de liquidaciones

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, Wwdbigrd, Wwdbgrid, wwdblook, StdCtrls, Buttons,
  wwdbdatetimepicker, ppDB, ppDBPipe, ppDBBDE, ppParameter, ppBands,
  ppReport, ppStrtch, ppSubRpt, ppCtrls, ppPrnabl, ppClass, ppCache,
  ppComm, ppRelatv, ppProd, IniFiles, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, ppTypes, ppVar, jpeg ;

type
  TFRepliqxDpto = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dbdtpInicial: TwwDBDateTimePicker;
    dbdtpFinal: TwwDBDateTimePicker;
    medesdep: TEdit;
    btnImprimePrevio: TBitBtn;
    dblcdtipdpto: TwwDBLookupCombo;
    dbgliqben: TwwDBGrid;
    btntodas: TBitBtn;
    btncerrar: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure btnImprimePrevioClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dblcdtipdptoChange(Sender: TObject);
    procedure btncerrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRepliqxDpto: TFRepliqxDpto;

implementation

uses PREDM;

{$R *.dfm}

procedure TFRepliqxDpto.FormActivate(Sender: TObject);
Var xSql:String;
begin
  xSql := 'SELECT DPTOID, DPTODES FROM APO158';
  DM1.cdsDpto.Close;
  DM1.cdsDpto.DataRequest(xSql);
  DM1.cdsDpto.Open;

  dblcdtipdpto.Selected.Clear;
  dblcdtipdpto.Selected.Add('DPTOID'#9'2'#9'Código'#9#9);
  dblcdtipdpto.Selected.Add('DPTODES'#9'25'#9'Departamento'#9#9);

  btntodas.Enabled := False;
  // Inicio: SPP_201306_PRE
  // xSql := 'SELECT A.ASOID, A.PVSLTIPBE, A.PVSLFECBE, A.PVSLBENNR, A.ASOCODMOD, A.ASOAPENOMDNI, C.BENEFDES, D.DPTODES'
  xSql := 'SELECT A.ASOID, A.PVSLTIPBE, A.PVSLFECBE, A.PVSLBENNR, A.ASOCODMOD, A.ASOAPENOMDNI, C.BENEFDES, D.DPTODES, B.FORSOLBEN, E.REGPENID, CODAFP'
  +' FROM PVS306 A, PVS301 B, TGE186 C, APO158 D, APO201 E'
  +' WHERE TO_DATE(A.PVSLFECBE) >= '''' AND TO_DATE(A.PVSLFECBE) <= '''''
  // +' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') AND A.ASOID = B.ASOID AND A.PVSLBENNR = B.PVSLBENNR AND SUBSTR(B.DISORIEXP,1,2) = '''' AND A.PVSLTIPBE = C.TIPBENEF'
  +' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = B.PVSLBENNR(+)'
  +' AND SUBSTR(B.DISORIEXP,1,2) = '''' AND A.PVSLTIPBE = C.TIPBENEF AND A.ASOID = E.ASOID(+)'
  // Fin: SPP_201306_PRE
  +' AND SUBSTR(B.DISORIEXP,1,2) = D.DPTOID';
  DM1.cdsReporte.Close;
  DM1.cdsReporte.DataRequest(xSql);
  DM1.cdsReporte.Open;

  dbgliqben.Selected.Clear;
  // Inicio: HPC_201609_PRE
  // Se añade en el grid la fecha de beneficio
  // dbgliqben.Selected.Add('AUT_DESC'#9'18'#9'Autorización~de descuento'#9#9);
  dbgliqben.Selected.Add('PVSLFECBE'#9'10'#9'Fecha de~la liquidación'#9#9);
  // Fin: HPC_201609_PRE

  dbgliqben.Selected.Add('PVSLBENNR'#9'11'#9'Número de~la liquidación'#9#9);
  dbgliqben.Selected.Add('ASOCODMOD'#9'10'#9'Código~Modular'#9#9);
  dbgliqben.Selected.Add('ASOAPENOMDNI'#9'45'#9'Apellidos y Nombre(s)~del asociado'#9#9);
  dbgliqben.Selected.Add('BENEFDES'#9'15'#9'Tipo de~Beneficio'#9#9);
  dbgliqben.Selected.Add('DPTODES'#9'15'#9'Departamento~de Origen'#9#9);
  dbgliqben.ApplySelected;

end;

procedure TFRepliqxDpto.btnImprimePrevioClick(Sender: TObject);
Var xSql:String;
begin
  If dbdtpInicial.Text = '' Then
  Begin
    MessageDlg('No se ingreso la fecha inicial', mtInformation, [mbOk], 0);
    dbdtpInicial.SetFocus;
    Exit;
  End;
  If dbdtpFinal.Text = '' Then
  Begin
    MessageDlg('No se ingreso la fecha final', mtInformation, [mbOk], 0);
    dbdtpFinal.SetFocus;
    Exit;
  End;
  If dblcdtipdpto.Text = '' Then
  Begin
    MessageDlg('No se ingreso el departamento', mtInformation, [mbOk], 0);
    dbdtpFinal.SetFocus;
    Exit;
  End;
  If dbdtpFinal.Date < dbdtpInicial.Date Then
  Begin
    MessageDlg('La fecha final es menor que la fecha inicial', mtInformation, [mbOk], 0);
    dbdtpFinal.SetFocus;
    Exit;
  End;
  // Inicio: HPC_201609_PRE
  // Se valida la busqueda de las liquidaciones de beneficio de tal manera que se 
  // incluya el departamento de origen
  // xSql := 'SELECT A.ASOID, A.PVSLTIPBE, A.PVSLFECBE, A.PVSLBENNR, A.ASOCODMOD, A.ASOAPENOMDNI, C.BENEFDES, D.DPTODES, B.FORSOLBEN, E.REGPENID, E.CODAFP'
  // +' FROM PVS306 A, PVS301 B, TGE186 C, APO158 D, APO201 E'
  // +' WHERE TO_DATE(A.PVSLFECBE) >= '+QuotedStr(dbdtpInicial.Text)+' AND TO_DATE(A.PVSLFECBE) <= '+QuotedStr(dbdtpFinal.Text)
  // +' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = B.PVSLBENNR(+) AND SUBSTR(B.DISORIEXP,1,2) = '+QuotedStr(dblcdtipdpto.Text)+' AND A.PVSLTIPBE = C.TIPBENEF'
  // +' AND SUBSTR(B.DISORIEXP,1,2) = D.DPTOID AND A.ASOID = E.ASOID(+)';
  xSql := 'SELECT A.ASOID, A.PVSLTIPBE, A.PVSLFECBE, A.PVSLBENNR, A.ASOCODMOD, A.ASOAPENOMDNI, C.BENEFDES, D.DPTODES, B.FORSOLBEN, E.REGPENID, E.CODAFP'
  +' FROM PVS306 A, PVS301 B, TGE186 C, APO158 D, APO201 E'
  +' WHERE TO_DATE(A.PVSLFECBE) >= '+QuotedStr(dbdtpInicial.Text)+' AND TO_DATE(A.PVSLFECBE) <= '+QuotedStr(dbdtpFinal.Text)
  +' AND A.PVSESTLIQ IN (''02'', ''05'', ''06'') AND A.ASOID = B.ASOID(+) AND A.PVSLBENNR = B.PVSLBENNR(+)'
  +' AND B.DEPORIEXP = '+QuotedStr(dblcdtipdpto.Text)+' AND A.PVSLTIPBE = C.TIPBENEF(+) AND A.ASOID = E.ASOID(+) AND B.DEPORIEXP = D.DPTOID(+)';
  // Fin: HPC_201609_PRE
  DM1.cdsReporte.Close;
  DM1.cdsReporte.DataRequest(xSql);
  DM1.cdsReporte.Open;
  If DM1.cdsReporte.RecordCount = 0 Then
  Begin
    btntodas.Enabled := False;
  End
  Else
  Begin
    btntodas.Enabled := True;
  End;
end;

procedure TFRepliqxDpto.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 Then
    begin
     Key := #0;
     Perform(CM_DIALOGKEY, VK_TAB, 0);
    end;
end;

procedure TFRepliqxDpto.dblcdtipdptoChange(Sender: TObject);
begin
 If dblcdtipdpto.Text = '' Then medesdep.Text := '';
 If Length(dblcdtipdpto.Text) = 2 Then
 Begin
    If DM1.cdsDpto.Locate('DPTOID', dblcdtipdpto.Text, []) Then
    Begin
      medesdep.Text := DM1.cdsDpto.FieldByName('DPTODES').AsString;
    End
    Else
    Begin
      MessageDlg('Código no Valido', mtInformation, [mbOk], 0);
      dblcdtipdpto.Text := '';
      medesdep.Text := '';
      dblcdtipdpto.SetFocus;
    End;
  End;
end;

procedure TFRepliqxDpto.btncerrarClick(Sender: TObject);
begin
  FRepliqxDpto.Close;
end;



end.
