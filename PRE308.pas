// Inicio Uso Estándares: 01/08/2011
// Unidad : Previsión Social
// Formulario : FvisLiqAntiguas
// Fecha de Creación : 30/05/2022
// Autor : Sistemas
// Objetivo : Mostrar liquidaciones antiguas desde 1991 hasta el 2003
// Actualizaciones
// PRE_202208_HPC : Mejoras en la pantalla de visualización de liquidaciones antiguas.
//                  Se modifica Qry. Se añade mostrar descripción de banco, fecha de nombramiento,
//                  datos del designatario, ciudad de giro.
unit PRE308;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, ppDB, ppDBPipe, ppDBBDE,
  ppComm, ppRelatv, ppProd, ppClass, ppReport, ppPrnabl, ppCtrls, ppBands,
  ppCache, ppVar, jpeg, ppStrtch, ppMemo;

type
  TFdetalleLiquidacion = class(TForm)
    btnCerrar: TBitBtn;
    gbLiquidacion: TGroupBox;
    Label1: TLabel;
    Panel1: TPanel;
    meNumLiq: TMaskEdit;
    Panel2: TPanel;
    meApellidoNombre: TMaskEdit;
    Label2: TLabel;
    Panel3: TPanel;
    meLibEle: TMaskEdit;
    Panel4: TPanel;
    meFecExp: TMaskEdit;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Panel5: TPanel;
    meDesUse: TMaskEdit;
    Panel6: TPanel;
    meCodMod: TMaskEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    edtImpBen: TStaticText;
    edtImpPag: TStaticText;
    gbAnulado: TGroupBox;
    medesAnulado: TMaskEdit;
    BitBtn3: TBitBtn;
    pprLiquidacion: TppReport;
    ppBDEPLiquidacion: TppBDEPipeline;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppImage3: TppImage;
    ppLabel114: TppLabel;
    ppltittod01: TppLabel;
    ppLabel20: TppLabel;
    ppLabel21: TppLabel;
    ppLabel117: TppLabel;
    ppLabel115: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppSystemVariable2: TppSystemVariable;
    pplNumLiq: TppLabel;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppShape1: TppShape;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppLabel14: TppLabel;
    pplMonBen: TppLabel;
    pplMonPag: TppLabel;
    pplFecExp: TppLabel;
    pplCodMod: TppLabel;
    pplDNI: TppLabel;
    pplUSE: TppLabel;
    pplNomGen: TppLabel;
    ppLabel15: TppLabel;
    // PRE_202208_HPC
    // Se añaden nuevos componentes para la visualización de nuevos campos
    Label6: TLabel;
    Label7: TLabel;
    Panel7: TPanel;
    mefecnom: TMaskEdit;
    Panel8: TPanel;
    mefecces: TMaskEdit;
    GroupBox3: TGroupBox;
    lblbanco: TLabel;
    pnlbanco: TPanel;
    mebanco: TMaskEdit;
    lblciugiro: TLabel;
    pnlciugiro: TPanel;
    meciugir: TMaskEdit;
    medesigna: TMemo;
    Label10: TLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppLabel19: TppLabel;
    ppLabel22: TppLabel;
    pplfecnom: TppLabel;
    pplfeccal: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    pplbanco: TppLabel;
    pplciugir: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppldesigna: TppMemo;
    ppShape2: TppShape;
    ppLabel28: TppLabel;
    ppShape3: TppShape;
    ppShape4: TppShape;
    ppShape5: TppShape;
    ppLabel29: TppLabel;
    observacion: TMemo;
    ppmobservacion: TppMemo;
    lblformapago: TLabel;
    pnlformapago: TPanel;
    meforpag: TMaskEdit;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    pplformapago: TppLabel;
    procedure btnCerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FdetalleLiquidacion: TFdetalleLiquidacion;

implementation

uses PREDM, PRE307;

{$R *.dfm}

procedure TFdetalleLiquidacion.btnCerrarClick(Sender: TObject);
begin
   Close;
end;

procedure TFdetalleLiquidacion.FormActivate(Sender: TObject);
Var xSql:String;
begin
   gbLiquidacion.Caption := ' Liquidación Nº '+DM1.cdsLiquidacionesAntiguas.fieldByName('ANO_EXP').AsString+'-'+DM1.cdsLiquidacionesAntiguas.fieldByName('NUM_EXP').AsString+' ';
      xSql := 'TIPBENEF = '+QuotedStr(DM1.cdsLiquidacionesAntiguas.FieldByName('COD_BEN').AsString);
      // meNumLiq.Text := DM1.DisplayDescrip('prvTGE', 'TGE186', 'BENEFABR', xSql, 'BENEFABR')
      meNumLiq.Text := DM1.cdsLiquidacionesAntiguas.FieldByName('BENEFDES').AsString
      +' Nº '+DM1.cdsLiquidacionesAntiguas.FieldByName('ANO_EXP').AsString+'-'+DM1.cdsLiquidacionesAntiguas.fieldByName('NUM_EXP').AsString;
      meFecExp.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('FEC_EXP').AsString;
      meApellidoNombre.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('NOM_GEN').AsString;
      meLibEle.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('LIB_ELE').AsString;
      meCodMod.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('COD_MOD').AsString+'-'+DM1.cdsLiquidacionesAntiguas.fieldByName('NRO_VEZ').AsString;
      xSql := 'COD_TBL = ''007'' AND COD_SUB = '+QuotedStr(DM1.cdsLiquidacionesAntiguas.fieldByName('COD_USE').AsString);
      meDesUse.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('COD_USE').AsString+' / '+DM1.DisplayDescrip('prvTGE', 'PRE_1999_TABLT01', 'DES_SUB', xSql, 'DES_SUB');
      // PRE_202208_HPC : Se actualiza campo de observación.
      observacion.Lines.Clear;
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_001').AsString) <> '' Then
         observacion.Lines.Text := Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_001').AsString)+'.';
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_002').AsString) <> '' Then
         observacion.Lines.Text := observacion.Lines.Text + #13 + Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_002').AsString)+'.';
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_003').AsString) <> '' Then
         observacion.Lines.Text := observacion.Lines.Text + #13 + Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_003').AsString)+'.';
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_004').AsString) <> '' Then
         observacion.Lines.Text := observacion.Lines.Text + #13 + Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_004').AsString)+'.';
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_005').AsString) <> '' Then
         observacion.Lines.Text := observacion.Lines.Text + #13 + Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('DOC_005').AsString)+'.';
      edtImpBen.Caption :=  FloatToStrF(DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_BEN').AsFloat,ffNumber, 10,2);
      edtImpPag.Caption :=  FloatToStrF(DM1.cdsLiquidacionesAntiguas.FieldByName('IMP_PAG').AsFloat,ffNumber, 10,2);
      // PRE_202208_HPC : Se añaden campos fecha de nombramiento, fecha de cese, descripción de banco.
      mefecnom.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('FEC_NOM').AsString;
      mefecces.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('FEC_CAL').AsString;
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('BANCO').AsString) <> '' Then
      Begin
         mebanco.Text  := DM1.cdsLiquidacionesAntiguas.fieldByName('BANCO').AsString;
         lblbanco.Visible := True;
         mebanco.Visible  := True;
         pnlbanco.Visible := True;
     End
      Else
      Begin
         lblbanco.Visible := False;
         mebanco.Visible := False;
         pnlbanco.Visible := False;
      End;
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('CIU_GIR').AsString) <> '' Then
      Begin
         lblciugiro.Visible := True;
         pnlciugiro.Visible := True;
         meciugir.Visible := True;
         meciugir.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('CIU_GIR').AsString;
      End
      Else
      Begin
         lblciugiro.Visible := False;
         pnlciugiro.Visible := False;
         meciugir.Visible := False;
      End;
      If Trim(DM1.cdsLiquidacionesAntiguas.fieldByName('TIPO_PAGO').AsString) <> '' Then
      Begin
         lblformapago.Visible := True;
         pnlformapago.Visible := True;
         meforpag.Visible := True;
         meforpag.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('TIPO_PAGO').AsString;
      End
      Else
      Begin
         lblformapago.Visible := False;
         pnlformapago.Visible := False;
         meforpag.Visible := False;
      End;
      medesigna.Lines.Clear;
      medesigna.Lines.Text := DM1.cdsLiquidacionesAntiguas.fieldByName('DESIGNA').AsString;
      If DM1.cdsLiquidacionesAntiguas.FieldByName('ANULADO').AsString = 'VERDADERO' Then
      Begin
         gbAnulado.Caption := ' Anulado ';
         medesAnulado.Text := DM1.cdsLiquidacionesAntiguas.FieldByName('MEN_ANU').AsString;
      End
      Else gbAnulado.Visible := False;
end;


procedure TFdetalleLiquidacion.BitBtn3Click(Sender: TObject);
begin
   pplNumLiq.Caption := meNumLiq.Text;
   pplFecExp.Caption := meFecExp.Text;
   pplCodMod.Caption := meCodMod.Text;
   pplDNI.Caption    := meLibEle.Text;
   pplUSE.Caption    := meDesUse.Text;
   pplNomGen.Caption := meApellidoNombre.Text;
   pplMonBen.Caption := edtImpBen.Caption;
   pplMonPag.Caption := edtImpPag.Caption;
   // PRE_202208_HPC: Se añaden campos en el reporte de liquidación.
   pplfecnom.Caption := mefecnom.Text;
   pplfeccal.Caption := mefecces.Text;
   pplbanco.Caption  := mebanco.Text;
   pplciugir.Caption := meciugir.Text;
   ppldesigna.Text   := medesigna.Text;
   ppmobservacion.Text := observacion.Text;
   pplformapago.Text := meforpag.Text;
   pprLiquidacion.Print;
   pprLiquidacion.Stop;
end;

end.
