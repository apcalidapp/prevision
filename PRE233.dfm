object FNueExpben: TFNueExpben
  Left = 476
  Top = 209
  BorderStyle = bsDialog
  Caption = 'Ingreso de nuevo expediente de beneficio'
  ClientHeight = 699
  ClientWidth = 802
  Color = 13165023
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 4
    Top = 224
    Width = 86
    Height = 15
    Caption = 'C'#243'digo Modular :'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object sbBuscar: TSpeedButton
    Left = 87
    Top = 239
    Width = 23
    Height = 23
    Caption = '...'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    NumGlyphs = 2
    ParentFont = False
    OnClick = sbBuscarClick
  end
  object Label3: TLabel
    Left = 196
    Top = 224
    Width = 115
    Height = 15
    Caption = 'Apellidos y Nombre(s):'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 3
    Top = 340
    Width = 96
    Height = 15
    Caption = 'Unidad de Gesti'#243'n:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 253
    Top = 340
    Width = 81
    Height = 15
    Caption = 'Unidad de Pago:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label6: TLabel
    Left = 489
    Top = 340
    Width = 97
    Height = 15
    Caption = 'Unidad de Proceso:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label7: TLabel
    Left = 113
    Top = 224
    Width = 47
    Height = 15
    Caption = 'Doc. Ide.'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label8: TLabel
    Left = 3
    Top = 261
    Width = 119
    Height = 15
    Caption = 'Direcci'#243'n domiciliaria:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label9: TLabel
    Left = 341
    Top = 261
    Width = 172
    Height = 15
    Caption = 'Distrito/Provincia/Departamento'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label10: TLabel
    Left = 3
    Top = 383
    Width = 91
    Height = 15
    Caption = 'Centro Educativo:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label11: TLabel
    Left = 3
    Top = 423
    Width = 163
    Height = 15
    Caption = 'Direcci'#243'n del Centro Educativo:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label12: TLabel
    Left = 402
    Top = 415
    Width = 172
    Height = 15
    Caption = 'Distrito/Provincia/Departamento'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object lbltelefono: TLabel
    Left = 3
    Top = 300
    Width = 49
    Height = 15
    Caption = 'Telefono:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object Label19: TLabel
    Left = 400
    Top = 374
    Width = 100
    Height = 15
    Caption = 'R'#233'gimen de Pensi'#243'n'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object lblcelular: TLabel
    Left = 123
    Top = 300
    Width = 39
    Height = 15
    Caption = 'Celular:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object lblcorreo: TLabel
    Left = 243
    Top = 300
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
  object Panel1: TPanel
    Left = 196
    Top = 239
    Width = 366
    Height = 23
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    object meAsoApeNomDni: TMaskEdit
      Left = 1
      Top = 1
      Width = 364
      Height = 21
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 113
    Top = 239
    Width = 79
    Height = 23
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    object meAsoDocNum: TMaskEdit
      Left = 1
      Top = 1
      Width = 77
      Height = 21
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel3: TPanel
    Left = 2
    Top = 357
    Width = 241
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    object meUsenom: TMaskEdit
      Left = 33
      Top = 1
      Width = 206
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object meUseid: TMaskEdit
      Left = 1
      Top = 1
      Width = 31
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object pnlasocodmod: TPanel
    Left = 2
    Top = 239
    Width = 81
    Height = 23
    Color = 13165023
    TabOrder = 4
    object meAsocodmod: TMaskEdit
      Tag = 6
      Left = 1
      Top = 1
      Width = 79
      Height = 21
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      OnChange = meAsocodmodChange
      OnKeyPress = meAsocodmodKeyPress
    end
  end
  object Panel4: TPanel
    Left = 246
    Top = 357
    Width = 241
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    object meUpagonom: TMaskEdit
      Left = 33
      Top = 1
      Width = 206
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object meUpagoid: TMaskEdit
      Left = 1
      Top = 1
      Width = 31
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 489
    Top = 357
    Width = 241
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    object meUpronom: TMaskEdit
      Left = 33
      Top = 1
      Width = 206
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object meUproid: TMaskEdit
      Left = 1
      Top = 1
      Width = 31
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel7: TPanel
    Left = 2
    Top = 277
    Width = 331
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 11
    object meAsodir: TMaskEdit
      Left = 1
      Top = 1
      Width = 329
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel8: TPanel
    Left = 338
    Top = 277
    Width = 321
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
    object meAsozipdes: TMaskEdit
      Left = 1
      Top = 1
      Width = 319
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel9: TPanel
    Left = 2
    Top = 399
    Width = 394
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
    object meAsodeslab: TMaskEdit
      Left = 1
      Top = 1
      Width = 391
      Height = 19
      AutoSize = False
      TabOrder = 0
    end
  end
  object Panel10: TPanel
    Left = 2
    Top = 439
    Width = 394
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 14
    object meAsodirlab: TMaskEdit
      Left = 1
      Top = 1
      Width = 391
      Height = 19
      AutoSize = False
      TabOrder = 0
    end
  end
  object Panel11: TPanel
    Left = 399
    Top = 431
    Width = 365
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
    object meAsozipdeslab: TMaskEdit
      Left = 1
      Top = 1
      Width = 363
      Height = 19
      AutoSize = False
      TabOrder = 0
    end
  end
  object pgmulti: TPageControl
    Left = 2
    Top = 465
    Width = 632
    Height = 198
    ActivePage = tsresoluciones
    TabOrder = 5
    object tsforpag: TTabSheet
      Caption = 'Forma de Pago'
      object rgCobAso: TRadioGroup
        Left = 3
        Top = 8
        Width = 90
        Height = 51
        Caption = ' Cobra asociado '
        Columns = 2
        ItemIndex = 0
        Items.Strings = (
          'Si'
          'No')
        TabOrder = 0
        OnClick = rgCobAsoClick
      end
      object gbforpag: TGroupBox
        Left = 96
        Top = 7
        Width = 528
        Height = 161
        TabOrder = 1
        object lblforpag: TLabel
          Left = 5
          Top = 20
          Width = 73
          Height = 15
          Caption = 'Forma de Pago'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
        end
        object lblbanco: TLabel
          Left = 5
          Top = 43
          Width = 31
          Height = 15
          Caption = 'Banco'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
        end
        object lblagegir: TLabel
          Left = 5
          Top = 173
          Width = 82
          Height = 15
          Caption = 'Agencia a Girar'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object lblasoncta: TLabel
          Left = 5
          Top = 68
          Width = 93
          Height = 15
          Caption = 'N'#250'mero de Cuenta'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object lbldospuncueaho: TLabel
          Left = 104
          Top = 69
          Width = 3
          Height = 13
          Caption = ':'
          Visible = False
        end
        object lbldospunagegir: TLabel
          Left = 104
          Top = 148
          Width = 3
          Height = 13
          Caption = ':'
          Visible = False
        end
        object lbldospunbanco: TLabel
          Left = 104
          Top = 43
          Width = 3
          Height = 13
          Caption = ':'
        end
        object lbldospunforpag: TLabel
          Left = 104
          Top = 20
          Width = 3
          Height = 13
          Caption = ':'
        end
        object dblcforpag: TwwDBLookupCombo
          Left = 111
          Top = 17
          Width = 47
          Height = 21
          DropDownAlignment = taLeftJustify
          Selected.Strings = (
            'TIPDESEID'#9'2'#9'C'#243'digo de la~Forma de pago'#9#9
            'TIPDESEDES'#9'25'#9'Descripci'#243'n de la~Forma de Pago'#9#9)
          LookupTable = DM1.cdsFPago
          LookupField = 'TIPDESEID'
          MaxLength = 2
          TabOrder = 0
          AutoDropDown = False
          ShowButton = True
          PreciseEditRegion = False
          AllowClearKey = False
          OnChange = dblcforpagChange
          OnExit = dblcforpagExit
        end
        object dblcBanco: TwwDBLookupCombo
          Left = 111
          Top = 40
          Width = 47
          Height = 21
          DropDownAlignment = taLeftJustify
          Selected.Strings = (
            'BANCOID'#9'2'#9'C'#243'digo de~Banco'#9#9
            'BANCONOM'#9'25'#9'Descripci'#243'n del~banco'#9#9)
          LookupTable = DM1.cdsBanco
          LookupField = 'BANCOID'
          MaxLength = 2
          TabOrder = 1
          AutoDropDown = False
          ShowButton = True
          PreciseEditRegion = False
          AllowClearKey = False
          OnChange = dblcBancoChange
          OnExit = dblcBancoExit
        end
        object dblcagegir: TwwDBLookupComboDlg
          Left = 114
          Top = 167
          Width = 48
          Height = 21
          GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
          GridColor = clWhite
          GridTitleAlignment = taLeftJustify
          Caption = 'Lookup'
          MaxWidth = 0
          MaxHeight = 209
          LookupTable = DM1.cdsAgBco
          LookupField = 'AGENBCOID'
          TabOrder = 2
          Visible = False
          AutoDropDown = False
          ShowButton = True
          AllowClearKey = False
          OnChange = dblcagegirChange
          OnExit = dblcagegirExit
        end
        object pnlforpag: TPanel
          Left = 167
          Top = 16
          Width = 332
          Height = 21
          Color = 13165023
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object meforpagodes: TMaskEdit
            Left = 1
            Top = 1
            Width = 330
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
          end
        end
        object pnlbanco: TPanel
          Left = 167
          Top = 39
          Width = 332
          Height = 21
          Color = 13165023
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          object mebancodes: TMaskEdit
            Left = 1
            Top = 1
            Width = 330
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
          end
        end
        object pnlagegir: TPanel
          Left = 167
          Top = 165
          Width = 263
          Height = 21
          Color = 13165023
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
          Visible = False
          object meagengir: TMaskEdit
            Left = 1
            Top = 1
            Width = 261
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
          end
        end
        object pnlasoncta: TPanel
          Left = 167
          Top = 63
          Width = 114
          Height = 21
          Color = 13165023
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
          Visible = False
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
        object gbctacci: TGroupBox
          Left = 4
          Top = 90
          Width = 518
          Height = 65
          TabOrder = 7
          Visible = False
          object Label2: TLabel
            Left = 59
            Top = 14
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
            Left = 355
            Top = 14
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
          object bbtnCCI: TBitBtn
            Left = 5
            Top = 33
            Width = 49
            Height = 27
            Cursor = crHandPoint
            Hint = 'Salir'
            Caption = 'CCI'
            Default = True
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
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
            Spacing = 2
          end
          object dbeTmpCCI: TwwDBEdit
            Left = 57
            Top = 34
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
          object bbtnValidar: TBitBtn
            Left = 271
            Top = 33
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
            TabOrder = 2
            OnClick = bbtnValidarClick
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
          object Panel6: TPanel
            Left = 351
            Top = 33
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
        end
        object pnlsitcta: TPanel
          Left = 284
          Top = 63
          Width = 20
          Height = 21
          Enabled = False
          TabOrder = 8
          Visible = False
          object mesitcta: TMaskEdit
            Left = 1
            Top = 1
            Width = 18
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
      end
    end
    object tsresoluciones: TTabSheet
      Caption = 'Resoluciones'
      ImageIndex = 1
      object GroupBox2: TGroupBox
        Left = 2
        Top = 4
        Width = 347
        Height = 102
        Caption = ' Resoluciones '
        TabOrder = 0
        object Label18: TLabel
          Left = 26
          Top = 35
          Width = 74
          Height = 13
          Caption = 'Nombramiento :'
        end
        object Label22: TLabel
          Left = 26
          Top = 67
          Width = 30
          Height = 13
          Caption = 'Cese :'
        end
        object Label23: TLabel
          Left = 118
          Top = 16
          Width = 37
          Height = 13
          Caption = 'N'#250'mero'
        end
        object Label24: TLabel
          Left = 233
          Top = 16
          Width = 30
          Height = 13
          Caption = 'Fecha'
        end
        object dbdtpfecces: TwwDBDateTimePicker
          Tag = 3
          Left = 233
          Top = 67
          Width = 87
          Height = 21
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'MS Sans Serif'
          CalendarAttributes.Font.Style = []
          Epoch = 1950
          ShowButton = True
          TabOrder = 1
          OnExit = dbdtpfeccesExit
        end
        object pnlnumresnom: TPanel
          Left = 118
          Top = 33
          Width = 83
          Height = 21
          Enabled = False
          TabOrder = 2
          object menumresnom: TMaskEdit
            Left = 1
            Top = 1
            Width = 81
            Height = 19
            AutoSize = False
            TabOrder = 0
          end
        end
        object pnlfecresnom: TPanel
          Left = 233
          Top = 33
          Width = 83
          Height = 21
          Enabled = False
          TabOrder = 3
          object mefecresnom: TMaskEdit
            Left = 1
            Top = 1
            Width = 81
            Height = 19
            AutoSize = False
            TabOrder = 0
          end
        end
        object pnlnumresces: TPanel
          Left = 118
          Top = 65
          Width = 83
          Height = 21
          TabOrder = 0
          object menumresces: TMaskEdit
            Left = 1
            Top = 1
            Width = 81
            Height = 19
            AutoSize = False
            MaxLength = 15
            TabOrder = 0
          end
        end
      end
    end
    object tsdatper: TTabSheet
      Caption = 'Datos de los aportes'
      ImageIndex = 2
      object Label13: TLabel
        Left = 8
        Top = 36
        Width = 75
        Height = 15
        Caption = 'Ultimo aporte :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 93
        Top = 16
        Width = 20
        Height = 15
        Caption = 'A'#241'o'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 148
        Top = 16
        Width = 21
        Height = 15
        Caption = 'Mes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        ParentFont = False
      end
      object meanoultapo: TMaskEdit
        Left = 88
        Top = 34
        Width = 43
        Height = 21
        CharCase = ecUpperCase
        EditMask = '9999;1;_'
        MaxLength = 4
        TabOrder = 0
        Text = '    '
      end
      object memesultapo: TMaskEdit
        Left = 144
        Top = 34
        Width = 29
        Height = 21
        EditMask = '99;1;_'
        MaxLength = 2
        TabOrder = 1
        Text = '  '
      end
    end
    object TabSheet1: TTabSheet
      Caption = ' Datos del Solicitante'
      ImageIndex = 3
      object Label27: TLabel
        Left = 6
        Top = 4
        Width = 89
        Height = 13
        Caption = 'DNI del solicitante:'
      end
      object Label28: TLabel
        Left = 6
        Top = 27
        Width = 97
        Height = 13
        Caption = 'Apellido y nombre(s):'
      end
      object Label29: TLabel
        Left = 6
        Top = 47
        Width = 57
        Height = 13
        Caption = 'Parentesco:'
      end
      object Label21: TLabel
        Left = 6
        Top = 68
        Width = 48
        Height = 13
        Caption = 'Direcci'#243'n:'
      end
      object Label25: TLabel
        Left = 6
        Top = 142
        Width = 34
        Height = 13
        Caption = 'Correo:'
      end
      object Label26: TLabel
        Left = 288
        Top = 47
        Width = 45
        Height = 13
        Caption = 'Tel'#233'fono:'
      end
      object Label34: TLabel
        Left = 316
        Top = 91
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
      object Label30: TLabel
        Left = 6
        Top = 92
        Width = 70
        Height = 13
        Caption = 'Departamento:'
      end
      object Label35: TLabel
        Left = 6
        Top = 114
        Width = 43
        Height = 15
        Caption = 'Distrito:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        ParentFont = False
      end
      object meDNIsol: TMaskEdit
        Left = 112
        Top = 2
        Width = 60
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 8
        TabOrder = 0
        OnExit = meDNIsolExit
      end
      object meapenomsol: TMaskEdit
        Left = 112
        Top = 23
        Width = 365
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 90
        TabOrder = 1
      end
      object mevinparentesco: TMaskEdit
        Left = 112
        Top = 44
        Width = 166
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 25
        TabOrder = 2
      end
      object medirsol: TMaskEdit
        Left = 112
        Top = 65
        Width = 448
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 250
        TabOrder = 4
      end
      object meemailsol: TMaskEdit
        Left = 112
        Top = 138
        Width = 365
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 60
        TabOrder = 8
        OnExit = meemailsolExit
      end
      object metelsol: TMaskEdit
        Left = 345
        Top = 44
        Width = 132
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 25
        TabOrder = 3
      end
      object dblcddptoidsol: TwwDBLookupComboDlg
        Left = 112
        Top = 88
        Width = 41
        Height = 21
        CharCase = ecUpperCase
        GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
        GridColor = clWhite
        GridTitleAlignment = taLeftJustify
        Caption = 'Lookup'
        MaxWidth = 0
        MaxHeight = 209
        LookupTable = DM1.cdsDpto1
        LookupField = 'DPTOID'
        MaxLength = 2
        TabOrder = 5
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        OnChange = dblcddptoidsolChange
        OnExit = dblcddptoidsolExit
      end
      object Panel17: TPanel
        Left = 156
        Top = 88
        Width = 153
        Height = 21
        Enabled = False
        TabOrder = 9
        object medptosol: TMaskEdit
          Left = 1
          Top = 1
          Width = 151
          Height = 21
          CharCase = ecUpperCase
          Color = 15132390
          Enabled = False
          TabOrder = 0
        end
      end
      object dblcdProvinciasol: TwwDBLookupComboDlg
        Left = 373
        Top = 88
        Width = 50
        Height = 21
        CharCase = ecUpperCase
        GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
        GridColor = clWhite
        GridTitleAlignment = taLeftJustify
        Caption = 'Lookup'
        MaxWidth = 0
        MaxHeight = 209
        LookupTable = DM1.cdsProvincia1
        LookupField = 'CIUDID'
        Color = clWhite
        MaxLength = 4
        TabOrder = 6
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        OnChange = dblcdProvinciasolChange
        OnExit = dblcdProvinciasolExit
      end
      object Panel18: TPanel
        Left = 424
        Top = 88
        Width = 192
        Height = 21
        Enabled = False
        TabOrder = 10
        object meprovinciasol: TMaskEdit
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
      object dblcddistritosol: TwwDBLookupComboDlg
        Left = 112
        Top = 111
        Width = 66
        Height = 21
        CharCase = ecUpperCase
        GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
        GridColor = clWhite
        GridTitleAlignment = taLeftJustify
        Caption = 'Lookup'
        MaxWidth = 0
        MaxHeight = 209
        LookupTable = DM1.cdsDist2
        LookupField = 'ZIPID'
        Color = clWhite
        MaxLength = 6
        TabOrder = 7
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        OnExit = dblcddistritosolExit
      end
      object Panel19: TPanel
        Left = 184
        Top = 112
        Width = 218
        Height = 21
        Enabled = False
        TabOrder = 11
        object medistritosol: TMaskEdit
          Left = 1
          Top = 1
          Width = 215
          Height = 21
          CharCase = ecUpperCase
          Color = 15132390
          Enabled = False
          TabOrder = 0
        end
      end
    end
  end
  object gborigen: TGroupBox
    Left = 0
    Top = 84
    Width = 351
    Height = 64
    Caption = ' Origen del Expediente: '
    TabOrder = 2
    object Label20: TLabel
      Left = 6
      Top = 16
      Width = 33
      Height = 15
      Caption = 'Dpto. :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 6
      Top = 38
      Width = 44
      Height = 15
      Caption = 'Oficina:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object dblcdptoid: TwwDBLookupCombo
      Left = 84
      Top = 14
      Width = 42
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      LookupTable = DM1.cdsDpto
      LookupField = 'DPTOID'
      MaxLength = 2
      ParentFont = False
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblcdptoidChange
      OnExit = dblcdptoidExit
    end
    object dblccodofi: TwwDBLookupCombo
      Left = 84
      Top = 36
      Width = 42
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      LookupTable = DM1.cdsOfDes
      LookupField = 'OFDESID'
      MaxLength = 4
      ParentFont = False
      TabOrder = 1
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblccodofiChange
      OnExit = dblccodofiExit
    end
    object Panel12: TPanel
      Left = 143
      Top = 36
      Width = 200
      Height = 21
      Color = 13165023
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object meofides: TMaskEdit
        Left = 1
        Top = 1
        Width = 198
        Height = 19
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        MaxLength = 10
        ParentFont = False
        TabOrder = 0
      end
    end
    object Panel13: TPanel
      Left = 143
      Top = 14
      Width = 200
      Height = 21
      Color = 13165023
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      object medptodes: TMaskEdit
        Left = 1
        Top = 1
        Width = 198
        Height = 19
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        MaxLength = 10
        ParentFont = False
        TabOrder = 0
      end
    end
  end
  object btngrasol: TBitBtn
    Left = 551
    Top = 665
    Width = 75
    Height = 28
    Caption = 'Grabar'
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 16
    OnClick = btngrasolClick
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
    Left = 630
    Top = 665
    Width = 73
    Height = 28
    Caption = 'Cerrar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Century Gothic'
    Font.Style = []
    ParentFont = False
    TabOrder = 17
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
  object btncreditos: TBitBtn
    Left = 83
    Top = 665
    Width = 72
    Height = 28
    Caption = 'Cr'#233'ditos'
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 18
    OnClick = btncreditosClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
      73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
      0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
      0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
      0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
      0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
      0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
      0333337F777777737F333308888888880333337F333333337F33330888888888
      03333373FFFFFFFF733333700000000073333337777777773333}
    NumGlyphs = 2
  end
  object btnaportes: TBitBtn
    Left = 159
    Top = 665
    Width = 72
    Height = 28
    Caption = 'Aportes'
    Enabled = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
    TabOrder = 19
    OnClick = btnaportesClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
      55555555FFFFFFFF5555555000000005555555577777777FF555550999999900
      55555575555555775F55509999999901055557F55555557F75F5001111111101
      105577FFFFFFFF7FF75F00000000000011057777777777775F755070FFFFFF0F
      01105777F555557F75F75500FFFFFF0FF0105577F555FF7F57575550FF700008
      8F0055575FF7777555775555000888888F005555777FFFFFFF77555550000000
      0F055555577777777F7F555550FFFFFF0F05555557F5FFF57F7F555550F000FF
      0005555557F777557775555550FFFFFF0555555557F555FF7F55555550FF7000
      05555555575FF777755555555500055555555555557775555555}
    NumGlyphs = 2
  end
  object pnlobservacion: TPanel
    Left = 637
    Top = 456
    Width = 159
    Height = 205
    Color = clMoneyGreen
    TabOrder = 20
    Visible = False
    object StaticText1: TStaticText
      Left = 1
      Top = 1
      Width = 157
      Height = 24
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'Observaciones'
      Color = clTeal
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Comic Sans MS'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
    end
    object redit: TRichEdit
      Left = 2
      Top = 26
      Width = 154
      Height = 176
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object gbtipben: TGroupBox
    Left = 376
    Top = 2
    Width = 265
    Height = 181
    Caption = ' Tipo de Beneficio: '
    TabOrder = 3
    object Label17: TLabel
      Left = 5
      Top = 18
      Width = 57
      Height = 15
      Caption = 'Beneficio :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object lblfacinv: TLabel
      Left = 5
      Top = 44
      Width = 119
      Height = 15
      Caption = 'Fecha de fallecimiento:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object pnltipobeneficio: TPanel
      Left = 120
      Top = 14
      Width = 119
      Height = 21
      Color = 13165023
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      object metipbenef: TMaskEdit
        Left = 1
        Top = 1
        Width = 117
        Height = 19
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        MaxLength = 10
        ParentFont = False
        TabOrder = 0
      end
    end
    object dbdtpfacinv: TwwDBDateTimePicker
      Tag = 1
      Left = 129
      Top = 41
      Width = 81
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
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 2
      Visible = False
      OnExit = dbdtpfacinvExit
    end
    object dbltipbenef: TwwDBLookupCombo
      Left = 70
      Top = 15
      Width = 46
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'TIPBENEF'#9'2'#9'C'#243'digo de~Beneficio'#9#9
        'BENEFDES'#9'20'#9'Tipo de~Beneficio'#9#9)
      LookupTable = DM1.cdsTipBenef
      LookupField = 'TIPBENEF'
      ParentFont = False
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dbltipbenefChange
      OnExit = dbltipbenefExit
    end
    object rgtipret: TRadioGroup
      Left = 121
      Top = 38
      Width = 180
      Height = 47
      Caption = ' Tipo de retiro:'
      ItemIndex = 0
      Items.Strings = (
        'Por Cese'
        'Por Invalidez Temporal-Parcial')
      TabOrder = 1
    end
    object gbCausaCese: TGroupBox
      Left = 6
      Top = 85
      Width = 252
      Height = 44
      Caption = ' Causa de cese '
      TabOrder = 3
      object btnbuscacausa: TButton
        Left = 7
        Top = 15
        Width = 23
        Height = 23
        Caption = '...'
        TabOrder = 0
        OnClick = btnbuscacausaClick
      end
      object mebuscacausa: TMaskEdit
        Left = 32
        Top = 16
        Width = 214
        Height = 21
        TabOrder = 1
        OnExit = mebuscacausaExit
      end
    end
    object gbcauren: TGroupBox
      Left = 5
      Top = 130
      Width = 252
      Height = 44
      Caption = ' Causa de renuncia '
      TabOrder = 5
      Visible = False
      object dblcdcauren: TwwDBLookupComboDlg
        Left = 8
        Top = 16
        Width = 41
        Height = 21
        CharCase = ecUpperCase
        GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
        GridColor = clWhite
        GridTitleAlignment = taLeftJustify
        Caption = 'Lookup'
        MaxWidth = 0
        MaxHeight = 209
        LookupTable = DM1.cdsCauRen
        LookupField = 'CODCAUREN'
        MaxLength = 3
        TabOrder = 0
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        OnExit = dblcdcaurenExit
        OnKeyPress = dblcdcaurenKeyPress
      end
      object medescaurem: TMaskEdit
        Left = 56
        Top = 16
        Width = 185
        Height = 21
        AutoSize = False
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 1
      end
    end
  end
  object pnlalerta: TPanel
    Left = 495
    Top = 188
    Width = 145
    Height = 23
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 21
    object mealterta: TMaskEdit
      Left = 1
      Top = 1
      Width = 143
      Height = 21
      AutoSelect = False
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'ASOCIADO CESANTE'
    end
  end
  object pnltelefono: TPanel
    Left = 2
    Top = 318
    Width = 109
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 22
    object metelefono: TMaskEdit
      Left = 1
      Top = 1
      Width = 107
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object btnfotfir: TBitBtn
    Left = 2
    Top = 665
    Width = 77
    Height = 28
    Caption = 'Foto/firma'
    Enabled = False
    TabOrder = 23
    OnClick = btnfotfirClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033BBBBBBBBBB
      BB33337777777777777F33BB00BBBBBBBB33337F77333333F37F33BB0BBBBBB0
      BB33337F73F33337FF7F33BBB0BBBB000B33337F37FF3377737F33BBB00BB00B
      BB33337F377F3773337F33BBBB0B00BBBB33337F337F7733337F33BBBB000BBB
      BB33337F33777F33337F33EEEE000EEEEE33337F3F777FFF337F33EE0E80000E
      EE33337F73F77773337F33EEE0800EEEEE33337F37377F33337F33EEEE000EEE
      EE33337F33777F33337F33EEEEE00EEEEE33337F33377FF3337F33EEEEEE00EE
      EE33337F333377F3337F33EEEEEE00EEEE33337F33337733337F33EEEEEEEEEE
      EE33337FFFFFFFFFFF7F33EEEEEEEEEEEE333377777777777773}
    NumGlyphs = 2
  end
  object gbfotoreniec: TGroupBox
    Left = 646
    Top = 3
    Width = 151
    Height = 187
    Align = alCustom
    BiDiMode = bdLeftToRight
    Caption = 'Foto y Firma (RENIEC)'
    ParentBiDiMode = False
    TabOrder = 24
    OnDblClick = gbfotoreniecClick
    object ImgFotoConfirme: TImage
      Left = 22
      Top = 15
      Width = 106
      Height = 120
      Stretch = True
      OnDblClick = gbfotoreniecClick
    end
    object ImgFirmaConfirme: TImage
      Left = 4
      Top = 139
      Width = 142
      Height = 42
      Stretch = True
      OnDblClick = gbfotoreniecClick
    end
  end
  object btnfonsol: TBitBtn
    Left = 235
    Top = 665
    Width = 67
    Height = 28
    Caption = 'FSC'
    Enabled = False
    TabOrder = 25
    OnClick = btnfonsolClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333333333333333333FFFFFFFFFFF33330000000000
      03333377777777777F33333003333330033333377FF333377F33333300333333
      0333333377FF33337F3333333003333303333333377FF3337333333333003333
      333333333377FF3333333333333003333333333333377FF33333333333330033
      3333333333337733333333333330033333333333333773333333333333003333
      33333333337733333F3333333003333303333333377333337F33333300333333
      03333333773333337F33333003333330033333377FFFFFF77F33330000000000
      0333337777777777733333333333333333333333333333333333}
    NumGlyphs = 2
  end
  object btnDesApo: TBitBtn
    Left = 306
    Top = 665
    Width = 78
    Height = 28
    Caption = 'Desc. Apo.'
    Enabled = False
    TabOrder = 26
    OnClick = btnDesApoClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333FFFFF3333333333000003333333333F777773FF333333008877700
      33333337733FFF773F33330887000777033333733F777FFF73F3308800000007
      703337F37777777FF7F33080000000007033373777777777F73F087000111000
      77037F3777333777FF7F08000111110007037F777F3333777F7F0F0001111100
      07037F777F3333777F7F0F000811110008037F777FF33377737F0F7000881000
      780373F777FFF777F373308000000000803337F77777777737F330F800000008
      8033373F777777733733330F8700078803333373FF77733F733333300FFF8800
      3333333773FFFF77333333333000003333333333377777333333}
    NumGlyphs = 2
    Spacing = 2
  end
  object Panel14: TPanel
    Left = 400
    Top = 390
    Width = 366
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 27
    object meregpen: TMaskEdit
      Left = 1
      Top = 1
      Width = 364
      Height = 19
      AutoSize = False
      TabOrder = 0
    end
  end
  object rgforsolben: TRadioGroup
    Left = 0
    Top = 39
    Width = 351
    Height = 42
    Caption = ' Origen de solicitud: '
    Columns = 2
    ItemIndex = 0
    Items.Strings = (
      'Por solicitud del beneficiario'
      'Por oficio interno')
    TabOrder = 1
    OnClick = rgforsolbenClick
  end
  object GBfecrec: TGroupBox
    Left = 0
    Top = 0
    Width = 351
    Height = 36
    Caption = 'Fecha de recepci'#243'n del expediente: '
    TabOrder = 0
    object DBDTPfecrecexp: TwwDBDateTimePicker
      Left = 194
      Top = 10
      Width = 101
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
      OnExit = DBDTPfecrecexpExit
    end
  end
  object btnFecCargo: TBitBtn
    Left = 387
    Top = 665
    Width = 67
    Height = 28
    Caption = 'F.Cargo'
    Enabled = False
    TabOrder = 28
    OnClick = btnFecCargoClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
      003337777777777777F330FFFFFFFFFFF03337F3333FFF3337F330FFFF000FFF
      F03337F33377733337F330FFFFF0FFFFF03337F33337F33337F330FFFF00FFFF
      F03337F33377F33337F330FFFFF0FFFFF03337F33337333337F330FFFFFFFFFF
      F03337FFF3F3F3F3F7F33000F0F0F0F0F0333777F7F7F7F7F7F330F0F000F070
      F03337F7F777F777F7F330F0F0F0F070F03337F7F7373777F7F330F0FF0FF0F0
      F03337F733733737F7F330FFFFFFFF00003337F33333337777F330FFFFFFFF0F
      F03337FFFFFFFF7F373330999999990F033337777777777F733330FFFFFFFF00
      333337FFFFFFFF77333330000000000333333777777777733333}
    NumGlyphs = 2
  end
  object BitBtn1: TBitBtn
    Left = 659
    Top = 205
    Width = 89
    Height = 25
    Caption = 'Mant. Asociado'
    TabOrder = 29
    OnClick = BitBtn1Click
  end
  object gbautdesonp: TGroupBox
    Left = 0
    Top = 151
    Width = 372
    Height = 69
    Caption = ' Autorizaci'#243'n de descuento ONP '
    Enabled = False
    TabOrder = 30
    object Label32: TLabel
      Left = 4
      Top = 44
      Width = 33
      Height = 13
      Caption = 'Fecha:'
    end
    object Label31: TLabel
      Left = 4
      Top = 20
      Width = 40
      Height = 13
      Caption = 'N'#250'mero:'
    end
    object Label33: TLabel
      Left = 124
      Top = 20
      Width = 36
      Height = 13
      Caption = 'Oficina:'
    end
    object Label36: TLabel
      Left = 124
      Top = 44
      Width = 39
      Height = 13
      Caption = 'Usuario:'
    end
    object Label37: TLabel
      Left = 332
      Top = 19
      Width = 37
      Height = 13
      Caption = 'Impreso'
    end
    object chkImpreso: TCheckBox
      Left = 343
      Top = 38
      Width = 15
      Height = 15
      Alignment = taLeftJustify
      TabOrder = 0
    end
    object menumonp: TMaskEdit
      Left = 47
      Top = 17
      Width = 74
      Height = 21
      AutoSize = False
      TabOrder = 1
    end
    object meofiautonp: TMaskEdit
      Left = 164
      Top = 17
      Width = 166
      Height = 21
      TabOrder = 2
    end
    object meusuautonp: TMaskEdit
      Left = 164
      Top = 41
      Width = 166
      Height = 21
      TabOrder = 3
    end
    object mefecautonp: TMaskEdit
      Left = 47
      Top = 41
      Width = 74
      Height = 21
      AutoSize = False
      TabOrder = 4
    end
  end
  object btnautonp: TBitBtn
    Left = 457
    Top = 665
    Width = 91
    Height = 28
    Caption = 'Autoriza ONP'
    Enabled = False
    TabOrder = 31
    OnClick = btnautonpClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
      5000555555555555577755555555555550B0555555555555F7F7555555555550
      00B05555555555577757555555555550B3B05555555555F7F557555555555000
      3B0555555555577755755555555500B3B0555555555577555755555555550B3B
      055555FFFF5F7F5575555700050003B05555577775777557555570BBB00B3B05
      555577555775557555550BBBBBB3B05555557F555555575555550BBBBBBB0555
      55557F55FF557F5555550BB003BB075555557F577F5575F5555577B003BBB055
      555575F7755557F5555550BB33BBB0555555575F555557F555555507BBBB0755
      55555575FFFF7755555555570000755555555557777775555555}
    NumGlyphs = 2
  end
  object pnlcelular: TPanel
    Left = 122
    Top = 318
    Width = 109
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 32
    object mecelular: TMaskEdit
      Left = 1
      Top = 1
      Width = 107
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object pnlcorreo: TPanel
    Left = 242
    Top = 318
    Width = 351
    Height = 21
    Color = 13165023
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 33
    object mecorreo: TMaskEdit
      Left = 1
      Top = 1
      Width = 348
      Height = 19
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object pnlCaptcha: TPanel
    Left = 216
    Top = 231
    Width = 201
    Height = 170
    TabOrder = 34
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
    object Label38: TLabel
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
    object Label39: TLabel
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
  object timeralerta: TTimer
    Interval = 500
    OnTimer = timeralertaTimer
    Left = 467
    Top = 190
  end
  object timerobservacion: TTimer
    Enabled = False
    Interval = 500
    OnTimer = timerobservacionTimer
    Left = 617
    Top = 472
  end
end
