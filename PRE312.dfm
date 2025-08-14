object Fexpvirtual: TFexpvirtual
  Left = 480
  Top = 84
  Width = 919
  Height = 1002
  Caption = 'Expediente virtual'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object pnlpanelWeb: TPanel
    Left = 4
    Top = 1
    Width = 895
    Height = 926
    BorderStyle = bsSingle
    Color = clMoneyGreen
    TabOrder = 0
    object WebBrowser1: TWebBrowser
      Left = 3
      Top = 20
      Width = 885
      Height = 898
      TabStop = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      ControlData = {
        4C000000785B0000D05C00000000000000000000000000000000000000000000
        000000004C000000000000000000000001000000E0D057007335CF11AE690800
        2B2E126208000000000000004C0000000114020000000000C000000000000046
        8000000000000000000000000000000000000000000000000000000000000000
        00000000000000000100000000000000000000000000000000000000}
    end
    object StaticText2: TStaticText
      Left = 1
      Top = 1
      Width = 889
      Height = 17
      Align = alTop
      Alignment = taCenter
      BorderStyle = sbsSunken
      Caption = '--- DOCUMENTOS VIRTUALES ---'
      Color = clActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object btncerrardoc: TBitBtn
    Left = 821
    Top = 931
    Width = 75
    Height = 27
    Caption = 'Cerrar'
    TabOrder = 1
    OnClick = btncerrardocClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
      03333377777777777F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F3333333F7F333301111111B10333337F333333737F33330111111111
      0333337F333333337F333301111111110333337F33FFFFF37F3333011EEEEE11
      0333337F377777F37F3333011EEEEE110333337F37FFF7F37F3333011EEEEE11
      0333337F377777337F333301111111110333337F333333337F33330111111111
      0333337FFFFFFFFF7F3333000000000003333377777777777333}
    NumGlyphs = 2
  end
end
