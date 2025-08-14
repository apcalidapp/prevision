object FManFami: TFManFami
  Left = 411
  Top = 236
  BorderStyle = bsDialog
  Caption = 'Mantenimiento de beneficiarios'
  ClientHeight = 644
  ClientWidth = 906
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
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object btnCerrar: TBitBtn
    Left = 826
    Top = 608
    Width = 73
    Height = 30
    Caption = 'Cerrar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    OnClick = btnCerrarClick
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
  object btnGrabar: TBitBtn
    Left = 748
    Top = 608
    Width = 73
    Height = 30
    Caption = 'Grabar'
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = btnGrabarClick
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
  object btneditar: TBitBtn
    Left = 588
    Top = 608
    Width = 73
    Height = 30
    Caption = 'Editar'
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = btneditarClick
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
  object btnElimina: TBitBtn
    Left = 668
    Top = 608
    Width = 73
    Height = 30
    Caption = 'Eliminar'
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = btnEliminaClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333FF33333333333330003333333333333777333333333333
      300033FFFFFF3333377739999993333333333777777F3333333F399999933333
      3300377777733333337733333333333333003333333333333377333333333333
      3333333333333333333F333333333333330033333F33333333773333C3333333
      330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
      993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
      333333377F33333333FF3333C333333330003333733333333777333333333333
      3000333333333333377733333333333333333333333333333333}
    NumGlyphs = 2
  end
  object gbtutor: TGroupBox
    Left = 0
    Top = 438
    Width = 899
    Height = 167
    Caption = 'Datos del Tutor '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object Label18: TLabel
      Left = 16
      Top = 18
      Width = 69
      Height = 15
      Caption = 'Ingrese DNI:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 15
      Top = 66
      Width = 133
      Height = 15
      Caption = 'Apellido paterno del tutor:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 283
      Top = 66
      Width = 135
      Height = 15
      Caption = 'Apellido materno del tutor:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 283
      Top = 112
      Width = 102
      Height = 15
      Caption = 'Nombre(s) del tutor:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 15
      Top = 110
      Width = 141
      Height = 15
      Caption = 'Apellido de casada del tutor'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object pnldnitut: TPanel
      Left = 15
      Top = 36
      Width = 88
      Height = 23
      TabOrder = 0
      object mednitut: TMaskEdit
        Left = 1
        Top = 1
        Width = 86
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 8
        TabOrder = 0
      end
    end
    object btnbuscarentut: TBitBtn
      Left = 108
      Top = 35
      Width = 75
      Height = 25
      Caption = 'RENIEC'
      TabOrder = 1
      OnClick = btnbuscarentutClick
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
    object pnlapepattut: TPanel
      Left = 15
      Top = 84
      Width = 250
      Height = 23
      TabOrder = 2
      object meapepattut: TMaskEdit
        Left = 1
        Top = 1
        Width = 248
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnlapemattut: TPanel
      Left = 283
      Top = 84
      Width = 250
      Height = 23
      TabOrder = 3
      object meapemattut: TMaskEdit
        Left = 1
        Top = 1
        Width = 248
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnlnomtut: TPanel
      Left = 283
      Top = 128
      Width = 250
      Height = 23
      TabOrder = 4
      object menomtut: TMaskEdit
        Left = 1
        Top = 1
        Width = 248
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object GroupBox4: TGroupBox
      Left = 613
      Top = 8
      Width = 279
      Height = 153
      Caption = ' RENIEC'
      TabOrder = 5
      object ImagenTut: TImage
        Left = 7
        Top = 15
        Width = 132
        Height = 109
        Cursor = crHandPoint
        ParentShowHint = False
        ShowHint = True
        Stretch = True
      end
      object FirmaTut: TImage
        Left = 142
        Top = 94
        Width = 132
        Height = 29
        Cursor = crHandPoint
        ParentShowHint = False
        ShowHint = True
        Stretch = True
      end
      object btnRENIECTut: TBitBtn
        Left = 72
        Top = 127
        Width = 142
        Height = 22
        Caption = 'Informaci'#243'n RENIEC'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnRENIECTutClick
      end
    end
    object chkCobraTutor: TCheckBox
      Left = 200
      Top = 40
      Width = 89
      Height = 17
      Caption = 'Cobra Tutor'
      TabOrder = 6
    end
    object pnlapecastut: TPanel
      Left = 15
      Top = 128
      Width = 250
      Height = 23
      TabOrder = 7
      object meapecastut: TMaskEdit
        Left = 1
        Top = 1
        Width = 248
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
  end
  object gbbeneficiario: TGroupBox
    Left = 1
    Top = 41
    Width = 899
    Height = 394
    Caption = ' Datos del beneficiario '
    TabOrder = 2
    object Label4: TLabel
      Left = 200
      Top = 16
      Width = 88
      Height = 15
      Caption = 'Tipo de Relaci'#243'n:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 383
      Top = 16
      Width = 144
      Height = 15
      Caption = '(Tipo de relaci'#243'n "OTROS")'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 7
      Top = 16
      Width = 69
      Height = 15
      Caption = 'Ingrese DNI:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 7
      Top = 65
      Width = 87
      Height = 15
      Caption = 'Apellido Paterno:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 260
      Top = 65
      Width = 91
      Height = 15
      Caption = 'Apellido Materno:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 509
      Top = 65
      Width = 96
      Height = 15
      Caption = 'Apellido de Casada'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 7
      Top = 112
      Width = 56
      Height = 15
      Caption = 'Nombre(s):'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 241
      Top = 112
      Width = 107
      Height = 15
      Caption = 'Fecha de Nacimiento'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 358
      Top = 112
      Width = 27
      Height = 15
      Caption = 'Sexo'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object lblporcentaje: TLabel
      Left = 496
      Top = 112
      Width = 61
      Height = 15
      Caption = 'Porcentaje :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 7
      Top = 158
      Width = 54
      Height = 15
      Caption = 'Direcci'#243'n:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 7
      Top = 198
      Width = 71
      Height = 15
      Caption = 'Departamento'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 207
      Top = 198
      Width = 49
      Height = 15
      Caption = 'Provincia'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 457
      Top = 198
      Width = 40
      Height = 15
      Caption = 'Distrito'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 7
      Top = 246
      Width = 69
      Height = 15
      Caption = 'Telefono Fijo'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 155
      Top = 246
      Width = 29
      Height = 15
      Caption = 'Movil'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 303
      Top = 246
      Width = 31
      Height = 15
      Caption = 'Email:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 7
      Top = 294
      Width = 76
      Height = 15
      Caption = 'Forma de Pago:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object lblbanco: TLabel
      Left = 217
      Top = 294
      Width = 34
      Height = 15
      Caption = 'Banco:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object lblagegir: TLabel
      Left = 425
      Top = 294
      Width = 86
      Height = 15
      Caption = 'Agencia de Giro:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object lblasoncta: TLabel
      Left = 9
      Top = 348
      Width = 101
      Height = 15
      Caption = 'N'#250'm. de Cuenta: BN'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object dblctiprel: TwwDBLookupCombo
      Left = 200
      Top = 35
      Width = 49
      Height = 21
      CharCase = ecUpperCase
      DropDownAlignment = taLeftJustify
      LookupTable = DM1.cdsTRelacion
      LookupField = 'PARENID'
      MaxLength = 2
      TabOrder = 2
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblctiprelChange
    end
    object pnldestiprel: TPanel
      Left = 251
      Top = 35
      Width = 123
      Height = 23
      TabOrder = 3
      object medestiprel: TMaskEdit
        Left = 1
        Top = 1
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnlfamotrtiprel: TPanel
      Left = 381
      Top = 35
      Width = 154
      Height = 23
      TabOrder = 4
      object mefamotrtiprel: TMaskEdit
        Left = 1
        Top = 1
        Width = 152
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 15
        TabOrder = 0
      end
    end
    object pnldni: TPanel
      Left = 7
      Top = 35
      Width = 88
      Height = 23
      TabOrder = 0
      object medni: TMaskEdit
        Left = 1
        Top = 1
        Width = 86
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 8
        TabOrder = 0
        OnEnter = medniEnter
        OnKeyPress = medniKeyPress
      end
    end
    object btnbuscarenben: TBitBtn
      Left = 103
      Top = 35
      Width = 74
      Height = 25
      Caption = 'RENIEC'
      TabOrder = 1
      OnClick = btnbuscarenbenClick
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
    object pnlapepatben: TPanel
      Left = 7
      Top = 84
      Width = 244
      Height = 23
      TabOrder = 5
      object meapepatben: TMaskEdit
        Left = 1
        Top = 1
        Width = 242
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnlapematben: TPanel
      Left = 260
      Top = 84
      Width = 244
      Height = 23
      TabOrder = 6
      object meapematben: TMaskEdit
        Left = 1
        Top = 1
        Width = 242
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnlApeCas: TPanel
      Left = 509
      Top = 84
      Width = 227
      Height = 23
      TabOrder = 7
      object meapecas: TMaskEdit
        Left = 1
        Top = 1
        Width = 225
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnlnomben: TPanel
      Left = 7
      Top = 130
      Width = 227
      Height = 23
      TabOrder = 8
      object menomben: TMaskEdit
        Left = 1
        Top = 1
        Width = 225
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 30
        TabOrder = 0
      end
    end
    object dbdtpfecnac: TwwDBDateTimePicker
      Left = 239
      Top = 130
      Width = 105
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 9
      UnboundDataType = wwDTEdtDate
      OnExit = dbdtpfecnacExit
    end
    object dblcidesex: TwwDBLookupCombo
      Left = 356
      Top = 130
      Width = 43
      Height = 21
      CharCase = ecUpperCase
      DropDownAlignment = taLeftJustify
      LookupTable = DM1.cdsSexo
      LookupField = 'ID'
      MaxLength = 1
      TabOrder = 10
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblcidesexChange
    end
    object pnldessex: TPanel
      Left = 400
      Top = 130
      Width = 88
      Height = 23
      TabOrder = 11
      object medessex: TMaskEdit
        Left = 1
        Top = 1
        Width = 86
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        MaxLength = 30
        TabOrder = 0
      end
    end
    object pnldireccionfam: TPanel
      Left = 7
      Top = 176
      Width = 688
      Height = 23
      TabOrder = 13
      object medireccionfam: TMaskEdit
        Left = 1
        Top = 1
        Width = 686
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 250
        TabOrder = 0
      end
    end
    object dblcddptoid: TwwDBLookupComboDlg
      Left = 7
      Top = 219
      Width = 41
      Height = 21
      CharCase = ecUpperCase
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsDpto
      LookupField = 'DPTOID'
      MaxLength = 2
      TabOrder = 14
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = dblcddptoidChange
      OnExit = dblcddptoidExit
    end
    object pnldesdptoben: TPanel
      Left = 55
      Top = 217
      Width = 148
      Height = 23
      Enabled = False
      TabOrder = 15
      object medptodes: TMaskEdit
        Left = 1
        Top = 1
        Width = 145
        Height = 21
        CharCase = ecUpperCase
        Color = 15132390
        Enabled = False
        TabOrder = 0
      end
    end
    object dblcdProvincia: TwwDBLookupComboDlg
      Left = 207
      Top = 219
      Width = 50
      Height = 21
      CharCase = ecUpperCase
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsProvincia
      LookupField = 'CIUDID'
      Color = clWhite
      MaxLength = 4
      TabOrder = 16
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = dblcdProvinciaChange
      OnExit = dblcdProvinciaExit
    end
    object pnldesproben: TPanel
      Left = 262
      Top = 217
      Width = 192
      Height = 23
      Enabled = False
      TabOrder = 17
      object meprovinciades: TMaskEdit
        Left = 1
        Top = 1
        Width = 190
        Height = 21
        CharCase = ecUpperCase
        Color = 15132390
        Enabled = False
        TabOrder = 0
      end
    end
    object dblcdDistrito: TwwDBLookupComboDlg
      Left = 457
      Top = 219
      Width = 66
      Height = 21
      CharCase = ecUpperCase
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsDist
      LookupField = 'ZIPID'
      Color = clWhite
      MaxLength = 6
      TabOrder = 18
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnExit = dblcdDistritoExit
    end
    object pnldesdisben: TPanel
      Left = 523
      Top = 217
      Width = 174
      Height = 23
      Enabled = False
      TabOrder = 19
      object medistritodes: TMaskEdit
        Left = 1
        Top = 1
        Width = 171
        Height = 21
        CharCase = ecUpperCase
        Color = 15132390
        Enabled = False
        TabOrder = 0
      end
    end
    object pnltelefonofijo: TPanel
      Left = 7
      Top = 265
      Width = 133
      Height = 23
      TabOrder = 20
      object metelefonofijo: TMaskEdit
        Left = 1
        Top = 1
        Width = 131
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 15
        TabOrder = 0
      end
    end
    object pnlmovil: TPanel
      Left = 155
      Top = 265
      Width = 133
      Height = 23
      TabOrder = 21
      object memovil: TMaskEdit
        Left = 1
        Top = 1
        Width = 131
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 9
        TabOrder = 0
        OnExit = memovilExit
        OnKeyPress = memovilKeyPress
      end
    end
    object pnlemail: TPanel
      Left = 303
      Top = 265
      Width = 263
      Height = 23
      TabOrder = 22
      object meemail: TMaskEdit
        Left = 1
        Top = 1
        Width = 261
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 60
        TabOrder = 0
        OnExit = meemailExit
      end
    end
    object dblcforpag: TwwDBLookupCombo
      Left = 7
      Top = 314
      Width = 50
      Height = 21
      CharCase = ecUpperCase
      DropDownAlignment = taLeftJustify
      LookupTable = DM1.cdsFPago
      LookupField = 'TIPDESEID'
      MaxLength = 2
      TabOrder = 23
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblcforpagChange
      OnExit = dblcforpagExit
    end
    object pnlforpagodes: TPanel
      Left = 63
      Top = 313
      Width = 151
      Height = 23
      TabOrder = 24
      object meforpagodes: TMaskEdit
        Left = 1
        Top = 1
        Width = 148
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        MaxLength = 30
        TabOrder = 0
      end
    end
    object dblcBanco: TwwDBLookupCombo
      Left = 217
      Top = 314
      Width = 50
      Height = 21
      CharCase = ecUpperCase
      DropDownAlignment = taLeftJustify
      LookupTable = DM1.cdsBanco
      LookupField = 'BANCOID'
      MaxLength = 2
      TabOrder = 25
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblcBancoChange
    end
    object pnldesban: TPanel
      Left = 271
      Top = 313
      Width = 151
      Height = 23
      TabOrder = 26
      object mebancodes: TMaskEdit
        Left = 1
        Top = 1
        Width = 148
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        MaxLength = 30
        TabOrder = 0
      end
    end
    object dblcagegir: TwwDBLookupComboDlg
      Left = 425
      Top = 314
      Width = 77
      Height = 21
      CharCase = ecUpperCase
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsAgBco
      LookupField = 'AGENBCOID'
      MaxLength = 8
      TabOrder = 27
      Visible = False
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = dblcagegirChange
    end
    object pnlagegir: TPanel
      Left = 507
      Top = 312
      Width = 190
      Height = 23
      TabOrder = 28
      Visible = False
      object meagegir: TMaskEdit
        Left = 1
        Top = 1
        Width = 188
        Height = 21
        CharCase = ecUpperCase
        Enabled = False
        MaxLength = 30
        TabOrder = 0
      end
    end
    object gbfotofirmaben: TGroupBox
      Left = 740
      Top = 8
      Width = 153
      Height = 184
      Caption = ' RENIEC'
      TabOrder = 29
      object ImagenBen: TImage
        Left = 9
        Top = 14
        Width = 132
        Height = 109
        Cursor = crHandPoint
        ParentShowHint = False
        ShowHint = True
        Stretch = True
      end
      object FirmaBen: TImage
        Left = 10
        Top = 126
        Width = 132
        Height = 29
        Cursor = crHandPoint
        ParentShowHint = False
        ShowHint = True
        Stretch = True
      end
      object btnRENIECBen: TBitBtn
        Left = 5
        Top = 158
        Width = 142
        Height = 22
        Caption = 'Informaci'#243'n RENIEC'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnRENIECBenClick
      end
    end
    object pnlasoncta: TPanel
      Left = 7
      Top = 363
      Width = 114
      Height = 21
      Color = 13165023
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 30
      object meAsoncta: TMaskEdit
        Left = 1
        Top = 1
        Width = 112
        Height = 19
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 10
        ParentFont = False
        TabOrder = 0
        OnExit = meAsonctaExit
        OnKeyPress = meAsonctaKeyPress
      end
    end
    object chkNoAuto: TCheckBox
      Left = 560
      Top = 112
      Width = 97
      Height = 17
      Caption = 'No automatico'
      Enabled = False
      TabOrder = 31
    end
    object pnlporcentaje: TPanel
      Left = 494
      Top = 129
      Width = 56
      Height = 23
      Enabled = False
      TabOrder = 12
      object meporcentaje: TMaskEdit
        Left = 1
        Top = 1
        Width = 53
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 0
        OnExit = meporcentajeExit
        OnKeyPress = meporcentajeKeyPress
      end
    end
    object gbctacci: TGroupBox
      Left = 126
      Top = 339
      Width = 523
      Height = 51
      TabOrder = 32
      object Label38: TLabel
        Left = 65
        Top = 7
        Width = 182
        Height = 15
        Caption = 'C'#243'digo de Cuenta Interbancario (CCI)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
      end
      object lblCCIVal: TLabel
        Left = 359
        Top = 7
        Width = 71
        Height = 15
        Caption = 'CCI - Validado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Times New Roman'
        Font.Style = []
        ParentFont = False
      end
      object dbeTmpCCI: TwwDBEdit
        Left = 64
        Top = 22
        Width = 210
        Height = 23
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = [fsBold]
        MaxLength = 32
        ParentFont = False
        Picture.PictureMask = '###-###-############-##'
        TabOrder = 1
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object pnlCCI: TPanel
        Left = 357
        Top = 22
        Width = 162
        Height = 25
        Enabled = False
        TabOrder = 3
        object edtCCI: TEdit
          Left = 2
          Top = 1
          Width = 158
          Height = 23
          Color = 15269887
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 20
          ParentFont = False
          TabOrder = 0
        end
      end
      object bbtnCCI: TBitBtn
        Left = 8
        Top = 16
        Width = 49
        Height = 27
        Caption = 'CCI'
        TabOrder = 0
        OnClick = bbtnCCIClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333FFFFFFFFFFFFFFF000000000000000077777777777777770FFFFFFFFFFF
          FFF07F3FF3FF3FFF3FF70F00F00F000F00F07F773773777377370FFFFFFFFFFF
          FFF07F3FF3FF33FFFFF70F00F00FF00000F07F773773377777F70FEEEEEFF0F9
          FCF07F33333337F7F7F70FFFFFFFF0F9FCF07F3FFFF337F737F70F0000FFF0FF
          FCF07F7777F337F337370F0000FFF0FFFFF07F777733373333370FFFFFFFFFFF
          FFF07FFFFFFFFFFFFFF70CCCCCCCCCCCCCC07777777777777777088CCCCCCCCC
          C880733777777777733700000000000000007777777777777777333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
      end
      object bbtnValidar: TBitBtn
        Left = 280
        Top = 16
        Width = 76
        Height = 27
        Caption = 'Validar'
        TabOrder = 2
        OnClick = ValidarClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          555555555555555555555555555555555555555555FF55555555555559055555
          55555555577FF5555555555599905555555555557777F5555555555599905555
          555555557777FF5555555559999905555555555777777F555555559999990555
          5555557777777FF5555557990599905555555777757777F55555790555599055
          55557775555777FF5555555555599905555555555557777F5555555555559905
          555555555555777FF5555555555559905555555555555777FF55555555555579
          05555555555555777FF5555555555557905555555555555777FF555555555555
          5990555555555555577755555555555555555555555555555555}
        NumGlyphs = 2
      end
    end
  end
  object rgbenmenedad: TRadioGroup
    Left = 0
    Top = 0
    Width = 213
    Height = 37
    Caption = #191' El beneficiario menor de edad ?'
    Columns = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Items.Strings = (
      'Si'
      'No')
    ParentFont = False
    TabOrder = 0
    OnClick = rgbenmenedadClick
  end
  object pnlValDNI: TPanel
    Left = 486
    Top = 86
    Width = 305
    Height = 149
    BorderStyle = bsSingle
    Color = 13165023
    TabOrder = 1
    object StaticText1: TStaticText
      Left = 1
      Top = 1
      Width = 299
      Height = 17
      Align = alTop
      Alignment = taCenter
      BorderStyle = sbsSunken
      Caption = 'Validaci'#243'n DNI menor de edad'
      Color = clTeal
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
    end
    object GroupBox1: TGroupBox
      Left = 5
      Top = 24
      Width = 289
      Height = 83
      TabOrder = 1
      object Label8: TLabel
        Left = 10
        Top = 22
        Width = 57
        Height = 13
        Caption = 'DNI menor :'
      end
      object Label10: TLabel
        Left = 10
        Top = 50
        Width = 143
        Height = 13
        Caption = 'Vuelva a Ingresar DNI menor :'
      end
      object medni1: TMaskEdit
        Left = 166
        Top = 16
        Width = 85
        Height = 21
        MaxLength = 8
        TabOrder = 0
        OnClick = medni1Click
        OnExit = medni1Exit
        OnKeyPress = medni1KeyPress
      end
      object medni2: TMaskEdit
        Left = 166
        Top = 47
        Width = 85
        Height = 21
        MaxLength = 8
        TabOrder = 1
        OnKeyPress = medni2KeyPress
      end
    end
    object btnvalidar: TBitBtn
      Left = 128
      Top = 110
      Width = 81
      Height = 29
      Caption = 'Validar'
      TabOrder = 2
      OnClick = btnvalidarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
    end
    object btncancelar: TBitBtn
      Left = 216
      Top = 110
      Width = 81
      Height = 29
      Caption = 'Cancelar'
      TabOrder = 3
      OnClick = btncancelarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        33333337777FF377FF3333993370739993333377FF373F377FF3399993000339
        993337777F777F3377F3393999707333993337F77737333337FF993399933333
        399377F3777FF333377F993339903333399377F33737FF33377F993333707333
        399377F333377FF3377F993333101933399377F333777FFF377F993333000993
        399377FF3377737FF7733993330009993933373FF3777377F7F3399933000399
        99333773FF777F777733339993707339933333773FF7FFF77333333999999999
        3333333777333777333333333999993333333333377777333333}
      NumGlyphs = 2
    end
  end
  object pnlCaptcha: TPanel
    Left = 128
    Top = 55
    Width = 201
    Height = 170
    TabOrder = 8
    Visible = False
    object Shape2: TShape
      Left = 1
      Top = 1
      Width = 199
      Height = 23
      Align = alTop
      Brush.Color = 12870144
      Pen.Style = psClear
      Pen.Width = 0
    end
    object Label39: TLabel
      Left = 6
      Top = 5
      Width = 91
      Height = 13
      Caption = 'Validar Captcha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object Label40: TLabel
      Left = 18
      Top = 88
      Width = 98
      Height = 15
      Caption = 'Ingrese CAPTCHA:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Times New Roman'
      Font.Style = []
      ParentFont = False
    end
    object imgCaptcha: TImage
      Left = 16
      Top = 32
      Width = 169
      Height = 49
      Cursor = crHandPoint
      Hint = 'Click Para Maximizar'
      ParentShowHint = False
      ShowHint = True
      Stretch = True
    end
    object Button2: TButton
      Left = 375
      Top = 4
      Width = 16
      Height = 17
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object fcShapeBtn3: TfcShapeBtn
      Left = 356
      Top = 69
      Width = 32
      Height = 32
      Cursor = crHandPoint
      Hint = 'Graba Cancelacion de Cta'
      Color = 10207162
      DitherColor = clWhite
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeColors.BtnFocus = clNavy
      ShadeStyle = fbsHighlight
      Shape = bsEllipse
      ShowHint = True
      TabOrder = 1
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
    end
    object edtCaptcha: TEdit
      Left = 18
      Top = 105
      Width = 167
      Height = 23
      Color = 15269887
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Courier New'
      Font.Style = []
      MaxLength = 20
      ParentFont = False
      TabOrder = 2
    end
    object btnValidarCaptcha: TBitBtn
      Left = 69
      Top = 130
      Width = 76
      Height = 27
      Cursor = crHandPoint
      Hint = 'Salir'
      Caption = 'Validar'
      Default = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = btnValidarCaptchaClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
end
