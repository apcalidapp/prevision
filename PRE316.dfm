object FAnulaOficio: TFAnulaOficio
  Left = 591
  Top = 323
  BorderStyle = bsDialog
  Caption = 'Anulaci'#243'n de oficios'
  ClientHeight = 272
  ClientWidth = 464
  Color = 10207162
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
  object Label4: TLabel
    Left = 8
    Top = 13
    Width = 83
    Height = 13
    Caption = 'N'#250'mero de oficio:'
    Transparent = False
  end
  object Label5: TLabel
    Left = 8
    Top = 34
    Width = 150
    Height = 13
    Caption = 'Fecha de generaci'#243'n de oficio: '
  end
  object Label6: TLabel
    Left = 8
    Top = 57
    Width = 124
    Height = 13
    Caption = 'Usuario que genero oficio:'
  end
  object btnAnula: TBitBtn
    Left = 301
    Top = 242
    Width = 75
    Height = 25
    Caption = 'Anular'
    Enabled = False
    TabOrder = 0
    OnClick = btnAnulaClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333FF33333333333330003333333333333777333333333333
      300033FFFFFF3333377739999993333333333777777F3333333F399999933333
      3300377777733333337733333333333333003333333333333377333333333333
      3333333333333333333F333333333333330033333F33333333773333C3333333
      330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
      993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
      333333377F33333333FF3333C333333330003333733333333777333333333333
      3000333333333333377733333333333333333333333333333333}
    NumGlyphs = 2
  end
  object btnSalir: TBitBtn
    Left = 381
    Top = 242
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 1
    OnClick = btnSalirClick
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
  object GroupBox1: TGroupBox
    Left = 8
    Top = 81
    Width = 449
    Height = 158
    Caption = ' Anulaci'#243'n de Oficio '
    TabOrder = 2
    object Label1: TLabel
      Left = 12
      Top = 24
      Width = 89
      Height = 13
      Caption = 'Usuario que anula:'
    end
    object Label2: TLabel
      Left = 12
      Top = 56
      Width = 97
      Height = 13
      Caption = 'Fecha de anulaci'#243'n:'
    end
    object Label3: TLabel
      Left = 12
      Top = 104
      Width = 99
      Height = 13
      Caption = 'Motivo de anulaci'#243'n:'
    end
    object pnlusuanu: TPanel
      Left = 124
      Top = 16
      Width = 319
      Height = 27
      Enabled = False
      TabOrder = 0
      object edtusuanu: TEdit
        Left = 2
        Top = 2
        Width = 315
        Height = 23
        AutoSize = False
        TabOrder = 0
      end
    end
    object pnlfecanu: TPanel
      Left = 124
      Top = 46
      Width = 319
      Height = 27
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 1
      object edtfecanu: TEdit
        Left = 2
        Top = 2
        Width = 315
        Height = 23
        AutoSize = False
        TabOrder = 0
      end
    end
    object Panel3: TPanel
      Left = 124
      Top = 77
      Width = 319
      Height = 65
      Caption = 'Panel3'
      TabOrder = 2
      object memotanu: TMemo
        Left = 2
        Top = 2
        Width = 315
        Height = 61
        Enabled = False
        MaxLength = 250
        TabOrder = 0
      end
    end
  end
  object stnumofi: TStaticText
    Left = 160
    Top = 8
    Width = 121
    Height = 21
    AutoSize = False
    BorderStyle = sbsSunken
    TabOrder = 3
  end
  object stfecgenofi: TStaticText
    Left = 160
    Top = 30
    Width = 121
    Height = 21
    AutoSize = False
    BorderStyle = sbsSunken
    TabOrder = 4
  end
  object stusugenofi: TStaticText
    Left = 160
    Top = 52
    Width = 297
    Height = 21
    AutoSize = False
    BorderStyle = sbsSunken
    TabOrder = 5
  end
end
