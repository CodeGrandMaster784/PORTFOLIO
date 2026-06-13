program frmcipher__p;

uses
  Forms,
  frmcipher_u in 'frmcipher_u.pas' {frmcipher},
  frmencrypt_u in 'frmencrypt_u.pas' {frmencrypt},
  frmdecrypt_u in 'frmdecrypt_u.pas' {frmdecrypt};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfrmcipher, frmcipher);
  Application.CreateForm(Tfrmencrypt, frmencrypt);
  Application.CreateForm(Tfrmdecrypt, frmdecrypt);
  Application.Run;
end.
