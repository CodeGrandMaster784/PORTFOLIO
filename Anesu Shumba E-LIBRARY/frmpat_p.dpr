program frmpat_p;

uses
  Forms,
  frmwelcomepage_u in 'frmwelcomepage_u.pas' {Welcome},
  frmpatsignup_u in 'frmpatsignup_u.pas' {frmpatsignup},
  frmadminlogin_u in 'frmadminlogin_u.pas' {frmAdminLogin},
  dmCD_u in 'dmCD_u.pas' {dmLibrary: TDataModule},
  frmpatlogin_u in 'frmpatlogin_u.pas' {SLogin},
  frmdecrypt_u in 'frmdecrypt_u.pas' {decrypt},
  frmadminmenu_u in 'frmadminmenu_u.pas' {adminmenu},
  clsValidation_u in 'clsValidation_u.pas',
  clsUtility_u in 'clsUtility_u.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TWelcome, Welcome);
  Application.CreateForm(Tfrmpatsignup, frmpatsignup);
  Application.CreateForm(TfrmAdminLogin, frmAdminLogin);
  Application.CreateForm(TdmLibrary, dmLibrary);
  Application.CreateForm(TSLogin, SLogin);
  Application.CreateForm(Tdecrypt, decrypt);
  Application.CreateForm(Tadminmenu, adminmenu);
  Application.Run;
end.
