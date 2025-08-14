object FvisLiqAntiguas: TFvisLiqAntiguas
  Left = 223
  Top = 207
  BorderStyle = bsDialog
  Caption = ' Liquidaciones antiguas '
  ClientHeight = 394
  ClientWidth = 887
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object rgBusx: TRadioGroup
    Left = 6
    Top = 2
    Width = 131
    Height = 70
    Caption = ' Buscar por '
    ItemIndex = 0
    Items.Strings = (
      'C'#243'digo modular'
      'Lib. Ele. o DNI'
      'Apellidos y nombres.')
    TabOrder = 0
    OnClick = rgBusxClick
  end
  object dbgReporte: TwwDBGrid
    Left = 3
    Top = 80
    Width = 878
    Height = 273
    DisableThemesInTitle = False
    Selected.Strings = (
      'FEC_EXP'#9'10'#9'Fecha~expediente'#9#9
      'ANO_EXP'#9'4'#9'A'#241'o~expediente'#9#9
      'NUM_EXP'#9'7'#9'N'#250'mero~expediente'#9#9
      'COD_MOD'#9'10'#9'C'#243'digo~modular'#9#9
      'NRO_VEZ'#9'2'#9'N'#250'mero~vez'#9#9
      'NOM_GEN'#9'42'#9'Apellidos~y nombres'#9#9
      'LIB_ELE'#9'10'#9'LIB_ELE'#9#9
      'FEC_NOM'#9'10'#9'Fecha~nombramiento'#9#9
      'FEC_CAL'#9'10'#9'Fecha~cese'#9#9
      'COD_USE'#9'8'#9'Libreta~electoral'#9#9
      'DES_SUB'#9'35'#9'Descripci'#243'n de~USE'#9#9
      'COD_BEN'#9'2'#9'C'#243'digo~beneficio'#9#9
      'BENEFDES'#9'15'#9'Descripci'#243'n~beneficio'#9#9
      'IMP_BEN'#9'12'#9'Importe~beneficio'#9#9
      'IMP_PAG'#9'12'#9'Importe~pagado'#9#9
      'DOC_001'#9'60'#9'Observaci'#243'n'#9#9
      'DOC_002'#9'60'#9'Observaci'#243'n...'#9#9
      'DOC_003'#9'60'#9'Observaci'#243'n...'#9#9
      'DOC_004'#9'60'#9'Observaci'#243'n...'#9#9
      'DOC_005'#9'60'#9'Observaci'#243'n...'#9'F'#9
      'ANULADO'#9'7'#9'Anulado'#9#9
      'MEN_ANU'#9'42'#9'Observaci'#243'n~anulado'#9#9
      'BANCO'#9'21'#9'Banco'#9#9
      'CIU_GIR'#9'60'#9'Ciudad~de giro'#9#9
      'DESIGNA'#9'533'#9'Designatario'#9#9
      'TIPO_PAGO'#9'35'#9'Tipo~pago'#9#9)
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsLiquidacionesAntiguas
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
    OnDblClick = dbgReporteDblClick
  end
  object btnDetalle: TBitBtn
    Left = 719
    Top = 360
    Width = 80
    Height = 28
    Caption = 'Detalle'
    TabOrder = 2
    OnClick = btnDetalleClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
      5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
      0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
      0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
      0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
      0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
      0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
      5555557FFFFF7755555555500000005555555577777775555555555555555555
      5555555555555555555555555555555555555555555555555555}
    NumGlyphs = 2
  end
  object BitBtn4: TBitBtn
    Left = 802
    Top = 359
    Width = 80
    Height = 28
    Caption = 'Salir'
    TabOrder = 3
    OnClick = BitBtn4Click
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
  object gbBuscarx: TGroupBox
    Left = 140
    Top = 2
    Width = 321
    Height = 70
    Caption = 'gbBuscarx'
    TabOrder = 4
    object meBuscar: TMaskEdit
      Left = 7
      Top = 14
      Width = 82
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
    end
    object btnBuscar: TBitBtn
      Left = 235
      Top = 38
      Width = 80
      Height = 28
      Caption = 'Buscar'
      TabOrder = 1
      OnClick = btnBuscarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00370777033333
        3330337F3F7F33333F3787070003333707303F737773333373F7007703333330
        700077337F3333373777887007333337007733F773F333337733700070333333
        077037773733333F7F37703707333300080737F373333377737F003333333307
        78087733FFF3337FFF7F33300033330008073F3777F33F777F73073070370733
        078073F7F7FF73F37FF7700070007037007837773777F73377FF007777700730
        70007733FFF77F37377707700077033707307F37773F7FFF7337080777070003
        3330737F3F7F777F333778080707770333333F7F737F3F7F3333080787070003
        33337F73FF737773333307800077033333337337773373333333}
      NumGlyphs = 2
    end
  end
end
