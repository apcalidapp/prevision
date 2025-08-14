object FModMoviles: TFModMoviles
  Left = 282
  Top = 442
  BorderStyle = bsDialog
  Caption = 'Modificaci'#243'n de Moviles'
  ClientHeight = 187
  ClientWidth = 777
  Color = 13165023
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object dbgModDatMov: TwwDBGrid
    Left = 6
    Top = 7
    Width = 763
    Height = 137
    DisableThemesInTitle = False
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsReporte
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    TabOrder = 0
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
    OnDblClick = dbgModDatMovDblClick
  end
  object btncerrar: TBitBtn
    Left = 689
    Top = 149
    Width = 80
    Height = 30
    Caption = 'Cerrar'
    TabOrder = 1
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
  object pnlModifica: TPanel
    Left = 204
    Top = 14
    Width = 352
    Height = 125
    Caption = 'pnlModifica'
    Color = 13165023
    TabOrder = 2
    object btnGrabDatMoviles: TBitBtn
      Left = 182
      Top = 89
      Width = 80
      Height = 30
      Hint = 'Grabar expediente modificado'
      Caption = 'Grabar'
      TabOrder = 1
      OnClick = btnGrabDatMovilesClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF003333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB0333333777F3333773333330B7FFF
        FFB0333333777F3333773333330B7FFFFFB03FFFFF777FFFFF77000000000077
        007077777777777777770FFFFFFFF00077B07F33333337FFFF770FFFFFFFF000
        7BB07F3FF3FFF77FF7770F00F000F00090077F77377737777F770FFFFFFFF039
        99337F3FFFF3F7F777FF0F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
    object btnCancelar: TBitBtn
      Left = 267
      Top = 88
      Width = 80
      Height = 30
      Hint = 'Grabar expediente modificado'
      Caption = 'Salir'
      TabOrder = 2
      OnClick = btnCancelarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        03333377777777777F333301BBBBBBBB033333773F3333337F3333011BBBBBBB
        0333337F73F333337F33330111BBBBBB0333337F373F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337FF3337F33330111B0BBBB
        0333337F337733337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F3F7F33337F333301E10BBBBB0333337F7F7F33337F333301EE0BBBBB
        0333337F777FFFFF7F3333000000000003333377777777777333}
      NumGlyphs = 2
    end
    object gbModMovil: TGroupBox
      Left = 3
      Top = 1
      Width = 345
      Height = 82
      Caption = ' Modificar Movil '
      TabOrder = 0
      object Label1: TLabel
        Left = 8
        Top = 28
        Width = 55
        Height = 13
        Caption = 'Beneficiario'
      end
      object Label2: TLabel
        Left = 8
        Top = 54
        Width = 25
        Height = 13
        Caption = 'Movil'
      end
      object Label3: TLabel
        Left = 66
        Top = 28
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label4: TLabel
        Left = 66
        Top = 54
        Width = 3
        Height = 13
        Caption = ':'
      end
      object meMovCob: TMaskEdit
        Left = 72
        Top = 51
        Width = 88
        Height = 21
        AutoSize = False
        EditMask = '#########;0; '
        MaxLength = 9
        TabOrder = 0
      end
      object Panel2: TPanel
        Left = 72
        Top = 24
        Width = 265
        Height = 23
        Enabled = False
        TabOrder = 1
        object edtApeNomCob: TEdit
          Left = 1
          Top = 1
          Width = 263
          Height = 21
          TabOrder = 0
        end
      end
    end
  end
end
