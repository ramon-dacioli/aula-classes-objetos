program ClassesObjetos;

uses
  Vcl.Forms,
  uView in 'uView.pas' {fView},
  uPessoa in 'uPessoa.pas';

{$R *.res}

begin

  ReportMemoryLeaksOnShutdown := True;

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfView, fView);
  Application.Run;
end.
