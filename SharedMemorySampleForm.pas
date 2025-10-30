unit SharedMemorySampleForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TFormSharedMemorySample = class(TForm)
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private êÈåæ }
  public
    { Public êÈåæ }
  end;

var
  FormSharedMemorySample: TFormSharedMemorySample;

implementation

uses SharedMemorySampleSubForm,SharedMemorySampleListForm;

{$R *.dfm}

procedure TFormSharedMemorySample.Button1Click(Sender: TObject);
var
  df : TFormSharedMemorySampleSub;
begin
  df := TFormSharedMemorySampleSub.Create(Self);
  df.Show;
end;

procedure TFormSharedMemorySample.Button2Click(Sender: TObject);
var
  df : TFormSharedMemorySampleList;
begin
  df := TFormSharedMemorySampleList.Create(Self);
  df.Show;
end;

end.
