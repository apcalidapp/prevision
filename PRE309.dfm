object Finsdocvirt: TFinsdocvirt
  Left = 761
  Top = 361
  BorderStyle = bsDialog
  Caption = 'Subir documento'
  ClientHeight = 225
  ClientWidth = 545
  Color = 13165023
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
  object pnlprincipal: TPanel
    Left = 1
    Top = 1
    Width = 536
    Height = 216
    Color = 13165023
    TabOrder = 1
    object dbgdocumentos: TwwDBGrid
      Left = 5
      Top = -1
      Width = 513
      Height = 161
      DisableThemesInTitle = False
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = DM1.dsQry2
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
      object dbgInsDocVirtuales: TwwIButton
        Left = 0
        Top = 0
        Width = 30
        Height = 30
        AllowAllUp = True
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333FF33333333FF333993333333300033377F3333333777333993333333
          300033F77FFF3333377739999993333333333777777F3333333F399999933333
          33003777777333333377333993333333330033377F3333333377333993333333
          3333333773333333333F333333333333330033333333F33333773333333C3333
          330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
          333333333337733333FF3333333C333330003333333733333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
        OnClick = dbgInsDocVirtualesClick
      end
    end
    object btncerrar: TBitBtn
      Left = 446
      Top = 175
      Width = 75
      Height = 28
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
  end
  object pnlAdjuntar: TPanel
    Left = 39
    Top = 14
    Width = 484
    Height = 174
    BorderWidth = 2
    BorderStyle = bsSingle
    Color = 13165023
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Shape1: TShape
      Left = 3
      Top = 3
      Width = 474
      Height = 24
      Align = alTop
      Brush.Color = clGradientInactiveCaption
      Pen.Color = clActiveCaption
    end
    object lblTitulo: TLabel
      Left = 6
      Top = 4
      Width = 104
      Height = 15
      Caption = 'Adjuntar Documento'
      Color = clGradientInactiveCaption
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object Label5: TLabel
      Left = 20
      Top = 36
      Width = 94
      Height = 15
      Caption = 'Otros documentos:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 20
      Top = 58
      Width = 13
      Height = 15
      Caption = '(1)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 20
      Top = 83
      Width = 15
      Height = 15
      Caption = '(2)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 20
      Top = 108
      Width = 15
      Height = 15
      Caption = '(3)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object bbtnAdjuntarDoc: TBitBtn
      Left = 254
      Top = 140
      Width = 75
      Height = 25
      Hint = 'Adjuntar documentos en formato digital'
      Caption = 'Grabar'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbtnAdjuntarDocClick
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
    object btnSalir: TBitBtn
      Left = 333
      Top = 140
      Width = 73
      Height = 25
      Cursor = crHandPoint
      Caption = '&Salir'
      TabOrder = 1
      OnClick = btnSalirClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00388888888877
        F7F787F8888888888333333F00004444400888FFF444448888888888F333FF8F
        000033334D5007FFF4333388888888883338888F0000333345D50FFFF4333333
        338F888F3338F33F000033334D5D0FFFF43333333388788F3338F33F00003333
        45D50FEFE4333333338F878F3338F33F000033334D5D0FFFF43333333388788F
        3338F33F0000333345D50FEFE4333333338F878F3338F33F000033334D5D0FFF
        F43333333388788F3338F33F0000333345D50FEFE4333333338F878F3338F33F
        000033334D5D0EFEF43333333388788F3338F33F0000333345D50FEFE4333333
        338F878F3338F33F000033334D5D0EFEF43333333388788F3338F33F00003333
        4444444444333333338F8F8FFFF8F33F00003333333333333333333333888888
        8888333F00003333330000003333333333333FFFFFF3333F00003333330AAAA0
        333333333333888888F3333F00003333330000003333333333338FFFF8F3333F
        0000}
      NumGlyphs = 2
    end
    object dbeArchivo22: TwwDBEdit
      Left = 49
      Top = 52
      Width = 358
      Height = 21
      Enabled = False
      ReadOnly = True
      TabOrder = 2
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object btnExaminar22: TBitBtn
      Left = 412
      Top = 52
      Width = 60
      Height = 24
      Caption = 'Examinar'
      TabOrder = 3
      OnClick = btnExaminar22Click
    end
    object dbeArchivo23: TwwDBEdit
      Left = 49
      Top = 80
      Width = 358
      Height = 21
      Enabled = False
      ReadOnly = True
      TabOrder = 4
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object dbeArchivo24: TwwDBEdit
      Left = 49
      Top = 107
      Width = 358
      Height = 21
      Enabled = False
      ReadOnly = True
      TabOrder = 5
      UnboundDataType = wwDefault
      WantReturns = False
      WordWrap = False
    end
    object btnExaminar23: TBitBtn
      Left = 412
      Top = 80
      Width = 60
      Height = 24
      Caption = 'Examinar'
      TabOrder = 6
      OnClick = btnExaminar23Click
    end
    object btnExaminar24: TBitBtn
      Left = 412
      Top = 107
      Width = 60
      Height = 24
      Caption = 'Examinar'
      TabOrder = 7
      OnClick = btnExaminar24Click
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 
      'Acrobat (*.pdf)|*.PDF|JPEG files (*.jpg)|*.JPG|JPEG files (*.jpe' +
      'g)|*.JPEG|JPEG files (*.bmp)|*.BMP'
    Left = 230
    Top = 146
  end
end
