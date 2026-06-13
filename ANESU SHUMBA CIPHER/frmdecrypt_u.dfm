object frmdecrypt: Tfrmdecrypt
  Left = 0
  Top = 0
  Caption = 'DECRYPT'
  ClientHeight = 407
  ClientWidth = 447
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object pnlface: TPanel
    Left = 0
    Top = 0
    Width = 449
    Height = 409
    Color = clGray
    ParentBackground = False
    TabOrder = 0
    object lblm2: TLabel
      Left = 40
      Top = 152
      Width = 80
      Height = 13
      Caption = 'Enter Encryption'
    end
    object btnback1: TButton
      Left = 16
      Top = 8
      Width = 41
      Height = 25
      Caption = 'BACK'
      TabOrder = 0
      OnClick = btnback1Click
    end
    object btndecrypt: TButton
      Left = 342
      Top = 232
      Width = 75
      Height = 25
      Caption = 'DECRYPT'
      TabOrder = 1
      OnClick = btndecryptClick
    end
    object edtdecrypt: TEdit
      Left = 40
      Top = 171
      Width = 377
      Height = 21
      TabOrder = 2
    end
    object mmodisplay: TMemo
      Left = 40
      Top = 304
      Width = 185
      Height = 89
      Lines.Strings = (
        '')
      TabOrder = 3
    end
    object BitBtn1: TBitBtn
      Left = 342
      Top = 263
      Width = 75
      Height = 25
      DoubleBuffered = True
      Kind = bkRetry
      ParentDoubleBuffered = False
      TabOrder = 4
      OnClick = BitBtn1Click
    end
  end
  object pnlhead2: TPanel
    Left = 128
    Top = 24
    Width = 185
    Height = 65
    Caption = 'pnlhead2'
    Color = clMedGray
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 24
      Top = 7
      Width = 145
      Height = 14
      Caption = 'ENTER PERSONAL DIGIT'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtsc2: TEdit
      Left = 64
      Top = 27
      Width = 65
      Height = 21
      TabOrder = 0
    end
  end
end
