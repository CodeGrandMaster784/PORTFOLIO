object frmcipher: Tfrmcipher
  Left = 0
  Top = 0
  Caption = 'A.S CIPHERS'
  ClientHeight = 334
  ClientWidth = 485
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object pnl1: TPanel
    Left = 0
    Top = -24
    Width = 505
    Height = 369
    Color = clBtnHighlight
    ParentBackground = False
    TabOrder = 0
    object lblhead: TLabel
      Left = 120
      Top = 40
      Width = 245
      Height = 44
      Caption = 'A.S CIPHERS'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Century Schoolbook'
      Font.Style = []
      ParentFont = False
    end
    object lblfoot: TLabel
      Left = 176
      Top = 82
      Width = 145
      Height = 13
      Caption = 'Most secure encyption service'
    end
    object btnencrypt: TButton
      Left = 160
      Top = 137
      Width = 161
      Height = 33
      Caption = 'ENCRYPT MESSAGE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnencryptClick
    end
    object btndecrypt: TButton
      Left = 160
      Top = 193
      Width = 161
      Height = 33
      Caption = 'DECRYPT MESSAGE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btndecryptClick
    end
    object BitBtn1: TBitBtn
      Left = 400
      Top = 312
      Width = 75
      Height = 25
      DoubleBuffered = True
      Kind = bkClose
      ParentDoubleBuffered = False
      TabOrder = 2
    end
  end
end
