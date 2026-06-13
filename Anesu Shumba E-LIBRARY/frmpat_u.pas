unit frmpat_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, frmpat2_u, frmpat3_u, frmpat4_u,frmdoclogin_u, pngimage, GIFImg;

type
  TWelcome = class(TForm)
    img1: TImage;
    btnadmin: TButton;
    lbl2: TLabel;
    shp4: TShape;
    img2: TImage;
    pnlbuttongroup: TPanel;
    btnsoctor: TButton;
    btnpatient: TButton;
    procedure btnadminClick(Sender: TObject);
    procedure btnpatientClick(Sender: TObject);
    procedure btnsoctorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Welcome: TWelcome;

implementation

uses frmencrypt_u;

{$R *.dfm}

procedure TWelcome.btnadminClick(Sender: TObject);
begin
     frmAdminLogin.Show;
     Welcome.Hide;
end;

procedure TWelcome.btnpatientClick(Sender: TObject);
begin
  frmpatientlogin.ShowModal;
  //Welcome.Hide;

end;

procedure TWelcome.btnsoctorClick(Sender: TObject);
begin
      frmencrypt.Show;
       Self.hide ;
end;

end.
