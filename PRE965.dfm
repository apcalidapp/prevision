object Fenviomasivoliq: TFenviomasivoliq
  Left = 385
  Top = 276
  BorderStyle = bsDialog
  Caption = 'Env'#237'o masivo de Liquidaciones de Beneficios'
  ClientHeight = 508
  ClientWidth = 745
  Color = 9090478
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel
    Left = 200
    Top = 472
    Width = 83
    Height = 20
    Caption = 'Registros:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblregistros: TLabel
    Left = 285
    Top = 472
    Width = 6
    Height = 20
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ImagenFoto: TImage
    Left = 1352
    Top = 56
    Width = 105
    Height = 105
    Visible = False
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 6
    Width = 713
    Height = 105
    Caption = 'Filtro General:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 20
      Width = 150
      Height = 16
      Caption = 'Fecha de Liquidaci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 9
      Top = 46
      Width = 42
      Height = 16
      Caption = 'Inicio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 9
      Top = 77
      Width = 39
      Height = 16
      Caption = 'Final:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 183
      Top = 20
      Width = 139
      Height = 16
      Caption = 'Tipo de Liquidaci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 183
      Top = 72
      Width = 59
      Height = 16
      Caption = 'Usuario:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbtFecini: TwwDBDateTimePicker
      Left = 56
      Top = 38
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ShowButton = True
      TabOrder = 0
    end
    object dbtFecfin: TwwDBDateTimePicker
      Left = 56
      Top = 70
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ShowButton = True
      TabOrder = 4
    end
    object rdgSaldos: TRadioGroup
      Left = 380
      Top = 11
      Width = 110
      Height = 69
      Items.Strings = (
        'Con Saldo'
        'Sin Saldo'
        'Todos')
      TabOrder = 2
    end
    object btnFiltrar: TBitBtn
      Left = 629
      Top = 42
      Width = 77
      Height = 28
      Hint = 'Procesa Informaci'#243'n'
      Caption = '&Filtrar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHotLight
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnFiltrarClick
      Glyph.Data = {
        E6040000424DE604000000000000360000002800000014000000140000000100
        180000000000B0040000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5656604747000D0D0BFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF42425CFFFF001A1A0DFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFEEEEF0696987CCCC443F3F00CDCDDEFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFEEEEF064646BFFFF81E5E565A5A547353500CCCCD7FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF50
        506FFFFF7CFFFF81E7E75CABAB67A3A345383800D3D3E3FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE9E9EC575763FFFF89FFFF
        92FFFF96E2E26BBBBB70A7A771A8A849262600D4D4E4FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF676769FFFF84EEEE79F0F089EEEE87
        C8C85AA9A95F96965D99995BA7A73E444400D3D3D6FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF00000698985F73735816162A1818265656637C7C8783
        838B303037121220191900454500000000D4D4DEFFFFFFFFFFFFFFFFFFFFFFFF
        FBFBFF1F1F0D5A5A003737009696A2E9E9E9EFEFEFD9D9D9B5B5B5C8C8C88E8E
        8E85858A4444078080008181003D3D00CCCCD7FFFFFFFFFFFFF9F9FE3A3A1288
        88009494004D4D38DADADED8D8D8CACACAABABABACACACF1F1F1424242B5B5B5
        1B1B339A9A008787008F8F00424200D1D1D8FFFFFFECECF31E1E009595006262
        00818190B7B7B7A9A9A9D1D1D1D6D6D6D4D4D4E4E4E44E4E4EABABABBBBBC10B
        0B009393008B8B005A5A00A0A0ABFFFFFFFFFFFF737370707000242400C5C5CA
        AEAEAED7D7D7DADADAD3D3D3DADADADCDCDC747474D5D5D5A5A5A76262636C6C
        007575004B4B32FDFDFFFFFFFFFFFFFFFFFFFF666673737379CBCBCBC9C9C9EF
        EFEFBFBFBFC1C1C1F0F0F0373737FCFCFCD5D5D5A0A0A08484893D3D09727285
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF424242E1E1E1D3D3D3E9E9E9A8A8A8BBBB
        BBBCBCBCC3C3C3242424F2F2F2E6E6E6C5C5C5AAAAAA2B2B31FFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFA9A9A9B0B0B0EBEBEBDFDFDFFFFFFFBDBDBD4B4B4B5A5A5A
        000000D2D2D2EDEDEDEEEEEEF8F8F8CCCCCC606060B5B5B5FFFFFFFFFFFFFFFF
        FFFFFFFF7A7A7A7777770606062828281A1A1A737373AFAFAFACACACFFFFFFFF
        FFFF9393937A7A7A6565654545455E5E5E323232FFFFFFFFFFFFFFFFFFF3F3F3
        3939396E6E6EB1B1B1AFAFAFACACACC5C5C5ACACAC1C1C1C3D3D3D484848C9C9
        C9BEBEBEF4F4F4FFFFFFE2E2E2484848E8E8E8FFFFFFFFFFFFFDFDFD4848483B
        3B3BA7A7A7AAAAAAA8A8A8D9D9D9EAEAEAF3F3F3EEEEEEFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF626262FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFCACACA2B2B
        2B7D7D7D818181E1E1E1F7F7F7F4F4F4EBEBEBFFFFFFE9E9E9BCBCBCCBCBCB30
        3030474747FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0A0A0
        A2A2A24444444646464545454E4E4E4949497C7C7CA5A5A5969696FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF}
    end
    object DBLTipoBeneficio: TwwDBLookupCombo
      Left = 186
      Top = 39
      Width = 43
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'TIPBENEF'#9'2'#9'C'#243'digo de~Beneficio'#9#9
        'BENEFDES'#9'20'#9'Tipo de~Beneficio'#9#9)
      LookupField = 'BENEFDES'
      ParentFont = False
      TabOrder = 1
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLTipoBeneficioChange
    end
    object Panel1: TPanel
      Left = 235
      Top = 39
      Width = 131
      Height = 23
      Caption = 'Panel1'
      TabOrder = 5
      object edtdesbeneficio: TEdit
        Left = 1
        Top = 1
        Width = 128
        Height = 24
        Color = 12975869
        TabOrder = 0
      end
    end
    object chkemail: TCheckBox
      Left = 381
      Top = 83
      Width = 182
      Height = 17
      Caption = 'Solo con email validos'
      TabOrder = 6
    end
    object dblUsuario: TwwDBLookupCombo
      Left = 253
      Top = 70
      Width = 115
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'USUARIO'#9'18'#9'Usuario'#9#9)
      LookupField = 'USUARIO'
      ParentFont = False
      TabOrder = 7
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
    end
    object rdgEnviados: TRadioGroup
      Left = 498
      Top = 11
      Width = 121
      Height = 70
      Items.Strings = (
        'No Enviados'
        'Si Enviados'
        'Todos')
      TabOrder = 8
    end
  end
  object GroupBox2: TGroupBox
    Left = 16
    Top = 173
    Width = 713
    Height = 292
    TabOrder = 1
    object dbgenviapdf: TwwDBGrid
      Left = 9
      Top = 13
      Width = 696
      Height = 270
      HelpType = htKeyword
      DisableThemesInTitle = False
      ControlInfoInDataset = False
      MemoAttributes = [mSizeable, mWordWrap, mGridShow]
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 1
      ShowHorzScrollBar = True
      EditControlOptions = [ecoCheckboxSingleClick, ecoSearchOwnerForm]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyOptions = [dgAllowInsert]
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
      ParentFont = False
      TabOrder = 0
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 2
      TitleButtons = False
      UseTFields = False
      OnCalcCellColors = dbgenviapdfCalcCellColors
      OnDblClick = dbgenviapdfDblClick
    end
  end
  object grbAsociados: TGroupBox
    Left = 16
    Top = 114
    Width = 713
    Height = 54
    Caption = 'Por Asociado: '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object EdtCodMod: TEdit
      Left = 15
      Top = 18
      Width = 94
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnChange = EdtCodModChange
      OnExit = EdtCodModExit
      OnKeyPress = EdtCodModKeyPress
    end
    object BitBuscar: TBitBtn
      Left = 115
      Top = 17
      Width = 23
      Height = 24
      Caption = '...'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = BitBuscarClick
    end
    object Panel3: TPanel
      Left = 143
      Top = 18
      Width = 436
      Height = 23
      Enabled = False
      TabOrder = 2
      object edtNomGen: TEdit
        Left = 1
        Top = 1
        Width = 433
        Height = 21
        Color = 12975869
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
    end
  end
  object pnlSeleccion: TPanel
    Left = 750
    Top = 206
    Width = 673
    Height = 243
    Color = 9090478
    TabOrder = 3
    Visible = False
    object Shape1: TShape
      Left = 1
      Top = 1
      Width = 671
      Height = 20
      Align = alTop
      Brush.Color = 8404992
    end
    object Label7: TLabel
      Left = 7
      Top = 4
      Width = 134
      Height = 13
      Caption = 'Selecci'#243'n del Asociado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object GbAsociados: TGroupBox
      Left = 7
      Top = 25
      Width = 656
      Height = 209
      Caption = 'Buscar'
      Color = 10207162
      ParentColor = False
      TabOrder = 0
      object BitMostrar: TBitBtn
        Left = 449
        Top = 40
        Width = 99
        Height = 27
        Caption = 'Resultados'
        TabOrder = 1
        OnClick = BitMostrarClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333033333
          33333333373F33333333333330B03333333333337F7F33333333333330F03333
          333333337F7FF3333333333330B00333333333337F773FF33333333330F0F003
          333333337F7F773F3333333330B0B0B0333333337F7F7F7F3333333300F0F0F0
          333333377F73737F33333330B0BFBFB03333337F7F33337F33333330F0FBFBF0
          3333337F7333337F33333330BFBFBFB033333373F3333373333333330BFBFB03
          33333337FFFFF7FF3333333300000000333333377777777F333333330EEEEEE0
          33333337FFFFFF7FF3333333000000000333333777777777F33333330000000B
          03333337777777F7F33333330000000003333337777777773333}
        NumGlyphs = 2
      end
      object gbBuscar: TGroupBox
        Left = 11
        Top = 30
        Width = 133
        Height = 40
        TabOrder = 0
        object edtBuscar: TEdit
          Left = 9
          Top = 11
          Width = 114
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
        end
      end
      object dtgAsociado: TwwDBGrid
        Left = 11
        Top = 75
        Width = 634
        Height = 123
        DisableThemesInTitle = False
        Selected.Strings = (
          'ASOCODMOD'#9'15'#9'Cod.Modular'
          'ASOCODAUX'#9'6'#9'Orden'
          'ASOAPENOM'#9'50'#9'Apellidos y Nombres'#9'F'
          'USEID'#9'3'#9'Use'
          'UPROID'#9'3'#9'Lug.Proceso'
          'ASODNI'#9'10'#9'D.N.I.')
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
        ParentFont = False
        TabOrder = 2
        TitleAlignment = taLeftJustify
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        TitleLines = 1
        TitleButtons = False
        OnDblClick = dtgAsociadoDblClick
      end
      object BitSalir: TBitBtn
        Left = 555
        Top = 40
        Width = 91
        Height = 27
        Caption = '&Salir'
        TabOrder = 3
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
      object rbtApeNom: TRadioButton
        Left = 217
        Top = 12
        Width = 152
        Height = 17
        Caption = 'Apellidos y Nombres(D.N.I.)'
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        TabStop = True
        OnClick = rbtApeNomClick
      end
      object rbtDni: TRadioButton
        Left = 383
        Top = 12
        Width = 57
        Height = 17
        Caption = 'D.N.I.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        OnClick = rbtDniClick
      end
      object rbtCuenta: TRadioButton
        Left = 438
        Top = 12
        Width = 96
        Height = 17
        Caption = 'Cuenta Ahorros'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = rbtCuentaClick
      end
      object rbtCodMod: TRadioButton
        Left = 547
        Top = 13
        Width = 89
        Height = 17
        Caption = 'Codigo Modular'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
        OnClick = rbtCodModClick
      end
    end
    object Button1: TButton
      Left = 652
      Top = 3
      Width = 19
      Height = 16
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
  object btncerrar: TBitBtn
    Left = 650
    Top = 472
    Width = 79
    Height = 24
    Caption = 'Cerrar'
    TabOrder = 4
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
  object BitBtn1: TBitBtn
    Left = 466
    Top = 472
    Width = 87
    Height = 24
    Caption = 'Env. Marcados'
    TabOrder = 5
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 560
    Top = 472
    Width = 81
    Height = 24
    Caption = 'Env. Todos'
    TabOrder = 6
    OnClick = BitBtn2Click
  end
  object pnlCorreo: TPanel
    Left = 776
    Top = 8
    Width = 521
    Height = 505
    Caption = 'pnlCorreo'
    Color = 9090478
    TabOrder = 7
    Visible = False
    object Shape2: TShape
      Left = 1
      Top = 1
      Width = 519
      Height = 20
      Align = alTop
      Brush.Color = 8404992
    end
    object GroupBox3: TGroupBox
      Left = 16
      Top = 73
      Width = 489
      Height = 56
      Caption = 'Asuntos: '
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object MemAsunto: TMemo
        Left = 8
        Top = 16
        Width = 473
        Height = 33
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
    end
    object GroupBox4: TGroupBox
      Left = 15
      Top = 135
      Width = 489
      Height = 74
      Caption = 'Saludo: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object MemSaludo: TMemo
        Left = 8
        Top = 16
        Width = 473
        Height = 49
        OEMConvert = True
        ScrollBars = ssVertical
        TabOrder = 0
        OnKeyPress = MemSaludoKeyPress
      end
    end
    object GroupBox5: TGroupBox
      Left = 16
      Top = 26
      Width = 369
      Height = 43
      Caption = 'Email'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object edtemail: TEdit
        Left = 11
        Top = 15
        Width = 350
        Height = 24
        TabOrder = 0
      end
    end
    object BitBtn3: TBitBtn
      Left = 429
      Top = 475
      Width = 75
      Height = 25
      Caption = 'Actualiza'
      TabOrder = 3
      OnClick = BitBtn3Click
    end
    object Button2: TButton
      Left = 498
      Top = 3
      Width = 19
      Height = 16
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = Button2Click
    end
    object GroupBox6: TGroupBox
      Left = 15
      Top = 213
      Width = 489
      Height = 116
      Caption = 'Mensaje:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      object MemMensaje: TMemo
        Left = 8
        Top = 16
        Width = 473
        Height = 89
        ScrollBars = ssVertical
        TabOrder = 0
        OnKeyPress = MemMensajeKeyPress
      end
    end
    object GroupBox7: TGroupBox
      Left = 15
      Top = 334
      Width = 489
      Height = 74
      Caption = 'Despedida: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      object MemDespedida: TMemo
        Left = 8
        Top = 16
        Width = 473
        Height = 49
        ScrollBars = ssVertical
        TabOrder = 0
        OnKeyPress = MemDespedidaKeyPress
      end
    end
    object GroupBox8: TGroupBox
      Left = 15
      Top = 414
      Width = 242
      Height = 83
      Caption = 'Firma: '
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      object MemFirma: TMemo
        Left = 8
        Top = 16
        Width = 225
        Height = 57
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 0
      end
    end
  end
  object BitBtn5: TBitBtn
    Left = 18
    Top = 472
    Width = 71
    Height = 24
    Caption = 'Exporta'
    TabOrder = 8
    OnClick = BitBtn5Click
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      0400000000008000000000000000000000001000000010000000000000000000
      BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
      DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
      000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
      0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
      080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
  end
  object dtgData: TDBGrid
    Left = 536
    Top = 399
    Width = 185
    Height = 49
    TabOrder = 9
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Visible = False
  end
  object BDEPDetDev: TppBDEPipeline
    DataSource = DM1.dsDetDev
    UserName = 'BDEPDetDev'
    Left = 555
    Top = 106
    object BDEPDetDevppField1: TppField
      FieldAlias = 'DESC'
      FieldName = 'DESC'
      FieldLength = 60
      DisplayWidth = 60
      Position = 0
    end
    object BDEPDetDevppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'MONTO'
      FieldName = 'MONTO'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 1
    end
    object BDEPDetDevppField3: TppField
      FieldAlias = 'TIPO'
      FieldName = 'TIPO'
      FieldLength = 1
      DisplayWidth = 1
      Position = 2
    end
    object BDEPDetDevppField4: TppField
      FieldAlias = 'GRABAR'
      FieldName = 'GRABAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 3
    end
  end
  object BDEPForPag: TppBDEPipeline
    DataSource = DM1.dsForPag
    UserName = 'BDEPForPag'
    Left = 583
    Top = 106
    object BDEPForPagppField1: TppField
      FieldAlias = 'DESC'
      FieldName = 'DESC'
      FieldLength = 150
      DisplayWidth = 150
      Position = 0
    end
    object BDEPForPagppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'MONTO'
      FieldName = 'MONTO'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 1
    end
    object BDEPForPagppField3: TppField
      Alignment = taRightJustify
      FieldAlias = 'PORCENTAJE'
      FieldName = 'PORCENTAJE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 2
    end
    object BDEPForPagppField4: TppField
      FieldAlias = 'FORPAGID'
      FieldName = 'FORPAGID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 3
    end
    object BDEPForPagppField5: TppField
      FieldAlias = 'BANCOID'
      FieldName = 'BANCOID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 4
    end
    object BDEPForPagppField6: TppField
      FieldAlias = 'AGENBCOID'
      FieldName = 'AGENBCOID'
      FieldLength = 8
      DisplayWidth = 8
      Position = 5
    end
    object BDEPForPagppField7: TppField
      FieldAlias = 'PVSLDNIBEN'
      FieldName = 'PVSLDNIBEN'
      FieldLength = 8
      DisplayWidth = 8
      Position = 6
    end
    object BDEPForPagppField8: TppField
      FieldAlias = 'PVSNOMBRE'
      FieldName = 'PVSNOMBRE'
      FieldLength = 90
      DisplayWidth = 90
      Position = 7
    end
    object BDEPForPagppField9: TppField
      FieldAlias = 'PVSLNCTA'
      FieldName = 'PVSLNCTA'
      FieldLength = 10
      DisplayWidth = 10
      Position = 8
    end
    object BDEPForPagppField10: TppField
      FieldAlias = 'APENOMTUT'
      FieldName = 'APENOMTUT'
      FieldLength = 90
      DisplayWidth = 90
      Position = 9
    end
    object BDEPForPagppField11: TppField
      FieldAlias = 'DOCIDETUT'
      FieldName = 'DOCIDETUT'
      FieldLength = 8
      DisplayWidth = 8
      Position = 10
    end
    object BDEPForPagppField12: TppField
      FieldAlias = 'FECNACMEN'
      FieldName = 'FECNACMEN'
      FieldLength = 10
      DisplayWidth = 10
      Position = 11
    end
    object BDEPForPagppField13: TppField
      FieldAlias = 'GRABAR'
      FieldName = 'GRABAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 12
    end
    object BDEPForPagppField14: TppField
      FieldAlias = 'APEPATCOB'
      FieldName = 'APEPATCOB'
      FieldLength = 30
      DisplayWidth = 30
      Position = 13
    end
    object BDEPForPagppField15: TppField
      FieldAlias = 'APEMATCOB'
      FieldName = 'APEMATCOB'
      FieldLength = 30
      DisplayWidth = 30
      Position = 14
    end
    object BDEPForPagppField16: TppField
      FieldAlias = 'NOMCOB'
      FieldName = 'NOMCOB'
      FieldLength = 30
      DisplayWidth = 30
      Position = 15
    end
    object BDEPForPagppField17: TppField
      FieldAlias = 'CODRELCOB'
      FieldName = 'CODRELCOB'
      FieldLength = 2
      DisplayWidth = 2
      Position = 16
    end
    object BDEPForPagppField18: TppField
      FieldAlias = 'APEPATTUT'
      FieldName = 'APEPATTUT'
      FieldLength = 30
      DisplayWidth = 30
      Position = 17
    end
    object BDEPForPagppField19: TppField
      FieldAlias = 'APEMATTUT'
      FieldName = 'APEMATTUT'
      FieldLength = 30
      DisplayWidth = 30
      Position = 18
    end
    object BDEPForPagppField20: TppField
      FieldAlias = 'NOMTUT'
      FieldName = 'NOMTUT'
      FieldLength = 30
      DisplayWidth = 30
      Position = 19
    end
    object BDEPForPagppField21: TppField
      FieldAlias = 'DIRDOMCOB'
      FieldName = 'DIRDOMCOB'
      FieldLength = 250
      DisplayWidth = 250
      Position = 20
    end
    object BDEPForPagppField22: TppField
      FieldAlias = 'CODZIPCOB'
      FieldName = 'CODZIPCOB'
      FieldLength = 6
      DisplayWidth = 6
      Position = 21
    end
    object BDEPForPagppField23: TppField
      FieldAlias = 'TELFIJCOB'
      FieldName = 'TELFIJCOB'
      FieldLength = 15
      DisplayWidth = 15
      Position = 22
    end
    object BDEPForPagppField24: TppField
      FieldAlias = 'TELMOVCOB'
      FieldName = 'TELMOVCOB'
      FieldLength = 15
      DisplayWidth = 15
      Position = 23
    end
    object BDEPForPagppField25: TppField
      FieldAlias = 'APECASCOB'
      FieldName = 'APECASCOB'
      FieldLength = 30
      DisplayWidth = 30
      Position = 24
    end
    object BDEPForPagppField26: TppField
      FieldAlias = 'EMAILCOB'
      FieldName = 'EMAILCOB'
      FieldLength = 20
      DisplayWidth = 20
      Position = 25
    end
    object BDEPForPagppField27: TppField
      FieldAlias = 'MOVCOB'
      FieldName = 'MOVCOB'
      FieldLength = 20
      DisplayWidth = 20
      Position = 26
    end
    object BDEPForPagppField28: TppField
      FieldAlias = 'CTAAHOCCI'
      FieldName = 'CTAAHOCCI'
      FieldLength = 20
      DisplayWidth = 20
      Position = 27
    end
    object BDEPForPagppField29: TppField
      FieldAlias = 'COBRATUT'
      FieldName = 'COBRATUT'
      FieldLength = 1
      DisplayWidth = 1
      Position = 28
    end
  end
  object BDEPObs: TppBDEPipeline
    DataSource = DM1.dsObs
    UserName = 'BDEPObs'
    Left = 610
    Top = 106
    object BDEPObsppField1: TppField
      FieldAlias = 'DESC'
      FieldName = 'DESC'
      FieldLength = 250
      DisplayWidth = 250
      Position = 0
    end
    object BDEPObsppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'MONTO'
      FieldName = 'MONTO'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 1
    end
    object BDEPObsppField3: TppField
      FieldAlias = 'GRABAR'
      FieldName = 'GRABAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 2
    end
  end
  object BDEPRetJud: TppBDEPipeline
    DataSource = DM1.dsRetJud
    UserName = 'BDEPRetJud'
    Left = 638
    Top = 106
    object BDEPRetJudppField1: TppField
      FieldAlias = 'DESC'
      FieldName = 'DESC'
      FieldLength = 150
      DisplayWidth = 150
      Position = 0
    end
    object BDEPRetJudppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'MONTO'
      FieldName = 'MONTO'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 1
    end
    object BDEPRetJudppField3: TppField
      Alignment = taRightJustify
      FieldAlias = 'PORCENTAJE'
      FieldName = 'PORCENTAJE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 2
    end
    object BDEPRetJudppField4: TppField
      FieldAlias = 'FORPAGID'
      FieldName = 'FORPAGID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 3
    end
    object BDEPRetJudppField5: TppField
      FieldAlias = 'BANCOID'
      FieldName = 'BANCOID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 4
    end
    object BDEPRetJudppField6: TppField
      FieldAlias = 'AGENBCOID'
      FieldName = 'AGENBCOID'
      FieldLength = 8
      DisplayWidth = 8
      Position = 5
    end
    object BDEPRetJudppField7: TppField
      FieldAlias = 'PVSLDNIBEN'
      FieldName = 'PVSLDNIBEN'
      FieldLength = 8
      DisplayWidth = 8
      Position = 6
    end
    object BDEPRetJudppField8: TppField
      FieldAlias = 'PVSNOMBRE'
      FieldName = 'PVSNOMBRE'
      FieldLength = 60
      DisplayWidth = 60
      Position = 7
    end
    object BDEPRetJudppField9: TppField
      FieldAlias = 'PVSLNCTA'
      FieldName = 'PVSLNCTA'
      FieldLength = 10
      DisplayWidth = 10
      Position = 8
    end
    object BDEPRetJudppField10: TppField
      FieldAlias = 'GRABAR'
      FieldName = 'GRABAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 9
    end
  end
  object BDEPDetDes: TppBDEPipeline
    DataSource = DM1.dsDetDes
    UserName = 'BDEPDetDes'
    Left = 665
    Top = 106
    object BDEPDetDesppField1: TppField
      FieldAlias = 'DESC'
      FieldName = 'DESC'
      FieldLength = 90
      DisplayWidth = 90
      Position = 0
    end
    object BDEPDetDesppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'MONTO'
      FieldName = 'MONTO'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 1
    end
    object BDEPDetDesppField3: TppField
      FieldAlias = 'TIPO'
      FieldName = 'TIPO'
      FieldLength = 20
      DisplayWidth = 20
      Position = 2
    end
    object BDEPDetDesppField4: TppField
      FieldAlias = 'CREDID'
      FieldName = 'CREDID'
      FieldLength = 15
      DisplayWidth = 15
      Position = 3
    end
    object BDEPDetDesppField5: TppField
      FieldAlias = 'GRABAR'
      FieldName = 'GRABAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 4
    end
    object BDEPDetDesppField6: TppField
      Alignment = taRightJustify
      FieldAlias = 'SDOACT'
      FieldName = 'SDOACT'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 5
    end
  end
  object BDEPDetCalLiq: TppBDEPipeline
    DataSource = DM1.dsDetCalLiq
    UserName = 'BDEPDetCalLiq'
    Left = 694
    Top = 106
    object BDEPDetCalLiqppField1: TppField
      FieldAlias = 'DESC'
      FieldName = 'DESC'
      FieldLength = 60
      DisplayWidth = 60
      Position = 0
    end
    object BDEPDetCalLiqppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'MONTO'
      FieldName = 'MONTO'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 1
    end
    object BDEPDetCalLiqppField3: TppField
      FieldAlias = 'GRABAR'
      FieldName = 'GRABAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 2
    end
    object BDEPDetCalLiqppField4: TppField
      FieldAlias = 'TIPDES'
      FieldName = 'TIPDES'
      FieldLength = 2
      DisplayWidth = 2
      Position = 3
    end
  end
  object pprImprimePrevio: TppReport
    AutoStop = False
    DataPipeline = BDEPDetCalLiq
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Carta'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 279401
    PrinterSetup.mmPaperWidth = 215900
    PrinterSetup.PaperSize = 0
    Template.FileName = 'D:\SVN_JCC\Front\PREVISION\liquidacionbeneficio.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = False
    Left = 722
    Top = 106
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'BDEPDetCalLiq'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 88636
      mmPrintPosition = 0
      object pplblLiqBen: TppLabel
        UserName = 'lblLiqBen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4995
        mmLeft = 105304
        mmTop = 8996
        mmWidth = 85387
        BandType = 0
      end
      object ppldesben: TppLabel
        UserName = 'ldesben'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3683
        mmLeft = 105304
        mmTop = 14288
        mmWidth = 19304
        BandType = 0
      end
      object pplfecliq: TppLabel
        UserName = 'lfecliq'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2911
        mmLeft = 105304
        mmTop = 22225
        mmWidth = 26204
        BandType = 0
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 12965
        mmTop = 29369
        mmWidth = 180975
        BandType = 0
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        Caption = 'IDENTIFICACION PERSONAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        mmHeight = 4191
        mmLeft = 12965
        mmTop = 29898
        mmWidth = 48810
        BandType = 0
      end
      object pplAsoApeNomDni: TppLabel
        UserName = 'lAsoApeNomDni'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 12965
        mmTop = 34660
        mmWidth = 111920
        BandType = 0
      end
      object pplAsoDni: TppLabel
        UserName = 'lAsoApeNomDni1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 26988
        mmTop = 38100
        mmWidth = 21696
        BandType = 0
      end
      object pplZipDes: TppLabel
        UserName = 'lAsoApeNomDni2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 12965
        mmTop = 45244
        mmWidth = 111920
        BandType = 0
      end
      object pplAsoDir: TppLabel
        UserName = 'lAsoDir'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 12965
        mmTop = 41804
        mmWidth = 111920
        BandType = 0
      end
      object pplAsoCodMod: TppLabel
        UserName = 'lAsoCodMod'
        Caption = '8888888888'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3260
        mmLeft = 42598
        mmTop = 53711
        mmWidth = 17198
        BandType = 0
      end
      object pplCentroEducativo: TppLabel
        UserName = 'lAsoApeNomDni3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 21431
        mmTop = 57679
        mmWidth = 102923
        BandType = 0
      end
      object pplUse: TppLabel
        UserName = 'lUse'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 12965
        mmTop = 61383
        mmWidth = 111920
        BandType = 0
      end
      object pplUseZip: TppLabel
        UserName = 'lAsoDir1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 12965
        mmTop = 64823
        mmWidth = 111920
        BandType = 0
      end
      object ppShape3: TppShape
        UserName = 'Shape3'
        mmHeight = 13758
        mmLeft = 12700
        mmTop = 70115
        mmWidth = 181240
        BandType = 0
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Caption = ' DATOS GENERALES PARA EL CALCULO DE BENEFICIO '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        mmHeight = 3387
        mmLeft = 16669
        mmTop = 68792
        mmWidth = 75936
        BandType = 0
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        Caption = 'FECHA DE NOMBRAMIENTO :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 16669
        mmTop = 72496
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel12: TppLabel
        UserName = 'Label12'
        Caption = 'FECHA DE CESE :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 16669
        mmTop = 75936
        mmWidth = 24606
        BandType = 0
      end
      object ppLabel13: TppLabel
        UserName = 'Label13'
        Caption = 'TOTAL A'#209'OS APORTADOS :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 16669
        mmTop = 79375
        mmWidth = 38100
        BandType = 0
      end
      object ppLabel14: TppLabel
        UserName = 'Label14'
        Caption = 'ULTIMA APORTACION :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 115888
        mmTop = 79375
        mmWidth = 31485
        BandType = 0
      end
      object ppLabel15: TppLabel
        UserName = 'Label15'
        Caption = 'RESOLUCION DE NOMBRAMIENTO :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 115888
        mmTop = 72496
        mmWidth = 46302
        BandType = 0
      end
      object ppLabel16: TppLabel
        UserName = 'Label16'
        Caption = 'RESOLUCION DE CESE :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 115888
        mmTop = 75936
        mmWidth = 31750
        BandType = 0
      end
      object pplFecNom: TppLabel
        UserName = 'lFecNom'
        Caption = 'pplFecNom'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 58208
        mmTop = 72496
        mmWidth = 15610
        BandType = 0
      end
      object pplFecCes: TppLabel
        UserName = 'lFecCes'
        Caption = 'pplFecCes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 58208
        mmTop = 75936
        mmWidth = 15346
        BandType = 0
      end
      object pplAnoApo: TppLabel
        UserName = 'lAnoApo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 58208
        mmTop = 79375
        mmWidth = 53711
        BandType = 0
      end
      object pplNumResNoM: TppLabel
        UserName = 'lFecNom1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 166423
        mmTop = 72496
        mmWidth = 14552
        BandType = 0
      end
      object pplNumResCes: TppLabel
        UserName = 'lNumResCes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 166423
        mmTop = 75936
        mmWidth = 14552
        BandType = 0
      end
      object pplUltApo: TppLabel
        UserName = 'lUltApo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 166423
        mmTop = 79375
        mmWidth = 14552
        BandType = 0
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 12965
        mmTop = 86254
        mmWidth = 180711
        BandType = 0
      end
      object ppLabel17: TppLabel
        UserName = 'Label101'
        Caption = ' DETALLE DEL CALCULO DE BENEFICIO '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        mmHeight = 3387
        mmLeft = 16933
        mmTop = 84931
        mmWidth = 55033
        BandType = 0
      end
      object ppShape4: TppShape
        UserName = 'Shape4'
        mmHeight = 2381
        mmLeft = 12965
        mmTop = 86254
        mmWidth = 265
        BandType = 0
      end
      object ppShape7: TppShape
        UserName = 'Shape7'
        mmHeight = 2381
        mmLeft = 193411
        mmTop = 86254
        mmWidth = 265
        BandType = 0
      end
      object pplasotelef: TppLabel
        UserName = 'lasotelef'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 75406
        mmTop = 38100
        mmWidth = 21696
        BandType = 0
      end
      object ImagAso: TppImage
        UserName = 'ImagAso'
        MaintainAspectRatio = False
        Stretch = True
        mmHeight = 33073
        mmLeft = 152929
        mmTop = 33338
        mmWidth = 32015
        BandType = 0
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        Caption = 'IDENTIFICACION LABORAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        mmHeight = 4233
        mmLeft = 12965
        mmTop = 49213
        mmWidth = 46302
        BandType = 0
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        Caption = 'D.N.I. :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 12965
        mmTop = 38100
        mmWidth = 8996
        BandType = 0
      end
      object ppLabel34: TppLabel
        UserName = 'Label34'
        Caption = 'TELEFONO :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 50271
        mmTop = 38100
        mmWidth = 17198
        BandType = 0
      end
      object ppLabel35: TppLabel
        UserName = 'Label35'
        Caption = 'C.E. :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 12965
        mmTop = 57679
        mmWidth = 7408
        BandType = 0
      end
      object ppLabel36: TppLabel
        UserName = 'Label36'
        Caption = 'CODIGO MODULAR :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 12965
        mmTop = 53711
        mmWidth = 28310
        BandType = 0
      end
      object ppLabel90: TppLabel
        UserName = 'Label90'
        Caption = 'REGIMEN DE PENSION :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3387
        mmLeft = 60590
        mmTop = 53711
        mmWidth = 31750
        BandType = 0
      end
      object pplregpen: TppLabel
        UserName = 'lAsoCodMod1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 93134
        mmTop = 53711
        mmWidth = 56642
        BandType = 0
      end
      object pploriexp: TppLabel
        UserName = 'lfecbe1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2911
        mmLeft = 105304
        mmTop = 18521
        mmWidth = 46313
        BandType = 0
      end
      object ppImage1: TppImage
        UserName = 'Image1'
        MaintainAspectRatio = False
        Picture.Data = {
          0A544A504547496D61676543290000FFD8FFE1001845786966000049492A0008
          0000000000000000000000FFEC00114475636B7900010004000000640000FFE1
          036F687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F003C
          3F787061636B657420626567696E3D22EFBBBF222069643D2257354D304D7043
          656869487A7265537A4E54637A6B633964223F3E203C783A786D706D65746120
          786D6C6E733A783D2261646F62653A6E733A6D6574612F2220783A786D70746B
          3D2241646F626520584D5020436F726520352E332D633031312036362E313435
          3636312C20323031322F30322F30362D31343A35363A32372020202020202020
          223E203C7264663A52444620786D6C6E733A7264663D22687474703A2F2F7777
          772E77332E6F72672F313939392F30322F32322D7264662D73796E7461782D6E
          7323223E203C7264663A4465736372697074696F6E207264663A61626F75743D
          222220786D6C6E733A786D704D4D3D22687474703A2F2F6E732E61646F62652E
          636F6D2F7861702F312E302F6D6D2F2220786D6C6E733A73745265663D226874
          74703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F73547970652F
          5265736F75726365526566232220786D6C6E733A786D703D22687474703A2F2F
          6E732E61646F62652E636F6D2F7861702F312E302F2220786D704D4D3A4F7269
          67696E616C446F63756D656E7449443D22786D702E6469643A38384242323139
          413845363945333131393530364335414333303344354330382220786D704D4D
          3A446F63756D656E7449443D22786D702E6469643A3442453033434441363939
          3831314533383235463846314639373642313741362220786D704D4D3A496E73
          74616E636549443D22786D702E6969643A344245303343443936393938313145
          33383235463846314639373642313741362220786D703A43726561746F72546F
          6F6C3D2241646F62652050686F746F73686F7020435336202857696E646F7773
          29223E203C786D704D4D3A4465726976656446726F6D2073745265663A696E73
          74616E636549443D22786D702E6969643A384642423231394138453639453331
          3139353036433541433330334435433038222073745265663A646F63756D656E
          7449443D22786D702E6469643A38384242323139413845363945333131393530
          36433541433330334435433038222F3E203C2F7264663A446573637269707469
          6F6E3E203C2F7264663A5244463E203C2F783A786D706D6574613E203C3F7870
          61636B657420656E643D2272223F3EFFEE000E41646F62650064C000000001FF
          DB00840001010101010101010101010101010101010101010101010101010101
          0101010101010101010101010101010202020202020202020202030303030303
          0303030301010101010101020101020202010202030303030303030303030303
          0303030303030303030303030303030303030303030303030303030303030303
          0303030303FFC00011080040010403011100021101031101FFC4009C00000102
          070101000000000000000000000007080103040506090A0B0201010101010000
          0000000000000000000000010203100000060200040207030808030901000002
          03040506070108001112091314215394D415161731180A516191222393193941
          D192242556B778A133957181D336274768C81A8A110100030002000602030000
          0000000000000111213141516171810212B1D1F0A132FFDA000C030100021103
          11003F00D6A7E21FEE59B05B49BCB7D6B9993691C5B5B75BAC97FA8E255233BB
          2D6E8DBFC9600B4D8FCAAC49B22467109659227893A35996E1AC01806B6AC924
          A7000625672AC7CA76BA573BD938DFE830CE5F9CC167FE3E8E203C537973F14C
          FC9FF305CFF473E7C047C51FAE3BF4E7FF001389A1CE6A76E3EC5E91DB91DBAF
          5BACC9157F30625E894AD4685C570A2D336A4AA4B52A6293F8C96AD3B74BE26E
          982BA54A25411079F234B116704A3408B891EC67AC774A5D8FD70A1360D1340E
          3C96F0A6EB4B64A8F9AA32B06C3F5061ACF2A1B30966494DE732D237411193BC
          3060DE8EAC631CF971D50BA70070070070070070070070070070070070070070
          070070070070073E5F6F006338CFD9C01C01C01C019CE31F6F010E78FCB8FD38
          E0239CE31F6F00701E379DD8FF0099E7703C7FF30F617FD5092FF5F1CE79564C
          D5D9E7B9BBD51A1D8D6AD30B9555526C7C32C4AE38696B2E5CBE28680B3CA933
          65567BA956B3B47D421330A8A5A9990E4C721CF9A00B24733787D64380DA2EDC
          D3FB7F6E6ADA1740F5C2452D7179D22D3BB9A4D18871CB0E6C6D76B0F5F6BF95
          CEA7B2E94CCDE4A6486373E4BA42664C39C57A240158A42495D22180AE131738
          1B3C7BB4D771C945FD26D5F66D44B6CCBB218CC9E49288C383735B332B2C5D71
          AB486A942BB15EDD9B6B60C59FD537A925B5CC0EF940E67A730A4A69C60041E1
          5F2B4B34DBCE83B97596CC91D377E56D2BA9ECE8A8C803E43E62D8636B9A6256
          1385081C1319FB448EACEE89861391AE4661C89610209849A60058CE64DF6AF5
          F3ED63FCB47403FD9BEB7FFA4713E3AA15CD91DC8D57D4065677FD9DBF6AEA49
          048CF3D3470B9F4A9BD9DD64A6A31A62D7E238C19198FD202DB32B89CAB1A34C
          781284D088DC8022C6780E6E7B8B7766D848C774DED5F59E98ECE449EB4E76BC
          DA2332C360CC356D8D12B18A95ECD3FD6B3B0229DAD8FC81E111E18EA029B8F2
          9BD7A339B14807D41028EAE52E6E23A1D19EC86F0EA169FE1903B37B1B52D28B
          24850D4C7D9E75306D6C913E2228FF002C738B5468261EFEBDAD3A9FD99CA8A4
          C24E519E818F19E28CC59368F5BE4B492FD948EDED53BFEBFB4B4B9BF3ADCACF
          3C8E39D6ED6D2CBCC2F2B1CA5C8DC0E666F0B38B190AB01A680C4E6632033011
          6338E013A6FDFDD27776DA7DE1A369E8E776BBFE4B248852CE0D161C7DCD2597
          228764E2E5C82247205AA0B732E307938257A80E7CB235261449A600D3C900C2
          CE4771DD0B575D116DA0DBCD7F74AD1559CD34BA39B345971A76605F6C3EA546
          E2D75E372D6D5CA42E12A52D2B8B5B9484E0C38A41D4A8CC05380668428AD8EE
          65DBDE8D992CAEEDBDD0D6C824EDB1C4E697A883DDB90E2E431E744E6E0950DD
          26694EE8A164656A737D0616BC29C60F4F3FB33C2E02CB2BDABD6783D3683626
          5B7F53EC5423AFC33E15732EB0E2C1AC9D7E34B3E1CD196B9A96E638F38FC457
          872493E0A81F5998C871CF38CF2045275DCDFB7BD66E155B5CF37275EA28AEEC
          8DB24D2B0CBC5971E4E92530B9264F047A665AFC2B13735441F4C4C6811BA2E3
          52A152324C096688458B1860BCDD3DC5744F5CACA69A76F5DB2A22ACB39E7084
          C221732B0D81A9E9B53B9929D5362C93146AAC950E40E8955166A550EC344428
          273D650840C67385C0576E3D9BD74D798AB5CE6F6BDAA3A7E22F981E58243645
          83168735C8BA1312AC408E297C74440901D84AA0B33A11F8C3F0CCC67972CE39
          8615AF5BC1A7FB60ADDDB75AF65A97BADE581265C9EE3F5F5811F90491A1AF0A
          4A47F17728DA559F1D46CE258A0B282AC69829C468F01C0F22CE31C0393757A6
          763253287A756C674EB5CDB19519EE8B933792ADE1ED7A76B666A4C6AB34A01E
          E6ECE4A8A4C9480E7269E79812CBC6442C632090C4F67B5B27B66C9293836C25
          2133B961C27404BAA58A5AD0490D99171B12B290BD824304687E572765133AD3
          824ABC294A5E539A2C00CE916718E0257DE9759BEB07DDEBEF1345FD7DF13C2F
          A21F56A05F56FC6F85FC77C0FA6FF1FF009BFCC7C17FBEF4793EBF2BFB6FF97F
          ADC065D695CB50D1D191CD6EBB52B7A7E185282519B2CB46731880468B58A39F
          974837D9639B4B60551DD39E8064DEA172CF2C7A380ABAD2D6ABEE788A29F53B
          6440AD782399AA486D9A56B308F4EA26BCF446E49584229145DC5D1A151C90EC
          640680B3B392C58E42C633C02713FDB9D53AA27ED754DA5B35AF95B5A0F7F0DC
          B356F3EB9ABA87CF1DB0F4779766136C4243236E7F5B876521C969725A717981
          E3917D59F47011BF5DA54F9584FD8E97BEEB5A4AD1607B81B71F614D98D92C36
          180295F2588BC2B639642D64A230501C6750B5F942DE050B529A131D932A2B06
          67C3098178B8B6575D35DCB6036FFBF295A34A961EAD34587705A507AD012552
          8029B2B93B00A66FACD8783908561393829FAF2560C07572C0B1CDC721A36F07
          710AEF519669C165CD693588F66B66AB3AB9ED5CCECC636029828F98C7A6CE72
          2BB580D03984A5EC51C72626D4D95E6FF84604E2009A703232F3C27390F322D7
          DD173A823F5A508BA2A798D611513C065163C5AC587C86071B1479116E2FC17E
          97B4BC2C8F34098DBCE09EB3CC282FCB102C0CCE90E719E028A9CD8CD7DD8940
          F0EDAFF7AD3B79354755A640FEE5505990BB29031AE5648D42346F0AE1CF4F49
          DB152A20191940384011810E738C6718CF017B925D14F43A3C8E5D2EB5EB58B4
          4DC6505C1DBA51239D461963ABE686BDA88C950F44F4E4E899B55CA4C91A435B
          F0DE59B95795A5893E0BF14390E0304AB9F64505AEA7724BEAFAACE789186C5B
          71D0EB19B5B186B788C12048666F6264834A148A44E6D25BC556CC461A5DDC94
          A84E61CA51983505966E079C85EA9ED95D73D882DF0EA06FDA56F12A306A6224
          86D3F69C1ECC0478F59E2F9325EC70B7D7AC3518AF040F2584FF000F23C005CB
          9F2CF2723493F7E5DA7F9E3E0FF53D3FC3FF00FD0E7DC73CBFC990CE5F75AFA0
          9F39FD31F17E0FD5E3FCC3FDE3E33CFE33D5FB3F31D3FA9C66FF002AE49ABB8A
          54F38FC5053E8C5D28232F10D71EE19B2C63630CC4CC971591DA0DEF567B951F
          197E2C61196B50492EA471F4262234224EBBCC796342228D163333EDA34E33EB
          CF73D56E2C86E19ACFAEB6DDD9496DAF29D5FF000B648CF71305B089F8C65322
          6D881064878605ECAE85E5A53322524A4E8C90010129C050024E33737E63A4BE
          F756258276AB6D54B5CDDDBA3767DBDBF1A574DED486BD7A270D52495D37DAFE
          B9944CE997C5CC0E2A50BC452A5BC642E8689A4C11C991BFF50841F1D28041DC
          F1EE9DB55B71EC0DDEF9D8AB506B277B5664E55FFDF7B66A1A289AA785236F3E
          235CD67414A60316579CE7CCAC8E4364964BEAD6F4261B94898E71C6405F3208
          C932E7EB4AB4EF33B39CDFB54F66AB0A62B5649E78595BE353E66AFC70DD2527
          D61565BD5CE2B3811EFCACC35CD744EBD2654E44332238D114D49D5984A60964
          F2070F97108F4B3ED65FCB4BB7F7FB38D6FF00F48A29C6C71F554D055D7774FC
          48FBBB03DEC74779657FAF38B85A6B9A754C99E638DD268D5253D8ED57078337
          9ADAE8DAF6D51B21BA42AE5AB9334284A6B839E4F54663251EB303C73F2D5255
          BD3A0BAD7A19F883FB66567ACA4AB8B571675CDA9168AEAA8E91BBC952D71207
          2D8DC4517A38FB83F383B3EA6649395152D7929D6293CC214987E0B1052F9624
          A4C57CA2836FD7A9AB5EDDF707EE13B15B63DB6769BB9FCD49B25C18982B2AB1
          C24C38B514D2AE5B35606B699CB74690AA7DCFCBD1589A4648C1423F089214DE
          B44612729C90A533B9B80BB6B9D2DB49AEB56F7BF89675276E3547B7E5C5A2D7
          85935B41B63A36FE04B12B3236E90D4B01650CBDE9A1B1B5548871C91BDA1F0C
          A18DC96B6A44BE74C586A009F8B1DF852161EC25DAB20D61E9EBDF744B7E7D3D
          7F9BD1C9EF42F562B442FE14D5EC353D7516952B707D942434A39C1C82ED61BE
          B8292DA129EDC80224E250ABCE79E30B25F18EE4379FC397DA72AEDF262B1F63
          F65ACEB09AE9CD5CB59914D775AC2A5638B369D6990DB1F9BCAE712774392AA1
          3333A08F32B3261E1B7095C1767908C5840111403DF18B0BE3995A15DC9EF5DC
          3B4751BB116C46E5C49FECC993F595B4ECFB672DA31CC12B95962717C9455D59
          2F20E830E48E6E869B2142C4A0D5AEAA3CE80C5A8892D47920327881ABCD7E97
          CB55762AEEB74EBC2F7CC426A7DA9D3392C2A2B200E32BA29229ECE65D1F9AE0
          E2F00F0D02C7043016E0AA28BF08B0A94E316318C9A2EA91FE654F97623B476A
          0407F0E9555DC01A1A2666ED5AD8DD2D623D58ABA66FEB913EA1B3AC563829F5
          F2A87A970510F6F8A45E3D242F0DE6244699CB0A5BCAC9AA46030D2449F8C447
          9A24583DA7F5213FE1BE67EE306B6CE5CF6F14A18858ABED1709BC855A67142F
          97FB7D359AF15C416AE5116C445AA20BC034E781281DF2E290B37CDF96C891E5
          51F5B9E57B2BCB766F4E65DDB0BB2F6B1ED0E9DDABDC736C9E22D60BF5194A43
          EC496560E08602A6DDB3E978832BF587174EE331358DF1140D1266E666D4E615
          92E2851AACC4A993100536E2AA790D74EAF1FF004CFBD276C87EAD341EDAED78
          ED60DD550C5A4355492F73360215316699D9AD35DCED6C02C3C80F5CA9AA4105
          981ADEF4D872C5004A79A1C00B27AB1812AA611DA877A189027FA8509800A432
          487FCFBB9BA310CC4C616E8730CD622193ED4D5AD0A2450D90251056B04A1B12
          2B306897119C9A94FE430E3D19E353C0493BA16976B0D37DB6AEE9BD174EC128
          5B1B542B270B875DAD3A7630C705B32ACB0AB74E43C333E304E5A1127921A6BE
          650E52BDF985270DE922A3C2A846986789874156BC3B7169AC4BB7F5AF5A4729
          383B19D0EA3671358D5B0963CCE3BBD92DA8EC35CA52D17B916C9A9899B1D742
          198A229EC4FE6AEC2D3DC03911A664B1081C2434F8F6C1C5F682BFD2B465E834
          1BB916F3B568C6BADD36D496C32EA286D6F41336C3D78C4FE15533B52C68E4A1
          3C5665713F30AD5CDF1C8F3139399ADE8CE527012A1C1461D2EE3CCECD7E773F
          BE34FF00622EDB5E0FA391AEDF1389876B0DF6B15643AB9B3AAFB5E87BF2DBD5
          56DAF26F4CCDDA20F59B142D3FD54ABBE747125C1C5F18122A756277C202B278
          53E3207E86DFB50340B4753EAA55C23296A7360C57056B13B1ACBBBADA84C4EE
          19E6C74A2C98F249649AD6B1E7F356F90BD4E1CA7AE2FA7B875A8546A44E4A90
          A7480252964940540D06DDB4ED7146EB5F7EBA76AE7A769556F01DB5EDB2C314
          1CA256E13E5F13694CE5A98E096A1264AF2A97BA2A8CD2C62BF979911A95071E
          CED6853B78CCC89264594F1EFF00A1B54BDA939A515B9BB2DB4169E8187B8FD2
          37DC72B61314B610DB5C599B0FABF1AACA008E24EF45B051375485A1B26155CB
          E5197095A61C10E4EECA1D5E9C00EADEBC6044A30F30D7F64229DBE2DDA9FB53
          BD6ACD275423AB3F8C0D795BC86BA72A81244DEAB190BE365F2F778D2136ACA6
          4C091EAB1569A748CB54F1133D2236FF001C84EA0A4E34F94868A4D4D7A9050F
          73D35511DDFBD7CD2945A6330B4754607AED3ADE0956AE6A756951A48A5C578A
          9B722B52C22457A575207BAD227308055E992A972291E559E05F235EDE7AF4C7
          94DE4745EEBA1779B237496EC6EA3DC7A8BDB3B6AB542F1825F159C46CCB257D
          45425555CCEF50A70FE8A33B055B5D47C06F45A54A6311A891C549E3C156D2F0
          B1AE4AC2886D6024472918931DF62FDDA9B47EA99F47671B297AB430DE8BE29B
          81BB51FD418D4FD81A1FA17AC558B16E25AEA1C1657713716CCB337DB93BB39A
          DC1E9E260328D90284816C401525266F015956DC84AAABB268866D67514B595A
          B09B76EDBBBFBA0F71C7CD79D603D8A04E044CE6355ECF5C92091D92FEF16AAC
          455E4361D5B3439872E6F6E061DE586E24904A75279E12B2C18BDECCB74D636C
          697DD62ED5B5CE8F4C229BA5AC75B636335B6FBA3658CA3AAEF9B6E3F51D9D55
          5D3148B55F59CC65D059FB2CC7CB224A4A25C5B7C8468DC42A52E538C2A4132F
          FDC9FF00FACAFF00EAEF13F6BD7B3895EEB0A0F45DD0F7F55A434E4AAD36E4EC
          2284CA539A610A139E45AB2334A3C838192CC24D2860EB00C3E9E7CB38E333C8
          5BD277BFDEE4CD891C8E74A19DEF36E654B1A6BDC27ED6EA65E770DB98914771
          144C98BBF1C2207CA95BB96C18C9187C5383E442E79332BFC6CF5F0FB4FB8634
          FF00B6175CAB5DD7EB149A484C86B777D8F78DAF795EF8930E93B7ABAA45082E
          BF7C92BCCDD79C7BE3A16EAC24F59E51E60B272B165408591E79F12F28634F77
          FD86FDAF903D635EA5A05575736958570C69281A8A29F0B995991D83C5A4E6AC
          7AC0B2A16379AD75EB77809FA71828CF133CF3D58C05782BE79B296859342D03
          ADF275ACC755FAD2E5703B55A89131A342F08965E0FCC1249F09E9E4BC655BEE
          153A4692E5378B91652978C8439E9E58C3781EBA9DAC7F968E807FB37D6FFF00
          48E27C7546AA7B93FE1F449B6BB52DFBCFA95B472FD2BDA23BE1C6CCE4D176B7
          A5AD9267A69662632DF3561758ACBA172880CC0C8C17842E4626395A37720A2F
          232083C6B142B931737D86E711FC30F2763DAAD5ADC296F707B12DCBA2A4B36B
          8B86F6975AF03719A3FDCF33AEEC16D94B6258E3DBAD946BA4218088A3221642
          42B8D7F3CBC939521100BC948899F5DB0B9EDE7E1F6964AB6D26DBB1DBB375EC
          1D09B9ADA39DD6DBED3186F7C5D1796BCC95612E72A796E708D4B62CECD29E52
          F69C0E4E4D4B0B766F52EBCD493E544108316B6C2A543F648B56BAD3ADEAA0ED
          EEE0773EC25BDBDF1871679AD916323757DAEA0CF6A9A0D6804B2395B3ECD1DD
          E9CA5CE080C2923AB99AFA9C4B903737272C84C0420C8D101D976FAEDA2E1A39
          DBB1FB44155D24D8CB1ED1DD494168A481662A5377D5D29D40030B889F2B91E5
          665806E7E2721B863CCE71CBF678E5CAC64504FF00B3D7691FE169415D744C96
          E76FD836CB92C23266B96975D1D5EA540DAAA16D10D5EC0A1BCD99CC86E21584
          3708623707138E91F2E9FB73C48C81AEAA43F0ECECFEAA4D2CE836A97764BA68
          3D3AB7E5637A985590E81220DAA9D80C30297E171DB1954A543446E7D88E124B
          77CE0DAD88169A020919E8CD012023844570319AC7F0C038D6BA65BA7A869773
          D3B991B5D636BE4CDA66CAA8E3427419B284934BDFC86F766705A81F9ADC64E4
          4AC25187814A02D29A9BC4C16678990855514365D6FF0069176B53B3AC3FB55E
          2FD4AC8E31783D470F36EF156827146BFE974F23F37F1C35F066880F4A4BA858
          B09318F8C08C2702C1B91199C64194C5C50A594F685739276626FED318D814A9
          5C5144A2F1ACDED9ACF26243B31CBB1BAE2F17E9D026A518020F021C36631F19
          C998C67CC6739CF32F85650D7DCF3F0D34A0751E8AAAA4F77DF6A5DBCD1D88BD
          C1983601AAB7529DA2671B576DCFED88B1208B249DFC5226E5075D63B8212D46
          17B994E680CC92A53F40B1802BCF4642BFF0F0DF7626DAEA3EEAEC3F7359FDFD
          7650762D713E9E9B39A7DAC11A90A1AC2C96B9F4760952B0B1CD199BEA68B9C4
          A4509D607C1710295EACE70C12508D191956C48DF96DBEB8A8DA0AF60D054F32
          0C1870DD82D77BCB2EA362C487E200A1EE1885AC28CE11E5D1A7CA8A4DF2B791
          F37E20FCAF8DE2F846F4F40A8AFDC8D7C3B6C355AFED6B4F2D0C0CEBBAAF94D7
          209989971230C685246F310FC544C427167F8AE12E0CCE72479A23ABECEB0FDB
          C029B65400760D453FAB30EF968366D5BCAABFC3F811855E5AC5258C2E8EE1E0
          0DA23C90A9CA3CADF1F04E4D0E07D3D1D78E7CF80D5840BB726C76AA0AB49BE9
          7EC6D60D76421D56D6ED62D858A5FB4F482594D5F8A358A189E0D5A5CED24422
          C58B5875158AD51E50E0DE71299D5E1A1C5B54272D425F3288B58395E033EAF3
          47F611B36AE09BD5B25B479BA6CB83D2973552EB4A56F531709A39AA273D3E02
          FCD4C149C41E66F2992B34802F90B506BDBD3F3C3DB9CA047214DD4D889BC94D
          C581AC788583DB6E2512B0239587761DA4EDA75AAF54F0E73FD0B9A4A6BDA3EC
          6A09F5D917C624F01A52B9D81A764F775325FC756AB51F0C812E706513929370
          C022C9F0318990142D6FEDD8D9B2FAAFBF8CD5AB34AF52E89DCED87D7F986BA2
          39FC2A40EB612AA9F598749AA1DDD398CCDDF9A2C25524DA39AD6EF6F9955283
          8A931E9DDC97571C9C7A8E9139C1B41B2A99EE22C1674EE63AD7B7B4DB857D3F
          7148E69A9EDADD7D79B05254AB8A6D2D02FF00A596053B6853724511A723CA02
          ACB44813BBE493C02C10B4A09A3C714226F1DAD1D57EBF25602F6157AADB749B
          92C9DC2F3B26F3014CAA22E5B5AC68D247083D6D288E4E8884F4CE2B34818827
          8E92F785691A0051F85E6AE2F2A061994CB4D76AAE68FD5D6D593B2155D6DBDB
          424DE64ED4A5DBAFD4CCB1BAA143584F5BE30D538A2ADCA76C9B7662BADE80D8
          A4C6CB54E66E1E58D7A0704EDCADA8D46A9B8472C0CBEBFA3FB844CACAAFA5FB
          45B655430C02B279CC88AA874F2A29656A8EDE7D293F9441F59A7D6C58D69C8D
          4405016238FF009658D3B5815283C3956BD4812961182F7A81AE86EABD2D8A8D
          44C713C37EAADFD65E6421610C6F19C5DF7B58B74059F0D20747700331B0CF7E
          1FE360EC614F96F1B0593E27840062C776C09EC4D92BD9CD31B229E19B4147EC
          86E25EF5258D20AD8E9155EE110DCAB3DEAC2B3686B66AC4B3567512985BAA55
          0DC984EA81D9B1D5138B592E2872467034A30F99FE87EE86D43D52D2CDB8DBAA
          E19F1AFBB1D436C157950EAFD32F710A91EDEE9BB11B258E4AADC72B2AC09D58
          53F7290C6D3AA6F694C8D7313447D6A80389C95D8F20809705D7F85BABF99FE6
          3FAE41FE6E1FC517CB7D3F2BAFCA7D2CFA69F43FC7F9ABA79F2FEF3F30747574
          FECBC8F3FDAF0A2DC1B7E21AEDD57E6AB6FA5FD7ABAC3248FDAF7B2B67C86DE8
          1DBADCD0B15C512BED8ABD5C96475DC8DD12967A38F4B23D213D7149922B34B3
          17B6145AB2422C64D093998DB573F5E09BEA8CFEC0BFAB880F04DF5467F605FD
          5C01E09BEA8CFEC0BFAB8070DAC9AA57FEE2DB719A4B5DAB4935913E93B82342
          048CCDAACC6B6144AD5149CE92CC5F7C2C35C5228D7E2F8AADC57984A54E5079
          885F663323C207B236ADD2C5EB76B56BFEBE14F19910690A5EB2A98520C94626
          F8E9B5FC319E2C7BC0131861C6242DCCF6B11C127231F8201E03CF3CB9F1D50B
          CF007007007007007007007010E78E7CB9FA78039E3D3F9BEDE023C01C01CF1F
          6F3F47E5E00E021CF1E8CFA3F3678039E33F6671C04780B32C6162725CDEE6E2
          CCD2E0E4D23198D4E0B5BD1AA5CD860F1C8C31BD59E418A118861F467258C39C
          E3EDE02F18CE33E9C7FDF9FF00B3F2F0073C63F37FC38039E3F2E3F4E3808F00
          7010E78FCB8FD38E00E78FCB8FD38E00E78FCB8FD38E023C0483882541432541
          452824D0E4269271603493039F4F2194308806633F9F80B4FCAD19FF002E317A
          3ECFF086FF0077E00F95E33FE5D62FFA437FBBF007CAF19FF2EB17FD21BFDDF8
          0AE46D8DEDD8185BD022420333D46051244E97060B1CB964CC12006062E5FD39
          E02BF803803803803803803803806A3BAB6ACEA95D739C58B5BC8AAA89CAD955
          C54848FD73BEA48CC1D1A07495B3363D832F8EAB9A230DD2A5ACCA8F21846F8B
          DB5872F6624C38AB4E8F271980D5CC1FB8E6CBD9578D13128D06AC87C2A6708D
          5392461A76023E5D2F3FDB263B88996E2F19856B1E74B09C1FA2721AAD4C54B4
          ACCC4CA8E5C854293BCE2E72C33B835ADE084F1A3BA6ED1331E49D292600E6BC
          9A0E617C5DF5DB96B5DED0191EAAB8D75B35ADF5A5A95F3B3939C9958ED266AA
          2A5B5244BDD5D1B508CD129610BC031F0854427C94E3A09BD9B05B0BB028E154
          AA8A7566BA7D54DB0CACB5C503B45D575814BEB8C2B574E6947523D96FCC9177
          67B9C59572BFB51928C094320D035E4E6A2959A4F59CF40D49CF742EA9842A80
          AB7167C728A75766AED6618E6BF278BDEAED7DDE712BB9F684975A364D7D71BA
          CA472922230B3CD7C893818AD24970980C6E7F35AB00DD527868919A19DD36F4
          717FBDC88A3B57E2AF123143A5EDB61CCAAE78CBEE9CC75E36C7341D82B364EB
          F88CFD500D056D5B182941CD4E8E71D91203DBD51CF0991B5E0E3108F5391D50
          D80B79EF58FB8ADBA8EE8ABAD09440761EF82E9CB927E82D2866B6393241290A
          97E55907975E075746AA6913F27526BC2D8A28718F2A561725CD4A8E20EC0F87
          21A93F7744D8322ABAE64245974DD759328EBC2C268B3AD0A85D2511EDACD8BA
          82CC570E2B532976EAA2D2768C3D94B5A028D4259244DEA46B27253C27531A6F
          CFC39E1190BF00A04E77B2F297B4EECB4CD9F2B1A767D5AD2B7C8619DBD5F639
          3951B18FCCF14D7D69B0582E5597656D68C71E011D7E90BCA80015455A8684B6
          F2C2853399520214E490C17603B81DD53498EC5D215CAD93B6445D284DD36442
          CADF0C90C2B63A84B075A2AC873DC6275E6D82412597A5895BEFCF8B7E5F58FE
          D6C4E0F284E6D5ECD937193BC57907C7BFDB892DD73B4E8CAE51DE548EB4422C
          BA7B656C590DCD7557B26B252A0945203A6D443E1CD0D0C5348721201292276E
          425C154689638929028DAB2072389CE41AEB47739D87739A51E078AFD04064B2
          18A415A6F2D5C974294A7B42212C99EAE58F7EAAB0A17E4E62A67E7D72C3248D
          B3350D73C30236FC0D63835283487B4232CB781AB149FB93ED141A0BA82E9255
          B5A2FB96C6AF3576EFB56AB4153BDC4E2F634436CADC8A404359D0A091D9CF36
          EBE4EA848D2F705EF8AD1B53B14947F0F54EC4A14EB3CB168F3E4397DD9DCED8
          FA6F6B6B2A16A66CA922CCD25AAE3D62C524D79BB1313876C0D94E773B7D72FB
          AECC33A72746FF0096DFA39075817917C09049E4662F786A330D796E25778EEE
          859E2B7B5F95876F8B42CD852D324D7213BBB73D6513537737D83602065659DF
          72C90526800E0D6D2AD9E62F71D80C124B9C33109141294099BD30402C230F2E
          1FCFEC2647EEE6E952F207074BACF855955C466C3DBCA3DF08A975C2D14B632C
          2F5D68F7EBAA0D7C31B4AA982F657F7898099C6CAEB1821427683C632D436B90
          324AB24208BB87740DAD470BCB5065DAE0535A6D83B32B8FBE5B894C04D085B3
          C7B576BEBFEA98CC85C4CB45055E6BED913A992B8DAC766A93188B0DCC8AC86F
          24D7C116103F0335D94DEBDA56F6DDACAB489EC1ABEB61B7481D6E8ACD16BBC5
          0EBDD55353588D5B57CFEC2576CBDA9589A53165987292BB62307AF89931A934
          7CF6E1A071F8E275ADA638F50A74F77776C18CEBD65B1894D16F7AE755834EA0
          11EBF1155B377F40B526C744EAD9959FBA92F31B67E9232B687A9E392A3CE42C
          D1F355832352254F0EC81B1B8F52308FF101BD7EEB1F3F7CDB527CBDF7D1FBAF
          FDFF007E9ECCBEEE9F427E17E77EF7FF004F3E29FF0097FE77FF00D37F3FF1FF
          00913E71FF001BF8A7CBBFB3E16378DC01C01C01C01C01C01C01C01C01C01C01
          C01C048388215146A752494790780651E41E580D24F28C0E4232CD2478100C28
          C0E738CE058CE33C07C0D2A530D4EA069881A849834294E112588D4A13C2101C
          14E3C872611834000E07D3CB9E3973E011CAEB5CA8CA9251299B57157C4E272E
          9A0069A45236D6FEA7656DA6B9AA7B1B1245AACC506B3C644F6B8F5BF0B4794E
          DD85A78CFC13E28C43C82D05145905964905809289000A28A28012CB28B2C380
          0005803C8002C00C63A438C72C6380F911040CF2D408A2B2A092CD24A3F25832
          71651E328679459BCBC401678C806461C6790B20C73FB31C07C052A50E140429
          8808558C662A08492C21546180C1660D407A3183CC30A06022C8B9F3C6397013
          0A20924A2C828A2CB20A2C24964960080A2CA007A00500B0F2000B0031D380E3
          1CB18E02461020C14953851A409084448D11384C56094834E1C8091A42BA3C34
          E32422E40C83974E3ECE0277974F83FCDE0827CD785E5FCCF860F31E5FAFC5F0
          3C5E9F13C2C0FF005BA39F2E7E9E000A720B34E3CB20901EA3C3F30700B004E3
          FC10F413E31B80E0667860CF20F5673D3FD1C0634BA0B0C749732CF5CA2CC4BA
          6B1C617F8B304A55B62550FACD1C94B9471DE46C8DCE269425291B1EDD21ED4A
          14921160069ADE40858E65879064BE027F1FCD7805799C93E5FC7F0C3E3797EB
          F13C0F17A7AFC3EBFD6E8E7CB9FA780049C819A51E324A19E9F0660838658447
          1383B0109D824C107232F07746302E9E5D5CBD3C07C1C95328C902509C83C494
          FC294C238A2CCCA652001A585427C8C23C94A0251A30F58790B96738FB339E02
          AB80380A2CB720CA5020CA2499425F8382D1E5313E50BF00C01A47869FA3C007
          8269781079071D22C6338E5C04EC2720078D4849282A0D2CB28C3F0583071851
          4230451433718EB196588D16421FB319CE7F2E78002412124298049414C12B04
          848096109212301E8F070560382F05747EAF4F2E5CB8097E451F93F87F944DE4
          3CB792F23E017E4FC9785E0793F2BD1E0795F0BF53A3A7A3A3D1CB97012BA9D7
          D537FEFD4FBB704D1D4EBEA9BFF7EA7DDB81A3A9D7D537FEFD4FBB7034753AFA
          A6FF00DFA9F76E068EA75F54DFFBF53EEDC0D1D4EBEA9BFF007EA7DDB81A39B9
          FAA43ED4ABDDB81A8F53A7A941ED2A3DD781A87373F5487DA957BB70347373F5
          487DA957BB70351EA74F5283DA547BAF034753A7A941ED2A3DD781A87373F548
          7DA957BB70347373F5487DA957BB70347373F5487DA957BB70347373F5487DA9
          57BB70347373F5487DA957BB70347373F5487DA957BB70347373F5487DA957BB
          70347373F5487DA957BB7034753AFAA6FF00DFA9F76E068E6E7EA90FB52AF76E
          068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E
          6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7E
          A90FB52AF76E068EA75F54DFFBF53EEDC0D1CDCFD521F6A55EEDC0D1CDCFD521
          F6A55EEDC0D439B9FAA41ED4A7DDB81AFFD9}
        mmHeight = 16934
        mmLeft = 10848
        mmTop = 9260
        mmWidth = 72230
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 3969
      mmPrintPosition = 0
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        DataField = 'DESC'
        DataPipeline = BDEPDetCalLiq
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'BDEPDetCalLiq'
        mmHeight = 3175
        mmLeft = 16669
        mmTop = 529
        mmWidth = 100542
        BandType = 4
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        DataField = 'MONTO'
        DataPipeline = BDEPDetCalLiq
        DisplayFormat = '#,###0.#0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'BDEPDetCalLiq'
        mmHeight = 3175
        mmLeft = 163777
        mmTop = 529
        mmWidth = 15611
        BandType = 4
      end
      object ppShape6: TppShape
        UserName = 'Shape6'
        mmHeight = 3969
        mmLeft = 12965
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppShape5: TppShape
        UserName = 'Shape5'
        mmHeight = 3969
        mmLeft = 193411
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppLine36: TppLine
        UserName = 'Line36'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 160338
        mmTop = 0
        mmWidth = 19050
        BandType = 4
      end
    end
    object ppSummaryBand1: TppSummaryBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 29104
      mmPrintPosition = 0
      object ppLine3: TppLine
        UserName = 'Line3'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 12965
        mmTop = 3440
        mmWidth = 180711
        BandType = 7
      end
      object ppLabel18: TppLabel
        UserName = 'Label17'
        Caption = 'TOTAL BENEFICIO ASIGNADO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3175
        mmLeft = 117475
        mmTop = 0
        mmWidth = 43391
        BandType = 7
      end
      object ppShape9: TppShape
        UserName = 'Shape9'
        mmHeight = 3704
        mmLeft = 12965
        mmTop = 0
        mmWidth = 265
        BandType = 7
      end
      object ppShape8: TppShape
        UserName = 'Shape8'
        mmHeight = 3704
        mmLeft = 193411
        mmTop = 0
        mmWidth = 265
        BandType = 7
      end
      object ppSRDevoluciones: TppSubReport
        UserName = 'SRDevoluciones'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        TraverseAllData = False
        DataPipelineName = 'BDEPDetDev'
        mmHeight = 4763
        mmLeft = 0
        mmTop = 4763
        mmWidth = 203200
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildRDevolucion: TppChildReport
          AutoStop = False
          DataPipeline = BDEPDetDev
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279401
          PrinterSetup.mmPaperWidth = 215900
          PrinterSetup.PaperSize = 0
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'BDEPDetDev'
          object ppTitleBand1: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 5821
            mmPrintPosition = 0
            object ppLine4: TppLine
              UserName = 'Line4'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3175
              mmWidth = 181240
              BandType = 1
            end
            object ppLabel19: TppLabel
              UserName = 'Label19'
              Caption = ' DETALLE DE DEVOLUCIONES '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              mmHeight = 3387
              mmLeft = 16404
              mmTop = 1852
              mmWidth = 41275
              BandType = 1
            end
            object ppShape10: TppShape
              UserName = 'Shape10'
              mmHeight = 2380
              mmLeft = 12700
              mmTop = 3440
              mmWidth = 265
              BandType = 1
            end
            object ppShape11: TppShape
              UserName = 'Shape11'
              mmHeight = 2381
              mmLeft = 193675
              mmTop = 3440
              mmWidth = 265
              BandType = 1
            end
          end
          object ppDetailBand2: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3440
            mmPrintPosition = 0
            object ppDBText5: TppDBText
              UserName = 'DBText5'
              DataField = 'DESC'
              DataPipeline = BDEPDetDev
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'BDEPDetDev'
              mmHeight = 3175
              mmLeft = 16404
              mmTop = 0
              mmWidth = 100542
              BandType = 4
            end
            object ppDBText6: TppDBText
              UserName = 'DBText6'
              DataField = 'MONTO'
              DataPipeline = BDEPDetDev
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPDetDev'
              mmHeight = 3175
              mmLeft = 163777
              mmTop = 0
              mmWidth = 15611
              BandType = 4
            end
            object ppShape14: TppShape
              UserName = 'Shape14'
              mmHeight = 3440
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
            object ppShape15: TppShape
              UserName = 'Shape15'
              mmHeight = 3439
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
          end
          object ppSummaryBand2: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 8731
            mmPrintPosition = 0
            object ppLine5: TppLine
              UserName = 'Line5'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3704
              mmWidth = 181240
              BandType = 7
            end
            object ppLabel20: TppLabel
              UserName = 'Label20'
              Caption = 'TOTAL DEVOLUCIONES'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3387
              mmLeft = 117475
              mmTop = 0
              mmWidth = 43391
              BandType = 7
            end
            object ppDBCalc2: TppDBCalc
              UserName = 'DBCalc2'
              DataField = 'MONTO'
              DataPipeline = BDEPDetDev
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold, fsItalic]
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPDetDev'
              mmHeight = 3175
              mmLeft = 180182
              mmTop = 0
              mmWidth = 12436
              BandType = 7
            end
            object ppShape12: TppShape
              UserName = 'Shape12'
              mmHeight = 3704
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppShape13: TppShape
              UserName = 'Shape13'
              mmHeight = 3969
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppLabel5: TppLabel
              UserName = 'Label5'
              Caption = 'S/.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3440
              mmLeft = 169334
              mmTop = 0
              mmWidth = 3440
              BandType = 7
            end
          end
        end
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Caption = 'S/.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3175
        mmLeft = 169334
        mmTop = 0
        mmWidth = 3514
        BandType = 7
      end
      object SRObs: TppSubReport
        UserName = 'SRObs'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ShiftRelativeTo = ppSRRetJud
        TraverseAllData = False
        DataPipelineName = 'BDEPObs'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 24077
        mmWidth = 203200
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport4: TppChildReport
          AutoStop = False
          DataPipeline = BDEPObs
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279401
          PrinterSetup.mmPaperWidth = 215900
          PrinterSetup.PaperSize = 0
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'BDEPObs'
          object ppTitleBand5: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 5292
            mmPrintPosition = 0
            object ppLine10: TppLine
              UserName = 'Line10'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3440
              mmWidth = 181240
              BandType = 1
            end
            object ppLabel27: TppLabel
              UserName = 'Label27'
              Caption = ' OBSERVACIONES '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              mmHeight = 3387
              mmLeft = 16404
              mmTop = 2032
              mmWidth = 25665
              BandType = 1
            end
            object ppShape35: TppShape
              UserName = 'Shape35'
              mmHeight = 1852
              mmLeft = 12700
              mmTop = 3440
              mmWidth = 265
              BandType = 1
            end
            object ppShape36: TppShape
              UserName = 'Shape36'
              mmHeight = 1852
              mmLeft = 193675
              mmTop = 3440
              mmWidth = 265
              BandType = 1
            end
          end
          object ppDetailBand6: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3440
            mmPrintPosition = 0
            object ppShape37: TppShape
              UserName = 'Shape37'
              mmHeight = 3440
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
            object ppDBText11: TppDBText
              UserName = 'DBText11'
              DataField = 'DESC'
              DataPipeline = BDEPObs
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 7
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'BDEPObs'
              mmHeight = 3175
              mmLeft = 16404
              mmTop = 0
              mmWidth = 152665
              BandType = 4
            end
            object ppDBText12: TppDBText
              UserName = 'DBText12'
              DataField = 'MONTO'
              DataPipeline = BDEPObs
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 7
              Font.Style = []
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPObs'
              mmHeight = 3175
              mmLeft = 173832
              mmTop = 0
              mmWidth = 17198
              BandType = 4
            end
            object ppShape38: TppShape
              UserName = 'Shape38'
              mmHeight = 3440
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
          end
          object ppSummaryBand6: TppSummaryBand
            mmBottomOffset = 0
            mmHeight = 60325
            mmPrintPosition = 0
            object pprregotros: TppRegion
              UserName = 'rregotros'
              mmHeight = 41540
              mmLeft = 12700
              mmTop = 6086
              mmWidth = 181240
              BandType = 7
              mmBottomOffset = 0
              mmOverFlowOffset = 0
              mmStopPosition = 0
              object pplotraforpag06: TppImage
                UserName = 'lotraforpag06'
                MaintainAspectRatio = False
                Stretch = True
                mmHeight = 24605
                mmLeft = 152929
                mmTop = 16669
                mmWidth = 26459
                BandType = 7
              end
              object pplotraforpag02: TppLabel
                UserName = 'lotraforpag02'
                Caption = 'LIQUIDADO POR:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 29369
                mmTop = 35719
                mmWidth = 24871
                BandType = 7
              end
              object pplliquidadopor: TppLabel
                UserName = 'lliquidadopor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 18256
                mmTop = 39423
                mmWidth = 45773
                BandType = 7
              end
              object pplotraforpag01: TppLine
                UserName = 'lotraforpag01'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 19050
                mmTop = 35190
                mmWidth = 45773
                BandType = 7
              end
              object pplotraforpag05: TppLabel
                UserName = 'lotraforpag05'
                Caption = 'SECTORISTA PREVISIONAL'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 83608
                mmTop = 35719
                mmWidth = 37571
                BandType = 7
              end
              object pplotraforpag04: TppLine
                UserName = 'lotraforpag04'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 79640
                mmTop = 35190
                mmWidth = 45773
                BandType = 7
              end
              object pplotraforpag08: TppLabel
                UserName = 'lotraforpag08'
                Caption = 'JEFE DE PREVISION SOCIAL'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 143404
                mmTop = 35719
                mmWidth = 45773
                BandType = 7
              end
              object pplotraforpag07: TppLine
                UserName = 'lotraforpag07'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 143404
                mmTop = 35190
                mmWidth = 45773
                BandType = 7
              end
              object pplaprobadopor: TppLabel
                UserName = 'laprobadopor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 74603
                mmTop = 42864
                mmWidth = 55584
                BandType = 7
              end
            end
            object pprregcheger: TppRegion
              UserName = 'rregcheger'
              Visible = False
              mmHeight = 41540
              mmLeft = 12700
              mmTop = 6086
              mmWidth = 181240
              BandType = 7
              mmBottomOffset = 0
              mmOverFlowOffset = 0
              mmStopPosition = 0
              object pplchegen01: TppImage
                UserName = 'lchegen01'
                MaintainAspectRatio = False
                Stretch = True
                mmHeight = 24605
                mmLeft = 38893
                mmTop = 9790
                mmWidth = 26459
                BandType = 7
              end
              object pplchegen02: TppLine
                UserName = 'lchegen02'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 31485
                mmTop = 28575
                mmWidth = 45773
                BandType = 7
              end
              object pplchegen03: TppLabel
                UserName = 'Label301'
                Caption = 'JEFE DE PREVISION SOCIAL'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 31486
                mmTop = 29104
                mmWidth = 45773
                BandType = 7
              end
              object pplchegen05: TppLabel
                UserName = 'lchegen05'
                Caption = 'Beneficiario: '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 96837
                mmTop = 28575
                mmWidth = 81492
                BandType = 7
              end
              object pplchegen04: TppLine
                UserName = 'lchegen04'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 114829
                mmTop = 28575
                mmWidth = 45773
                BandType = 7
              end
              object pplchegen06: TppLabel
                UserName = 'lchegen06'
                Caption = 'DNI: 09733891'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 114829
                mmTop = 31486
                mmWidth = 45773
                BandType = 7
              end
              object pplchegen07: TppLabel
                UserName = 'lchegen07'
                Caption = 
                  'Firmo en se'#241'al de conformidad, No teniendo reclamo alguno al res' +
                  'pecto, recibo copia de mi liquidaci'#243'n y carta de recojo de  cheq' +
                  'ue de '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                Transparent = True
                mmHeight = 3175
                mmLeft = 14023
                mmTop = 36513
                mmWidth = 171186
                BandType = 7
              end
              object pplchegen08: TppLabel
                UserName = 'Label302'
                Caption = 
                  'gerencia BCP, que podra ser cobrado las 24 horas(*) de aprobada ' +
                  'la liquidaci'#243'n.'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                Transparent = True
                mmHeight = 3239
                mmLeft = 14023
                mmTop = 39952
                mmWidth = 100563
                BandType = 7
              end
              object pplchegen09: TppLabel
                UserName = 'lchegen09'
                Caption = '(*) dias h'#225'biles lun-vie'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                Transparent = True
                mmHeight = 3175
                mmLeft = 14023
                mmTop = 43392
                mmWidth = 30163
                BandType = 7
              end
            end
            object pprregdepctacajmon: TppRegion
              UserName = 'rregcheger1'
              mmHeight = 41540
              mmLeft = 12700
              mmTop = 6086
              mmWidth = 181240
              BandType = 7
              mmBottomOffset = 0
              mmOverFlowOffset = 0
              mmStopPosition = 0
              object ppImage3: TppImage
                UserName = 'Image3'
                MaintainAspectRatio = False
                Stretch = True
                mmHeight = 24605
                mmLeft = 37570
                mmTop = 7674
                mmWidth = 26459
                BandType = 7
              end
              object ppLine13: TppLine
                UserName = 'Line13'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 30162
                mmTop = 26459
                mmWidth = 45773
                BandType = 7
              end
              object ppLabel30: TppLabel
                UserName = 'Label30'
                Caption = 'JEFE DE PREVISION SOCIAL'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 30163
                mmTop = 26988
                mmWidth = 45773
                BandType = 7
              end
              object pplbendepctacajnac: TppLabel
                UserName = 'lbendepctacajnac'
                Caption = 'Beneficiario: '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 95514
                mmTop = 26459
                mmWidth = 81492
                BandType = 7
              end
              object ppLine14: TppLine
                UserName = 'Line14'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 113506
                mmTop = 26459
                mmWidth = 45773
                BandType = 7
              end
              object ppldnidepctacajnac: TppLabel
                UserName = 'ldnidepctacajnac'
                Caption = 'DNI: 09733891'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 3175
                mmLeft = 113506
                mmTop = 29370
                mmWidth = 45773
                BandType = 7
              end
              object ppLabel132: TppLabel
                UserName = 'Label132'
                Caption = 
                  'Firmo en se'#241'al de conformidad, No teniendo reclamo alguno al res' +
                  'pecto, recibo copia de mi liquidaci'#243'n y el deposito en su cuenta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                Transparent = True
                mmHeight = 3239
                mmLeft = 14023
                mmTop = 34397
                mmWidth = 162412
                BandType = 7
              end
              object ppLabel134: TppLabel
                UserName = 'Label134'
                Caption = 
                  'del Banco de la Naci'#243'n se realizar'#225' a las 48 horas (*) de aproba' +
                  'da la liquidaci'#243'n. '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                Transparent = True
                mmHeight = 3239
                mmLeft = 14023
                mmTop = 37836
                mmWidth = 101918
                BandType = 7
              end
              object ppLabel135: TppLabel
                UserName = 'Label135'
                Caption = '(*) dias h'#225'biles lun-vie'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                Transparent = True
                mmHeight = 3175
                mmLeft = 14023
                mmTop = 41276
                mmWidth = 30163
                BandType = 7
              end
            end
            object ppLine12: TppLine
              UserName = 'Line12'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 794
              mmWidth = 181240
              BandType = 7
            end
            object ppShape39: TppShape
              UserName = 'Shape202'
              mmHeight = 794
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppShape40: TppShape
              UserName = 'Shape40'
              mmHeight = 794
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppLabel29: TppLabel
              UserName = 'Label29'
              Caption = ' V. B. DE LA OFICINA '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3387
              mmLeft = 12700
              mmTop = 1852
              mmWidth = 29464
              BandType = 7
            end
            object ppanula: TppLabel
              UserName = 'anula'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 12
              Font.Style = [fsBold]
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 5027
              mmLeft = 0
              mmTop = 55298
              mmWidth = 203200
              BandType = 7
            end
            object pplimppor: TppLabel
              UserName = 'lblUsuario1'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              mmHeight = 3175
              mmLeft = 12700
              mmTop = 47890
              mmWidth = 45773
              BandType = 7
            end
            object ppSystemVariable1: TppSystemVariable
              UserName = 'SystemVariable1'
              VarType = vtDateTime
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              mmHeight = 3175
              mmLeft = 48948
              mmTop = 51329
              mmWidth = 32279
              BandType = 7
            end
            object ppLabel37: TppLabel
              UserName = 'Label37'
              Caption = 'Fecha y hora de impresi'#243'n :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              mmHeight = 3175
              mmLeft = 12700
              mmTop = 51329
              mmWidth = 35719
              BandType = 7
            end
          end
        end
      end
      object ppSRRetJud: TppSubReport
        UserName = 'SRRetJud'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ShiftRelativeTo = SRForPago
        TraverseAllData = False
        DataPipelineName = 'BDEPRetJud'
        mmHeight = 5556
        mmLeft = 0
        mmTop = 18785
        mmWidth = 203200
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport3: TppChildReport
          AutoStop = False
          DataPipeline = BDEPRetJud
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279401
          PrinterSetup.mmPaperWidth = 215900
          PrinterSetup.PaperSize = 0
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'BDEPRetJud'
          object ppTitleBand4: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 1588
            mmPrintPosition = 0
            object ppShape29: TppShape
              UserName = 'Shape29'
              mmHeight = 1588
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 1
            end
            object ppShape30: TppShape
              UserName = 'Shape30'
              mmHeight = 1588
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 1
            end
          end
          object ppDetailBand5: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3440
            mmPrintPosition = 0
            object ppShape31: TppShape
              UserName = 'Shape31'
              mmHeight = 3440
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
            object ppDBText9: TppDBText
              UserName = 'DBText9'
              DataField = 'DESC'
              DataPipeline = BDEPRetJud
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'BDEPRetJud'
              mmHeight = 3175
              mmLeft = 16404
              mmTop = 0
              mmWidth = 144727
              BandType = 4
            end
            object ppDBText10: TppDBText
              UserName = 'DBText10'
              DataField = 'MONTO'
              DataPipeline = BDEPRetJud
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPRetJud'
              mmHeight = 3175
              mmLeft = 163777
              mmTop = 0
              mmWidth = 15611
              BandType = 4
            end
            object ppShape32: TppShape
              UserName = 'Shape32'
              mmHeight = 3440
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
          end
          object ppSummaryBand5: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 8731
            mmPrintPosition = 0
            object ppLine11: TppLine
              UserName = 'Line11'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3704
              mmWidth = 181240
              BandType = 7
            end
            object ppLabel28: TppLabel
              UserName = 'Label28'
              Caption = 'TOTAL RETENCIONES'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3387
              mmLeft = 117475
              mmTop = 0
              mmWidth = 43391
              BandType = 7
            end
            object ppDBCalc5: TppDBCalc
              UserName = 'DBCalc5'
              DataField = 'MONTO'
              DataPipeline = BDEPRetJud
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold, fsItalic]
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPRetJud'
              mmHeight = 3175
              mmLeft = 180182
              mmTop = 0
              mmWidth = 12436
              BandType = 7
            end
            object ppShape33: TppShape
              UserName = 'Shape33'
              mmHeight = 3704
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppShape34: TppShape
              UserName = 'Shape34'
              mmHeight = 3969
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppLabel33: TppLabel
              UserName = 'Label33'
              Caption = 'S/.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3440
              mmLeft = 169334
              mmTop = 0
              mmWidth = 3440
              BandType = 7
            end
          end
        end
      end
      object SRForPago: TppSubReport
        UserName = 'SRForPago'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ShiftRelativeTo = ppSRDescuentos
        TraverseAllData = False
        DataPipelineName = 'BDEPForPag'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 14023
        mmWidth = 203200
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport2: TppChildReport
          AutoStop = False
          DataPipeline = BDEPForPag
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279401
          PrinterSetup.mmPaperWidth = 215900
          PrinterSetup.PaperSize = 0
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'BDEPForPag'
          object ppTitleBand3: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 5556
            mmPrintPosition = 0
            object ppLine8: TppLine
              UserName = 'Line8'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3440
              mmWidth = 181240
              BandType = 1
            end
            object ppLabel23: TppLabel
              UserName = 'Label23'
              Caption = ' FORMA DE PAGO '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              mmHeight = 3387
              mmLeft = 16404
              mmTop = 2117
              mmWidth = 25654
              BandType = 1
            end
            object ppShape22: TppShape
              UserName = 'Shape22'
              mmHeight = 1852
              mmLeft = 12700
              mmTop = 3704
              mmWidth = 265
              BandType = 1
            end
            object ppShape23: TppShape
              UserName = 'Shape23'
              mmHeight = 1852
              mmLeft = 193675
              mmTop = 3704
              mmWidth = 265
              BandType = 1
            end
          end
          object ppDetailBand4: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3440
            mmPrintPosition = 0
            object ppDBText7: TppDBText
              UserName = 'DBText7'
              DataField = 'DESC'
              DataPipeline = BDEPForPag
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'BDEPForPag'
              mmHeight = 3175
              mmLeft = 16404
              mmTop = 0
              mmWidth = 144992
              BandType = 4
            end
            object ppDBText8: TppDBText
              UserName = 'DBText8'
              DataField = 'MONTO'
              DataPipeline = BDEPForPag
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPForPag'
              mmHeight = 3175
              mmLeft = 163777
              mmTop = 0
              mmWidth = 15611
              BandType = 4
            end
            object ppShape24: TppShape
              UserName = 'Shape24'
              mmHeight = 3440
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
            object ppShape25: TppShape
              UserName = 'Shape25'
              mmHeight = 3440
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
          end
          object ppSummaryBand4: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 9260
            mmPrintPosition = 0
            object ppLine9: TppLine
              UserName = 'Line9'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3704
              mmWidth = 181240
              BandType = 7
            end
            object ppLabel24: TppLabel
              UserName = 'Label24'
              Caption = 'TOTAL PAGADO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3387
              mmLeft = 117475
              mmTop = 0
              mmWidth = 43391
              BandType = 7
            end
            object ppDBCalc4: TppDBCalc
              UserName = 'DBCalc4'
              DataField = 'MONTO'
              DataPipeline = BDEPForPag
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold, fsItalic]
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPForPag'
              mmHeight = 3175
              mmLeft = 180182
              mmTop = 0
              mmWidth = 12435
              BandType = 7
            end
            object ppShape26: TppShape
              UserName = 'Shape201'
              mmHeight = 3704
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppShape27: TppShape
              UserName = 'Shape27'
              mmHeight = 3969
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppLabel32: TppLabel
              UserName = 'Label32'
              Caption = 'S/.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3440
              mmLeft = 169334
              mmTop = 0
              mmWidth = 3440
              BandType = 7
            end
          end
        end
      end
      object ppSRDescuentos: TppSubReport
        UserName = 'SRDescuentos'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ShiftRelativeTo = ppSRDevoluciones
        TraverseAllData = False
        DataPipelineName = 'BDEPDetDes'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 9260
        mmWidth = 203200
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport1: TppChildReport
          AutoStop = False
          DataPipeline = BDEPDetDes
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279401
          PrinterSetup.mmPaperWidth = 215900
          PrinterSetup.PaperSize = 0
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'BDEPDetDes'
          object ppTitleBand2: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 6615
            mmPrintPosition = 0
            object ppLine6: TppLine
              UserName = 'Line6'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3440
              mmWidth = 181240
              BandType = 1
            end
            object ppLabel21: TppLabel
              UserName = 'Label21'
              Caption = ' DETALLE DEL CALCULO DE DESCUENTOS '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              mmHeight = 3387
              mmLeft = 16404
              mmTop = 2117
              mmWidth = 59796
              BandType = 1
            end
            object ppShape16: TppShape
              UserName = 'Shape101'
              mmHeight = 3175
              mmLeft = 12700
              mmTop = 3440
              mmWidth = 265
              BandType = 1
            end
            object ppShape17: TppShape
              UserName = 'Shape17'
              mmHeight = 3175
              mmLeft = 193675
              mmTop = 3440
              mmWidth = 265
              BandType = 1
            end
          end
          object ppDetailBand3: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3704
            mmPrintPosition = 0
            object ppDBText3: TppDBText
              UserName = 'DBText3'
              DataField = 'DESC'
              DataPipeline = BDEPDetDes
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'BDEPDetDes'
              mmHeight = 3175
              mmLeft = 16669
              mmTop = 0
              mmWidth = 111125
              BandType = 4
            end
            object ppDBText4: TppDBText
              UserName = 'DBText4'
              DataField = 'MONTO'
              DataPipeline = BDEPDetDes
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = []
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPDetDes'
              mmHeight = 3175
              mmLeft = 163777
              mmTop = 0
              mmWidth = 15611
              BandType = 4
            end
            object ppShape18: TppShape
              UserName = 'Shape18'
              mmHeight = 3704
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
            object ppShape19: TppShape
              UserName = 'Shape19'
              mmHeight = 3704
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 4
            end
          end
          object ppSummaryBand3: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 17992
            mmPrintPosition = 0
            object ppLine7: TppLine
              UserName = 'Line7'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12700
              mmTop = 3704
              mmWidth = 181240
              BandType = 7
            end
            object ppLabel22: TppLabel
              UserName = 'Label201'
              Caption = 'TOTAL DESCUENTOS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3387
              mmLeft = 117475
              mmTop = 0
              mmWidth = 43391
              BandType = 7
            end
            object ppDBCalc3: TppDBCalc
              UserName = 'DBCalc3'
              DataField = 'MONTO'
              DataPipeline = BDEPDetDes
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold, fsItalic]
              ParentDataPipeline = False
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'BDEPDetDes'
              mmHeight = 3175
              mmLeft = 180182
              mmTop = 0
              mmWidth = 12436
              BandType = 7
            end
            object ppShape20: TppShape
              UserName = 'Shape20'
              mmHeight = 3704
              mmLeft = 12700
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppShape21: TppShape
              UserName = 'Shape21'
              mmHeight = 3969
              mmLeft = 193675
              mmTop = 0
              mmWidth = 265
              BandType = 7
            end
            object ppShape28: TppShape
              UserName = 'Shape28'
              mmHeight = 6350
              mmLeft = 12700
              mmTop = 6879
              mmWidth = 181240
              BandType = 7
            end
            object ppLabel25: TppLabel
              UserName = 'Label25'
              Caption = ' SALDO DISPONIBLE DEL BENEFICIO '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              mmHeight = 3387
              mmLeft = 16404
              mmTop = 5821
              mmWidth = 50800
              BandType = 7
            end
            object ppLabel26: TppLabel
              UserName = 'Label26'
              Caption = 'SALDO DISPONIBLE DEL BENEFICIO'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3387
              mmLeft = 117475
              mmTop = 8467
              mmWidth = 51329
              BandType = 7
            end
            object pplSalDis: TppLabel
              UserName = 'lSalDis'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold, fsItalic]
              TextAlignment = taRightJustified
              Transparent = True
              mmHeight = 3175
              mmLeft = 180182
              mmTop = 8467
              mmWidth = 12436
              BandType = 7
            end
            object ppLabel6: TppLabel
              UserName = 'Label6'
              Caption = 'S/.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3440
              mmLeft = 169334
              mmTop = 0
              mmWidth = 3440
              BandType = 7
            end
            object ppLabel31: TppLabel
              UserName = 'Label31'
              Caption = 'S/.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3440
              mmLeft = 169334
              mmTop = 8467
              mmWidth = 3440
              BandType = 7
            end
          end
        end
      end
      object ppTotbenAsi: TppLabel
        UserName = 'TotbenAsi'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold, fsItalic]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3175
        mmLeft = 177007
        mmTop = 0
        mmWidth = 15621
        BandType = 7
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object dbeCCI: TppBDEPipeline
    DataSource = DM1.dsQry26
    UserName = 'dbeCCI'
    Left = 533
    Top = 160
    object dbeCCIppField1: TppField
      FieldAlias = 'CODIGO'
      FieldName = 'CODIGO'
      FieldLength = 0
      DisplayWidth = 0
      Position = 0
    end
    object dbeCCIppField2: TppField
      FieldAlias = 'MODULOID'
      FieldName = 'MODULOID'
      FieldLength = 20
      DisplayWidth = 20
      Position = 1
    end
    object dbeCCIppField3: TppField
      FieldAlias = 'NTABLA'
      FieldName = 'NTABLA'
      FieldLength = 32
      DisplayWidth = 32
      Position = 2
    end
    object dbeCCIppField4: TppField
      FieldAlias = 'USERID'
      FieldName = 'USERID'
      FieldLength = 20
      DisplayWidth = 20
      Position = 3
    end
    object dbeCCIppField5: TppField
      FieldAlias = 'CHK'
      FieldName = 'CHK'
      FieldLength = 1
      DisplayWidth = 1
      Position = 4
    end
    object dbeCCIppField6: TppField
      FieldAlias = 'CIAID'
      FieldName = 'CIAID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 5
    end
  end
  object ppbdepdevapo: TppBDEPipeline
    DataSource = DM1.dsQry22
    UserName = 'bdepdevapo'
    Left = 563
    Top = 160
  end
  object ppbdepnivapo: TppBDEPipeline
    DataSource = DM1.dsQry21
    UserName = 'bdepnivapo'
    Left = 591
    Top = 160
    object ppbdepnivapoppField1: TppField
      FieldAlias = 'CODIGO'
      FieldName = 'CODIGO'
      FieldLength = 12
      DisplayWidth = 12
      Position = 0
    end
    object ppbdepnivapoppField2: TppField
      FieldAlias = 'MODULOID'
      FieldName = 'MODULOID'
      FieldLength = 20
      DisplayWidth = 20
      Position = 1
    end
    object ppbdepnivapoppField3: TppField
      FieldAlias = 'NTABLA'
      FieldName = 'NTABLA'
      FieldLength = 32
      DisplayWidth = 32
      Position = 2
    end
    object ppbdepnivapoppField4: TppField
      FieldAlias = 'USERID'
      FieldName = 'USERID'
      FieldLength = 20
      DisplayWidth = 20
      Position = 3
    end
    object ppbdepnivapoppField5: TppField
      FieldAlias = 'CHK'
      FieldName = 'CHK'
      FieldLength = 1
      DisplayWidth = 1
      Position = 4
    end
    object ppbdepnivapoppField6: TppField
      FieldAlias = 'CIAID'
      FieldName = 'CIAID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 5
    end
  end
  object ppbdepcreditos: TppBDEPipeline
    DataSource = DM1.dsQry20
    UserName = 'bdepcreditos'
    Left = 619
    Top = 160
  end
  object ppbdepfonsol: TppBDEPipeline
    DataSource = DM1.dsQry23
    UserName = 'bdepfonsol'
    Left = 648
    Top = 160
  end
  object pprdesdev: TppReport
    PassSetting = psTwoPass
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 0
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = False
    Left = 680
    Top = 160
    Version = '7.02'
    mmColumnWidth = 0
    object ppHeaderBand4: TppHeaderBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 43392
      mmPrintPosition = 0
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3704
        mmLeft = 157957
        mmTop = 10054
        mmWidth = 22225
        BandType = 0
      end
      object ppLabel63: TppLabel
        UserName = 'Label63'
        Caption = 'Fecha  '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 143140
        mmTop = 6085
        mmWidth = 11113
        BandType = 0
      end
      object ppLabel64: TppLabel
        UserName = 'Label64'
        Caption = 'Hora    '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 143140
        mmTop = 10054
        mmWidth = 10848
        BandType = 0
      end
      object ppSystemVariable4: TppSystemVariable
        UserName = 'SystemVariable4'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3704
        mmLeft = 157957
        mmTop = 6085
        mmWidth = 22225
        BandType = 0
      end
      object ppLabel65: TppLabel
        UserName = 'Label65'
        AutoSize = False
        Caption = ': '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 155575
        mmTop = 10054
        mmWidth = 1323
        BandType = 0
      end
      object ppLabel66: TppLabel
        UserName = 'Label66'
        AutoSize = False
        Caption = ': '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 155575
        mmTop = 6085
        mmWidth = 1323
        BandType = 0
      end
      object pppvslbennr: TppLabel
        UserName = 'pvslbennr'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 42333
        mmTop = 27252
        mmWidth = 19845
        BandType = 0
      end
      object ppasoapenomdni: TppLabel
        UserName = 'asoapenomdni'
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 42333
        mmTop = 36248
        mmWidth = 137848
        BandType = 0
      end
      object ppLabel94: TppLabel
        UserName = 'Label94'
        Caption = 'FECHA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 10583
        mmTop = 31750
        mmWidth = 12171
        BandType = 0
      end
      object ppLabel95: TppLabel
        UserName = 'Label95'
        Caption = 'LIQUIDACI'#211'N N'#186
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4191
        mmLeft = 10583
        mmTop = 27252
        mmWidth = 27940
        BandType = 0
      end
      object pppvslfecbe: TppLabel
        UserName = 'pvslfecbe'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3979
        mmLeft = 42333
        mmTop = 31750
        mmWidth = 19845
        BandType = 0
      end
      object ppLabel96: TppLabel
        UserName = 'Label96'
        Caption = 'ASOCIADO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 10583
        mmTop = 36248
        mmWidth = 19050
        BandType = 0
      end
      object pptipobenabr: TppLabel
        UserName = 'tipobenabr'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 66146
        mmTop = 27252
        mmWidth = 37042
        BandType = 0
      end
      object ppLabel97: TppLabel
        UserName = 'Label97'
        Caption = 'P'#225'gina'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 143140
        mmTop = 14023
        mmWidth = 10456
        BandType = 0
      end
      object ppLabel98: TppLabel
        UserName = 'Label98'
        AutoSize = False
        Caption = ': '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3704
        mmLeft = 155575
        mmTop = 14023
        mmWidth = 1323
        BandType = 0
      end
      object ppSystemVariable5: TppSystemVariable
        UserName = 'SystemVariable5'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3704
        mmLeft = 157957
        mmTop = 14023
        mmWidth = 22225
        BandType = 0
      end
      object ppLine27: TppLine
        UserName = 'Line27'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 10583
        mmTop = 42598
        mmWidth = 180446
        BandType = 0
      end
      object ppLabel47: TppLabel
        UserName = 'Label47'
        Caption = ':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 40217
        mmTop = 27252
        mmWidth = 1058
        BandType = 0
      end
      object ppLabel48: TppLabel
        UserName = 'Label48'
        Caption = ':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 40217
        mmTop = 31750
        mmWidth = 1058
        BandType = 0
      end
      object ppLabel50: TppLabel
        UserName = 'Label50'
        Caption = ':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 40217
        mmTop = 36248
        mmWidth = 1058
        BandType = 0
      end
      object ppLine28: TppLine
        UserName = 'Line28'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 10583
        mmTop = 43127
        mmWidth = 180446
        BandType = 0
      end
      object ppImage2: TppImage
        UserName = 'Image2'
        MaintainAspectRatio = False
        Picture.Data = {
          0A544A504547496D61676543290000FFD8FFE1001845786966000049492A0008
          0000000000000000000000FFEC00114475636B7900010004000000640000FFE1
          036F687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F003C
          3F787061636B657420626567696E3D22EFBBBF222069643D2257354D304D7043
          656869487A7265537A4E54637A6B633964223F3E203C783A786D706D65746120
          786D6C6E733A783D2261646F62653A6E733A6D6574612F2220783A786D70746B
          3D2241646F626520584D5020436F726520352E332D633031312036362E313435
          3636312C20323031322F30322F30362D31343A35363A32372020202020202020
          223E203C7264663A52444620786D6C6E733A7264663D22687474703A2F2F7777
          772E77332E6F72672F313939392F30322F32322D7264662D73796E7461782D6E
          7323223E203C7264663A4465736372697074696F6E207264663A61626F75743D
          222220786D6C6E733A786D704D4D3D22687474703A2F2F6E732E61646F62652E
          636F6D2F7861702F312E302F6D6D2F2220786D6C6E733A73745265663D226874
          74703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F73547970652F
          5265736F75726365526566232220786D6C6E733A786D703D22687474703A2F2F
          6E732E61646F62652E636F6D2F7861702F312E302F2220786D704D4D3A4F7269
          67696E616C446F63756D656E7449443D22786D702E6469643A38384242323139
          413845363945333131393530364335414333303344354330382220786D704D4D
          3A446F63756D656E7449443D22786D702E6469643A3442453033434441363939
          3831314533383235463846314639373642313741362220786D704D4D3A496E73
          74616E636549443D22786D702E6969643A344245303343443936393938313145
          33383235463846314639373642313741362220786D703A43726561746F72546F
          6F6C3D2241646F62652050686F746F73686F7020435336202857696E646F7773
          29223E203C786D704D4D3A4465726976656446726F6D2073745265663A696E73
          74616E636549443D22786D702E6969643A384642423231394138453639453331
          3139353036433541433330334435433038222073745265663A646F63756D656E
          7449443D22786D702E6469643A38384242323139413845363945333131393530
          36433541433330334435433038222F3E203C2F7264663A446573637269707469
          6F6E3E203C2F7264663A5244463E203C2F783A786D706D6574613E203C3F7870
          61636B657420656E643D2272223F3EFFEE000E41646F62650064C000000001FF
          DB00840001010101010101010101010101010101010101010101010101010101
          0101010101010101010101010101010202020202020202020202030303030303
          0303030301010101010101020101020202010202030303030303030303030303
          0303030303030303030303030303030303030303030303030303030303030303
          0303030303FFC00011080040010403011100021101031101FFC4009C00000102
          070101000000000000000000000007080103040506090A0B0201010101010000
          0000000000000000000000010203100000060200040207030808030901000002
          03040506070108001112091314215394D415161731180A516191222393193941
          D192242556B778A133957181D336274768C81A8A110100030002000602030000
          0000000000000111213141516171810212B1D1F0A132FFDA000C030100021103
          11003F00D6A7E21FEE59B05B49BCB7D6B9993691C5B5B75BAC97FA8E255233BB
          2D6E8DBFC9600B4D8FCAAC49B22467109659227893A35996E1AC01806B6AC924
          A7000625672AC7CA76BA573BD938DFE830CE5F9CC167FE3E8E203C537973F14C
          FC9FF305CFF473E7C047C51FAE3BF4E7FF001389A1CE6A76E3EC5E91DB91DBAF
          5BACC9157F30625E894AD4685C570A2D336A4AA4B52A6293F8C96AD3B74BE26E
          982BA54A25411079F234B116704A3408B891EC67AC774A5D8FD70A1360D1340E
          3C96F0A6EB4B64A8F9AA32B06C3F5061ACF2A1B30966494DE732D237411193BC
          3060DE8EAC631CF971D50BA70070070070070070070070070070070070070070
          070070070070073E5F6F006338CFD9C01C01C01C019CE31F6F010E78FCB8FD38
          E0239CE31F6F00701E379DD8FF0099E7703C7FF30F617FD5092FF5F1CE79564C
          D5D9E7B9BBD51A1D8D6AD30B9555526C7C32C4AE38696B2E5CBE28680B3CA933
          65567BA956B3B47D421330A8A5A9990E4C721CF9A00B24733787D64380DA2EDC
          D3FB7F6E6ADA1740F5C2452D7179D22D3BB9A4D18871CB0E6C6D76B0F5F6BF95
          CEA7B2E94CCDE4A6486373E4BA42664C39C57A240158A42495D22180AE131738
          1B3C7BB4D771C945FD26D5F66D44B6CCBB218CC9E49288C383735B332B2C5D71
          AB486A942BB15EDD9B6B60C59FD537A925B5CC0EF940E67A730A4A69C60041E1
          5F2B4B34DBCE83B97596CC91D377E56D2BA9ECE8A8C803E43E62D8636B9A6256
          1385081C1319FB448EACEE89861391AE4661C89610209849A60058CE64DF6AF5
          F3ED63FCB47403FD9BEB7FFA4713E3AA15CD91DC8D57D4065677FD9DBF6AEA49
          048CF3D3470B9F4A9BD9DD64A6A31A62D7E238C19198FD202DB32B89CAB1A34C
          781284D088DC8022C6780E6E7B8B7766D848C774DED5F59E98ECE449EB4E76BC
          DA2332C360CC356D8D12B18A95ECD3FD6B3B0229DAD8FC81E111E18EA029B8F2
          9BD7A339B14807D41028EAE52E6E23A1D19EC86F0EA169FE1903B37B1B52D28B
          24850D4C7D9E75306D6C913E2228FF002C738B5468261EFEBDAD3A9FD99CA8A4
          C24E519E818F19E28CC59368F5BE4B492FD948EDED53BFEBFB4B4B9BF3ADCACF
          3C8E39D6ED6D2CBCC2F2B1CA5C8DC0E666F0B38B190AB01A680C4E6632033011
          6338E013A6FDFDD27776DA7DE1A369E8E776BBFE4B248852CE0D161C7DCD2597
          228764E2E5C82247205AA0B732E307938257A80E7CB235261449A600D3C900C2
          CE4771DD0B575D116DA0DBCD7F74AD1559CD34BA39B345971A76605F6C3EA546
          E2D75E372D6D5CA42E12A52D2B8B5B9484E0C38A41D4A8CC05380668428AD8EE
          65DBDE8D992CAEEDBDD0D6C824EDB1C4E697A883DDB90E2E431E744E6E0950DD
          26694EE8A164656A737D0616BC29C60F4F3FB33C2E02CB2BDABD6783D3683626
          5B7F53EC5423AFC33E15732EB0E2C1AC9D7E34B3E1CD196B9A96E638F38FC457
          872493E0A81F5998C871CF38CF2045275DCDFB7BD66E155B5CF37275EA28AEEC
          8DB24D2B0CBC5971E4E92530B9264F047A665AFC2B13735441F4C4C6811BA2E3
          52A152324C096688458B1860BCDD3DC5744F5CACA69A76F5DB2A22ACB39E7084
          C221732B0D81A9E9B53B9929D5362C93146AAC950E40E8955166A550EC344428
          273D650840C67385C0576E3D9BD74D798AB5CE6F6BDAA3A7E22F981E58243645
          83168735C8BA1312AC408E297C74440901D84AA0B33A11F8C3F0CCC67972CE39
          8615AF5BC1A7FB60ADDDB75AF65A97BADE581265C9EE3F5F5811F90491A1AF0A
          4A47F17728DA559F1D46CE258A0B282AC69829C468F01C0F22CE31C0393757A6
          763253287A756C674EB5CDB19519EE8B933792ADE1ED7A76B666A4C6AB34A01E
          E6ECE4A8A4C9480E7269E79812CBC6442C632090C4F67B5B27B66C9293836C25
          2133B961C27404BAA58A5AD0490D99171B12B290BD824304687E572765133AD3
          824ABC294A5E539A2C00CE916718E0257DE9759BEB07DDEBEF1345FD7DF13C2F
          A21F56A05F56FC6F85FC77C0FA6FF1FF009BFCC7C17FBEF4793EBF2BFB6FF97F
          ADC065D695CB50D1D191CD6EBB52B7A7E185282519B2CB46731880468B58A39F
          974837D9639B4B60551DD39E8064DEA172CF2C7A380ABAD2D6ABEE788A29F53B
          6440AD782399AA486D9A56B308F4EA26BCF446E49584229145DC5D1A151C90EC
          640680B3B392C58E42C633C02713FDB9D53AA27ED754DA5B35AF95B5A0F7F0DC
          B356F3EB9ABA87CF1DB0F4779766136C4243236E7F5B876521C969725A717981
          E3917D59F47011BF5DA54F9584FD8E97BEEB5A4AD1607B81B71F614D98D92C36
          180295F2588BC2B639642D64A230501C6750B5F942DE050B529A131D932A2B06
          67C3098178B8B6575D35DCB6036FFBF295A34A961EAD34587705A507AD012552
          8029B2B93B00A66FACD8783908561393829FAF2560C07572C0B1CDC721A36F07
          710AEF519669C165CD693588F66B66AB3AB9ED5CCECC636029828F98C7A6CE72
          2BB580D03984A5EC51C72626D4D95E6FF84604E2009A703232F3C27390F322D7
          DD173A823F5A508BA2A798D611513C065163C5AC587C86071B1479116E2FC17E
          97B4BC2C8F34098DBCE09EB3CC282FCB102C0CCE90E719E028A9CD8CD7DD8940
          F0EDAFF7AD3B79354755A640FEE5505990BB29031AE5648D42346F0AE1CF4F49
          DB152A20191940384011810E738C6718CF017B925D14F43A3C8E5D2EB5EB58B4
          4DC6505C1DBA51239D461963ABE686BDA88C950F44F4E4E899B55CA4C91A435B
          F0DE59B95795A5893E0BF14390E0304AB9F64505AEA7724BEAFAACE789186C5B
          71D0EB19B5B186B788C12048666F6264834A148A44E6D25BC556CC461A5DDC94
          A84E61CA51983505966E079C85EA9ED95D73D882DF0EA06FDA56F12A306A6224
          86D3F69C1ECC0478F59E2F9325EC70B7D7AC3518AF040F2584FF000F23C005CB
          9F2CF2723493F7E5DA7F9E3E0FF53D3FC3FF00FD0E7DC73CBFC990CE5F75AFA0
          9F39FD31F17E0FD5E3FCC3FDE3E33CFE33D5FB3F31D3FA9C66FF002AE49ABB8A
          54F38FC5053E8C5D28232F10D71EE19B2C63630CC4CC971591DA0DEF567B951F
          197E2C61196B50492EA471F4262234224EBBCC796342228D163333EDA34E33EB
          CF73D56E2C86E19ACFAEB6DDD9496DAF29D5FF000B648CF71305B089F8C65322
          6D881064878605ECAE85E5A53322524A4E8C90010129C050024E33737E63A4BE
          F756258276AB6D54B5CDDDBA3767DBDBF1A574DED486BD7A270D52495D37DAFE
          B9944CE997C5CC0E2A50BC452A5BC642E8689A4C11C991BFF50841F1D28041DC
          F1EE9DB55B71EC0DDEF9D8AB506B277B5664E55FFDF7B66A1A289AA785236F3E
          235CD67414A60316579CE7CCAC8E4364964BEAD6F4261B94898E71C6405F3208
          C932E7EB4AB4EF33B39CDFB54F66AB0A62B5649E78595BE353E66AFC70DD2527
          D61565BD5CE2B3811EFCACC35CD744EBD2654E44332238D114D49D5984A60964
          F2070F97108F4B3ED65FCB4BB7F7FB38D6FF00F48A29C6C71F554D055D7774FC
          48FBBB03DEC74779657FAF38B85A6B9A754C99E638DD268D5253D8ED57078337
          9ADAE8DAF6D51B21BA42AE5AB9334284A6B839E4F54663251EB303C73F2D5255
          BD3A0BAD7A19F883FB66567ACA4AB8B571675CDA9168AEAA8E91BBC952D71207
          2D8DC4517A38FB83F383B3EA6649395152D7929D6293CC214987E0B1052F9624
          A4C57CA2836FD7A9AB5EDDF707EE13B15B63DB6769BB9FCD49B25C18982B2AB1
          C24C38B514D2AE5B35606B699CB74690AA7DCFCBD1589A4648C1423F089214DE
          B44612729C90A533B9B80BB6B9D2DB49AEB56F7BF89675276E3547B7E5C5A2D7
          85935B41B63A36FE04B12B3236E90D4B01650CBDE9A1B1B5548871C91BDA1F0C
          A18DC96B6A44BE74C586A009F8B1DF852161EC25DAB20D61E9EBDF744B7E7D3D
          7F9BD1C9EF42F562B442FE14D5EC353D7516952B707D942434A39C1C82ED61BE
          B8292DA129EDC80224E250ABCE79E30B25F18EE4379FC397DA72AEDF262B1F63
          F65ACEB09AE9CD5CB59914D775AC2A5638B369D6990DB1F9BCAE712774392AA1
          3333A08F32B3261E1B7095C1767908C5840111403DF18B0BE3995A15DC9EF5DC
          3B4751BB116C46E5C49FECC993F595B4ECFB672DA31CC12B95962717C9455D59
          2F20E830E48E6E869B2142C4A0D5AEAA3CE80C5A8892D47920327881ABCD7E97
          CB55762AEEB74EBC2F7CC426A7DA9D3392C2A2B200E32BA29229ECE65D1F9AE0
          E2F00F0D02C7043016E0AA28BF08B0A94E316318C9A2EA91FE654F97623B476A
          0407F0E9555DC01A1A2666ED5AD8DD2D623D58ABA66FEB913EA1B3AC563829F5
          F2A87A970510F6F8A45E3D242F0DE6244699CB0A5BCAC9AA46030D2449F8C447
          9A24583DA7F5213FE1BE67EE306B6CE5CF6F14A18858ABED1709BC855A67142F
          97FB7D359AF15C416AE5116C445AA20BC034E781281DF2E290B37CDF96C891E5
          51F5B9E57B2BCB766F4E65DDB0BB2F6B1ED0E9DDABDC736C9E22D60BF5194A43
          EC496560E08602A6DDB3E978832BF587174EE331358DF1140D1266E666D4E615
          92E2851AACC4A993100536E2AA790D74EAF1FF004CFBD276C87EAD341EDAED78
          ED60DD550C5A4355492F73360215316699D9AD35DCED6C02C3C80F5CA9AA4105
          981ADEF4D872C5004A79A1C00B27AB1812AA611DA877A189027FA8509800A432
          487FCFBB9BA310CC4C616E8730CD622193ED4D5AD0A2450D90251056B04A1B12
          2B306897119C9A94FE430E3D19E353C0493BA16976B0D37DB6AEE9BD174EC128
          5B1B542B270B875DAD3A7630C705B32ACB0AB74E43C333E304E5A1127921A6BE
          650E52BDF985270DE922A3C2A846986789874156BC3B7169AC4BB7F5AF5A4729
          383B19D0EA3671358D5B0963CCE3BBD92DA8EC35CA52D17B916C9A9899B1D742
          198A229EC4FE6AEC2D3DC03911A664B1081C2434F8F6C1C5F682BFD2B465E834
          1BB916F3B568C6BADD36D496C32EA286D6F41336C3D78C4FE15533B52C68E4A1
          3C5665713F30AD5CDF1C8F3139399ADE8CE527012A1C1461D2EE3CCECD7E773F
          BE34FF00622EDB5E0FA391AEDF1389876B0DF6B15643AB9B3AAFB5E87BF2DBD5
          56DAF26F4CCDDA20F59B142D3FD54ABBE747125C1C5F18122A756277C202B278
          53E3207E86DFB50340B4753EAA55C23296A7360C57056B13B1ACBBBADA84C4EE
          19E6C74A2C98F249649AD6B1E7F356F90BD4E1CA7AE2FA7B875A8546A44E4A90
          A7480252964940540D06DDB4ED7146EB5F7EBA76AE7A769556F01DB5EDB2C314
          1CA256E13E5F13694CE5A98E096A1264AF2A97BA2A8CD2C62BF979911A95071E
          CED6853B78CCC89264594F1EFF00A1B54BDA939A515B9BB2DB4169E8187B8FD2
          37DC72B61314B610DB5C599B0FABF1AACA008E24EF45B051375485A1B26155CB
          E5197095A61C10E4EECA1D5E9C00EADEBC6044A30F30D7F64229DBE2DDA9FB53
          BD6ACD275423AB3F8C0D795BC86BA72A81244DEAB190BE365F2F778D2136ACA6
          4C091EAB1569A748CB54F1133D2236FF001C84EA0A4E34F94868A4D4D7A9050F
          73D35511DDFBD7CD2945A6330B4754607AED3ADE0956AE6A756951A48A5C578A
          9B722B52C22457A575207BAD227308055E992A972291E559E05F235EDE7AF4C7
          94DE4745EEBA1779B237496EC6EA3DC7A8BDB3B6AB542F1825F159C46CCB257D
          45425555CCEF50A70FE8A33B055B5D47C06F45A54A6311A891C549E3C156D2F0
          B1AE4AC2886D6024472918931DF62FDDA9B47EA99F47671B297AB430DE8BE29B
          81BB51FD418D4FD81A1FA17AC558B16E25AEA1C1657713716CCB337DB93BB39A
          DC1E9E260328D90284816C401525266F015956DC84AAABB268866D67514B595A
          B09B76EDBBBFBA0F71C7CD79D603D8A04E044CE6355ECF5C92091D92FEF16AAC
          455E4361D5B3439872E6F6E061DE586E24904A75279E12B2C18BDECCB74D636C
          697DD62ED5B5CE8F4C229BA5AC75B636335B6FBA3658CA3AAEF9B6E3F51D9D55
          5D3148B55F59CC65D059FB2CC7CB224A4A25C5B7C8468DC42A52E538C2A4132F
          FDC9FF00FACAFF00EAEF13F6BD7B3895EEB0A0F45DD0F7F55A434E4AAD36E4EC
          2284CA539A610A139E45AB2334A3C838192CC24D2860EB00C3E9E7CB38E333C8
          5BD277BFDEE4CD891C8E74A19DEF36E654B1A6BDC27ED6EA65E770DB98914771
          144C98BBF1C2207CA95BB96C18C9187C5383E442E79332BFC6CF5F0FB4FB8634
          FF00B6175CAB5DD7EB149A484C86B777D8F78DAF795EF8930E93B7ABAA45082E
          BF7C92BCCDD79C7BE3A16EAC24F59E51E60B272B165408591E79F12F28634F77
          FD86FDAF903D635EA5A05575736958570C69281A8A29F0B995991D83C5A4E6AC
          7AC0B2A16379AD75EB77809FA71828CF133CF3D58C05782BE79B296859342D03
          ADF275ACC755FAD2E5703B55A89131A342F08965E0FCC1249F09E9E4BC655BEE
          153A4692E5378B91652978C8439E9E58C3781EBA9DAC7F968E807FB37D6FFF00
          48E27C7546AA7B93FE1F449B6BB52DFBCFA95B472FD2BDA23BE1C6CCE4D176B7
          A5AD9267A69662632DF3561758ACBA172880CC0C8C17842E4626395A37720A2F
          232083C6B142B931737D86E711FC30F2763DAAD5ADC296F707B12DCBA2A4B36B
          8B86F6975AF03719A3FDCF33AEEC16D94B6258E3DBAD946BA4218088A3221642
          42B8D7F3CBC939521100BC948899F5DB0B9EDE7E1F6964AB6D26DBB1DBB375EC
          1D09B9ADA39DD6DBED3186F7C5D1796BCC95612E72A796E708D4B62CECD29E52
          F69C0E4E4D4B0B766F52EBCD493E544108316B6C2A543F648B56BAD3ADEAA0ED
          EEE0773EC25BDBDF1871679AD916323757DAEA0CF6A9A0D6804B2395B3ECD1DD
          E9CA5CE080C2923AB99AFA9C4B903737272C84C0420C8D101D976FAEDA2E1A39
          DBB1FB44155D24D8CB1ED1DD494168A481662A5377D5D29D40030B889F2B91E5
          665806E7E2721B863CCE71CBF678E5CAC64504FF00B3D7691FE169415D744C96
          E76FD836CB92C23266B96975D1D5EA540DAAA16D10D5EC0A1BCD99CC86E21584
          3708623707138E91F2E9FB73C48C81AEAA43F0ECECFEAA4D2CE836A97764BA68
          3D3AB7E5637A985590E81220DAA9D80C30297E171DB1954A543446E7D88E124B
          77CE0DAD88169A020919E8CD012023844570319AC7F0C038D6BA65BA7A869773
          D3B991B5D636BE4CDA66CAA8E3427419B284934BDFC86F766705A81F9ADC64E4
          4AC25187814A02D29A9BC4C16678990855514365D6FF0069176B53B3AC3FB55E
          2FD4AC8E31783D470F36EF156827146BFE974F23F37F1C35F066880F4A4BA858
          B09318F8C08C2702C1B91199C64194C5C50A594F685739276626FED318D814A9
          5C5144A2F1ACDED9ACF26243B31CBB1BAE2F17E9D026A518020F021C36631F19
          C998C67CC6739CF32F85650D7DCF3F0D34A0751E8AAAA4F77DF6A5DBCD1D88BD
          C1983601AAB7529DA2671B576DCFED88B1208B249DFC5226E5075D63B8212D46
          17B994E680CC92A53F40B1802BCF4642BFF0F0DF7626DAEA3EEAEC3F7359FDFD
          7650762D713E9E9B39A7DAC11A90A1AC2C96B9F4760952B0B1CD199BEA68B9C4
          A4509D607C1710295EACE70C12508D191956C48DF96DBEB8A8DA0AF60D054F32
          0C1870DD82D77BCB2EA362C487E200A1EE1885AC28CE11E5D1A7CA8A4DF2B791
          F37E20FCAF8DE2F846F4F40A8AFDC8D7C3B6C355AFED6B4F2D0C0CEBBAAF94D7
          209989971230C685246F310FC544C427167F8AE12E0CCE72479A23ABECEB0FDB
          C029B65400760D453FAB30EF968366D5BCAABFC3F811855E5AC5258C2E8EE1E0
          0DA23C90A9CA3CADF1F04E4D0E07D3D1D78E7CF80D5840BB726C76AA0AB49BE9
          7EC6D60D76421D56D6ED62D858A5FB4F482594D5F8A358A189E0D5A5CED24422
          C58B5875158AD51E50E0DE71299D5E1A1C5B54272D425F3288B58395E033EAF3
          47F611B36AE09BD5B25B479BA6CB83D2973552EB4A56F531709A39AA273D3E02
          FCD4C149C41E66F2992B34802F90B506BDBD3F3C3DB9CA047214DD4D889BC94D
          C581AC788583DB6E2512B0239587761DA4EDA75AAF54F0E73FD0B9A4A6BDA3EC
          6A09F5D917C624F01A52B9D81A764F775325FC756AB51F0C812E706513929370
          C022C9F0318990142D6FEDD8D9B2FAAFBF8CD5AB34AF52E89DCED87D7F986BA2
          39FC2A40EB612AA9F598749AA1DDD398CCDDF9A2C25524DA39AD6EF6F9955283
          8A931E9DDC97571C9C7A8E9139C1B41B2A99EE22C1674EE63AD7B7B4DB857D3F
          7148E69A9EDADD7D79B05254AB8A6D2D02FF00A596053B6853724511A723CA02
          ACB44813BBE493C02C10B4A09A3C714226F1DAD1D57EBF25602F6157AADB749B
          92C9DC2F3B26F3014CAA22E5B5AC68D247083D6D288E4E8884F4CE2B34818827
          8E92F785691A0051F85E6AE2F2A061994CB4D76AAE68FD5D6D593B2155D6DBDB
          424DE64ED4A5DBAFD4CCB1BAA143584F5BE30D538A2ADCA76C9B7662BADE80D8
          A4C6CB54E66E1E58D7A0704EDCADA8D46A9B8472C0CBEBFA3FB844CACAAFA5FB
          45B655430C02B279CC88AA874F2A29656A8EDE7D293F9441F59A7D6C58D69C8D
          4405016238FF009658D3B5815283C3956BD4812961182F7A81AE86EABD2D8A8D
          44C713C37EAADFD65E6421610C6F19C5DF7B58B74059F0D20747700331B0CF7E
          1FE360EC614F96F1B0593E27840062C776C09EC4D92BD9CD31B229E19B4147EC
          86E25EF5258D20AD8E9155EE110DCAB3DEAC2B3686B66AC4B3567512985BAA55
          0DC984EA81D9B1D5138B592E2872467034A30F99FE87EE86D43D52D2CDB8DBAA
          E19F1AFBB1D436C157950EAFD32F710A91EDEE9BB11B258E4AADC72B2AC09D58
          53F7290C6D3AA6F694C8D7313447D6A80389C95D8F20809705D7F85BABF99FE6
          3FAE41FE6E1FC517CB7D3F2BAFCA7D2CFA69F43FC7F9ABA79F2FEF3F30747574
          FECBC8F3FDAF0A2DC1B7E21AEDD57E6AB6FA5FD7ABAC3248FDAF7B2B67C86DE8
          1DBADCD0B15C512BED8ABD5C96475DC8DD12967A38F4B23D213D7149922B34B3
          17B6145AB2422C64D093998DB573F5E09BEA8CFEC0BFAB880F04DF5467F605FD
          5C01E09BEA8CFEC0BFAB8070DAC9AA57FEE2DB719A4B5DAB4935913E93B82342
          048CCDAACC6B6144AD5149CE92CC5F7C2C35C5228D7E2F8AADC57984A54E5079
          885F663323C207B236ADD2C5EB76B56BFEBE14F19910690A5EB2A98520C94626
          F8E9B5FC319E2C7BC0131861C6242DCCF6B11C127231F8201E03CF3CB9F1D50B
          CF007007007007007007007010E78E7CB9FA78039E3D3F9BEDE023C01C01CF1F
          6F3F47E5E00E021CF1E8CFA3F3678039E33F6671C04780B32C6162725CDEE6E2
          CCD2E0E4D23198D4E0B5BD1AA5CD860F1C8C31BD59E418A118861F467258C39C
          E3EDE02F18CE33E9C7FDF9FF00B3F2F0073C63F37FC38039E3F2E3F4E3808F00
          7010E78FCB8FD38E00E78FCB8FD38E00E78FCB8FD38E023C0483882541432541
          452824D0E4269271603493039F4F2194308806633F9F80B4FCAD19FF002E317A
          3ECFF086FF0077E00F95E33FE5D62FFA437FBBF007CAF19FF2EB17FD21BFDDF8
          0AE46D8DEDD8185BD022420333D46051244E97060B1CB964CC12006062E5FD39
          E02BF803803803803803803803806A3BAB6ACEA95D739C58B5BC8AAA89CAD955
          C54848FD73BEA48CC1D1A07495B3363D832F8EAB9A230DD2A5ACCA8F21846F8B
          DB5872F6624C38AB4E8F271980D5CC1FB8E6CBD9578D13128D06AC87C2A6708D
          5392461A76023E5D2F3FDB263B88996E2F19856B1E74B09C1FA2721AAD4C54B4
          ACCC4CA8E5C854293BCE2E72C33B835ADE084F1A3BA6ED1331E49D292600E6BC
          9A0E617C5DF5DB96B5DED0191EAAB8D75B35ADF5A5A95F3B3939C9958ED266AA
          2A5B5244BDD5D1B508CD129610BC031F0854427C94E3A09BD9B05B0BB028E154
          AA8A7566BA7D54DB0CACB5C503B45D575814BEB8C2B574E6947523D96FCC9177
          67B9C59572BFB51928C094320D035E4E6A2959A4F59CF40D49CF742EA9842A80
          AB7167C728A75766AED6618E6BF278BDEAED7DDE712BB9F684975A364D7D71BA
          CA472922230B3CD7C893818AD24970980C6E7F35AB00DD527868919A19DD36F4
          717FBDC88A3B57E2AF123143A5EDB61CCAAE78CBEE9CC75E36C7341D82B364EB
          F88CFD500D056D5B182941CD4E8E71D91203DBD51CF0991B5E0E3108F5391D50
          D80B79EF58FB8ADBA8EE8ABAD09440761EF82E9CB927E82D2866B6393241290A
          97E55907975E075746AA6913F27526BC2D8A28718F2A561725CD4A8E20EC0F87
          21A93F7744D8322ABAE64245974DD759328EBC2C268B3AD0A85D2511EDACD8BA
          82CC570E2B532976EAA2D2768C3D94B5A028D4259244DEA46B27253C27531A6F
          CFC39E1190BF00A04E77B2F297B4EECB4CD9F2B1A767D5AD2B7C8619DBD5F639
          3951B18FCCF14D7D69B0582E5597656D68C71E011D7E90BCA80015455A8684B6
          F2C2853399520214E490C17603B81DD53498EC5D215CAD93B6445D284DD36442
          CADF0C90C2B63A84B075A2AC873DC6275E6D82412597A5895BEFCF8B7E5F58FE
          D6C4E0F284E6D5ECD937193BC57907C7BFDB892DD73B4E8CAE51DE548EB4422C
          BA7B656C590DCD7557B26B252A0945203A6D443E1CD0D0C5348721201292276E
          425C154689638929028DAB2072389CE41AEB47739D87739A51E078AFD04064B2
          18A415A6F2D5C974294A7B42212C99EAE58F7EAAB0A17E4E62A67E7D72C3248D
          B3350D73C30236FC0D63835283487B4232CB781AB149FB93ED141A0BA82E9255
          B5A2FB96C6AF3576EFB56AB4153BDC4E2F634436CADC8A404359D0A091D9CF36
          EBE4EA848D2F705EF8AD1B53B14947F0F54EC4A14EB3CB168F3E4397DD9DCED8
          FA6F6B6B2A16A66CA922CCD25AAE3D62C524D79BB1313876C0D94E773B7D72FB
          AECC33A72746FF0096DFA39075817917C09049E4662F786A330D796E25778EEE
          859E2B7B5F95876F8B42CD852D324D7213BBB73D6513537737D83602065659DF
          72C90526800E0D6D2AD9E62F71D80C124B9C33109141294099BD30402C230F2E
          1FCFEC2647EEE6E952F207074BACF855955C466C3DBCA3DF08A975C2D14B632C
          2F5D68F7EBAA0D7C31B4AA982F657F7898099C6CAEB1821427683C632D436B90
          324AB24208BB87740DAD470BCB5065DAE0535A6D83B32B8FBE5B894C04D085B3
          C7B576BEBFEA98CC85C4CB45055E6BED913A992B8DAC766A93188B0DCC8AC86F
          24D7C116103F0335D94DEBDA56F6DDACAB489EC1ABEB61B7481D6E8ACD16BBC5
          0EBDD55353588D5B57CFEC2576CBDA9589A53165987292BB62307AF89931A934
          7CF6E1A071F8E275ADA638F50A74F77776C18CEBD65B1894D16F7AE755834EA0
          11EBF1155B377F40B526C744EAD9959FBA92F31B67E9232B687A9E392A3CE42C
          D1F355832352254F0EC81B1B8F52308FF101BD7EEB1F3F7CDB527CBDF7D1FBAF
          FDFF007E9ECCBEEE9F427E17E77EF7FF004F3E29FF0097FE77FF00D37F3FF1FF
          00913E71FF001BF8A7CBBFB3E16378DC01C01C01C01C01C01C01C01C01C01C01
          C01C048388215146A752494790780651E41E580D24F28C0E4232CD2478100C28
          C0E738CE058CE33C07C0D2A530D4EA069881A849834294E112588D4A13C2101C
          14E3C872611834000E07D3CB9E3973E011CAEB5CA8CA9251299B57157C4E272E
          9A0069A45236D6FEA7656DA6B9AA7B1B1245AACC506B3C644F6B8F5BF0B4794E
          DD85A78CFC13E28C43C82D05145905964905809289000A28A28012CB28B2C380
          0005803C8002C00C63A438C72C6380F911040CF2D408A2B2A092CD24A3F25832
          71651E328679459BCBC401678C806461C6790B20C73FB31C07C052A50E140429
          8808558C662A08492C21546180C1660D407A3183CC30A06022C8B9F3C6397013
          0A20924A2C828A2CB20A2C24964960080A2CA007A00500B0F2000B0031D380E3
          1CB18E02461020C14953851A409084448D11384C56094834E1C8091A42BA3C34
          E32422E40C83974E3ECE0277974F83FCDE0827CD785E5FCCF860F31E5FAFC5F0
          3C5E9F13C2C0FF005BA39F2E7E9E000A720B34E3CB20901EA3C3F30700B004E3
          FC10F413E31B80E0667860CF20F5673D3FD1C0634BA0B0C749732CF5CA2CC4BA
          6B1C617F8B304A55B62550FACD1C94B9471DE46C8DCE269425291B1EDD21ED4A
          14921160069ADE40858E65879064BE027F1FCD7805799C93E5FC7F0C3E3797EB
          F13C0F17A7AFC3EBFD6E8E7CB9FA780049C819A51E324A19E9F0660838658447
          1383B0109D824C107232F07746302E9E5D5CBD3C07C1C95328C902509C83C494
          FC294C238A2CCCA652001A585427C8C23C94A0251A30F58790B96738FB339E02
          AB80380A2CB720CA5020CA2499425F8382D1E5313E50BF00C01A47869FA3C007
          8269781079071D22C6338E5C04EC2720078D4849282A0D2CB28C3F0583071851
          4230451433718EB196588D16421FB319CE7F2E78002412124298049414C12B04
          848096109212301E8F070560382F05747EAF4F2E5CB8097E451F93F87F944DE4
          3CB792F23E017E4FC9785E0793F2BD1E0795F0BF53A3A7A3A3D1CB97012BA9D7
          D537FEFD4FBB704D1D4EBEA9BFF7EA7DDB81A3A9D7D537FEFD4FBB7034753AFA
          A6FF00DFA9F76E068EA75F54DFFBF53EEDC0D1D4EBEA9BFF007EA7DDB81A39B9
          FAA43ED4ABDDB81A8F53A7A941ED2A3DD781A87373F5487DA957BB70347373F5
          487DA957BB70351EA74F5283DA547BAF034753A7A941ED2A3DD781A87373F548
          7DA957BB70347373F5487DA957BB70347373F5487DA957BB70347373F5487DA9
          57BB70347373F5487DA957BB70347373F5487DA957BB70347373F5487DA957BB
          70347373F5487DA957BB7034753AFAA6FF00DFA9F76E068E6E7EA90FB52AF76E
          068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E
          6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7E
          A90FB52AF76E068EA75F54DFFBF53EEDC0D1CDCFD521F6A55EEDC0D1CDCFD521
          F6A55EEDC0D439B9FAA41ED4A7DDB81AFFD9}
        mmHeight = 16934
        mmLeft = 8731
        mmTop = 6350
        mmWidth = 72230
        BandType = 0
      end
    end
    object ppDetailBand7: TppDetailBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 25135
      mmPrintPosition = 0
      object ppsrdevapo: TppSubReport
        UserName = 'srdevapo'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ParentPrinterSetup = False
        ShiftRelativeTo = ppsrnivapo
        TraverseAllData = False
        DataPipelineName = 'ppbdepdevapo'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 13758
        mmWidth = 197300
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport6: TppChildReport
          AutoStop = False
          DataPipeline = ppbdepdevapo
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'A4'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 297000
          PrinterSetup.mmPaperWidth = 210000
          PrinterSetup.PaperSize = 0
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppbdepdevapo'
          object ppTitleBand6: TppTitleBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 25135
            mmPrintPosition = 0
            object ppLabel86: TppLabel
              UserName = 'Label86'
              Caption = 'DEVOLUCIONES DE APORTES EFECTUADA POR BENEFICIOS'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Name = 'Draft 17cpi'
              Font.Size = 10
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 4233
              mmLeft = 10584
              mmTop = 6086
              mmWidth = 106098
              BandType = 1
            end
            object ppShape63: TppShape
              UserName = 'Shape501'
              mmHeight = 13494
              mmLeft = 10584
              mmTop = 11641
              mmWidth = 106098
              BandType = 1
            end
            object ppLabel87: TppLabel
              UserName = 'Label87'
              Caption = 'A'#241'o al que'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 12435
              mmTop = 12965
              mmWidth = 19578
              BandType = 1
            end
            object ppLabel89: TppLabel
              UserName = 'Label89'
              Caption = 'Monto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 83079
              mmTop = 12965
              mmWidth = 26194
              BandType = 1
            end
            object ppLabel91: TppLabel
              UserName = 'Label91'
              Caption = 'Mes al que'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 45773
              mmTop = 12965
              mmWidth = 21696
              BandType = 1
            end
            object ppLine19: TppLine
              UserName = 'Line19'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 13494
              mmLeft = 37835
              mmTop = 11641
              mmWidth = 3175
              BandType = 1
            end
            object ppLine21: TppLine
              UserName = 'Line21'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 13229
              mmLeft = 75406
              mmTop = 11906
              mmWidth = 3175
              BandType = 1
            end
            object ppLabel43: TppLabel
              UserName = 'Label43'
              Caption = 'corresponde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 12435
              mmTop = 16404
              mmWidth = 19578
              BandType = 1
            end
            object ppLabel44: TppLabel
              UserName = 'Label44'
              Caption = 'el aporte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 12435
              mmTop = 19844
              mmWidth = 19578
              BandType = 1
            end
            object ppLabel45: TppLabel
              UserName = 'Label45'
              Caption = 'corresponde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 45773
              mmTop = 16404
              mmWidth = 21696
              BandType = 1
            end
            object ppLabel46: TppLabel
              UserName = 'Label46'
              Caption = 'el aporte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 45773
              mmTop = 19844
              mmWidth = 21696
              BandType = 1
            end
            object ppLabel49: TppLabel
              UserName = 'Label49'
              Caption = 'registrado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 83079
              mmTop = 16404
              mmWidth = 26194
              BandType = 1
            end
            object ppLabel51: TppLabel
              UserName = 'Label51'
              Caption = 'del aporte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 83079
              mmTop = 19844
              mmWidth = 26194
              BandType = 1
            end
          end
          object ppDetailBand13: TppDetailBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 4498
            mmPrintPosition = 0
            object ppDBText21: TppDBText
              UserName = 'DBText21'
              DataField = 'APOANO'
              DataPipeline = ppbdepdevapo
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepdevapo'
              mmHeight = 3969
              mmLeft = 12435
              mmTop = 265
              mmWidth = 17198
              BandType = 4
            end
            object ppDBTmes: TppDBText
              UserName = 'DBTmes'
              DataField = 'MESDESL'
              DataPipeline = ppbdepdevapo
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepdevapo'
              mmHeight = 3969
              mmLeft = 45773
              mmTop = 265
              mmWidth = 26458
              BandType = 4
            end
            object ppDBText23: TppDBText
              UserName = 'DBText201'
              DataField = 'DEVMTO'
              DataPipeline = ppbdepdevapo
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepdevapo'
              mmHeight = 3969
              mmLeft = 83079
              mmTop = 265
              mmWidth = 17198
              BandType = 4
            end
          end
          object ppSummaryBand13: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 6879
            mmPrintPosition = 0
            object ppLine25: TppLine
              UserName = 'Line25'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 0
              mmWidth = 180446
              BandType = 7
            end
            object ppLabel93: TppLabel
              UserName = 'Label93'
              Caption = 'TOTAL :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3768
              mmLeft = 25929
              mmTop = 1058
              mmWidth = 12467
              BandType = 7
            end
            object ppDBCalc17: TppDBCalc
              UserName = 'DBCalc17'
              DataField = 'DEVMTO'
              DataPipeline = ppbdepdevapo
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepdevapo'
              mmHeight = 3768
              mmLeft = 83079
              mmTop = 1058
              mmWidth = 17198
              BandType = 7
            end
            object ppLine30: TppLine
              UserName = 'Line202'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 6085
              mmWidth = 180446
              BandType = 7
            end
            object ppLine26: TppLine
              UserName = 'Line26'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 6614
              mmWidth = 180446
              BandType = 7
            end
          end
        end
      end
      object ppsrnivapo: TppSubReport
        UserName = 'srnivapo'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ParentPrinterSetup = False
        ShiftRelativeTo = srFonSol
        TraverseAllData = False
        DataPipelineName = 'ppbdepnivapo'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 8996
        mmWidth = 197300
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport5: TppChildReport
          AutoStop = False
          DataPipeline = ppbdepnivapo
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'A4'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 297000
          PrinterSetup.mmPaperWidth = 210000
          PrinterSetup.PaperSize = 0
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppbdepnivapo'
          object ppTitleBand7: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 26194
            mmPrintPosition = 0
            object ppLabel78: TppLabel
              UserName = 'Label78'
              Caption = 'NIVELACIONES DE APORTES EFECTUADA POR BENEFICIOS'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Name = 'Draft 17cpi'
              Font.Size = 10
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 4233
              mmLeft = 10848
              mmTop = 6086
              mmWidth = 104511
              BandType = 1
            end
            object ppShape60: TppShape
              UserName = 'Shape60'
              mmHeight = 14023
              mmLeft = 10848
              mmTop = 11642
              mmWidth = 89429
              BandType = 1
            end
            object ppShape61: TppShape
              UserName = 'Shape61'
              mmHeight = 13758
              mmLeft = 71173
              mmTop = 11642
              mmWidth = 265
              BandType = 1
            end
            object ppLabel79: TppLabel
              UserName = 'Label79'
              Caption = 'A'#241'o al que'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 11377
              mmTop = 12435
              mmWidth = 21166
              BandType = 1
            end
            object ppShape62: TppShape
              UserName = 'Shape62'
              mmHeight = 13758
              mmLeft = 34396
              mmTop = 11642
              mmWidth = 265
              BandType = 1
            end
            object ppLabel81: TppLabel
              UserName = 'Label81'
              Caption = 'Monto registrado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 73025
              mmTop = 12435
              mmWidth = 25928
              BandType = 1
            end
            object ppLabel83: TppLabel
              UserName = 'Label83'
              Caption = 'Mes al que'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 35983
              mmTop = 12435
              mmWidth = 25400
              BandType = 1
            end
            object ppLabel58: TppLabel
              UserName = 'Label58'
              Caption = 'corresponde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 11377
              mmTop = 16404
              mmWidth = 21166
              BandType = 1
            end
            object ppLabel59: TppLabel
              UserName = 'Label59'
              Caption = 'el aporte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 11377
              mmTop = 20373
              mmWidth = 21166
              BandType = 1
            end
            object ppLabel60: TppLabel
              UserName = 'Label60'
              Caption = 'corresponde'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 35983
              mmTop = 16404
              mmWidth = 25400
              BandType = 1
            end
            object ppLabel74: TppLabel
              UserName = 'Label74'
              Caption = 'el aporte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 35983
              mmTop = 20373
              mmWidth = 25400
              BandType = 1
            end
            object ppLabel77: TppLabel
              UserName = 'Label77'
              Caption = 'del aporte'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 73025
              mmTop = 16404
              mmWidth = 25928
              BandType = 1
            end
          end
          object ppDetailBand9: TppDetailBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 4498
            mmPrintPosition = 0
            object ppDBText14: TppDBText
              UserName = 'DBText14'
              DataField = 'TRANSANO'
              DataPipeline = ppbdepnivapo
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepnivapo'
              mmHeight = 3969
              mmLeft = 11377
              mmTop = 265
              mmWidth = 19578
              BandType = 4
            end
            object ppDBText15: TppDBText
              UserName = 'DBText15'
              DataField = 'MESDESL'
              DataPipeline = ppbdepnivapo
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepnivapo'
              mmHeight = 3969
              mmLeft = 35983
              mmTop = 265
              mmWidth = 34397
              BandType = 4
            end
            object ppDBText20: TppDBText
              UserName = 'DBText20'
              DataField = 'TRANSMTO'
              DataPipeline = ppbdepnivapo
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepnivapo'
              mmHeight = 3969
              mmLeft = 71967
              mmTop = 265
              mmWidth = 24605
              BandType = 4
            end
          end
          object ppSummaryBand9: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 15875
            mmPrintPosition = 0
            object ppLine23: TppLine
              UserName = 'Line23'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 0
              mmWidth = 180446
              BandType = 7
            end
            object ppLine24: TppLine
              UserName = 'Line24'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 5556
              mmWidth = 180446
              BandType = 7
            end
            object ppLabel85: TppLabel
              UserName = 'Label85'
              Caption = 'TOTAL :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3768
              mmLeft = 25665
              mmTop = 529
              mmWidth = 12467
              BandType = 7
            end
            object ppDBCalc16: TppDBCalc
              UserName = 'DBCalc102'
              DataField = 'TRANSMTO'
              DataPipeline = ppbdepnivapo
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepnivapo'
              mmHeight = 3768
              mmLeft = 71967
              mmTop = 529
              mmWidth = 24605
              BandType = 7
            end
            object ppLine31: TppLine
              UserName = 'Line31'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 6085
              mmWidth = 180446
              BandType = 7
            end
          end
        end
      end
      object srcreditos: TppSubReport
        UserName = 'srcreditos'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ParentPrinterSetup = False
        TraverseAllData = False
        DataPipelineName = 'ppbdepcreditos'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 0
        mmWidth = 197300
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport9: TppChildReport
          AutoStop = False
          DataPipeline = ppbdepcreditos
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'A4'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 297000
          PrinterSetup.mmPaperWidth = 210000
          PrinterSetup.PaperSize = 0
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppbdepcreditos'
          object ppTitleBand9: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 21431
            mmPrintPosition = 0
            object ppShape54: TppShape
              UserName = 'Shape54'
              mmHeight = 11377
              mmLeft = 10848
              mmTop = 9525
              mmWidth = 179917
              BandType = 1
            end
            object ppLabel68: TppLabel
              UserName = 'Label68'
              Caption = 'Cuota'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 39423
              mmTop = 13229
              mmWidth = 9260
              BandType = 1
            end
            object ppLabel69: TppLabel
              UserName = 'Label69'
              Caption = 'Amortizaci'#243'n'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 71702
              mmTop = 12965
              mmWidth = 18256
              BandType = 1
            end
            object ppLabel70: TppLabel
              UserName = 'Label70'
              Caption = 'Inter'#233's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 95515
              mmTop = 10848
              mmWidth = 9779
              BandType = 1
            end
            object ppLabel71: TppLabel
              UserName = 'Label71'
              Caption = 'Gastos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 157163
              mmTop = 12965
              mmWidth = 12171
              BandType = 1
            end
            object ppLabel72: TppLabel
              UserName = 'Label72'
              Caption = 'Monto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 173832
              mmTop = 10848
              mmWidth = 15610
              BandType = 1
            end
            object ppLabel73: TppLabel
              UserName = 'Label405'
              Caption = 'Cr'#233'dito N'#186
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 12171
              mmTop = 13229
              mmWidth = 14552
              BandType = 1
            end
            object ppLabel76: TppLabel
              UserName = 'Label76'
              Caption = 'Cobrado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 173832
              mmTop = 15610
              mmWidth = 15610
              BandType = 1
            end
            object ppLabel99: TppLabel
              UserName = 'Label99'
              AutoSize = False
              Caption = 'CUOTAS DE CR'#201'DITOS PAGADAS POR BENEFICIO'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Name = 'Draft 17cpi'
              Font.Size = 10
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 4233
              mmLeft = 10848
              mmTop = 4233
              mmWidth = 97631
              BandType = 1
            end
            object ppLabel41: TppLabel
              UserName = 'Label41'
              Caption = 'Fecha de '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 52917
              mmTop = 10848
              mmWidth = 14023
              BandType = 1
            end
            object ppLabel42: TppLabel
              UserName = 'Label42'
              Caption = 'Vencimiento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 51594
              mmTop = 15610
              mmWidth = 18256
              BandType = 1
            end
            object ppLabel88: TppLabel
              UserName = 'Label701'
              Caption = 'Desgrav.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 141288
              mmTop = 15610
              mmWidth = 12488
              BandType = 1
            end
            object ppLabel104: TppLabel
              UserName = 'Label104'
              Caption = 'Fondo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 142611
              mmTop = 10848
              mmWidth = 8996
              BandType = 1
            end
            object ppLabel105: TppLabel
              UserName = 'Label702'
              Caption = '(a) + (b)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 93134
              mmTop = 15610
              mmWidth = 14552
              BandType = 1
            end
            object ppLine38: TppLine
              UserName = 'Line38'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 109009
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine39: TppLine
              UserName = 'Line39'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 6615
              mmLeft = 125677
              mmTop = 13758
              mmWidth = 1588
              BandType = 1
            end
            object ppLine40: TppLine
              UserName = 'Line40'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 140229
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine41: TppLine
              UserName = 'Line401'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 155046
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine42: TppLine
              UserName = 'Line42'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 170921
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine43: TppLine
              UserName = 'Line43'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 36777
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine44: TppLine
              UserName = 'Line44'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 50536
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine45: TppLine
              UserName = 'Line45'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 70908
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLine46: TppLine
              UserName = 'Line46'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 11113
              mmLeft = 91017
              mmTop = 9525
              mmWidth = 1323
              BandType = 1
            end
            object ppLabel67: TppLabel
              UserName = 'Label703'
              Caption = 'Inter'#233's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 118798
              mmTop = 9790
              mmWidth = 9790
              BandType = 1
            end
            object ppLine47: TppLine
              UserName = 'Line47'
              Weight = 0.750000000000000000
              mmHeight = 1588
              mmLeft = 109273
              mmTop = 13494
              mmWidth = 30956
              BandType = 1
            end
            object ppLabel129: TppLabel
              UserName = 'Label129'
              Caption = 'Compen.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 110861
              mmTop = 13758
              mmWidth = 12954
              BandType = 1
            end
            object ppLabel136: TppLabel
              UserName = 'Label136'
              Caption = 'Proceso'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 127084
              mmTop = 13758
              mmWidth = 11726
              BandType = 1
            end
            object ppLabel137: TppLabel
              UserName = 'Label137'
              Caption = '(a)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 115623
              mmTop = 16933
              mmWidth = 3895
              BandType = 1
            end
            object ppLabel138: TppLabel
              UserName = 'Label138'
              Caption = '(b)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 130704
              mmTop = 16933
              mmWidth = 3969
              BandType = 1
            end
          end
          object ppDetailBand8: TppDetailBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 3969
            mmPrintPosition = 0
            object ppDBText16: TppDBText
              UserName = 'DBText2'
              DataField = 'CRECUOTA'
              DataPipeline = ppbdepcreditos
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 38100
              mmTop = 0
              mmWidth = 6085
              BandType = 4
            end
            object ppDBText17: TppDBText
              UserName = 'DBText3'
              DataField = 'CREAMORT'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 72231
              mmTop = 0
              mmWidth = 16933
              BandType = 4
            end
            object ppDBText18: TppDBText
              UserName = 'DBText4'
              DataField = 'CREINTERES'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 91546
              mmTop = 0
              mmWidth = 16140
              BandType = 4
            end
            object ppDBText19: TppDBText
              UserName = 'DBText5'
              DataField = 'CREFLAT'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 155575
              mmTop = 0
              mmWidth = 15346
              BandType = 4
            end
            object ppDBText36: TppDBText
              UserName = 'DBText36'
              DataField = 'CREMTOCOB'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 173038
              mmTop = 0
              mmWidth = 16933
              BandType = 4
            end
            object ppLabel39: TppLabel
              UserName = 'Label39'
              Caption = '(D)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 46038
              mmTop = 0
              mmWidth = 4403
              BandType = 4
            end
            object ppDBText22: TppDBText
              UserName = 'DBText22'
              DataField = 'CREFVEN'
              DataPipeline = ppbdepcreditos
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 52388
              mmTop = 0
              mmWidth = 17727
              BandType = 4
            end
            object ppDBText24: TppDBText
              UserName = 'DBText24'
              DataField = 'MONCOBDESGRAV'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 141023
              mmTop = 0
              mmWidth = 13229
              BandType = 4
            end
            object ppDBText34: TppDBText
              UserName = 'DBText34'
              DataField = 'INT_COMP'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 109009
              mmTop = 0
              mmWidth = 16140
              BandType = 4
            end
            object ppDBText35: TppDBText
              UserName = 'DBText35'
              DataField = 'INT_FIN_PAG_IP'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3969
              mmLeft = 126207
              mmTop = 0
              mmWidth = 13494
              BandType = 4
            end
          end
          object ppSummaryBand7: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 11906
            mmPrintPosition = 0
            object ppLabel75: TppLabel
              UserName = 'Label75'
              Caption = 'TOTAL :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3704
              mmLeft = 57679
              mmTop = 265
              mmWidth = 12435
              BandType = 7
            end
            object ppDBCalc12: TppDBCalc
              UserName = 'DBCalc12'
              DataField = 'CREAMORT'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 72231
              mmTop = 265
              mmWidth = 17727
              BandType = 7
            end
            object ppDBCalc13: TppDBCalc
              UserName = 'DBCalc13'
              DataField = 'CREINTERES'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 91546
              mmTop = 265
              mmWidth = 16140
              BandType = 7
            end
            object ppDBCalc14: TppDBCalc
              UserName = 'DBCalc14'
              DataField = 'CREFLAT'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 155575
              mmTop = 265
              mmWidth = 15346
              BandType = 7
            end
            object ppLine22: TppLine
              UserName = 'Line22'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10583
              mmTop = 4233
              mmWidth = 180446
              BandType = 7
            end
            object ppDBCalc15: TppDBCalc
              UserName = 'DBCalc15'
              DataField = 'CREMTOCOB'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 173038
              mmTop = 265
              mmWidth = 16933
              BandType = 7
            end
            object ppLabel40: TppLabel
              UserName = 'Label40'
              AutoSize = False
              Caption = 
                '- (D):CUOTAS DIFERIDAS, AL SER PAGADAS SE APLICAR'#193' LOS INTERESES' +
                ' REPECTIVOS.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3704
              mmLeft = 17727
              mmTop = 5556
              mmWidth = 142082
              BandType = 7
            end
            object ppLine20: TppLine
              UserName = 'Line20'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 10848
              mmWidth = 180446
              BandType = 7
            end
            object ppLine29: TppLine
              UserName = 'Line201'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 11377
              mmWidth = 180446
              BandType = 7
            end
            object ppDBCalc18: TppDBCalc
              UserName = 'DBCalc18'
              DataField = 'MONCOBDESGRAV'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 141023
              mmTop = 265
              mmWidth = 13229
              BandType = 7
            end
            object ppDBCalc1: TppDBCalc
              UserName = 'DBCalc1'
              DataField = 'INT_COMP'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 109009
              mmTop = 265
              mmWidth = 16140
              BandType = 7
            end
            object ppDBCalc22: TppDBCalc
              UserName = 'DBCalc22'
              DataField = 'INT_FIN_PAG_IP'
              DataPipeline = ppbdepcreditos
              DisplayFormat = '#,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepcreditos'
              mmHeight = 3704
              mmLeft = 126207
              mmTop = 265
              mmWidth = 13494
              BandType = 7
            end
          end
          object ppGroup1: TppGroup
            BreakName = 'ppDBText13'
            BreakType = btCustomField
            KeepTogether = True
            OutlineSettings.CreateNode = True
            UserName = 'Group1'
            mmNewColumnThreshold = 0
            mmNewPageThreshold = 0
            DataPipelineName = ''
            object ppGroupHeaderBand1: TppGroupHeaderBand
              mmBottomOffset = 0
              mmHeight = 3969
              mmPrintPosition = 0
              object ppDBText13: TppDBText
                UserName = 'DBText1'
                DataField = 'CREDID'
                DataPipeline = ppbdepcreditos
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3969
                mmLeft = 11642
                mmTop = 0
                mmWidth = 29104
                BandType = 3
                GroupNo = 0
              end
            end
            object ppGroupFooterBand1: TppGroupFooterBand
              mmBottomOffset = 0
              mmHeight = 4763
              mmPrintPosition = 0
              object ppLabel38: TppLabel
                UserName = 'Label38'
                Caption = 'TOTAL CR'#201'DITO :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                Transparent = True
                mmHeight = 3598
                mmLeft = 42598
                mmTop = 529
                mmWidth = 26585
                BandType = 5
                GroupNo = 0
              end
              object ppLine15: TppLine
                UserName = 'Line15'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 10583
                mmTop = 0
                mmWidth = 180446
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc6: TppDBCalc
                UserName = 'DBCalc6'
                DataField = 'CREAMORT'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 72231
                mmTop = 529
                mmWidth = 17727
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc7: TppDBCalc
                UserName = 'DBCalc7'
                DataField = 'CREINTERES'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 91546
                mmTop = 529
                mmWidth = 16140
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc8: TppDBCalc
                UserName = 'DBCalc8'
                DataField = 'CREFLAT'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 155575
                mmTop = 529
                mmWidth = 15346
                BandType = 5
                GroupNo = 0
              end
              object ppLine16: TppLine
                UserName = 'Line16'
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 10583
                mmTop = 4498
                mmWidth = 180446
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc9: TppDBCalc
                UserName = 'DBCalc9'
                DataField = 'CREMTOCOB'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 173038
                mmTop = 529
                mmWidth = 16933
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc10: TppDBCalc
                UserName = 'DBCalc10'
                DataField = 'MONCOBDESGRAV'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 141023
                mmTop = 529
                mmWidth = 13229
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc20: TppDBCalc
                UserName = 'DBCalc20'
                DataField = 'INT_COMP'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 109009
                mmTop = 529
                mmWidth = 16140
                BandType = 5
                GroupNo = 0
              end
              object ppDBCalc21: TppDBCalc
                UserName = 'DBCalc201'
                DataField = 'INT_FIN_PAG_IP'
                DataPipeline = ppbdepcreditos
                DisplayFormat = '#,###0.#0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                ResetGroup = ppGroup1
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppbdepcreditos'
                mmHeight = 3704
                mmLeft = 126207
                mmTop = 529
                mmWidth = 13494
                BandType = 5
                GroupNo = 0
              end
            end
          end
        end
      end
      object srFonSol: TppSubReport
        UserName = 'srFonSol'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ParentPrinterSetup = False
        ShiftRelativeTo = srcreditos
        TraverseAllData = False
        DataPipelineName = 'ppbdepfonsol'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 4763
        mmWidth = 197300
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport8: TppChildReport
          AutoStop = False
          DataPipeline = ppbdepfonsol
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'A4'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 297000
          PrinterSetup.mmPaperWidth = 210000
          PrinterSetup.PaperSize = 0
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppbdepfonsol'
          object ppTitleBand10: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 21431
            mmPrintPosition = 0
            object ppShape45: TppShape
              UserName = 'Shape45'
              mmHeight = 9525
              mmLeft = 10848
              mmTop = 11906
              mmWidth = 26723
              BandType = 1
            end
            object ppLabel52: TppLabel
              UserName = 'Label52'
              Caption = 'N'#250'mero de'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 11377
              mmTop = 12700
              mmWidth = 24077
              BandType = 1
            end
            object ppLabel53: TppLabel
              UserName = 'Label53'
              Caption = 'MONTO DEVUELTO AL FONDO SOLIDARIO'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Name = 'Draft 17cpi'
              Font.Size = 10
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 4233
              mmLeft = 10848
              mmTop = 6085
              mmWidth = 73553
              BandType = 1
            end
            object ppShape46: TppShape
              UserName = 'Shape46'
              mmHeight = 9525
              mmLeft = 37306
              mmTop = 11906
              mmWidth = 27781
              BandType = 1
            end
            object ppLabel54: TppLabel
              UserName = 'Label54'
              Caption = 'Importe devuelto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 37835
              mmTop = 12700
              mmWidth = 25664
              BandType = 1
            end
            object ppShape47: TppShape
              UserName = 'Shape47'
              mmHeight = 9525
              mmLeft = 64823
              mmTop = 11906
              mmWidth = 32279
              BandType = 1
            end
            object ppLabel55: TppLabel
              UserName = 'Label55'
              Caption = 'Usuario que realizo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3662
              mmLeft = 65881
              mmTop = 12435
              mmWidth = 28840
              BandType = 1
            end
            object ppShape48: TppShape
              UserName = 'Shape48'
              mmHeight = 9525
              mmLeft = 96838
              mmTop = 11906
              mmWidth = 52388
              BandType = 1
            end
            object ppLabel56: TppLabel
              UserName = 'Label56'
              Caption = 'Estado de la deuda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              WordWrap = True
              mmHeight = 6879
              mmLeft = 97896
              mmTop = 12700
              mmWidth = 49742
              BandType = 1
            end
            object ppLabel80: TppLabel
              UserName = 'Label80'
              Caption = 'deuda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 11377
              mmTop = 16669
              mmWidth = 24077
              BandType = 1
            end
            object ppLabel82: TppLabel
              UserName = 'Label82'
              Caption = 'al fondo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 37835
              mmTop = 16669
              mmWidth = 25664
              BandType = 1
            end
            object ppLabel84: TppLabel
              UserName = 'Label84'
              Caption = 'la devolucio'#243'n'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 65881
              mmTop = 16933
              mmWidth = 20108
              BandType = 1
            end
          end
          object ppDetailBand11: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 4233
            mmPrintPosition = 0
            object ppDBText29: TppDBText
              UserName = 'DBText29'
              DataField = 'NUM_DEU'
              DataPipeline = ppbdepfonsol
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 10
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepfonsol'
              mmHeight = 3969
              mmLeft = 11377
              mmTop = 265
              mmWidth = 23813
              BandType = 4
            end
            object ppDBText30: TppDBText
              UserName = 'DBText30'
              DataField = 'IMP_COB_DEU'
              DataPipeline = ppbdepfonsol
              DisplayFormat = '##,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepfonsol'
              mmHeight = 3704
              mmLeft = 37835
              mmTop = 265
              mmWidth = 24341
              BandType = 4
            end
            object ppDBText31: TppDBText
              UserName = 'DBText31'
              DataField = 'USU_COB_DEU'
              DataPipeline = ppbdepfonsol
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepfonsol'
              mmHeight = 3704
              mmLeft = 65881
              mmTop = 265
              mmWidth = 28575
              BandType = 4
            end
            object ppDBText32: TppDBText
              UserName = 'DBText32'
              DataField = 'EST_COB_COD'
              DataPipeline = ppbdepfonsol
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepfonsol'
              mmHeight = 3704
              mmLeft = 97896
              mmTop = 265
              mmWidth = 6350
              BandType = 4
            end
            object ppDBText33: TppDBText
              UserName = 'DBText33'
              DataField = 'EST_COB_DES'
              DataPipeline = ppbdepfonsol
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppbdepfonsol'
              mmHeight = 3704
              mmLeft = 105569
              mmTop = 265
              mmWidth = 42598
              BandType = 4
            end
          end
          object ppSummaryBand8: TppSummaryBand
            mmBottomOffset = 0
            mmHeight = 6879
            mmPrintPosition = 0
            object ppLabel57: TppLabel
              UserName = 'Label57'
              Caption = 'TOTAL :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3704
              mmLeft = 23548
              mmTop = 1323
              mmWidth = 12435
              BandType = 7
            end
            object ppLine33: TppLine
              UserName = 'Line33'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 6085
              mmWidth = 180446
              BandType = 7
            end
            object ppLine34: TppLine
              UserName = 'Line34'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 6614
              mmWidth = 180446
              BandType = 7
            end
            object ppLine35: TppLine
              UserName = 'Line35'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 10584
              mmTop = 265
              mmWidth = 180446
              BandType = 7
            end
            object ppDBCalc11: TppDBCalc
              UserName = 'DBCalc11'
              DataField = 'IMP_COB_DEU'
              DataPipeline = ppbdepfonsol
              DisplayFormat = '##,###0.#0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppbdepfonsol'
              mmHeight = 3704
              mmLeft = 37835
              mmTop = 1323
              mmWidth = 24341
              BandType = 7
            end
          end
        end
      end
      object srCCI: TppSubReport
        UserName = 'srCCI'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ShiftRelativeTo = ppsrdevapo
        TraverseAllData = False
        DataPipelineName = 'dbeCCI'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 18521
        mmWidth = 197300
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport7: TppChildReport
          AutoStop = False
          DataPipeline = dbeCCI
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'A4'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 297000
          PrinterSetup.mmPaperWidth = 210000
          PrinterSetup.PaperSize = 0
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'dbeCCI'
          object ppTitleBand8: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 23548
            mmPrintPosition = 0
            object ppShape43: TppShape
              UserName = 'Shape43'
              mmHeight = 9525
              mmLeft = 77258
              mmTop = 14023
              mmWidth = 32544
              BandType = 1
            end
            object ppShape49: TppShape
              UserName = 'Shape49'
              mmHeight = 9525
              mmLeft = 47625
              mmTop = 14023
              mmWidth = 29898
              BandType = 1
            end
            object ppShape42: TppShape
              UserName = 'Shape42'
              mmHeight = 9525
              mmLeft = 12965
              mmTop = 14023
              mmWidth = 34925
              BandType = 1
            end
            object ppLabel1: TppLabel
              UserName = 'Label1'
              Caption = 'Fecha de '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3598
              mmLeft = 55993
              mmTop = 14552
              mmWidth = 14224
              BandType = 1
            end
            object ppLabel2: TppLabel
              UserName = 'Label2'
              Caption = 'APLICACIONES CON CARGO A CUENTA INDIVIDUAL'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Name = 'Draft 17cpi'
              Font.Size = 10
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 4191
              mmLeft = 12965
              mmTop = 8202
              mmWidth = 88308
              BandType = 1
            end
            object ppShape44: TppShape
              UserName = 'Shape44'
              mmHeight = 9525
              mmLeft = 109538
              mmTop = 14023
              mmWidth = 32279
              BandType = 1
            end
            object ppLabel61: TppLabel
              UserName = 'Label61'
              Caption = 'Monto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3704
              mmLeft = 122238
              mmTop = 14817
              mmWidth = 8731
              BandType = 1
            end
            object ppLabel92: TppLabel
              UserName = 'Label801'
              Caption = 'Cr'#233'dito'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 88106
              mmTop = 18785
              mmWidth = 10319
              BandType = 1
            end
            object ppLabel100: TppLabel
              UserName = 'Label100'
              Caption = 'CCI'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 26988
              mmTop = 19050
              mmWidth = 5556
              BandType = 1
            end
            object ppLabel102: TppLabel
              UserName = 'Label102'
              Caption = 'N'#250'mero de'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 19050
              mmTop = 15081
              mmWidth = 24077
              BandType = 1
            end
            object ppLabel3: TppLabel
              UserName = 'Label3'
              Caption = 'N'#250'mero de'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 81227
              mmTop = 14817
              mmWidth = 24077
              BandType = 1
            end
            object ppLabel62: TppLabel
              UserName = 'Label1001'
              Caption = 'CCI'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 60061
              mmTop = 19050
              mmWidth = 5556
              BandType = 1
            end
            object ppLabel103: TppLabel
              UserName = 'Label103'
              Caption = 'Cobrado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3704
              mmLeft = 120650
              mmTop = 18785
              mmWidth = 12171
              BandType = 1
            end
          end
          object ppDetailBand10: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 5027
            mmPrintPosition = 0
            object ppDBText25: TppDBText
              UserName = 'DBText25'
              DataField = 'MONAPL'
              DataPipeline = dbeCCI
              DisplayFormat = '###,###.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'dbeCCI'
              mmHeight = 3969
              mmLeft = 117211
              mmTop = 1058
              mmWidth = 22225
              BandType = 4
            end
            object ppDBText26: TppDBText
              UserName = 'DBText26'
              DataField = 'CREDID'
              DataPipeline = dbeCCI
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'dbeCCI'
              mmHeight = 3979
              mmLeft = 79111
              mmTop = 1048
              mmWidth = 29104
              BandType = 4
            end
            object ppDBText27: TppDBText
              UserName = 'DBText27'
              DataField = 'CODAPLICA'
              DataPipeline = dbeCCI
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'dbeCCI'
              mmHeight = 3979
              mmLeft = 15610
              mmTop = 794
              mmWidth = 30427
              BandType = 4
            end
            object ppDBText28: TppDBText
              UserName = 'DBText28'
              DataField = 'FECOPERA'
              DataPipeline = dbeCCI
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              DataPipelineName = 'dbeCCI'
              mmHeight = 3969
              mmLeft = 52123
              mmTop = 794
              mmWidth = 21167
              BandType = 4
            end
          end
          object ppSummaryBand10: TppSummaryBand
            mmBottomOffset = 0
            mmHeight = 6615
            mmPrintPosition = 0
            object ppDBCalc19: TppDBCalc
              UserName = 'DBCalc19'
              DataField = 'MONAPL'
              DataPipeline = dbeCCI
              DisplayFormat = '###,###.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'dbeCCI'
              mmHeight = 3704
              mmLeft = 117211
              mmTop = 1323
              mmWidth = 22225
              BandType = 7
            end
            object ppLine17: TppLine
              UserName = 'Line17'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12965
              mmTop = 265
              mmWidth = 128852
              BandType = 7
            end
            object ppLine18: TppLine
              UserName = 'Line18'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12965
              mmTop = 5556
              mmWidth = 128852
              BandType = 7
            end
            object ppLine32: TppLine
              UserName = 'Line32'
              Weight = 0.750000000000000000
              mmHeight = 265
              mmLeft = 12965
              mmTop = 6085
              mmWidth = 128852
              BandType = 7
            end
            object ppLabel101: TppLabel
              UserName = 'Label4'
              Caption = 'TOTAL :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Arial'
              Font.Size = 9
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3704
              mmLeft = 96838
              mmTop = 1323
              mmWidth = 12435
              BandType = 7
            end
          end
        end
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 4498
      mmPrintPosition = 0
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        VarType = vtPageSetDesc
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3704
        mmLeft = 142346
        mmTop = 794
        mmWidth = 22225
        BandType = 8
      end
    end
  end
  object pprcarrec: TppReport
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297127
    PrinterSetup.mmPaperWidth = 209815
    PrinterSetup.PaperSize = 0
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 658
    Top = 413
    Version = '7.02'
    mmColumnWidth = 0
    object ppDetailBand12: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 231511
      mmPrintPosition = 0
      object ppImage5: TppImage
        UserName = 'Image5'
        MaintainAspectRatio = False
        Stretch = True
        mmHeight = 24606
        mmLeft = 81492
        mmTop = 183886
        mmWidth = 26458
        BandType = 4
      end
      object ppLabel106: TppLabel
        UserName = 'Label2'
        Caption = 'CARTA DE RECOJO DE CHEQUE DE GERENCIA'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = [fsBold, fsUnderline]
        Transparent = True
        mmHeight = 4498
        mmLeft = 13758
        mmTop = 34396
        mmWidth = 77788
        BandType = 4
      end
      object ppLabel107: TppLabel
        UserName = 'Label3'
        Caption = 'Estimado Cliente:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4614
        mmLeft = 13758
        mmTop = 52388
        mmWidth = 32766
        BandType = 4
      end
      object ppLabel108: TppLabel
        UserName = 'Label4'
        Caption = 'Sr(a)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4614
        mmLeft = 13758
        mmTop = 59796
        mmWidth = 8678
        BandType = 4
      end
      object ppLabel109: TppLabel
        UserName = 'Label5'
        Caption = 'DNI'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4615
        mmLeft = 13758
        mmTop = 65881
        mmWidth = 6646
        BandType = 4
      end
      object ppLabel110: TppLabel
        UserName = 'Label6'
        Caption = 'Fecha'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4615
        mmLeft = 13758
        mmTop = 71967
        mmWidth = 12023
        BandType = 4
      end
      object pplpvsnombre: TppLabel
        UserName = 'lpvsnombre'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 35719
        mmTop = 59796
        mmWidth = 87038
        BandType = 4
      end
      object ppldni: TppLabel
        UserName = 'lpvsnombre1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4615
        mmLeft = 35719
        mmTop = 65881
        mmWidth = 21960
        BandType = 4
      end
      object pplfecha: TppLabel
        UserName = 'lfecha'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4615
        mmLeft = 35719
        mmTop = 71967
        mmWidth = 21971
        BandType = 4
      end
      object ppLabel111: TppLabel
        UserName = 'Label7'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4614
        mmLeft = 30692
        mmTop = 59796
        mmWidth = 1058
        BandType = 4
      end
      object ppLabel112: TppLabel
        UserName = 'Label8'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4615
        mmLeft = 30692
        mmTop = 65881
        mmWidth = 1058
        BandType = 4
      end
      object ppLabel113: TppLabel
        UserName = 'Label9'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 11
        Font.Style = []
        Transparent = True
        mmHeight = 4615
        mmLeft = 30692
        mmTop = 71967
        mmWidth = 1058
        BandType = 4
      end
      object ppldes01: TppLabel
        UserName = 'ldes01'
        Caption = 
          'Usted podr'#225' cobrar su liquidaci'#243'n de Previsi'#243'n Social N'#186' 0700013' +
          '4001 por S/. 1,500.00 a trav'#233's de'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4191
        mmLeft = 13758
        mmTop = 85461
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel114: TppLabel
        UserName = 'Label101'
        Caption = 
          'un  Cheque  de  Gerencia para  Personas Naturales  emitidos  a  ' +
          ' su  nombre utilizando la  red  de'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4191
        mmLeft = 13758
        mmTop = 89959
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel115: TppLabel
        UserName = 'Label12'
        Caption = 'oficinas del Banco de Cr'#233'dito BCP a nivel nacional.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4022
        mmLeft = 13758
        mmTop = 94456
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel116: TppLabel
        UserName = 'Label13'
        Caption = 
          'Cuando   realicemos  un  desembolso  a  su  nombre a trav'#233's  de ' +
          'un cheque  de  gerencia,   Usted'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 13758
        mmTop = 102394
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel117: TppLabel
        UserName = 'Label14'
        Caption = 'deber'#225' realizar los siguientes pasos:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 13758
        mmTop = 106892
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel118: TppLabel
        UserName = 'Label11'
        Caption = '1. '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 13758
        mmTop = 113506
        mmWidth = 2910
        BandType = 4
      end
      object ppLabel119: TppLabel
        UserName = 'Label16'
        Caption = 
          'que  viene  a cobrar   un   Cheque   de   Gerencia  para  person' +
          'a  Natural e indicar la moneda en'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4064
        mmLeft = 17992
        mmTop = 117740
        mmWidth = 148166
        BandType = 4
      end
      object ppLabel120: TppLabel
        UserName = 'Label17'
        Caption = 'en soles.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 17992
        mmTop = 121973
        mmWidth = 148166
        BandType = 4
      end
      object ppLabel121: TppLabel
        UserName = 'Label19'
        Caption = 'Presentar el original de su documento de identidad (DNI o CE)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4022
        mmLeft = 17992
        mmTop = 126471
        mmWidth = 148167
        BandType = 4
      end
      object ppLabel122: TppLabel
        UserName = 'Label20'
        Caption = 
          'Estos  2  pasos  son  indispensables  para que el  personal  del' +
          '  Banco pueda  emitir y  entregar el'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4064
        mmLeft = 13758
        mmTop = 135202
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel123: TppLabel
        UserName = 'Label201'
        Caption = 
          'cheque, de esta manera usted podr'#225' cobrarlo de manera r'#225'pida y e' +
          'ficiente.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4022
        mmLeft = 13758
        mmTop = 139965
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel124: TppLabel
        UserName = 'Label22'
        Caption = 
          'Esperamos  haberle  brindado  el mejor servicio,  si tuviera alg' +
          'una consulta puede comunicarse con '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4064
        mmLeft = 13758
        mmTop = 148432
        mmWidth = 152136
        BandType = 4
      end
      object ppLabel125: TppLabel
        UserName = 'Label23'
        Caption = 'Cordialmente,'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 13758
        mmTop = 164042
        mmWidth = 24606
        BandType = 4
      end
      object ppLabel126: TppLabel
        UserName = 'Label24'
        Caption = 
          'Importante: Valido para ser cobrado al d'#237'a siguiente de efectuad' +
          'a la Liquidaci'#243'n (d'#237'a h'#225'bil)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4022
        mmLeft = 13758
        mmTop = 216959
        mmWidth = 140505
        BandType = 4
      end
      object ppbcDNI: TppBarCode
        UserName = 'bcDNI'
        BarCodeType = bcCode39
        BarColor = clWindowText
        Data = '29263217'
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Courier New'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 19050
        mmLeft = 124619
        mmTop = 12435
        mmWidth = 41275
        BandType = 4
        mmBarWidth = 254
        mmWideBarRatio = 76200
      end
      object ppImage4: TppImage
        UserName = 'Image1'
        MaintainAspectRatio = False
        Picture.Data = {
          0A544A504547496D61676543290000FFD8FFE1001845786966000049492A0008
          0000000000000000000000FFEC00114475636B7900010004000000640000FFE1
          036F687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F003C
          3F787061636B657420626567696E3D22EFBBBF222069643D2257354D304D7043
          656869487A7265537A4E54637A6B633964223F3E203C783A786D706D65746120
          786D6C6E733A783D2261646F62653A6E733A6D6574612F2220783A786D70746B
          3D2241646F626520584D5020436F726520352E332D633031312036362E313435
          3636312C20323031322F30322F30362D31343A35363A32372020202020202020
          223E203C7264663A52444620786D6C6E733A7264663D22687474703A2F2F7777
          772E77332E6F72672F313939392F30322F32322D7264662D73796E7461782D6E
          7323223E203C7264663A4465736372697074696F6E207264663A61626F75743D
          222220786D6C6E733A786D704D4D3D22687474703A2F2F6E732E61646F62652E
          636F6D2F7861702F312E302F6D6D2F2220786D6C6E733A73745265663D226874
          74703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F73547970652F
          5265736F75726365526566232220786D6C6E733A786D703D22687474703A2F2F
          6E732E61646F62652E636F6D2F7861702F312E302F2220786D704D4D3A4F7269
          67696E616C446F63756D656E7449443D22786D702E6469643A38384242323139
          413845363945333131393530364335414333303344354330382220786D704D4D
          3A446F63756D656E7449443D22786D702E6469643A3442453033434441363939
          3831314533383235463846314639373642313741362220786D704D4D3A496E73
          74616E636549443D22786D702E6969643A344245303343443936393938313145
          33383235463846314639373642313741362220786D703A43726561746F72546F
          6F6C3D2241646F62652050686F746F73686F7020435336202857696E646F7773
          29223E203C786D704D4D3A4465726976656446726F6D2073745265663A696E73
          74616E636549443D22786D702E6969643A384642423231394138453639453331
          3139353036433541433330334435433038222073745265663A646F63756D656E
          7449443D22786D702E6469643A38384242323139413845363945333131393530
          36433541433330334435433038222F3E203C2F7264663A446573637269707469
          6F6E3E203C2F7264663A5244463E203C2F783A786D706D6574613E203C3F7870
          61636B657420656E643D2272223F3EFFEE000E41646F62650064C000000001FF
          DB00840001010101010101010101010101010101010101010101010101010101
          0101010101010101010101010101010202020202020202020202030303030303
          0303030301010101010101020101020202010202030303030303030303030303
          0303030303030303030303030303030303030303030303030303030303030303
          0303030303FFC00011080040010403011100021101031101FFC4009C00000102
          070101000000000000000000000007080103040506090A0B0201010101010000
          0000000000000000000000010203100000060200040207030808030901000002
          03040506070108001112091314215394D415161731180A516191222393193941
          D192242556B778A133957181D336274768C81A8A110100030002000602030000
          0000000000000111213141516171810212B1D1F0A132FFDA000C030100021103
          11003F00D6A7E21FEE59B05B49BCB7D6B9993691C5B5B75BAC97FA8E255233BB
          2D6E8DBFC9600B4D8FCAAC49B22467109659227893A35996E1AC01806B6AC924
          A7000625672AC7CA76BA573BD938DFE830CE5F9CC167FE3E8E203C537973F14C
          FC9FF305CFF473E7C047C51FAE3BF4E7FF001389A1CE6A76E3EC5E91DB91DBAF
          5BACC9157F30625E894AD4685C570A2D336A4AA4B52A6293F8C96AD3B74BE26E
          982BA54A25411079F234B116704A3408B891EC67AC774A5D8FD70A1360D1340E
          3C96F0A6EB4B64A8F9AA32B06C3F5061ACF2A1B30966494DE732D237411193BC
          3060DE8EAC631CF971D50BA70070070070070070070070070070070070070070
          070070070070073E5F6F006338CFD9C01C01C01C019CE31F6F010E78FCB8FD38
          E0239CE31F6F00701E379DD8FF0099E7703C7FF30F617FD5092FF5F1CE79564C
          D5D9E7B9BBD51A1D8D6AD30B9555526C7C32C4AE38696B2E5CBE28680B3CA933
          65567BA956B3B47D421330A8A5A9990E4C721CF9A00B24733787D64380DA2EDC
          D3FB7F6E6ADA1740F5C2452D7179D22D3BB9A4D18871CB0E6C6D76B0F5F6BF95
          CEA7B2E94CCDE4A6486373E4BA42664C39C57A240158A42495D22180AE131738
          1B3C7BB4D771C945FD26D5F66D44B6CCBB218CC9E49288C383735B332B2C5D71
          AB486A942BB15EDD9B6B60C59FD537A925B5CC0EF940E67A730A4A69C60041E1
          5F2B4B34DBCE83B97596CC91D377E56D2BA9ECE8A8C803E43E62D8636B9A6256
          1385081C1319FB448EACEE89861391AE4661C89610209849A60058CE64DF6AF5
          F3ED63FCB47403FD9BEB7FFA4713E3AA15CD91DC8D57D4065677FD9DBF6AEA49
          048CF3D3470B9F4A9BD9DD64A6A31A62D7E238C19198FD202DB32B89CAB1A34C
          781284D088DC8022C6780E6E7B8B7766D848C774DED5F59E98ECE449EB4E76BC
          DA2332C360CC356D8D12B18A95ECD3FD6B3B0229DAD8FC81E111E18EA029B8F2
          9BD7A339B14807D41028EAE52E6E23A1D19EC86F0EA169FE1903B37B1B52D28B
          24850D4C7D9E75306D6C913E2228FF002C738B5468261EFEBDAD3A9FD99CA8A4
          C24E519E818F19E28CC59368F5BE4B492FD948EDED53BFEBFB4B4B9BF3ADCACF
          3C8E39D6ED6D2CBCC2F2B1CA5C8DC0E666F0B38B190AB01A680C4E6632033011
          6338E013A6FDFDD27776DA7DE1A369E8E776BBFE4B248852CE0D161C7DCD2597
          228764E2E5C82247205AA0B732E307938257A80E7CB235261449A600D3C900C2
          CE4771DD0B575D116DA0DBCD7F74AD1559CD34BA39B345971A76605F6C3EA546
          E2D75E372D6D5CA42E12A52D2B8B5B9484E0C38A41D4A8CC05380668428AD8EE
          65DBDE8D992CAEEDBDD0D6C824EDB1C4E697A883DDB90E2E431E744E6E0950DD
          26694EE8A164656A737D0616BC29C60F4F3FB33C2E02CB2BDABD6783D3683626
          5B7F53EC5423AFC33E15732EB0E2C1AC9D7E34B3E1CD196B9A96E638F38FC457
          872493E0A81F5998C871CF38CF2045275DCDFB7BD66E155B5CF37275EA28AEEC
          8DB24D2B0CBC5971E4E92530B9264F047A665AFC2B13735441F4C4C6811BA2E3
          52A152324C096688458B1860BCDD3DC5744F5CACA69A76F5DB2A22ACB39E7084
          C221732B0D81A9E9B53B9929D5362C93146AAC950E40E8955166A550EC344428
          273D650840C67385C0576E3D9BD74D798AB5CE6F6BDAA3A7E22F981E58243645
          83168735C8BA1312AC408E297C74440901D84AA0B33A11F8C3F0CCC67972CE39
          8615AF5BC1A7FB60ADDDB75AF65A97BADE581265C9EE3F5F5811F90491A1AF0A
          4A47F17728DA559F1D46CE258A0B282AC69829C468F01C0F22CE31C0393757A6
          763253287A756C674EB5CDB19519EE8B933792ADE1ED7A76B666A4C6AB34A01E
          E6ECE4A8A4C9480E7269E79812CBC6442C632090C4F67B5B27B66C9293836C25
          2133B961C27404BAA58A5AD0490D99171B12B290BD824304687E572765133AD3
          824ABC294A5E539A2C00CE916718E0257DE9759BEB07DDEBEF1345FD7DF13C2F
          A21F56A05F56FC6F85FC77C0FA6FF1FF009BFCC7C17FBEF4793EBF2BFB6FF97F
          ADC065D695CB50D1D191CD6EBB52B7A7E185282519B2CB46731880468B58A39F
          974837D9639B4B60551DD39E8064DEA172CF2C7A380ABAD2D6ABEE788A29F53B
          6440AD782399AA486D9A56B308F4EA26BCF446E49584229145DC5D1A151C90EC
          640680B3B392C58E42C633C02713FDB9D53AA27ED754DA5B35AF95B5A0F7F0DC
          B356F3EB9ABA87CF1DB0F4779766136C4243236E7F5B876521C969725A717981
          E3917D59F47011BF5DA54F9584FD8E97BEEB5A4AD1607B81B71F614D98D92C36
          180295F2588BC2B639642D64A230501C6750B5F942DE050B529A131D932A2B06
          67C3098178B8B6575D35DCB6036FFBF295A34A961EAD34587705A507AD012552
          8029B2B93B00A66FACD8783908561393829FAF2560C07572C0B1CDC721A36F07
          710AEF519669C165CD693588F66B66AB3AB9ED5CCECC636029828F98C7A6CE72
          2BB580D03984A5EC51C72626D4D95E6FF84604E2009A703232F3C27390F322D7
          DD173A823F5A508BA2A798D611513C065163C5AC587C86071B1479116E2FC17E
          97B4BC2C8F34098DBCE09EB3CC282FCB102C0CCE90E719E028A9CD8CD7DD8940
          F0EDAFF7AD3B79354755A640FEE5505990BB29031AE5648D42346F0AE1CF4F49
          DB152A20191940384011810E738C6718CF017B925D14F43A3C8E5D2EB5EB58B4
          4DC6505C1DBA51239D461963ABE686BDA88C950F44F4E4E899B55CA4C91A435B
          F0DE59B95795A5893E0BF14390E0304AB9F64505AEA7724BEAFAACE789186C5B
          71D0EB19B5B186B788C12048666F6264834A148A44E6D25BC556CC461A5DDC94
          A84E61CA51983505966E079C85EA9ED95D73D882DF0EA06FDA56F12A306A6224
          86D3F69C1ECC0478F59E2F9325EC70B7D7AC3518AF040F2584FF000F23C005CB
          9F2CF2723493F7E5DA7F9E3E0FF53D3FC3FF00FD0E7DC73CBFC990CE5F75AFA0
          9F39FD31F17E0FD5E3FCC3FDE3E33CFE33D5FB3F31D3FA9C66FF002AE49ABB8A
          54F38FC5053E8C5D28232F10D71EE19B2C63630CC4CC971591DA0DEF567B951F
          197E2C61196B50492EA471F4262234224EBBCC796342228D163333EDA34E33EB
          CF73D56E2C86E19ACFAEB6DDD9496DAF29D5FF000B648CF71305B089F8C65322
          6D881064878605ECAE85E5A53322524A4E8C90010129C050024E33737E63A4BE
          F756258276AB6D54B5CDDDBA3767DBDBF1A574DED486BD7A270D52495D37DAFE
          B9944CE997C5CC0E2A50BC452A5BC642E8689A4C11C991BFF50841F1D28041DC
          F1EE9DB55B71EC0DDEF9D8AB506B277B5664E55FFDF7B66A1A289AA785236F3E
          235CD67414A60316579CE7CCAC8E4364964BEAD6F4261B94898E71C6405F3208
          C932E7EB4AB4EF33B39CDFB54F66AB0A62B5649E78595BE353E66AFC70DD2527
          D61565BD5CE2B3811EFCACC35CD744EBD2654E44332238D114D49D5984A60964
          F2070F97108F4B3ED65FCB4BB7F7FB38D6FF00F48A29C6C71F554D055D7774FC
          48FBBB03DEC74779657FAF38B85A6B9A754C99E638DD268D5253D8ED57078337
          9ADAE8DAF6D51B21BA42AE5AB9334284A6B839E4F54663251EB303C73F2D5255
          BD3A0BAD7A19F883FB66567ACA4AB8B571675CDA9168AEAA8E91BBC952D71207
          2D8DC4517A38FB83F383B3EA6649395152D7929D6293CC214987E0B1052F9624
          A4C57CA2836FD7A9AB5EDDF707EE13B15B63DB6769BB9FCD49B25C18982B2AB1
          C24C38B514D2AE5B35606B699CB74690AA7DCFCBD1589A4648C1423F089214DE
          B44612729C90A533B9B80BB6B9D2DB49AEB56F7BF89675276E3547B7E5C5A2D7
          85935B41B63A36FE04B12B3236E90D4B01650CBDE9A1B1B5548871C91BDA1F0C
          A18DC96B6A44BE74C586A009F8B1DF852161EC25DAB20D61E9EBDF744B7E7D3D
          7F9BD1C9EF42F562B442FE14D5EC353D7516952B707D942434A39C1C82ED61BE
          B8292DA129EDC80224E250ABCE79E30B25F18EE4379FC397DA72AEDF262B1F63
          F65ACEB09AE9CD5CB59914D775AC2A5638B369D6990DB1F9BCAE712774392AA1
          3333A08F32B3261E1B7095C1767908C5840111403DF18B0BE3995A15DC9EF5DC
          3B4751BB116C46E5C49FECC993F595B4ECFB672DA31CC12B95962717C9455D59
          2F20E830E48E6E869B2142C4A0D5AEAA3CE80C5A8892D47920327881ABCD7E97
          CB55762AEEB74EBC2F7CC426A7DA9D3392C2A2B200E32BA29229ECE65D1F9AE0
          E2F00F0D02C7043016E0AA28BF08B0A94E316318C9A2EA91FE654F97623B476A
          0407F0E9555DC01A1A2666ED5AD8DD2D623D58ABA66FEB913EA1B3AC563829F5
          F2A87A970510F6F8A45E3D242F0DE6244699CB0A5BCAC9AA46030D2449F8C447
          9A24583DA7F5213FE1BE67EE306B6CE5CF6F14A18858ABED1709BC855A67142F
          97FB7D359AF15C416AE5116C445AA20BC034E781281DF2E290B37CDF96C891E5
          51F5B9E57B2BCB766F4E65DDB0BB2F6B1ED0E9DDABDC736C9E22D60BF5194A43
          EC496560E08602A6DDB3E978832BF587174EE331358DF1140D1266E666D4E615
          92E2851AACC4A993100536E2AA790D74EAF1FF004CFBD276C87EAD341EDAED78
          ED60DD550C5A4355492F73360215316699D9AD35DCED6C02C3C80F5CA9AA4105
          981ADEF4D872C5004A79A1C00B27AB1812AA611DA877A189027FA8509800A432
          487FCFBB9BA310CC4C616E8730CD622193ED4D5AD0A2450D90251056B04A1B12
          2B306897119C9A94FE430E3D19E353C0493BA16976B0D37DB6AEE9BD174EC128
          5B1B542B270B875DAD3A7630C705B32ACB0AB74E43C333E304E5A1127921A6BE
          650E52BDF985270DE922A3C2A846986789874156BC3B7169AC4BB7F5AF5A4729
          383B19D0EA3671358D5B0963CCE3BBD92DA8EC35CA52D17B916C9A9899B1D742
          198A229EC4FE6AEC2D3DC03911A664B1081C2434F8F6C1C5F682BFD2B465E834
          1BB916F3B568C6BADD36D496C32EA286D6F41336C3D78C4FE15533B52C68E4A1
          3C5665713F30AD5CDF1C8F3139399ADE8CE527012A1C1461D2EE3CCECD7E773F
          BE34FF00622EDB5E0FA391AEDF1389876B0DF6B15643AB9B3AAFB5E87BF2DBD5
          56DAF26F4CCDDA20F59B142D3FD54ABBE747125C1C5F18122A756277C202B278
          53E3207E86DFB50340B4753EAA55C23296A7360C57056B13B1ACBBBADA84C4EE
          19E6C74A2C98F249649AD6B1E7F356F90BD4E1CA7AE2FA7B875A8546A44E4A90
          A7480252964940540D06DDB4ED7146EB5F7EBA76AE7A769556F01DB5EDB2C314
          1CA256E13E5F13694CE5A98E096A1264AF2A97BA2A8CD2C62BF979911A95071E
          CED6853B78CCC89264594F1EFF00A1B54BDA939A515B9BB2DB4169E8187B8FD2
          37DC72B61314B610DB5C599B0FABF1AACA008E24EF45B051375485A1B26155CB
          E5197095A61C10E4EECA1D5E9C00EADEBC6044A30F30D7F64229DBE2DDA9FB53
          BD6ACD275423AB3F8C0D795BC86BA72A81244DEAB190BE365F2F778D2136ACA6
          4C091EAB1569A748CB54F1133D2236FF001C84EA0A4E34F94868A4D4D7A9050F
          73D35511DDFBD7CD2945A6330B4754607AED3ADE0956AE6A756951A48A5C578A
          9B722B52C22457A575207BAD227308055E992A972291E559E05F235EDE7AF4C7
          94DE4745EEBA1779B237496EC6EA3DC7A8BDB3B6AB542F1825F159C46CCB257D
          45425555CCEF50A70FE8A33B055B5D47C06F45A54A6311A891C549E3C156D2F0
          B1AE4AC2886D6024472918931DF62FDDA9B47EA99F47671B297AB430DE8BE29B
          81BB51FD418D4FD81A1FA17AC558B16E25AEA1C1657713716CCB337DB93BB39A
          DC1E9E260328D90284816C401525266F015956DC84AAABB268866D67514B595A
          B09B76EDBBBFBA0F71C7CD79D603D8A04E044CE6355ECF5C92091D92FEF16AAC
          455E4361D5B3439872E6F6E061DE586E24904A75279E12B2C18BDECCB74D636C
          697DD62ED5B5CE8F4C229BA5AC75B636335B6FBA3658CA3AAEF9B6E3F51D9D55
          5D3148B55F59CC65D059FB2CC7CB224A4A25C5B7C8468DC42A52E538C2A4132F
          FDC9FF00FACAFF00EAEF13F6BD7B3895EEB0A0F45DD0F7F55A434E4AAD36E4EC
          2284CA539A610A139E45AB2334A3C838192CC24D2860EB00C3E9E7CB38E333C8
          5BD277BFDEE4CD891C8E74A19DEF36E654B1A6BDC27ED6EA65E770DB98914771
          144C98BBF1C2207CA95BB96C18C9187C5383E442E79332BFC6CF5F0FB4FB8634
          FF00B6175CAB5DD7EB149A484C86B777D8F78DAF795EF8930E93B7ABAA45082E
          BF7C92BCCDD79C7BE3A16EAC24F59E51E60B272B165408591E79F12F28634F77
          FD86FDAF903D635EA5A05575736958570C69281A8A29F0B995991D83C5A4E6AC
          7AC0B2A16379AD75EB77809FA71828CF133CF3D58C05782BE79B296859342D03
          ADF275ACC755FAD2E5703B55A89131A342F08965E0FCC1249F09E9E4BC655BEE
          153A4692E5378B91652978C8439E9E58C3781EBA9DAC7F968E807FB37D6FFF00
          48E27C7546AA7B93FE1F449B6BB52DFBCFA95B472FD2BDA23BE1C6CCE4D176B7
          A5AD9267A69662632DF3561758ACBA172880CC0C8C17842E4626395A37720A2F
          232083C6B142B931737D86E711FC30F2763DAAD5ADC296F707B12DCBA2A4B36B
          8B86F6975AF03719A3FDCF33AEEC16D94B6258E3DBAD946BA4218088A3221642
          42B8D7F3CBC939521100BC948899F5DB0B9EDE7E1F6964AB6D26DBB1DBB375EC
          1D09B9ADA39DD6DBED3186F7C5D1796BCC95612E72A796E708D4B62CECD29E52
          F69C0E4E4D4B0B766F52EBCD493E544108316B6C2A543F648B56BAD3ADEAA0ED
          EEE0773EC25BDBDF1871679AD916323757DAEA0CF6A9A0D6804B2395B3ECD1DD
          E9CA5CE080C2923AB99AFA9C4B903737272C84C0420C8D101D976FAEDA2E1A39
          DBB1FB44155D24D8CB1ED1DD494168A481662A5377D5D29D40030B889F2B91E5
          665806E7E2721B863CCE71CBF678E5CAC64504FF00B3D7691FE169415D744C96
          E76FD836CB92C23266B96975D1D5EA540DAAA16D10D5EC0A1BCD99CC86E21584
          3708623707138E91F2E9FB73C48C81AEAA43F0ECECFEAA4D2CE836A97764BA68
          3D3AB7E5637A985590E81220DAA9D80C30297E171DB1954A543446E7D88E124B
          77CE0DAD88169A020919E8CD012023844570319AC7F0C038D6BA65BA7A869773
          D3B991B5D636BE4CDA66CAA8E3427419B284934BDFC86F766705A81F9ADC64E4
          4AC25187814A02D29A9BC4C16678990855514365D6FF0069176B53B3AC3FB55E
          2FD4AC8E31783D470F36EF156827146BFE974F23F37F1C35F066880F4A4BA858
          B09318F8C08C2702C1B91199C64194C5C50A594F685739276626FED318D814A9
          5C5144A2F1ACDED9ACF26243B31CBB1BAE2F17E9D026A518020F021C36631F19
          C998C67CC6739CF32F85650D7DCF3F0D34A0751E8AAAA4F77DF6A5DBCD1D88BD
          C1983601AAB7529DA2671B576DCFED88B1208B249DFC5226E5075D63B8212D46
          17B994E680CC92A53F40B1802BCF4642BFF0F0DF7626DAEA3EEAEC3F7359FDFD
          7650762D713E9E9B39A7DAC11A90A1AC2C96B9F4760952B0B1CD199BEA68B9C4
          A4509D607C1710295EACE70C12508D191956C48DF96DBEB8A8DA0AF60D054F32
          0C1870DD82D77BCB2EA362C487E200A1EE1885AC28CE11E5D1A7CA8A4DF2B791
          F37E20FCAF8DE2F846F4F40A8AFDC8D7C3B6C355AFED6B4F2D0C0CEBBAAF94D7
          209989971230C685246F310FC544C427167F8AE12E0CCE72479A23ABECEB0FDB
          C029B65400760D453FAB30EF968366D5BCAABFC3F811855E5AC5258C2E8EE1E0
          0DA23C90A9CA3CADF1F04E4D0E07D3D1D78E7CF80D5840BB726C76AA0AB49BE9
          7EC6D60D76421D56D6ED62D858A5FB4F482594D5F8A358A189E0D5A5CED24422
          C58B5875158AD51E50E0DE71299D5E1A1C5B54272D425F3288B58395E033EAF3
          47F611B36AE09BD5B25B479BA6CB83D2973552EB4A56F531709A39AA273D3E02
          FCD4C149C41E66F2992B34802F90B506BDBD3F3C3DB9CA047214DD4D889BC94D
          C581AC788583DB6E2512B0239587761DA4EDA75AAF54F0E73FD0B9A4A6BDA3EC
          6A09F5D917C624F01A52B9D81A764F775325FC756AB51F0C812E706513929370
          C022C9F0318990142D6FEDD8D9B2FAAFBF8CD5AB34AF52E89DCED87D7F986BA2
          39FC2A40EB612AA9F598749AA1DDD398CCDDF9A2C25524DA39AD6EF6F9955283
          8A931E9DDC97571C9C7A8E9139C1B41B2A99EE22C1674EE63AD7B7B4DB857D3F
          7148E69A9EDADD7D79B05254AB8A6D2D02FF00A596053B6853724511A723CA02
          ACB44813BBE493C02C10B4A09A3C714226F1DAD1D57EBF25602F6157AADB749B
          92C9DC2F3B26F3014CAA22E5B5AC68D247083D6D288E4E8884F4CE2B34818827
          8E92F785691A0051F85E6AE2F2A061994CB4D76AAE68FD5D6D593B2155D6DBDB
          424DE64ED4A5DBAFD4CCB1BAA143584F5BE30D538A2ADCA76C9B7662BADE80D8
          A4C6CB54E66E1E58D7A0704EDCADA8D46A9B8472C0CBEBFA3FB844CACAAFA5FB
          45B655430C02B279CC88AA874F2A29656A8EDE7D293F9441F59A7D6C58D69C8D
          4405016238FF009658D3B5815283C3956BD4812961182F7A81AE86EABD2D8A8D
          44C713C37EAADFD65E6421610C6F19C5DF7B58B74059F0D20747700331B0CF7E
          1FE360EC614F96F1B0593E27840062C776C09EC4D92BD9CD31B229E19B4147EC
          86E25EF5258D20AD8E9155EE110DCAB3DEAC2B3686B66AC4B3567512985BAA55
          0DC984EA81D9B1D5138B592E2872467034A30F99FE87EE86D43D52D2CDB8DBAA
          E19F1AFBB1D436C157950EAFD32F710A91EDEE9BB11B258E4AADC72B2AC09D58
          53F7290C6D3AA6F694C8D7313447D6A80389C95D8F20809705D7F85BABF99FE6
          3FAE41FE6E1FC517CB7D3F2BAFCA7D2CFA69F43FC7F9ABA79F2FEF3F30747574
          FECBC8F3FDAF0A2DC1B7E21AEDD57E6AB6FA5FD7ABAC3248FDAF7B2B67C86DE8
          1DBADCD0B15C512BED8ABD5C96475DC8DD12967A38F4B23D213D7149922B34B3
          17B6145AB2422C64D093998DB573F5E09BEA8CFEC0BFAB880F04DF5467F605FD
          5C01E09BEA8CFEC0BFAB8070DAC9AA57FEE2DB719A4B5DAB4935913E93B82342
          048CCDAACC6B6144AD5149CE92CC5F7C2C35C5228D7E2F8AADC57984A54E5079
          885F663323C207B236ADD2C5EB76B56BFEBE14F19910690A5EB2A98520C94626
          F8E9B5FC319E2C7BC0131861C6242DCCF6B11C127231F8201E03CF3CB9F1D50B
          CF007007007007007007007010E78E7CB9FA78039E3D3F9BEDE023C01C01CF1F
          6F3F47E5E00E021CF1E8CFA3F3678039E33F6671C04780B32C6162725CDEE6E2
          CCD2E0E4D23198D4E0B5BD1AA5CD860F1C8C31BD59E418A118861F467258C39C
          E3EDE02F18CE33E9C7FDF9FF00B3F2F0073C63F37FC38039E3F2E3F4E3808F00
          7010E78FCB8FD38E00E78FCB8FD38E00E78FCB8FD38E023C0483882541432541
          452824D0E4269271603493039F4F2194308806633F9F80B4FCAD19FF002E317A
          3ECFF086FF0077E00F95E33FE5D62FFA437FBBF007CAF19FF2EB17FD21BFDDF8
          0AE46D8DEDD8185BD022420333D46051244E97060B1CB964CC12006062E5FD39
          E02BF803803803803803803803806A3BAB6ACEA95D739C58B5BC8AAA89CAD955
          C54848FD73BEA48CC1D1A07495B3363D832F8EAB9A230DD2A5ACCA8F21846F8B
          DB5872F6624C38AB4E8F271980D5CC1FB8E6CBD9578D13128D06AC87C2A6708D
          5392461A76023E5D2F3FDB263B88996E2F19856B1E74B09C1FA2721AAD4C54B4
          ACCC4CA8E5C854293BCE2E72C33B835ADE084F1A3BA6ED1331E49D292600E6BC
          9A0E617C5DF5DB96B5DED0191EAAB8D75B35ADF5A5A95F3B3939C9958ED266AA
          2A5B5244BDD5D1B508CD129610BC031F0854427C94E3A09BD9B05B0BB028E154
          AA8A7566BA7D54DB0CACB5C503B45D575814BEB8C2B574E6947523D96FCC9177
          67B9C59572BFB51928C094320D035E4E6A2959A4F59CF40D49CF742EA9842A80
          AB7167C728A75766AED6618E6BF278BDEAED7DDE712BB9F684975A364D7D71BA
          CA472922230B3CD7C893818AD24970980C6E7F35AB00DD527868919A19DD36F4
          717FBDC88A3B57E2AF123143A5EDB61CCAAE78CBEE9CC75E36C7341D82B364EB
          F88CFD500D056D5B182941CD4E8E71D91203DBD51CF0991B5E0E3108F5391D50
          D80B79EF58FB8ADBA8EE8ABAD09440761EF82E9CB927E82D2866B6393241290A
          97E55907975E075746AA6913F27526BC2D8A28718F2A561725CD4A8E20EC0F87
          21A93F7744D8322ABAE64245974DD759328EBC2C268B3AD0A85D2511EDACD8BA
          82CC570E2B532976EAA2D2768C3D94B5A028D4259244DEA46B27253C27531A6F
          CFC39E1190BF00A04E77B2F297B4EECB4CD9F2B1A767D5AD2B7C8619DBD5F639
          3951B18FCCF14D7D69B0582E5597656D68C71E011D7E90BCA80015455A8684B6
          F2C2853399520214E490C17603B81DD53498EC5D215CAD93B6445D284DD36442
          CADF0C90C2B63A84B075A2AC873DC6275E6D82412597A5895BEFCF8B7E5F58FE
          D6C4E0F284E6D5ECD937193BC57907C7BFDB892DD73B4E8CAE51DE548EB4422C
          BA7B656C590DCD7557B26B252A0945203A6D443E1CD0D0C5348721201292276E
          425C154689638929028DAB2072389CE41AEB47739D87739A51E078AFD04064B2
          18A415A6F2D5C974294A7B42212C99EAE58F7EAAB0A17E4E62A67E7D72C3248D
          B3350D73C30236FC0D63835283487B4232CB781AB149FB93ED141A0BA82E9255
          B5A2FB96C6AF3576EFB56AB4153BDC4E2F634436CADC8A404359D0A091D9CF36
          EBE4EA848D2F705EF8AD1B53B14947F0F54EC4A14EB3CB168F3E4397DD9DCED8
          FA6F6B6B2A16A66CA922CCD25AAE3D62C524D79BB1313876C0D94E773B7D72FB
          AECC33A72746FF0096DFA39075817917C09049E4662F786A330D796E25778EEE
          859E2B7B5F95876F8B42CD852D324D7213BBB73D6513537737D83602065659DF
          72C90526800E0D6D2AD9E62F71D80C124B9C33109141294099BD30402C230F2E
          1FCFEC2647EEE6E952F207074BACF855955C466C3DBCA3DF08A975C2D14B632C
          2F5D68F7EBAA0D7C31B4AA982F657F7898099C6CAEB1821427683C632D436B90
          324AB24208BB87740DAD470BCB5065DAE0535A6D83B32B8FBE5B894C04D085B3
          C7B576BEBFEA98CC85C4CB45055E6BED913A992B8DAC766A93188B0DCC8AC86F
          24D7C116103F0335D94DEBDA56F6DDACAB489EC1ABEB61B7481D6E8ACD16BBC5
          0EBDD55353588D5B57CFEC2576CBDA9589A53165987292BB62307AF89931A934
          7CF6E1A071F8E275ADA638F50A74F77776C18CEBD65B1894D16F7AE755834EA0
          11EBF1155B377F40B526C744EAD9959FBA92F31B67E9232B687A9E392A3CE42C
          D1F355832352254F0EC81B1B8F52308FF101BD7EEB1F3F7CDB527CBDF7D1FBAF
          FDFF007E9ECCBEEE9F427E17E77EF7FF004F3E29FF0097FE77FF00D37F3FF1FF
          00913E71FF001BF8A7CBBFB3E16378DC01C01C01C01C01C01C01C01C01C01C01
          C01C048388215146A752494790780651E41E580D24F28C0E4232CD2478100C28
          C0E738CE058CE33C07C0D2A530D4EA069881A849834294E112588D4A13C2101C
          14E3C872611834000E07D3CB9E3973E011CAEB5CA8CA9251299B57157C4E272E
          9A0069A45236D6FEA7656DA6B9AA7B1B1245AACC506B3C644F6B8F5BF0B4794E
          DD85A78CFC13E28C43C82D05145905964905809289000A28A28012CB28B2C380
          0005803C8002C00C63A438C72C6380F911040CF2D408A2B2A092CD24A3F25832
          71651E328679459BCBC401678C806461C6790B20C73FB31C07C052A50E140429
          8808558C662A08492C21546180C1660D407A3183CC30A06022C8B9F3C6397013
          0A20924A2C828A2CB20A2C24964960080A2CA007A00500B0F2000B0031D380E3
          1CB18E02461020C14953851A409084448D11384C56094834E1C8091A42BA3C34
          E32422E40C83974E3ECE0277974F83FCDE0827CD785E5FCCF860F31E5FAFC5F0
          3C5E9F13C2C0FF005BA39F2E7E9E000A720B34E3CB20901EA3C3F30700B004E3
          FC10F413E31B80E0667860CF20F5673D3FD1C0634BA0B0C749732CF5CA2CC4BA
          6B1C617F8B304A55B62550FACD1C94B9471DE46C8DCE269425291B1EDD21ED4A
          14921160069ADE40858E65879064BE027F1FCD7805799C93E5FC7F0C3E3797EB
          F13C0F17A7AFC3EBFD6E8E7CB9FA780049C819A51E324A19E9F0660838658447
          1383B0109D824C107232F07746302E9E5D5CBD3C07C1C95328C902509C83C494
          FC294C238A2CCCA652001A585427C8C23C94A0251A30F58790B96738FB339E02
          AB80380A2CB720CA5020CA2499425F8382D1E5313E50BF00C01A47869FA3C007
          8269781079071D22C6338E5C04EC2720078D4849282A0D2CB28C3F0583071851
          4230451433718EB196588D16421FB319CE7F2E78002412124298049414C12B04
          848096109212301E8F070560382F05747EAF4F2E5CB8097E451F93F87F944DE4
          3CB792F23E017E4FC9785E0793F2BD1E0795F0BF53A3A7A3A3D1CB97012BA9D7
          D537FEFD4FBB704D1D4EBEA9BFF7EA7DDB81A3A9D7D537FEFD4FBB7034753AFA
          A6FF00DFA9F76E068EA75F54DFFBF53EEDC0D1D4EBEA9BFF007EA7DDB81A39B9
          FAA43ED4ABDDB81A8F53A7A941ED2A3DD781A87373F5487DA957BB70347373F5
          487DA957BB70351EA74F5283DA547BAF034753A7A941ED2A3DD781A87373F548
          7DA957BB70347373F5487DA957BB70347373F5487DA957BB70347373F5487DA9
          57BB70347373F5487DA957BB70347373F5487DA957BB70347373F5487DA957BB
          70347373F5487DA957BB7034753AFAA6FF00DFA9F76E068E6E7EA90FB52AF76E
          068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E
          6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7EA90FB52AF76E068E6E7E
          A90FB52AF76E068EA75F54DFFBF53EEDC0D1CDCFD521F6A55EEDC0D1CDCFD521
          F6A55EEDC0D439B9FAA41ED4A7DDB81AFFD9}
        mmHeight = 16934
        mmLeft = 11906
        mmTop = 12435
        mmWidth = 72230
        BandType = 4
      end
      object ppLabel127: TppLabel
        UserName = 'Label127'
        Caption = 
          'Acercarse a  cualquiera  de  las oficinas del Banco de Cr'#233'dito B' +
          'CP a nivel nacional y mencionar'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4064
        mmLeft = 17992
        mmTop = 113506
        mmWidth = 148166
        BandType = 4
      end
      object ppLabel128: TppLabel
        UserName = 'Label128'
        Caption = '2.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4064
        mmLeft = 13758
        mmTop = 126471
        mmWidth = 2942
        BandType = 4
      end
      object ppLabel130: TppLabel
        UserName = 'Label130'
        Caption = 'nosotros llamando al 219-0217, donde con gusto lo atenderemos.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4064
        mmLeft = 13758
        mmTop = 152665
        mmWidth = 103018
        BandType = 4
      end
      object ppLabel131: TppLabel
        UserName = 'Label131'
        Caption = 'JEFE DE PREVISI'#211'N SOCIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4022
        mmLeft = 71702
        mmTop = 202936
        mmWidth = 48345
        BandType = 4
      end
      object ppLabel133: TppLabel
        UserName = 'Label133'
        Caption = 'a partir de 3 p.m.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4022
        mmLeft = 13758
        mmTop = 221192
        mmWidth = 26585
        BandType = 4
      end
      object pplfechahora: TppLabel
        UserName = 'lfechahora'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'AvantGarde'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 3979
        mmLeft = 13758
        mmTop = 227542
        mmWidth = 123571
        BandType = 4
      end
      object ppLine37: TppLine
        UserName = 'Line37'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 71173
        mmTop = 202142
        mmWidth = 49742
        BandType = 4
      end
    end
  end
end
