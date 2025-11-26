program MatrixNex;

uses
  Vcl.Forms,
  ObispoForm in 'ObispoForm.pas' {Form1},
  ObispoMatrix in 'ObispoMatrix.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
