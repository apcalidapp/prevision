object Fpreviolote: TFpreviolote
  Left = 491
  Top = 150
  BorderStyle = bsDialog
  Caption = 'Previo del lote'
  ClientHeight = 799
  ClientWidth = 887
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
  OnClose = FormClose
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object btncerrar: TBitBtn
    Left = 803
    Top = 707
    Width = 80
    Height = 30
    Caption = 'Cerrar'
    TabOrder = 0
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
  object gbresforpago: TGroupBox
    Left = 2
    Top = 672
    Width = 357
    Height = 121
    Caption = ' Resumen por forma de pago '
    TabOrder = 1
    object dbgresforpag: TwwDBGrid
      Left = 7
      Top = 16
      Width = 345
      Height = 100
      DisableThemesInTitle = False
      Selected.Strings = (
        'TIPDESEID'#9'2'#9'C'#243'digo'
        'TIPDESEDES'#9'25'#9'Descripci'#243'n~tipo desembolso'
        'CANTIDAD'#9'5'#9'Cantidad'
        'MONTO'#9'10'#9'Monto~desembolso')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = dsformapago
      Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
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
  end
  object gbrestipben: TGroupBox
    Left = 361
    Top = 672
    Width = 357
    Height = 121
    Caption = ' Resumen por tipo de beneficio '
    TabOrder = 2
    object dbgrestipben: TwwDBGrid
      Left = 7
      Top = 16
      Width = 345
      Height = 100
      DisableThemesInTitle = False
      Selected.Strings = (
        'TIPBENEF'#9'2'#9'C'#243'digo'#9#9
        'BENEFDES'#9'25'#9'Descripci'#243'n~tipo beneficio'#9#9
        'CANTIDAD'#9'5'#9'Cantidad'#9#9
        'MONTO'#9'10'#9'Monto~desembolsado'#9#9)
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = dsbeneficio
      Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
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
  end
  object gbdespendientes: TGroupBox
    Left = 1
    Top = 132
    Width = 881
    Height = 237
    Caption = ' Desembolsos pendientes '
    TabOrder = 3
    object dbgprevio: TwwDBGrid
      Left = 5
      Top = 16
      Width = 868
      Height = 215
      DisableThemesInTitle = False
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = DM1.dsQry26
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
      OnDblClick = dbgprevioDblClick
    end
  end
  object gblotprevio: TGroupBox
    Left = 2
    Top = 442
    Width = 881
    Height = 227
    Caption = ' Lote previo '
    TabOrder = 4
    object dbgloteprevio: TwwDBGrid
      Left = 5
      Top = 16
      Width = 868
      Height = 205
      DisableThemesInTitle = False
      Selected.Strings = (
        'FECHA_CARGO_EXPED'#9'10'#9'Fecha~car.exp.'#9#9
        'NUMERO_CARGO_EXPED'#9'12'#9'N'#250'mero~car.exp.'#9#9
        'PVSLBENNR'#9'11'#9'N'#250'mero~beneficio'#9#9
        'ORI_SOL'#9'11'#9'Origen~solicitud'#9#9
        'FLAREP'#9'1'#9'Reprogramado'#9#9
        'BENEFDES'#9'22'#9'Tipo de~beneficio'#9#9
        'PVSLNVOU'#9'7'#9'Voucher~de pago'#9#9
        'DNICOB'#9'9'#9'DNI~beneficiario'#9#9
        'APENOMCOB'#9'45'#9'Apellidos y nombre~beneficiario'#9#9
        'PVSLMONTO'#9'14'#9'Monto~desembolsar'#9#9
        'BANCONOM'#9'20'#9'Banco'#9#9
        'TIPDESEDES'#9'25'#9'Forma de~desembolso'#9#9)
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = dslote
      Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 2
      TitleButtons = False
      OnDblClick = dbgloteprevioDblClick
    end
  end
  object btngenerar: TBitBtn
    Left = 793
    Top = 672
    Width = 89
    Height = 30
    Caption = 'Generar lote'
    TabOrder = 5
    OnClick = btngenerarClick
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
  object gbseleccionar: TGroupBox
    Left = 2
    Top = 371
    Width = 321
    Height = 69
    Caption = ' Procesar '
    TabOrder = 6
    object rgseleccionmaxima: TRadioGroup
      Left = 4
      Top = 13
      Width = 109
      Height = 52
      Caption = ' Seleccionar '
      Items.Strings = (
        'maximo registro'
        'm'#225'ximo monto')
      TabOrder = 0
      OnClick = rgseleccionmaximaClick
    end
    object gbcantidad: TGroupBox
      Left = 117
      Top = 13
      Width = 108
      Height = 52
      TabOrder = 1
      object edtCantidad: TwwDBEdit
        Left = 5
        Top = 14
        Width = 78
        Height = 22
        BorderStyle = bsNone
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        Frame.Enabled = True
        Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
        ParentFont = False
        TabOrder = 0
        UnboundDataType = wwDefault
        UnboundAlignment = taRightJustify
        WantReturns = False
        WordWrap = False
      end
    end
    object btnanade: TBitBtn
      Left = 230
      Top = 17
      Width = 80
      Height = 30
      Caption = 'A'#241'adir'
      TabOrder = 2
      OnClick = btnanadeClick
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
  object rgbuscar: TRadioGroup
    Left = 2
    Top = 7
    Width = 156
    Height = 61
    Caption = ' Buscando registro '
    Items.Strings = (
      'Por Apellido y nombre(s)'
      'Por DNI'
      'Por N'#250'mero de liquidaci'#243'n')
    TabOrder = 7
    OnClick = rgbuscarClick
  end
  object gbbusca: TGroupBox
    Left = 2
    Top = 71
    Width = 72
    Height = 43
    TabOrder = 8
    object edtbuscar: TEdit
      Left = 5
      Top = 13
      Width = 60
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
      OnExit = edtbuscarExit
    end
  end
  object pnlregistro: TPanel
    Left = 214
    Top = 152
    Width = 407
    Height = 190
    BorderStyle = bsSingle
    Color = clTeal
    TabOrder = 9
    object gbregistro: TGroupBox
      Left = 5
      Top = 5
      Width = 393
      Height = 177
      Caption = ' Detalle del registro '
      Color = clMoneyGreen
      ParentColor = False
      TabOrder = 0
      object Label2: TLabel
        Left = 4
        Top = 49
        Width = 102
        Height = 13
        Caption = 'Apellidos y nombre(s):'
      end
      object Label3: TLabel
        Left = 4
        Top = 24
        Width = 22
        Height = 13
        Caption = 'DNI:'
      end
      object Label4: TLabel
        Left = 4
        Top = 73
        Width = 74
        Height = 13
        Caption = 'Forma de pago:'
      end
      object Label5: TLabel
        Left = 4
        Top = 98
        Width = 34
        Height = 13
        Caption = 'Banco:'
      end
      object Label6: TLabel
        Left = 4
        Top = 128
        Width = 33
        Height = 13
        Caption = 'Monto:'
      end
      object Panel1: TPanel
        Left = 109
        Top = 19
        Width = 95
        Height = 23
        TabOrder = 0
        object mednicob: TMaskEdit
          Left = 1
          Top = 1
          Width = 93
          Height = 21
          TabOrder = 0
        end
      end
      object Panel2: TPanel
        Left = 109
        Top = 44
        Width = 279
        Height = 23
        TabOrder = 1
        object meapenomcob: TMaskEdit
          Left = 1
          Top = 1
          Width = 276
          Height = 21
          TabOrder = 0
        end
      end
      object Panel3: TPanel
        Left = 109
        Top = 69
        Width = 279
        Height = 23
        TabOrder = 2
        object meforpagodes: TMaskEdit
          Left = 1
          Top = 1
          Width = 276
          Height = 21
          TabOrder = 0
        end
      end
      object Panel4: TPanel
        Left = 109
        Top = 95
        Width = 279
        Height = 23
        TabOrder = 3
        object mebancodes: TMaskEdit
          Left = 1
          Top = 1
          Width = 276
          Height = 21
          TabOrder = 0
        end
      end
      object Panel5: TPanel
        Left = 109
        Top = 120
        Width = 95
        Height = 23
        TabOrder = 4
        object memonto: TMaskEdit
          Left = 1
          Top = 1
          Width = 93
          Height = 21
          TabOrder = 0
        end
      end
      object btnaceptar: TBitBtn
        Left = 224
        Top = 142
        Width = 80
        Height = 30
        TabOrder = 5
        OnClick = btnaceptarClick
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
      object bntncerrar: TBitBtn
        Left = 307
        Top = 142
        Width = 80
        Height = 30
        Caption = 'Cerrar'
        TabOrder = 6
        OnClick = bntncerrarClick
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
  end
  object GroupBox1: TGroupBox
    Left = 400
    Top = 0
    Width = 482
    Height = 130
    Caption = ' Resumen pendiente '
    TabOrder = 10
    object dbgresumenpendiente: TwwDBGrid
      Left = 7
      Top = 16
      Width = 466
      Height = 108
      DisableThemesInTitle = False
      Selected.Strings = (
        'TIPDESEABR'#9'25'#9'Tipo de~desembolso'
        'BANCONOM'#9'20'#9'Descripci'#243'n~banco'#9'F'
        'CANTIDAD'#9'10'#9'Cantidad'
        'PVSLMONTO'#9'14'#9'Monto~desembolsar')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = dsrespen
      Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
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
  end
  object Panel6: TPanel
    Left = 638
    Top = 372
    Width = 245
    Height = 30
    BorderStyle = bsSingle
    Color = clTeal
    Enabled = False
    TabOrder = 11
    object edtliqpendientes: TEdit
      Left = 2
      Top = 2
      Width = 236
      Height = 21
      TabOrder = 0
    end
  end
  object btnAExcel: TBitBtn
    Left = 721
    Top = 672
    Width = 70
    Height = 30
    Caption = 'A Excel'
    TabOrder = 12
    OnClick = btnAExcelClick
    Glyph.Data = {
      E6040000424DE604000000000000360000002800000014000000140000000100
      180000000000B0040000C40E0000C40E00000000000000000000FFFFFFFFFFFF
      FDFEFDE9F4E8CDE9CCB2DCB197CF947DC27968BA645AB45653B04F43A83FFAFC
      FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB7DEB56ABB674EAE4A40
      A73B3EA73945A9404BAD474FAE4B51AF4C50AF4C50AF4C4CAD4875BF7279C276
      7CC37A7EC47B78C27679C27679C2767DC37A6BBC6849AC454EAE4A50AF4C50AF
      4C50AF4C50AF4C50AF4C50AF4C50AF4C50AF4C45AA41CDE8CDD5ECD5A4D5A192
      CC8FD9EDD8D5ECD5D5ECD5A9D7A872BF6F4EAE4A50AF4C50AF4C50AF4C50AF4C
      50AF4C50AF4C50AF4C50AF4C50AF4C44A940E5F3E4ECF6EBB5DDB3A2D49FEFF7
      EFECF6EBECF6EBBBE0B972BF6F4EAE4A50AF4C50AF4C4EAE4A50AF4C50AF4C50
      AF4C4EAE4A50AF4C50AF4C4DAD4969BB666DBC6A62B75F5DB55A6EBC6B6DBC6A
      6DBC6A63B76072BF6F4EAE4A50AF4B51AE4D6DBB6A4DAD4A50AF4C4CAC4873BF
      704CAC4850AF4C42A83EFFFFFFFFFFFFC1E3C0B3DBB1FFFFFFFFFFFFFFFFFFC9
      E6C872BF6F4EAE4A4FAF4B45A941F3F6F244AA404AAC4673BE6FCBE5CA41A83C
      50AF4C4BAC478DCA8B92CE917BC37972BE6E94CF9292CE9192CE917DC37B72BF
      6F4EAE4A50AF4C49AC4688C885CAE5C93CA638F1F8F253B04F50AF4C50AF4C48
      AB44A1D4A0A9D7A68AC9867DC37AABD8A8A9D7A6A9D7A68CCA8A73BF704FAE4B
      51AF4D51AF4D47AA42ECF4ECDDEEDCAFD9AE4CAD4851AF4D51AF4D43A93FF9FC
      FAFFFFFFC2E3C0AED9ACFFFFFFFFFFFFFFFFFFC9E6C873BF704FAE4B51AF4D51
      AF4D4BAC4766B762FFFFFF3DA63950AF4C51AF4D51AF4D4EAD4A6ABA676EBC6B
      63B7605EB55B6FBC6C6EBC6B6EBC6B64B76173BF704FAE4B51AF4D51AF4D46AA
      41E0EFE0EBF3EBA1D29E4CAD4851AF4D51AF4D44A93FF7FBF7FFFFFFC2E3C0AC
      D9AAFFFFFFFFFFFFFFFFFFC9E6C772BF6F4EAE4A50AF4C4CAC4881C47ED4EAD3
      41A73DF7F9F84FAF4B50AF4C50AF4C47AB43B3DBB1B9DFB794CE9186C884BBE0
      B9B9DFB7B9DFB798D09672BF6F4EAE4A50AF4C43A93FEEF5ED49AC4547AA437C
      C378BEE0BD42A83D50AF4C4CAD4878C0757CC2796CBB6966B8627DC37A7CC279
      7CC2796DBC6B72BF6F4EAE4A50AF4B51AF4D79C1764CAD4851AF4D4CAD4882C5
      7F4AAC4650AF4C42A83EFFFFFFFFFFFFC1E3C0B3DBB1FFFFFFFFFFFFFFFFFFC9
      E6C872BF6F4EAE4A50AF4C50AF4C4CAC4750AF4C50AF4C50AF4C4BAD4650AF4C
      50AF4C4CAD4878C1767FC47B6EBC6A66B86380C47C7FC47B7FC47B6FBC6C71BE
      6E4EAE4A50AF4C50AF4C50AF4C50AF4C50AF4C50AF4C50AF4C50AF4C50AF4C44
      A940DDEFDDE9F5E9B3DCB19ED29BEDF6EDE9F5E9E9F5E9B9DFB88ECC8C52AF4E
      49AB4446AB424AAC464FAE4B50AF4C50AF4C50AF4C50AF4C50AF4C45AA40D7ED
      D8DEF0DDAAD8A898CF96E1F1E1DEF0DDDEF0DDB0DBAEFDFEFDF9FCF9E2F1E2A9
      D7A76DBC6946AA423EA73A48AA444FAF4B50AF4C50AF4C4FAE4B62B65E64B860
      67B96469BA6664B86064B86064B86067B964FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFF5FAF5D0E9CEA9D7A77CC2795AB4574BAC473EA73AF7FCF8FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFE4F2E37AC277FDFDFCFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF}
  end
  object cdslote: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'ASOID'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PVSLBENNR'
        DataType = ftString
        Size = 11
      end
      item
        Name = 'DNICOB'
        DataType = ftString
        Size = 8
      end
      item
        Name = 'APENOMCOB'
        DataType = ftString
        Size = 149
      end
      item
        Name = 'PVSLNVOU'
        DataType = ftString
        Size = 7
      end
      item
        Name = 'FORPAGOID'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'TIPDESEDES'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'BANCOID'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'BANCONOM'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PVSLMONTO'
        DataType = ftFloat
      end
      item
        Name = 'TIPBENEF'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'FILA'
        DataType = ftString
        Size = 18
      end
      item
        Name = 'BENEFDES'
        DataType = ftString
        Size = 40
      end
      item
        Name = 'FLAREP'
        DataType = ftString
        Size = 1
      end
      item
        Name = 'FORSOLBEN'
        DataType = ftString
        Size = 1
      end
      item
        Name = 'ORI_SOL'
        DataType = ftString
        Size = 11
      end
      item
        Name = 'NUMERO_CARGO_EXPED'
        DataType = ftString
        Size = 12
      end
      item
        Name = 'FECHA_CARGO_EXPED'
        DataType = ftDate
      end
      item
        Name = 'PVSLSEC'
        DataType = ftInteger
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 639
    Top = 407
    Data = {
      290200009619E0BD01000000180000001300000000000300000029020541534F
      49440100490000000100055749445448020002000A00095056534C42454E4E52
      0100490000000100055749445448020002000B0006444E49434F420100490000
      000100055749445448020002000800094150454E4F4D434F4201004900000001
      00055749445448020002009500085056534C4E564F5501004900000001000557
      4944544802000200070009464F525041474F4944010049000000010005574944
      54480200020002000A5449504445534544455301004900000001000557494454
      48020002001E000742414E434F49440100490000000100055749445448020002
      0002000842414E434F4E4F4D0100490000000100055749445448020002001400
      095056534C4D4F4E544F08000400000000000854495042454E45460100490000
      0001000557494454480200020002000446494C41010049000000010005574944
      54480200020012000842454E4546444553010049000000010005574944544802
      000200280006464C415245500100490000000100055749445448020002000100
      09464F52534F4C42454E0100490000000100055749445448020002000100074F
      52495F534F4C0100490000000100055749445448020002000B00124E554D4552
      4F5F434152474F5F45585045440100490000000100055749445448020002000C
      001146454348415F434152474F5F45585045440400060000000000075056534C
      53454304000100000000000000}
  end
  object dslote: TDataSource
    DataSet = cdslote
    Left = 647
    Top = 415
  end
  object cdsformapago: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'TIPDESEID'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'TIPDESEDES'
        DataType = ftString
        Size = 35
      end
      item
        Name = 'CANTIDAD'
        DataType = ftInteger
      end
      item
        Name = 'MONTO'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 695
    Top = 407
    Data = {
      760000009619E0BD010000001800000004000000000003000000760009544950
      44455345494401004900000001000557494454480200020002000A5449504445
      534544455301004900000001000557494454480200020023000843414E544944
      41440400010000000000054D4F4E544F08000400000000000000}
  end
  object dsformapago: TDataSource
    DataSet = cdsformapago
    Left = 703
    Top = 415
  end
  object cdsbeneficio: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'TIPBENEF'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'BENEFDES'
        DataType = ftString
        Size = 25
      end
      item
        Name = 'CANTIDAD'
        DataType = ftInteger
      end
      item
        Name = 'MONTO'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 751
    Top = 407
    Data = {
      730000009619E0BD010000001800000004000000000003000000730008544950
      42454E454601004900000001000557494454480200020002000842454E454644
      455301004900000001000557494454480200020019000843414E544944414404
      00010000000000054D4F4E544F08000400000000000000}
  end
  object dsbeneficio: TDataSource
    DataSet = cdsbeneficio
    Left = 759
    Top = 415
  end
  object cdsrespen: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'FORPAGOID'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'TIPDESEABR'
        DataType = ftString
        Size = 25
      end
      item
        Name = 'BANCOID'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'BANCONOM'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'CANTIDAD'
        DataType = ftInteger
      end
      item
        Name = 'PVSLMONTO'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 344
    Top = 8
    Data = {
      B30000009619E0BD010000001800000006000000000003000000B30009464F52
      5041474F494401004900000001000557494454480200020002000A5449504445
      534541425201004900000001000557494454480200020019000742414E434F49
      4401004900000001000557494454480200020002000842414E434F4E4F4D0100
      4900000001000557494454480200020014000843414E54494441440400010000
      000000095056534C4D4F4E544F08000400000000000000}
  end
  object dsrespen: TDataSource
    DataSet = cdsrespen
    Left = 352
    Top = 16
  end
end
