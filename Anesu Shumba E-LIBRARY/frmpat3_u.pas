unit frmpat3_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, jpeg, ExtCtrls,dmCD_u, DBCtrls, Grids, DBGrids, Buttons;

type
  TfrmAdminLogin = class(TForm)
    img1: TImage;
    lbl1: TLabel;
    pnl1: TPanel;
    edt1: TEdit;
    edt2: TEdit;
    btn1: TButton;
    lbl3: TLabel;
    lblADMINName: TLabel;
    lblpassword: TLabel;
    btnback: TBitBtn;
    procedure btnbackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdminLogin: TfrmAdminLogin;

implementation

uses frmpat_u;

{$R *.dfm}

procedure TfrmAdminLogin.btnbackClick(Sender: TObject);
begin
   Welcome.show;
   frmAdminLogin.hide;
end;

end.
