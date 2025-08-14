object fedicionmensaje: Tfedicionmensaje
  Left = 495
  Top = 220
  BorderStyle = bsDialog
  Caption = 'Edici'#243'n de texto hoja de cargo'
  ClientHeight = 573
  ClientWidth = 735
  Color = 13165023
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object reedicion: TRichEdit
    Left = 3
    Top = 56
    Width = 726
    Height = 417
    Color = clBtnHighlight
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Arial'
    Font.Style = []
    MaxLength = 2000
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 0
    WantTabs = True
    OnChange = reedicionChange
  end
  object btnactualizar: TBitBtn
    Left = 91
    Top = 526
    Width = 78
    Height = 28
    Caption = 'Actualizar'
    TabOrder = 1
    OnClick = btnactualizarClick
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
  object btncerrar: TBitBtn
    Left = 652
    Top = 540
    Width = 78
    Height = 28
    Caption = 'Cerrar'
    TabOrder = 2
    OnClick = btncerrarClick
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
  object btnedita: TBitBtn
    Left = 11
    Top = 526
    Width = 78
    Height = 28
    Caption = 'Editar'
    TabOrder = 3
    OnClick = btneditaClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
      000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
      00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
      F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
      0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
      FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
      FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
      0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
      00333377737FFFFF773333303300000003333337337777777333}
    NumGlyphs = 2
  end
  object GroupBox1: TGroupBox
    Left = 612
    Top = 476
    Width = 117
    Height = 32
    TabOrder = 4
    object Label2: TLabel
      Left = 8
      Top = 11
      Width = 54
      Height = 13
      Caption = 'Caracteres:'
    end
    object edtcancar: TEdit
      Left = 66
      Top = 8
      Width = 47
      Height = 21
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 174
    Top = 476
    Width = 107
    Height = 47
    Caption = ' Tama'#241'o de fuente '
    Color = 13165023
    ParentColor = False
    TabOrder = 5
    object setamaletra: TSpinEdit
      Left = 12
      Top = 15
      Width = 49
      Height = 27
      AutoSize = False
      Ctl3D = True
      MaxValue = 15
      MinValue = 8
      ParentCtl3D = False
      TabOrder = 0
      Value = 8
      OnChange = setamaletraChange
    end
  end
  object GroupBox3: TGroupBox
    Left = 3
    Top = 476
    Width = 167
    Height = 47
    Caption = ' Tipo de fuente '
    Color = 13165023
    ParentColor = False
    TabOrder = 6
    object fctipoletra: TfcFontCombo
      Left = 9
      Top = 15
      Width = 153
      Height = 25
      AutoSize = False
      ButtonStyle = cbsDownArrow
      ImmediateHints = False
      ReadOnly = False
      TabOrder = 0
      TreeOptions = [tvoHideSelection, tvoRowSelect, tvoShowButtons, tvoToolTips]
      OnChange = fctipoletraChange
    end
  end
  object rgtipobeneficio: TRadioGroup
    Left = 3
    Top = 2
    Width = 110
    Height = 50
    Caption = ' Tipo de beneficio '
    ItemIndex = 0
    Items.Strings = (
      'Por retiro'
      'Por fallecimiento')
    TabOrder = 7
    OnClick = rgtipobeneficioClick
  end
  object gbwhatsapp: TGroupBox
    Left = 285
    Top = 522
    Width = 233
    Height = 41
    Caption = ' N'#250'mero de Whatsapp '
    TabOrder = 8
    object mewhatsapp: TMaskEdit
      Left = 8
      Top = 15
      Width = 213
      Height = 21
      MaxLength = 50
      TabOrder = 0
    end
  end
  object gbcorreo: TGroupBox
    Left = 285
    Top = 476
    Width = 321
    Height = 41
    Caption = ' Correo '
    TabOrder = 9
    object mecorreo: TMaskEdit
      Left = 8
      Top = 15
      Width = 305
      Height = 21
      MaxLength = 50
      TabOrder = 0
    end
  end
end
