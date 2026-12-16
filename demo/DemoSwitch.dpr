program DemoSwitch;

uses
  Vcl.Forms,
  UFormDemo in 'UFormDemo.pas' {FormDemo};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiSwitch4D - IntentUI Switch Demo';
  Application.CreateForm(TFormDemo, FormDemo);
  Application.Run;
end.
