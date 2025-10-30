object FormSharedMemorySampleList: TFormSharedMemorySampleList
  Left = 0
  Top = 0
  Caption = 'FormSharedMemorySampleList'
  ClientHeight = 202
  ClientWidth = 233
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object lblStatus: TLabel
    Left = 24
    Top = 24
    Width = 45
    Height = 15
    Caption = 'lblStatus'
  end
  object memStrings: TMemo
    Left = 24
    Top = 56
    Width = 185
    Height = 89
    TabOrder = 0
  end
  object BtnRead: TButton
    Left = 24
    Top = 160
    Width = 57
    Height = 25
    Caption = #35501#12415#36796#12415
    TabOrder = 1
    OnClick = BtnReadClick
  end
  object BtnWrite: TButton
    Left = 152
    Top = 160
    Width = 57
    Height = 25
    Caption = #26360#12365#36796#12415
    TabOrder = 2
    OnClick = BtnWriteClick
  end
end
