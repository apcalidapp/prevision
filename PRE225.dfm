object Fexpedientesliquidaciones: TFexpedientesliquidaciones
  Left = 255
  Top = 277
  BorderStyle = bsDialog
  Caption = 'Liquidaci'#243'n Virtual'
  ClientHeight = 463
  ClientWidth = 1213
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
  object lblNumReg: TLabel
    Left = 8
    Top = 424
    Width = 127
    Height = 13
    Caption = 'N'#250'mero de Registros :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblRegistros: TLabel
    Left = 144
    Top = 424
    Width = 8
    Height = 13
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object gbfechas: TGroupBox
    Left = 221
    Top = 8
    Width = 144
    Height = 85
    Caption = 'Fecha'
    Color = 13165023
    ParentColor = False
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 23
      Width = 20
      Height = 13
      Caption = 'De :'
    end
    object Label2: TLabel
      Left = 10
      Top = 55
      Width = 34
      Height = 13
      Caption = 'Hasta :'
    end
    object dbdtpiniciovir: TwwDBDateTimePicker
      Left = 48
      Top = 19
      Width = 90
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
    end
    object dbdtpfinalvir: TwwDBDateTimePicker
      Left = 48
      Top = 51
      Width = 90
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
    end
  end
  object rgtipbenefvir: TRadioGroup
    Left = 9
    Top = 8
    Width = 101
    Height = 85
    Caption = ' Tipo beneficio '
    Color = 13165023
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      'Todos'
      'Retiro'
      'Fallecimiento'
      'Invalidez')
    ParentColor = False
    ParentFont = False
    TabOrder = 1
    OnClick = rgtipbenefvirClick
  end
  object btnfiltrarvir: TBitBtn
    Left = 515
    Top = 12
    Width = 70
    Height = 30
    Caption = 'Filtrar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btnfiltrarvirClick
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFD4D4D42E2E2EBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000828282FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0909
      09000000424242FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFF484848000000040404FFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9898980000000000
      00FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFDFDFDF000000000000BCBCBCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFBFBFBF7474745B5B5B6E6E6EB6B6B60000000000007B7B7BFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9E9E9E0000004B4B4B979797B8B8B8A1
      A1A1626262000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF636363
      060606FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4D4D4D1A1A1AFFFF
      FFFFFFFFFFFFFFFFFFFFD6D6D6000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFF232323808080FFFFFFFFFFFFFFFFFF585858858585
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D8D80000
      00FFFFFFFFFFFFFFFFFF4F4F4FA0A0A08D8D8DAAAAAAFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFEEEEEE000000FFFFFFFFFFFFFFFFFFACACAC161616
      FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F3838
      38FFFFFFFFFFFFFFFFFFFFFFFF090909757575FFFFFF23232337373765656532
      3232929292FFFFFFD2D2D2000000F9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      414141090909B8B8B8F8F8F8EFEFEFFFFFFFD1D1D1393939000000F1F1F1FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAEAEA6F6F6F3939392C2C2C30
      3030585858BBBBBBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
  end
  object btnlimpiavir: TBitBtn
    Left = 545
    Top = 60
    Width = 31
    Height = 31
    TabOrder = 3
    OnClick = btnlimpiavirClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500005000555
      555557777F777555F55500000000555055557777777755F75555005500055055
      555577F5777F57555555005550055555555577FF577F5FF55555500550050055
      5555577FF77577FF555555005050110555555577F757777FF555555505099910
      555555FF75777777FF555005550999910555577F5F77777775F5500505509990
      3055577F75F77777575F55005055090B030555775755777575755555555550B0
      B03055555F555757575755550555550B0B335555755555757555555555555550
      BBB35555F55555575F555550555555550BBB55575555555575F5555555555555
      50BB555555555555575F555555555555550B5555555555555575}
    NumGlyphs = 2
  end
  object GroupBox2: TGroupBox
    Left = 592
    Top = 8
    Width = 473
    Height = 85
    Color = 13165023
    ParentColor = False
    TabOrder = 4
    object rgbuscavir: TRadioGroup
      Left = 4
      Top = 7
      Width = 110
      Height = 73
      Caption = ' Buscar '
      Color = 13165023
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Ape. y nombres'
        'C'#243'digo Modular'
        'DNI')
      ParentColor = False
      ParentFont = False
      TabOrder = 0
      OnClick = rgbuscavirClick
    end
    object mebuscavir: TMaskEdit
      Left = 119
      Top = 15
      Width = 56
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 1
    end
    object btnbuscavir: TBitBtn
      Left = 568
      Top = 48
      Width = 70
      Height = 30
      Caption = 'Buscar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = btnbuscavirClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 392
      Top = 48
      Width = 70
      Height = 30
      Caption = 'Buscar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = btnbuscavirClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
        300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
        330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
        333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
        339977FF777777773377000BFB03333333337773FF733333333F333000333333
        3300333777333333337733333333333333003333333333333377333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object dbgExpBenVirtual: TwwDBGrid
    Left = 6
    Top = 97
    Width = 1205
    Height = 324
    DisableThemesInTitle = False
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    OnCellChanged = dbgExpBenVirtualCellChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    Color = clInactiveBorder
    DataSource = DM1.dsExpLiq
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    TabOrder = 5
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
    LineColors.DataColor = clBlack
    OnCalcCellColors = dbgExpBenVirtualCalcCellColors
    OnDblClick = dbgExpBenVirtualDblClick
    PaintOptions.ActiveRecordColor = clBlack
  end
  object btncerrar: TBitBtn
    Left = 1140
    Top = 426
    Width = 70
    Height = 30
    Caption = 'Salir'
    TabOrder = 6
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
  object rgestexp: TRadioGroup
    Left = 112
    Top = 8
    Width = 105
    Height = 85
    Caption = ' Estado expediente'
    Color = 13165023
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      'Todos'
      'Aceptado'
      'Liquidado'
      'Aprobado')
    ParentColor = False
    ParentFont = False
    TabOrder = 7
    OnClick = rgtipbenefvirClick
  end
  object btnAExcel: TBitBtn
    Left = 1060
    Top = 426
    Width = 70
    Height = 30
    Caption = 'A Excel'
    TabOrder = 8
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
  object GroupBox1: TGroupBox
    Left = 368
    Top = 8
    Width = 137
    Height = 89
    Caption = 'Usuario Liquida'
    TabOrder = 9
    object dblUsuarioLiquida: TwwDBLookupCombo
      Left = 7
      Top = 23
      Width = 122
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'USERID'#9'15'#9'C'#243'digo'#9#9
        'USERNOM'#9'25'#9'Descripci'#243'n'#9#9)
      Options = [loColLines, loRowLines, loTitles]
      Style = csDropDownList
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = True
      ShowMatchText = True
    end
    object cbAccionAnteriorAnulado: TCheckBox
      Left = 8
      Top = 56
      Width = 97
      Height = 17
      Caption = 'S'#243'lo Anulados'
      TabOrder = 1
    end
  end
  object pnlanula: TPanel
    Left = 232
    Top = 426
    Width = 457
    Height = 131
    Color = clSilver
    TabOrder = 10
    object gbanulado: TGroupBox
      Left = 2
      Top = 2
      Width = 452
      Height = 124
      Caption = ' Datos de la anulaci'#243'n '
      Color = clSilver
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
      object lblusuanu: TLabel
        Left = 5
        Top = 21
        Width = 110
        Height = 13
        AutoSize = False
        Caption = 'Usuario que anula:'
      end
      object lblfecanu: TLabel
        Left = 5
        Top = 47
        Width = 115
        Height = 13
        AutoSize = False
        Caption = 'Fecha de anulaci'#243'n:'
      end
      object Label5: TLabel
        Left = 5
        Top = 73
        Width = 97
        Height = 13
        AutoSize = False
        Caption = 'Observaci'#243'n:'
      end
      object Panel1: TPanel
        Left = 122
        Top = 15
        Width = 327
        Height = 25
        Caption = 'Panel1'
        TabOrder = 0
        object meusuanu: TMaskEdit
          Left = 2
          Top = 1
          Width = 324
          Height = 23
          AutoSize = False
          TabOrder = 0
        end
      end
      object Panel2: TPanel
        Left = 122
        Top = 42
        Width = 185
        Height = 25
        Caption = 'Panel1'
        TabOrder = 1
        object mefecanu: TMaskEdit
          Left = 2
          Top = 1
          Width = 181
          Height = 23
          AutoSize = False
          TabOrder = 0
        end
      end
      object Panel3: TPanel
        Left = 122
        Top = 70
        Width = 327
        Height = 50
        Caption = 'Panel3'
        TabOrder = 2
        object memoobsanu: TMemo
          Left = 1
          Top = 1
          Width = 325
          Height = 48
          TabOrder = 0
        end
      end
    end
  end
end
