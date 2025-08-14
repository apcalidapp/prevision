object FFecDesCaj: TFFecDesCaj
  Left = 634
  Top = 300
  BorderStyle = bsDialog
  Caption = 'Fecha de desembolso de oficio generado.'
  ClientHeight = 259
  ClientWidth = 552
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
  object btnGrabar: TBitBtn
    Left = 386
    Top = 222
    Width = 79
    Height = 30
    Caption = 'Grabar'
    TabOrder = 1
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
  object btnCerrar: TBitBtn
    Left = 467
    Top = 222
    Width = 79
    Height = 30
    Caption = 'Cerrar'
    TabOrder = 2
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
  object gbprincipal: TGroupBox
    Left = 8
    Top = 8
    Width = 537
    Height = 208
    Caption = ' Registrar fecha de desembolso '
    TabOrder = 0
    object Label1: TLabel
      Left = 36
      Top = 30
      Width = 88
      Height = 13
      Caption = 'N'#250'mero de Oficio :'
    end
    object Label2: TLabel
      Left = 36
      Top = 57
      Width = 104
      Height = 13
      Caption = 'Fecha de generaci'#243'n:'
    end
    object Label3: TLabel
      Left = 36
      Top = 81
      Width = 98
      Height = 13
      Caption = 'Tipo de desembolso:'
    end
    object Label4: TLabel
      Left = 36
      Top = 109
      Width = 34
      Height = 13
      Caption = 'Banco:'
    end
    object gbfecdescaj: TGroupBox
      Left = 36
      Top = 137
      Width = 170
      Height = 47
      Caption = ' Registrar Fecha de desembolso '
      TabOrder = 0
      object dbdtpfecgendes: TwwDBDateTimePicker
        Left = 70
        Top = 18
        Width = 92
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
    end
    object Panel1: TPanel
      Left = 144
      Top = 24
      Width = 124
      Height = 25
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 1
      object menumofi: TMaskEdit
        Left = 1
        Top = 1
        Width = 121
        Height = 21
        TabOrder = 0
      end
    end
    object Panel2: TPanel
      Left = 144
      Top = 50
      Width = 124
      Height = 25
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 2
      object mefecgenofi: TMaskEdit
        Left = 1
        Top = 1
        Width = 121
        Height = 21
        TabOrder = 0
      end
    end
    object Panel3: TPanel
      Left = 144
      Top = 76
      Width = 266
      Height = 25
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 3
      object medestipdes: TMaskEdit
        Left = 1
        Top = 1
        Width = 264
        Height = 21
        TabOrder = 0
      end
    end
    object Panel4: TPanel
      Left = 144
      Top = 102
      Width = 266
      Height = 25
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 4
      object medesban: TMaskEdit
        Left = 1
        Top = 1
        Width = 264
        Height = 21
        TabOrder = 0
      end
    end
    object pnlcuenta: TPanel
      Left = 211
      Top = 155
      Width = 272
      Height = 23
      Enabled = False
      TabOrder = 5
      object edtcuenta: TEdit
        Left = 1
        Top = 1
        Width = 270
        Height = 21
        AutoSize = False
        Enabled = False
        TabOrder = 0
        Text = 'OFICIO YA CUENTA CON FECHA DE DESEMBOLSO.'
      end
    end
  end
end
