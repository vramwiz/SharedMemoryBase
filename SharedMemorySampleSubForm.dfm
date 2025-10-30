object FormSharedMemorySampleSub: TFormSharedMemorySampleSub
  Left = 0
  Top = 0
  Caption = 'FormSharedMemorySampleSub'
  ClientHeight = 172
  ClientWidth = 228
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object LabelInfo: TLabel
    Left = 16
    Top = 16
    Width = 26
    Height = 15
    Caption = #32080#26524
  end
  object Label2: TLabel
    Left = 8
    Top = 51
    Width = 39
    Height = 15
    Caption = #25991#23383#21015
  end
  object Label3: TLabel
    Left = 8
    Top = 91
    Width = 26
    Height = 15
    Caption = #25968#20516
  end
  object EditName: TEdit
    Left = 64
    Top = 48
    Width = 145
    Height = 23
    TabOrder = 0
  end
  object EditValue: TEdit
    Left = 64
    Top = 88
    Width = 64
    Height = 23
    TabOrder = 1
  end
  object BtnRead: TButton
    Left = 8
    Top = 128
    Width = 57
    Height = 25
    Caption = #35501#12415#36796#12415
    TabOrder = 2
    OnClick = BtnReadClick
  end
  object BtnWrite: TButton
    Left = 152
    Top = 128
    Width = 57
    Height = 25
    Caption = #26360#12365#36796#12415
    TabOrder = 3
    OnClick = BtnWriteClick
  end
end
