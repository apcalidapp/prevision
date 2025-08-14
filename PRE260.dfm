object FMstLiqAnt: TFMstLiqAnt
  Left = 327
  Top = 238
  BorderStyle = bsDialog
  Caption = 'Liquidaciones antiguas'
  ClientHeight = 223
  ClientWidth = 632
  Color = 13165023
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object lbladvertencia: TLabel
    Left = 7
    Top = 176
    Width = 550
    Height = 19
    Caption = 
      'ADVERTENCIA!!  Existen Liquidaciones Antiguas con Apellidos simi' +
      'lares. VERIFICAR!!'
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = 'Comic Sans MS'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object gbliqant: TGroupBox
    Left = 0
    Top = 0
    Width = 625
    Height = 217
    Caption = ' Liquidaciones Anteriores '
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object dbgliqant: TwwDBGrid
      Left = 6
      Top = 24
      Width = 611
      Height = 148
      DisableThemesInTitle = False
      Selected.Strings = (
        'NUM_EXP'#9'12'#9'N'#250'mero~liquidaci'#243'n'
        'COD_MOD'#9'10'#9'C'#243'digo~modular'
        'FEC_EXP'#9'10'#9'Fecha~expediente'
        'LIB_ELE'#9'10'#9'Libreta~electoral'
        'NOM_GEN'#9'37'#9'Apellido y~nombre(s)'#9'F')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = DM1.dsLiquidacionesAntiguas
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Comic Sans MS'
      TitleFont.Style = []
      TitleLines = 2
      TitleButtons = False
    end
  end
  object btncerrarliqant: TBitBtn
    Left = 543
    Top = 178
    Width = 73
    Height = 30
    Caption = 'Cerrar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Century Gothic'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = btncerrarliqantClick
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
  object Timer2: TTimer
    Interval = 700
    OnTimer = Timer2Timer
    Left = 5
    Top = 180
  end
end
