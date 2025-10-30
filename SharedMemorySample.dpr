program SharedMemorySample;

uses
  Vcl.Forms,
  SharedMemorySampleForm in 'SharedMemorySampleForm.pas' {FormSharedMemorySample},
  SharedMemorySampleSubForm in 'SharedMemorySampleSubForm.pas' {FormSharedMemorySampleSub},
  SharedMemoryBase in 'SharedMemoryBase.pas',
  SharedMemorySampleListForm in 'SharedMemorySampleListForm.pas' {FormSharedMemorySampleList};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormSharedMemorySample, FormSharedMemorySample);
  Application.CreateForm(TFormSharedMemorySampleSub, FormSharedMemorySampleSub);
  Application.CreateForm(TFormSharedMemorySampleList, FormSharedMemorySampleList);
  Application.Run;
end.
