object FexpSMSEMAIL: TFexpSMSEMAIL
  Left = 417
  Top = 260
  BorderStyle = bsDialog
  Caption = 'Informaci'#243'n para env'#237'o SMS y email'
  ClientHeight = 470
  ClientWidth = 704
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
  object rgtipo: TRadioGroup
    Left = 445
    Top = 2
    Width = 114
    Height = 56
    Caption = ' Tipo de exportaci'#243'n '
    ItemIndex = 0
    Items.Strings = (
      'MOVIL'
      'EMAIL')
    TabOrder = 0
    OnClick = rgtipoClick
  end
  object GroupBox1: TGroupBox
    Left = 9
    Top = 2
    Width = 433
    Height = 73
    Caption = ' Datos del oficio '
    TabOrder = 1
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 82
      Height = 13
      Caption = 'N'#250'mero de Oficio'
    end
    object Label2: TLabel
      Left = 8
      Top = 32
      Width = 85
      Height = 13
      Caption = 'Rango de Fechas'
    end
    object Label3: TLabel
      Left = 8
      Top = 49
      Width = 95
      Height = 13
      Caption = 'Tipo de desembolso'
    end
    object Label4: TLabel
      Left = 112
      Top = 49
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label5: TLabel
      Left = 112
      Top = 16
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label6: TLabel
      Left = 112
      Top = 32
      Width = 3
      Height = 13
      Caption = ':'
    end
    object edtnumoficio: TEdit
      Left = 123
      Top = 13
      Width = 96
      Height = 21
      AutoSize = False
      Color = clMoneyGreen
      Enabled = False
      TabOrder = 0
    end
    object edtrangofecha: TEdit
      Left = 123
      Top = 31
      Width = 302
      Height = 21
      AutoSize = False
      Color = clMoneyGreen
      Enabled = False
      TabOrder = 1
    end
    object edttipodesembolso: TEdit
      Left = 123
      Top = 49
      Width = 302
      Height = 21
      AutoSize = False
      Color = clMoneyGreen
      Enabled = False
      TabOrder = 2
    end
  end
  object rgvalido: TRadioGroup
    Left = 568
    Top = 2
    Width = 122
    Height = 56
    Caption = ' Filtrar inconsistencias '
    ItemIndex = 0
    Items.Strings = (
      'No'
      'Si')
    TabOrder = 2
    OnClick = rgvalidoClick
  end
  object grbdetalle: TGroupBox
    Left = 8
    Top = 80
    Width = 685
    Height = 384
    TabOrder = 4
    object GroupBox2: TGroupBox
      Left = 14
      Top = 268
      Width = 194
      Height = 105
      Caption = ' Resumen total del oficio '
      TabOrder = 0
      object Label7: TLabel
        Left = 9
        Top = 38
        Width = 34
        Height = 13
        Caption = 'Validos'
      end
      object Label8: TLabel
        Left = 98
        Top = 18
        Width = 32
        Height = 13
        Caption = 'EMAIL'
      end
      object Label9: TLabel
        Left = 160
        Top = 18
        Width = 23
        Height = 13
        Caption = 'SMS'
      end
      object Label10: TLabel
        Left = 9
        Top = 59
        Width = 68
        Height = 13
        Caption = 'Inconsistentes'
      end
      object Label11: TLabel
        Left = 9
        Top = 81
        Width = 52
        Height = 13
        Caption = 'Total oficio'
      end
      object Label12: TLabel
        Left = 86
        Top = 59
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label13: TLabel
        Left = 86
        Top = 81
        Width = 3
        Height = 13
        Caption = ':'
      end
      object Label14: TLabel
        Left = 86
        Top = 38
        Width = 3
        Height = 13
        Caption = ':'
      end
      object edtemailvalido: TEdit
        Left = 97
        Top = 34
        Width = 34
        Height = 18
        AutoSize = False
        BiDiMode = bdRightToLeft
        Color = clMoneyGreen
        Enabled = False
        ParentBiDiMode = False
        TabOrder = 0
      end
      object edtemailinconsistente: TEdit
        Left = 97
        Top = 56
        Width = 34
        Height = 18
        AutoSize = False
        Color = clMoneyGreen
        Enabled = False
        TabOrder = 1
      end
      object edtsmsvalido: TEdit
        Left = 153
        Top = 34
        Width = 34
        Height = 18
        AutoSize = False
        Color = clMoneyGreen
        Enabled = False
        TabOrder = 2
      end
      object edtsmsinconsistente: TEdit
        Left = 153
        Top = 56
        Width = 34
        Height = 18
        AutoSize = False
        Color = clMoneyGreen
        Enabled = False
        TabOrder = 3
      end
      object edttotaloficio: TEdit
        Left = 126
        Top = 78
        Width = 34
        Height = 18
        AutoSize = False
        BiDiMode = bdLeftToRight
        Color = clMoneyGreen
        Enabled = False
        ParentBiDiMode = False
        TabOrder = 4
      end
    end
    object btnEnvSMS: TBitBtn
      Left = 307
      Top = 271
      Width = 85
      Height = 29
      Caption = 'Envio SMS'
      TabOrder = 1
      OnClick = btnEnvSMSClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object btninconsistencia: TBitBtn
      Left = 306
      Top = 322
      Width = 144
      Height = 29
      Caption = 'Exportar Inconsistencias'
      TabOrder = 2
      OnClick = btninconsistenciaClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object btnexpEMAIL: TBitBtn
      Left = 458
      Top = 322
      Width = 103
      Height = 29
      Caption = 'Exportar EMAIL'
      TabOrder = 3
      OnClick = btnexpEMAILClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000012170000121700000000000000000000DDDDDDD2D2D2
        D0D0D0CFCFCFCDCDCDCCCCCCCACACAC9C9C9C7C7C7C6C6C6C4C4C4C2C2C2C1C1
        C1C0C0C0BEBEBEBCBCBCDEDEDED4D4D4D0D0D0CFCFCFCFCFCFCDCDCDCBCBCBCA
        CACAC8C8C8C6C6C6C5C5C5C4C4C4C2C2C2C0C0C0BDBDBDBBBBBBDFDFDFD6D6D6
        D3D3D3CFCFCFCECECECECECECDCDCDCBCBCBCACACAC8C8C8C6C6C6C5C5C5C1C1
        C1BEBEBEBDBDBDBCBCBCE0E0E0D6D6D6D5D5D5D3D3D3CFCFCFCCCCCCCDCDCDCE
        CECECCCCCCCBCBCBC6C6C6C2C2C2C0C0C0C0C0C0BEBEBEBDBDBDE1E1E1D8D8D8
        D5D5D5D4D4D4D1D1D1D0D0D0CECECEC5C5C5CBCBCBCACACAC8C8C8C4C4C4C2C2
        C2C0C0C0BFBFBFBEBEBEE2E2E2D9D9D9D6D6D6D4D4D4D7D7D7D4D4D4C5C5C5BC
        BCBCCECECE9D9D9DBEBEBEC7C7C7C3C3C3C1C1C1C0C0C0BEBEBEE2E2E2DADADA
        D8D8D8D8D8D8C6C6C69191919292927070704E4E4E4B4B4B646464C6C6C6C1C1
        C1C0C0C0C1C1C1BFBFBFE2E2E2DCDCDCD7D7D7D5D5D5B4B4B4878787717171C5
        C5C5A4A4A48E8E8E979797919191EAEAEAC6C6C6C0C0C0C2C2C2E4E4E4CFCFCF
        D5D5D5EBEBEBD7D7D7919191989898A2A2A2E2E2E2585858BEBEBE797979FAFA
        FAECECECCECECEB2B2B2D8D8D8C2C2C2DCDCDCEEEEEEF0F0F0949494BEBEBE9F
        9F9F9A9A9A9C9C9C868686949494F7F7F7EDEDEDE4E4E49C9C9CE5E5E5CCCCCC
        D3D3D3EDEDEDEFEFEFDBDBDB9B9B9BBDBDBDBABABAAAAAAA7A7A7AE4E4E4F3F3
        F3EFEFEFE6E6E6A9A9A9FEFEFEF3F3F3DFDFDFEAEAEAE9E9E9F1F1F1E9E9E9C3
        C3C3B1B1B1B2B2B2DFDFDFDCDCDCC9C9C9C0C0C0C6C6C6E7E7E7FEFEFEFEFEFE
        FAFAFAE7E7E7E7E7E7DFDFDFD8D8D8D4D4D4CECECEC3C3C3B3B3B3AEAEAEBBBB
        BBDBDBDBFBFBFBFEFEFEFEFEFEFEFEFEFDFDFDF9F9F9F7F7F7E2E2E2CFCFCFC0
        C0C0BBBBBBBCBCBCC3C3C3DADADAF7F7F7FEFEFEFEFEFEFEFEFEFEFEFEFEFEFE
        FEFEFEFEFEFEFEFEFEFEFEFEF7F7F7E1E1E1CFCFCFD7D7D7F0F0F0FEFEFEFEFE
        FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFD
        FDFDE4E4E4F9F9F9FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFE}
    end
    object chkHist: TCheckBox
      Left = 307
      Top = 300
      Width = 86
      Height = 17
      Caption = 'Detalle env'#237'o'
      TabOrder = 4
    end
    object btncerrar: TBitBtn
      Left = 608
      Top = 271
      Width = 73
      Height = 30
      Caption = 'Cerrar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Century Gothic'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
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
    object btnexpSMS: TBitBtn
      Left = 457
      Top = 271
      Width = 104
      Height = 29
      Caption = 'Exportar MOVIL'
      TabOrder = 6
      OnClick = btnexpSMSClick
      Glyph.Data = {
        D6020000424DD6020000000000003600000028000000100000000E0000000100
        180000000000A0020000C40E0000C40E00000000000000000000FBFBFBF0F0F0
        ADADAD494949CAC9C9CECFCFCDCECECDCECECECFCFD7D8D8FEFEFEFBFBFBFCFC
        FCFCFCFCFCFCFCFCFCFCF9F9F94D4E4E55565653545455575754555554555554
        5656565858585959828383FBFBFBFCFCFCFDFDFDFBFBFBFBFBFB9B9C9C565757
        7B7C7CEFEFEF9F9F9FF4F5F5EFEFEFB2B2B25657575657575A5B5BFDFDFDFCFC
        FCFBFBFBFCFCFCFCFCFC9D9D9D5657575354544B4C4C535454494A4A4B4C4C51
        52525859595557575A5B5BFDFDFDFBFBFBFBFBFBFCFCFCFBFBFB9C9C9C565757
        767777E7E7E7E8E8E8E9E9E9E7E7E7E6E6E6E4E4E45354545A5B5BFDFDFDFCFC
        FCFDFDFDFBFBFBFBFBFB9C9D9D565757727373CECECECDCDCDCCCDCDCECECE58
        59595556565657575A5B5BFDFDFDFFFFFF8D8E8EFFFFFFFCFCFCAFAFAF565757
        5556565253535253535253535253535556565657575657575B5C5CD3D3D35354
        54565757515252969696FCFCFC70707052535353545453545453545453545452
        5353525353555656F1F2F2595A5A515252515252555656525454F9F9F9FCFCFC
        FFFFFFFFFFFFFFFFFFFFFFFFF1F1F1F1F1F1F1F1F1F0F1F1F1F1F1F1F1F1F1F1
        F1F1F1F1666767555656FDFDFDFBFBFBFBFBFBFDFDFDFCFCFCFDFDFD50515152
        53534B4C4CCDCCCCC7C8C8C8C8C8C7C7C7C6C7C7626262555656FDFDFDFBFBFB
        FBFBFBFCFCFCFBFBFBFDFDFD5455555657574F50506869696769696667676768
        68686969575858555656FAFAFAFCFCFCFCFCFCFBFBFBFCFCFCFEFEFE5455554F
        5050FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6A6A6A555656FCFCFCFCFCFC
        FCFCFCFCFCFCFCFCFCFCFCFC6263635758584C4D4D4C4D4D4C4D4D4C4E4E4C4D
        4D4C4D4D5455554B4C4CFDFDFDFBFBFBFBFBFBFFFFFFFCFCFCF9F9F9FEFEFE98
        9999878787878787878888878888878787878787848484EAEAEA}
    end
    object dbgExporta: TwwDBGrid
      Left = 5
      Top = 10
      Width = 674
      Height = 255
      DisableThemesInTitle = False
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = DM1.dsReporte
      Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 7
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      OnCalcCellColors = dbgExportaCalcCellColors
      OnDblClick = dbgExportaDblClick
    end
    object BitBtn1: TBitBtn
      Left = 213
      Top = 271
      Width = 89
      Height = 29
      Caption = 'Editar SMS'
      TabOrder = 8
      OnClick = BitBtn1Click
      Glyph.Data = {
        76040000424D7604000000000000360000002800000016000000100000000100
        1800000000004004000000000000000000000000000000000000FEFFFFFACD95
        FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFF
        FFF99110F98600FAD6A7FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        0000FFFFFFFAC886FB8000FC7E00F98A03FAD8ABFCFFFFFBE0BBFBC683FAB661
        FBAD4FFBAE4FFAB763FBC888FBE3C1FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF0000FFFFFFFCF4E6FC7C00FB8A01FC8700FC8000FB7C00FB7F00FB82
        00FC8400FC8400FC8400FC8300FC8200FC7F00FA7B00FAA43AFAE5C5FFFFFFFF
        FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFF98D0AFC8800FC8A02FC8902FC8901FC
        8902FC8902FC8A02FC8A02FC8A02FC8A02FC8A02FC8902FC8901FC8500FB7C00
        F99925FCFFFFFFFFFFFFFFFF0000FFFFFFFBEBD3FB8500FC8900FC8300FC8200
        FC8500FB8901FC8300FC8800FC8600FC8700FC8700FC8400FC8700FC8200FC82
        00FC8800FC8500FA7E00FBF5E9FFFFFF0000FDFFFFFA7C00FC8800FB8700FAC7
        86FCD8AAFAAC4BFC7C00FBCC90FB8C06FBA945FB9418FC9D2AFBBF74FB981FFB
        D4A2FBCF97FA8D06FC8800FC8700F98100FDFFFF0000FBBB6BFC8300FC8901FA
        8200FBD9ABF9B055F6FFFFF39F38F6FDFFF3931CF5FCFFF7CB94F3B362F5E8D8
        F4A441F5C17EFACB8EFCFFFFFB7D00FC8901FC8100FAC8890000FA971EFC8800
        FC8A02FC8900FB7600FAAE4FFDFFFFF9A337FEF0DFF8AB4AFCF5E7FAF5E9F8B1
        58F8E1C1FC7800FA8600FCD8ACFEFFFFFB7D00FC8901FC8600FAA4390000FA94
        16FC8800FC8901FB7E00FCFAF3FDFBF8FBA945FC7600FBE5C8FBDFBCFCCB8EFC
        DDB6FBD8ACFBD4A3FA971DFEFFFFFBD9ADFA8900FC8700FC8A02FC8700FAA032
        0000FBAE51FC8500FC8901FA7E00FDFFFFFAAB49FAAE4EFB7D00FBDDB4FEFFFF
        F9A134F9AE4FFDFFFFFCCB8DFAB55FFCFFFFFB9619FAA740FC8600FC8A02FC83
        00FBBC6E0000FCF2E2FB7800FC8901FC8600FA9F31FBEAD3FCEBD5FA8900FAB3
        5CFCDDB8FB8200FB8700FBDEB9FAAD4FFB7C00F9CA8CFBF1E2FAC989FC8300FC
        8900FA7900FDFDFA0000FFFFFFF9CA8BFC7900FB8900FC8600FC8000FB8000FC
        8800FC8400FB8100FC8900FC8800FC8100FC8500FC8901FC8200FC7F00FC8300
        FC8800FB7800FBD9AEFFFFFF0000FFFFFFFFFFFFFAD8ABFA7E00FC8200FC8900
        FC8A02FC8A02FC8A02FC8A02FC8A02FC8A02FC8A02FC8A02FC8A02FC8A02FC88
        00FC8100FA8000FBE5C5FFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFEFFFFFAB8
        65F98000FC7E00FC8300FC8500FC8700FC8800FC8800FC8700FC8500FC8300FC
        7E00FA8200FABF75FEFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFEFFFFFCE5C7FAC480FBAD4FFA9F2EFB9820FA981FFAA031FBB052
        FBC785FBE9D0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000}
    end
  end
  object pnlHistMSM: TPanel
    Left = 704
    Top = 63
    Width = 633
    Height = 209
    TabOrder = 3
    Visible = False
    object Shape1: TShape
      Left = 1
      Top = 1
      Width = 631
      Height = 22
      Align = alTop
      Brush.Color = clNavy
      Pen.Color = clNavy
    end
    object Label15: TLabel
      Left = 8
      Top = 5
      Width = 177
      Height = 16
      Caption = 'Detalle de SMS enviados'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object dbgHistMSM: TwwDBGrid
      Left = 3
      Top = 27
      Width = 626
      Height = 179
      DisableThemesInTitle = False
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      KeyOptions = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 2
      TitleButtons = False
    end
    object Button1: TButton
      Left = 606
      Top = 4
      Width = 25
      Height = 17
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = Button1Click
    end
  end
  object dbgExcel: TDBGrid
    Left = 736
    Top = 8
    Width = 73
    Height = 45
    DataSource = DM1.dsReporte
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Visible = False
  end
  object pnltextoaenviar: TPanel
    Left = 784
    Top = 16
    Width = 369
    Height = 224
    BorderWidth = 2
    BorderStyle = bsSingle
    TabOrder = 6
    Visible = False
    object Label16: TLabel
      Left = 7
      Top = 29
      Width = 31
      Height = 13
      Caption = 'Movil: '
    end
    object Label17: TLabel
      Left = 7
      Top = 55
      Width = 40
      Height = 13
      Caption = 'Nombre:'
    end
    object StaticText1: TStaticText
      Left = 3
      Top = 3
      Width = 359
      Height = 17
      Align = alTop
      Alignment = taCenter
      Caption = 'SMS a enviar'
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
    end
    object gbTextoSMS: TGroupBox
      Left = 7
      Top = 75
      Width = 354
      Height = 109
      Caption = ' Texto a enviar '
      Enabled = False
      TabOrder = 1
      object metexto: TMemo
        Left = 5
        Top = 16
        Width = 345
        Height = 86
        TabOrder = 0
      end
    end
    object btnmuetextocerrar: TBitBtn
      Left = 284
      Top = 189
      Width = 75
      Height = 25
      Caption = 'Cerrar'
      TabOrder = 2
      OnClick = btnmuetextocerrarClick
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
    object pnlmovil: TPanel
      Left = 59
      Top = 24
      Width = 82
      Height = 23
      Enabled = False
      TabOrder = 3
      object edtmovil: TEdit
        Left = 1
        Top = 1
        Width = 80
        Height = 21
        TabOrder = 0
      end
    end
    object Panel1: TPanel
      Left = 59
      Top = 49
      Width = 119
      Height = 23
      Enabled = False
      TabOrder = 4
      object edtnombre: TEdit
        Left = 1
        Top = 1
        Width = 117
        Height = 21
        TabOrder = 0
      end
    end
    object pnlcartexto: TPanel
      Left = 8
      Top = 186
      Width = 143
      Height = 29
      Enabled = False
      TabOrder = 5
      object Label18: TLabel
        Left = 4
        Top = 8
        Width = 97
        Height = 13
        Caption = 'Caracteres del texto:'
      end
      object edtcartexto: TEdit
        Left = 110
        Top = 4
        Width = 29
        Height = 21
        TabOrder = 0
      end
    end
  end
  object pnleditaSMS: TPanel
    Left = 712
    Top = 280
    Width = 625
    Height = 165
    BorderWidth = 2
    BorderStyle = bsSingle
    TabOrder = 7
    object btneditaSMSsalir: TBitBtn
      Left = 457
      Top = 128
      Width = 75
      Height = 25
      Caption = 'Cerrar'
      TabOrder = 0
      OnClick = btneditaSMSsalirClick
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
    object StaticText2: TStaticText
      Left = 3
      Top = 3
      Width = 615
      Height = 17
      Align = alTop
      Alignment = taCenter
      Caption = 'Editar texto del SMS'
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object pnlME1: TPanel
      Left = 8
      Top = 24
      Width = 609
      Height = 23
      TabOrder = 2
      object Label19: TLabel
        Left = 6
        Top = 5
        Width = 30
        Height = 13
        Caption = 'ME1:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ME1: TMaskEdit
        Left = 41
        Top = 1
        Width = 521
        Height = 21
        TabOrder = 0
        OnChange = ME1Change
      end
      object ST1: TStaticText
        Left = 578
        Top = 2
        Width = 27
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 1
      end
    end
    object Panel2: TPanel
      Left = 8
      Top = 49
      Width = 609
      Height = 23
      TabOrder = 3
      object Label20: TLabel
        Left = 6
        Top = 5
        Width = 30
        Height = 13
        Caption = 'ME1:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ME2: TMaskEdit
        Left = 41
        Top = 1
        Width = 521
        Height = 21
        TabOrder = 0
        OnChange = ME1Change
      end
      object ST2: TStaticText
        Left = 578
        Top = 2
        Width = 27
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 1
      end
    end
    object Panel3: TPanel
      Left = 8
      Top = 74
      Width = 609
      Height = 23
      TabOrder = 4
      object Label21: TLabel
        Left = 6
        Top = 5
        Width = 30
        Height = 13
        Caption = 'ME1:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ME3: TMaskEdit
        Left = 41
        Top = 1
        Width = 521
        Height = 21
        TabOrder = 0
        OnChange = ME1Change
      end
      object ST3: TStaticText
        Left = 578
        Top = 2
        Width = 27
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 1
      end
    end
    object Panel4: TPanel
      Left = 8
      Top = 98
      Width = 609
      Height = 23
      TabOrder = 5
      object Label22: TLabel
        Left = 6
        Top = 5
        Width = 30
        Height = 13
        Caption = 'ME1:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ME4: TMaskEdit
        Left = 41
        Top = 1
        Width = 521
        Height = 21
        TabOrder = 0
        OnChange = ME1Change
      end
      object ST4: TStaticText
        Left = 578
        Top = 2
        Width = 27
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 1
      end
    end
    object btneditaSMSModificar: TBitBtn
      Left = 375
      Top = 127
      Width = 75
      Height = 25
      Caption = 'Modificar'
      TabOrder = 6
      OnClick = btneditaSMSModificarClick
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
    object STTOTAL: TStaticText
      Left = 576
      Top = 124
      Width = 37
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 7
    end
  end
end
