{
  Unit Name   : SharedMemorySampleSubForm
  Author      : VRAMWiz
  Description : 固定長レコード（文字列＋数値）を共有メモリで管理するサンプル子フォーム

  -------------------------------------------------------------------------------
  概要
  -------------------------------------------------------------------------------
  本ユニットは、SharedMemoryBase の基礎クラスを利用し、
  「固定長の文字列フィールド」と「整数フィールド」をひとつのレコードとして
  共有メモリ上に配置・共有する手順を検証するための子フォームです。
  先頭に固定長の WideChar 配列（例：32 文字）を置き、その直後に Integer を配置する
  固定バイトレイアウトにより、メモリ配置の崩れが無いことを確認できます。

  -------------------------------------------------------------------------------
  フォーム構成
  -------------------------------------------------------------------------------
  コンポーネント:
    ・TEdit   : 文字列入力用（固定長にクリップされます）
    ・TEdit   : 数値入力用
    ・TButton : 書き込み（Edit の内容を共有メモリのレコードへ反映）
    ・TButton : 読み込み（共有メモリのレコードから Edit へ反映）
    ・TLabel  : 所有状態（IsOwner）や確保サイズなどの状態表示

  -------------------------------------------------------------------------------
  動作概要
  -------------------------------------------------------------------------------
  1) フォーム生成時に、固定サイズ（SizeOf(Record)）で共有メモリを作成／接続
  2) 「書き込み」：文字列は固定長バッファへ終端付きでコピー、数値は Integer として格納
  3) 「読み込み」：固定長文字列を復元し、数値と共に UI へ反映
  4) 同名マップを持つ複数フォーム間で内容が共有され、相互に読み書き可能

  -------------------------------------------------------------------------------
  特徴
  -------------------------------------------------------------------------------
  ・可変長を排した固定長レコードにより、プロセス／フォーム間で安全な共有が可能
  ・メモリサイズはレコードの SizeOf から厳密に算出され、越境アクセスを防止
  ・シンプルな API（Get/Set のプロパティ経由）でフィールドにアクセス

  -------------------------------------------------------------------------------
  典型的な利用手順
  -------------------------------------------------------------------------------
  - 親フォームから本フォームを複数生成（同じ共有メモリ名を使用）
  - 片方で文字列／数値を書き込み、もう片方で読み込みを実行して同期を確認

  -------------------------------------------------------------------------------
  注意事項
  -------------------------------------------------------------------------------
  ・固定長文字列のため、入力が最大長を超える場合は自動的にクリップされます
  ・本サンプルは排他制御（Mutex 等）を省略しています。多重書き込みが発生する
    運用では適切なロック機構を併用してください
  ・共有メモリの寿命は作成～解放（Free）に一致し、アプリ終了で自動的に解放されます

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

unit SharedMemorySampleSubForm;

interface

uses
  Windows, SysUtils, Classes, Forms, Controls, StdCtrls,
  SharedMemoryBase;

type
  {----------------------------------------------}
  { レコード構造：固定長文字列＋数値             }
  {----------------------------------------------}
  TDrawSharedData = packed record
    Name: array[0..31] of WideChar; // 固定長文字列（32文字）
    Value: Integer;                  // 数値データ
  end;
  PDrawSharedData = ^TDrawSharedData;

  {----------------------------------------------}
  { 継承クラス：描画関連共有メモリ管理           }
  {----------------------------------------------}
  TSharedMemoryDraw = class(TSharedMemoryBase)
  private
    function GetData: PDrawSharedData;
    function GetName: string;
    procedure SetName(const AName: string);
    function GetValue: Integer;
    procedure SetValue(AValue: Integer);
  public
    { 共有データ構造そのもの（直接アクセス用） }
    property Data: PDrawSharedData read GetData;

    { 高レベルプロパティ（ゲッター／セッター経由） }
    property NameText: string read GetName write SetName;
    property ValueNum: Integer read GetValue write SetValue;
  end;

type
  TFormSharedMemorySampleSub = class(TForm)
    EditName: TEdit;
    EditValue: TEdit;
    BtnRead: TButton;
    BtnWrite: TButton;
    LabelInfo: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnWriteClick(Sender: TObject);
    procedure BtnReadClick(Sender: TObject);
  private
    { Private 宣言 }
    FShared: TSharedMemoryDraw;
  public
    { Public 宣言 }
  end;

var
  FormSharedMemorySampleSub: TFormSharedMemorySampleSub;

implementation

{$R *.dfm}

procedure TFormSharedMemorySampleSub.FormCreate(Sender: TObject);
begin
  FShared := TSharedMemoryDraw.Create('Local\DrawMemory', SizeOf(TDrawSharedData));
  LabelInfo.Caption := Format('Owner=%s  Size=%d bytes', [BoolToStr(FShared.IsOwner, True), FShared.Size]);
end;

procedure TFormSharedMemorySampleSub.FormDestroy(Sender: TObject);
begin
  FShared.Free;
end;

procedure TFormSharedMemorySampleSub.BtnReadClick(Sender: TObject);
begin
  EditName.Text := FShared.GetName;
  EditValue.Text := IntToStr(FShared.GetValue);
  LabelInfo.Caption := '読み込み完了';
end;

procedure TFormSharedMemorySampleSub.BtnWriteClick(Sender: TObject);
begin
  FShared.SetName(EditName.Text);
  FShared.SetValue(StrToIntDef(EditValue.Text, 0));
  LabelInfo.Caption := '書き込み完了';
end;

{ TSharedMemoryDraw }

function TSharedMemoryDraw.GetData: PDrawSharedData;
begin
  Result := PDrawSharedData(View);
end;

function TSharedMemoryDraw.GetName: string;
begin
  if (Data <> nil) then
    Result := ReadString(@Data^.Name[0], Length(Data^.Name))
  else
    Result := '';
end;

procedure TSharedMemoryDraw.SetName(const AName: string);
begin
  if (Data <> nil) then
    WriteString(@Data^.Name[0], Length(Data^.Name), AName);
end;

function TSharedMemoryDraw.GetValue: Integer;
begin
  if (Data <> nil) then
    Result := ReadInt(@Data^.Value)
  else
    Result := 0;
end;

procedure TSharedMemoryDraw.SetValue(AValue: Integer);
begin
  if (Data <> nil) then
    WriteInt(@Data^.Value, AValue);
end;
end.
