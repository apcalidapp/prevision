object Finsertaregistro: TFinsertaregistro
  Left = 324
  Top = 265
  BorderStyle = bsDialog
  Caption = 'Insertar beneficiario al lote'
  ClientHeight = 358
  ClientWidth = 726
  Color = 13165023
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
  object dbgdetallelote: TwwDBGrid
    Left = 5
    Top = 69
    Width = 711
    Height = 249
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
    OnDblClick = dbgdetalleloteDblClick
  end
  object btncerrar: TBitBtn
    Left = 638
    Top = 323
    Width = 75
    Height = 30
    Caption = 'btncerrar'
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
  object rgbuscar: TRadioGroup
    Left = 2
    Top = 2
    Width = 156
    Height = 61
    Caption = ' Buscando registro '
    Items.Strings = (
      'Por Apellido y nombre(s)'
      'Por DNI'
      'Por N'#250'mero de liquidaci'#243'n')
    TabOrder = 2
    OnClick = rgbuscarClick
  end
  object gbbusca: TGroupBox
    Left = 162
    Top = 2
    Width = 79
    Height = 61
    TabOrder = 3
    object edtbuscar: TEdit
      Left = 5
      Top = 23
      Width = 60
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
      OnExit = edtbuscarExit
    end
  end
  object pnlinserta: TPanel
    Left = 174
    Top = 88
    Width = 407
    Height = 197
    BorderStyle = bsSingle
    Color = clTeal
    TabOrder = 4
    object gbregistro: TGroupBox
      Left = 5
      Top = 5
      Width = 393
      Height = 184
      Caption = ' Insertar registro al lote '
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
      object btninserta: TBitBtn
        Left = 167
        Top = 149
        Width = 139
        Height = 30
        Caption = 'Insertar registro al lote'
        TabOrder = 5
        OnClick = btninsertaClick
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
      end
      object bntncerrar: TBitBtn
        Left = 311
        Top = 149
        Width = 75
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
end
