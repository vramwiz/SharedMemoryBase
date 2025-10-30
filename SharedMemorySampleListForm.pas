{
  Unit Name   : SharedMemorySampleListForm
  Author      : VRAMWiz
  Description : 共有メモリ文字列リスト（TSharedMemoryStringList）の動作確認用フォーム

  -------------------------------------------------------------------------------
  概要
  -------------------------------------------------------------------------------
  このユニットは、SharedMemoryBase ユニットで定義された
  TSharedMemoryStringList クラスの動作を確認するためのサンプルフォームです。

  フォームは単体で動作可能であり、複数起動して同名の共有メモリ領域を
  参照することで、メモリ共有が正しく行われているかを確認できます。

  -------------------------------------------------------------------------------
  フォーム構成
  -------------------------------------------------------------------------------
  コンポーネント:
    ・TLabel    : 現在の共有メモリ行数を表示
    ・TMemo     : 共有中の文字列一覧を表示／編集
    ・TButton×2 : 「読み込み」および「書き込み」操作

  動作概要:
    - 「書き込み」ボタンで、メモ上の文字列を共有メモリに反映
    - 「読み込み」ボタンで、共有メモリ内容を再読み込み
    - 複数フォームを同時に開くと、同一データを共有して動作確認が可能

  -------------------------------------------------------------------------------
  特徴
  -------------------------------------------------------------------------------
  ・TSharedMemoryStringList の基本的な読み書き操作を GUI で確認可能。
  ・同一プロセス内の複数フォームでも、共有メモリ内容が同期される。
  ・Delphi 標準コンポーネントのみで構成されており、外部依存なし。

  -------------------------------------------------------------------------------
  典型的な利用手順
  -------------------------------------------------------------------------------
  1. SharedMemoryBase.pas を同一プロジェクトに追加
  2. SharedMemorySampleListForm をフォームとして登録
  3. アプリケーションを複数起動（または複数フォームを生成）
  4. 片方で「書き込み」、もう一方で「読み込み」を行うことで共有確認可能

  -------------------------------------------------------------------------------
  注意事項
  -------------------------------------------------------------------------------
  ・このフォームはサンプル用途のため、エラー処理や排他制御は簡略化されています。
  ・複数スレッドから同時にアクセスする場合は Mutex などで排他制御を行ってください。
  ・共有メモリの内容はアプリ終了時に解放されます。

  -------------------------------------------------------------------------------
  対応環境
  -------------------------------------------------------------------------------
  - Delphi 10 以降
  - Windows 10 / 11
  - 32bit / 64bit 対応

  -------------------------------------------------------------------------------
  License
  -------------------------------------------------------------------------------
  MIT License
  Copyright (c) 2025 VRAMWiz
}
unit SharedMemorySampleListForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,SharedMemoryBase;

type
  TFormSharedMemorySampleList = class(TForm)
    lblStatus: TLabel;
    memStrings: TMemo;
    BtnRead: TButton;
    BtnWrite: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnWriteClick(Sender: TObject);
    procedure BtnReadClick(Sender: TObject);
  private
    { Private 宣言 }
    FSharedList: TSharedMemoryStringList;
    procedure UpdateStatus;
  public
    { Public 宣言 }
  end;

var
  FormSharedMemorySampleList: TFormSharedMemorySampleList;

implementation

{$R *.dfm}

procedure TFormSharedMemorySampleList.FormCreate(Sender: TObject);
begin
  // 共有メモリ作成（固定長 32 行 × 64 文字）
  FSharedList := TSharedMemoryStringList.Create('Local\SampleList', 32, 64);
  lblStatus.Caption := '準備中...';
end;

procedure TFormSharedMemorySampleList.FormDestroy(Sender: TObject);
begin
  FSharedList.Free;
end;

procedure TFormSharedMemorySampleList.UpdateStatus;
begin
  if Assigned(FSharedList) then
    lblStatus.Caption := Format('共有メモリ行数: %d / %d', [FSharedList.Count, FSharedList.MaxLines])
  else
    lblStatus.Caption := '共有メモリ未初期化';
end;

procedure TFormSharedMemorySampleList.BtnReadClick(Sender: TObject);
var
  i: Integer;
begin
  if not Assigned(FSharedList) then Exit;
  memStrings.Clear;
  for i := 0 to FSharedList.Count - 1 do
    memStrings.Lines.Add(FSharedList[i]);
  UpdateStatus;
end;

procedure TFormSharedMemorySampleList.BtnWriteClick(Sender: TObject);
var
  i: Integer;
begin

  // 一度カウントをリセットして書き直す
  FSharedList.Count := 0;
  for i := 0 to memStrings.Lines.Count - 1 do
  begin
    if not FSharedList.Add(memStrings.Lines[i]) then
      Break; // 上限に達したら中断
  end;
  UpdateStatus;
end;

end.
