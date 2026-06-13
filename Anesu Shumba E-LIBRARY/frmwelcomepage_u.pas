unit frmwelcomepage_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, clsUtility_u,
  Dialogs, StdCtrls, ExtCtrls, jpeg, frmadminlogin_u, frmpatsignup_u, pngimage, GIFImg;

type
  TWelcome = class(TForm)
    img1: TImage;
    btnadmin: TButton;
    lbl2: TLabel;
    shp4: TShape;
    pnlbuttongroup: TPanel;
    btnpatient: TButton;
    procedure btnadminClick(Sender: TObject);
    procedure btnpatientClick(Sender: TObject);

   // procedure btnsoctorClick(Sender: TObject);
  private
    { Private declarations }
     objUtility : TUtility;
  public
    { Public declarations }
  end;

var
  Welcome: TWelcome;

implementation

uses frmpatlogin_u;



{$R *.dfm}



procedure TWelcome.btnadminClick(Sender: TObject);
begin
 frmAdminLogin.Show;
 Welcome.Hide;
end;

procedure TWelcome.btnpatientClick(Sender: TObject);
begin
  SLogin.Show;
  Welcome.Hide;

end;



end.
