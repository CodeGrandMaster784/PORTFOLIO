program frmKAM_p;

uses
  Forms,
  frmKAM_u in 'frmKAM_u.pas' {frmWelcome},
  frmKAM2_u in 'frmKAM2_u.pas' {GU_menu},
  frmKAMW_u in 'frmKAMW_u.pas' {GU_login},
  frmKAMadmin_u in 'frmKAMadmin_u.pas' {Form4},
  frmKAMlog_u in 'frmKAMlog_u.pas' {frmKAMlog},
  clsUtility_u in 'clsUtility_u.pas',
  clsValidation_u in 'clsValidation_u.pas',
  dmKAM_u in 'dmKAM_u.pas' {dmEcoFriendly: TDataModule},
  frmKAMsignup_u in 'frmKAMsignup_u.pas' {GU_signup};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmWelcome, frmWelcome);
  Application.CreateForm(TGU_menu, GU_menu);
  Application.CreateForm(TGU_login, GU_login);
  Application.CreateForm(TForm4, Form4);
  Application.CreateForm(TfrmKAMlog, frmKAMlog);
  Application.CreateForm(TdmEcoFriendly, dmEcoFriendly);
  Application.CreateForm(TGU_signup, GU_signup);
  Application.Run;
end.
