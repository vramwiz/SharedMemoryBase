# Delphi Shared Memory Sample

Delphiで **共有メモリ（Memory-Mapped File）** を安全かつシンプルに扱うための  
基礎クラスと、その動作確認用サンプルフォームです。

本プロジェクトは、Windows API  
`CreateFileMapping` / `MapViewOfFile` を Delphi クラスとしてラップし、  
構造体データや文字列リストを複数フォーム／プロセス間で共有する方法を示します。

---

## 🧩 構成

| ファイル名 | 内容 |
|-------------|------|
| **SharedMemoryBase.pas** | 共有メモリの基本クラス群。<br>・`TSharedMemoryBase` : メモリマップ作成と管理<br>・`TSharedMemoryStringList` : 固定長文字列リストを共有する実装 |
| **SharedMemorySampleListForm.pas** | `TSharedMemoryStringList` の動作確認用フォーム。<br>複数起動して同じメモリ領域を共有可能。 |
| **SharedMemorySampleSubForm.pas** | 固定長レコード（文字列＋数値）を共有する子フォームサンプル。<br>構造体配置の崩れがないことを確認できる。 |

---

## 🧠 概要

Windowsの共有メモリ（Memory-Mapped File）は、
異なるプロセス間や複数フォーム間で同じメモリ領域を共有できる仕組みです。

このサンプルでは、以下の2つの利用方法を実装しています：

1. **文字列リスト共有**：`TSharedMemoryStringList` により  
   固定長文字列を配列として共有メモリ上に配置。
2. **固定長レコード共有**：文字列＋数値をまとめた構造体を共有。

どちらも OS レベルで高速・安全に動作し、ファイルを介さない直接共有を行います。

---

## 🧱 クラス概要

### 🟢 `TSharedMemoryBase`
- 名前付き共有メモリを作成／マップ／解放。
- サイズ指定で固定領域を確保。
- `ReadInt`, `WriteInt`, `ReadString`, `WriteString` など基本操作を提供。

### 🟢 `TSharedMemoryStringList`
- 固定長の文字列スロットを共有メモリ上に保持。
- `Add`, `IndexOf`, `Strings[]`, `Count` など `TStringList` 風インターフェイス。
- 複数フォームから同名メモリを開くと内容を共有。

---

## 🧪 動作確認フォーム

### **SharedMemorySampleListForm**
| コンポーネント | 役割 |
|----------------|------|
| Label | 現在の共有行数を表示 |
| Memo | 共有されている文字列を一覧表示／編集 |
| Button（読み込み） | 共有メモリ → Memo に反映 |
| Button（書き込み） | Memo → 共有メモリへ書き戻し |

> 同じフォームを複数開いて操作すると、全ウィンドウで内容が共有されます。

---

### **SharedMemorySampleSubForm**
| コンポーネント | 役割 |
|----------------|------|
| Edit（文字列） | 固定長文字列入力 |
| Edit（数値） | 整数値入力 |
| Button（読み込み／書き込み） | レコードの読み書き |
| Label | 状態表示（メモリサイズ・所有状態など） |

> こちらは構造体レベルの共有を確認するテスト用です。

---

## 💡 利用例

```pascal
uses SharedMemoryBase;

var
  Shared: TSharedMemoryStringList;
begin
  Shared := TSharedMemoryStringList.Create('Local\SampleList', 32, 64);
  Shared.Add('きりたん');
  ShowMessage(Shared[0]);
  Shared.Free;
end;
```

---

## ⚙️ 開発環境

- Delphi 10 以降（32bit / 64bit 両対応）
- Windows 10 / 11

---

## 🧾 ライセンス

MIT License  
Copyright (c) 2025 VRAMWiz

---

## 📎 リンク

GitHub : [https://github.com/vramwiz/Delphi-SharedMemory-Sample](https://github.com/vramwiz/Delphi-SharedMemory-Sample)  
Qiita : [Delphiで共有メモリを扱うサンプル（TSharedMemoryBase / TSharedMemoryStringList）](https://qiita.com/)
