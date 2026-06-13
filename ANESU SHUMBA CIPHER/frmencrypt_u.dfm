object frmencrypt: Tfrmencrypt
  Left = 0
  Top = 0
  Caption = 'ENCRYPT'
  ClientHeight = 400
  ClientWidth = 444
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object pnlencrypt: TPanel
    Left = 0
    Top = -1
    Width = 633
    Height = 410
    Color = clGray
    ParentBackground = False
    TabOrder = 0
    object lblm1: TLabel
      Left = 32
      Top = 151
      Width = 71
      Height = 13
      Caption = 'Enter Message'
    end
    object btnback2: TButton
      Left = 8
      Top = 17
      Width = 41
      Height = 25
      Caption = 'BACK'
      TabOrder = 0
      OnClick = btnback2Click
    end
    object btne: TButton
      Left = 342
      Top = 231
      Width = 75
      Height = 25
      Caption = 'ENCRYPT'
      TabOrder = 1
      OnClick = btneClick
    end
    object mmohash: TMemo
      Left = 32
      Top = 307
      Width = 185
      Height = 89
      Lines.Strings = (
        '')
      TabOrder = 2
    end
    object edtencrypt: TEdit
      Left = 32
      Top = 170
      Width = 385
      Height = 21
      TabOrder = 3
    end
    object BitBtn1: TBitBtn
      Left = 342
      Top = 262
      Width = 75
      Height = 25
      DoubleBuffered = True
      Kind = bkRetry
      ParentDoubleBuffered = False
      TabOrder = 4
      OnClick = BitBtn1Click
    end
  end
  object pnlhead1: TPanel
    Left = 128
    Top = 29
    Width = 177
    Height = 65
    Caption = 'pnlhead1'
    Color = clMedGray
    ParentBackground = False
    TabOrder = 1
    object Label2: TLabel
      Left = 18
      Top = 5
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
    object edtsc: TEdit
      Left = 54
      Top = 25
      Width = 75
      Height = 21
      TabOrder = 0
    end
  end
end
