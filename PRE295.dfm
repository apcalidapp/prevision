object Fmodfechapago: TFmodfechapago
  Left = 411
  Top = 299
  BorderStyle = bsDialog
  Caption = 'Modificaci'#243'n de la fecha de pago'
  ClientHeight = 185
  ClientWidth = 448
  Color = clMoneyGreen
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
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 433
    Height = 137
    Caption = 'Modificaci'#243'n de fecha de pago '
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 27
      Width = 19
      Height = 13
      Caption = 'A'#241'o'
    end
    object Label2: TLabel
      Left = 16
      Top = 53
      Width = 66
      Height = 13
      Caption = 'N'#250'mero inicial'
    end
    object Label3: TLabel
      Left = 16
      Top = 79
      Width = 59
      Height = 13
      Caption = 'N'#250'mero final'
    end
    object Label4: TLabel
      Left = 16
      Top = 108
      Width = 72
      Height = 13
      Caption = 'Fecha de pago'
    end
    object Label5: TLabel
      Left = 94
      Top = 27
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label6: TLabel
      Left = 94
      Top = 53
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label7: TLabel
      Left = 94
      Top = 79
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label8: TLabel
      Left = 94
      Top = 108
      Width = 3
      Height = 13
      Caption = ':'
    end
    object dbdtpfechapago: TwwDBDateTimePicker
      Left = 104
      Top = 103
      Width = 99
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 3
    end
    object meano: TMaskEdit
      Left = 104
      Top = 24
      Width = 46
      Height = 21
      Enabled = False
      TabOrder = 0
    end
    object meinicio: TMaskEdit
      Left = 104
      Top = 50
      Width = 58
      Height = 21
      Enabled = False
      TabOrder = 1
    end
    object mefin: TMaskEdit
      Left = 104
      Top = 76
      Width = 58
      Height = 21
      TabOrder = 2
    end
    object stultnumhojcargo: TStaticText
      Left = 168
      Top = 76
      Width = 217
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      TabOrder = 4
    end
  end
  object btngrabar: TBitBtn
    Left = 275
    Top = 153
    Width = 80
    Height = 28
    Caption = 'Guardar'
    TabOrder = 1
    OnClick = btngrabarClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
      7700333333337777777733333333008088003333333377F73377333333330088
      88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
      000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
      FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
      99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
      99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
      99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
      93337FFFF7737777733300000033333333337777773333333333}
    NumGlyphs = 2
  end
  object btnsalir: TBitBtn
    Left = 360
    Top = 153
    Width = 80
    Height = 28
    Caption = 'Salir'
    TabOrder = 2
    OnClick = btnsalirClick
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
