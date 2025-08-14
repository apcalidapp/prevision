object FViewDocumento: TFViewDocumento
  Left = 290
  Top = 37
  BorderStyle = bsSingle
  Caption = 'VISUALIZAR DOCUMENTO'
  ClientHeight = 606
  ClientWidth = 912
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object WebBrowser1: TWebBrowser
    Left = 0
    Top = 0
    Width = 912
    Height = 606
    Align = alClient
    TabOrder = 0
    OnDownloadComplete = WebBrowser1DownloadComplete
    ControlData = {
      4C0000004E500000A23E00000000000000000000000000000000000000000000
      000000004C000000000000000000000001000000E0D057007335CF11AE690800
      2B2E126208000000000000004C0000000114020000000000C000000000000046
      8000000000000000000000000000000000000000000000000000000000000000
      00000000000000000100000000000000000000000000000000000000}
  end
  object pnl01: TPanel
    Left = 381
    Top = 243
    Width = 185
    Height = 41
    Caption = 'Cargando Imagen...'
    TabOrder = 1
    Visible = False
    object Shape1: TShape
      Left = 0
      Top = 0
      Width = 185
      Height = 41
      Brush.Style = bsClear
    end
  end
end
