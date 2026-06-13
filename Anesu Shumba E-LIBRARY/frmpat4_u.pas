unit frmpat4_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls, StdCtrls,frmpat2_u, Buttons;

type
  Tfrmpatientlogin = class(TForm)
    img1: TImage;
    lbl1: TLabel;
    pnl2: TPanel;
    lbl2: TLabel;
    lblpassword: TLabel;
    edt1: TEdit;
    edt2: TEdit;
    btn1: TButton;
    lbl3: TLabel;
    lblsignup: TLabel;
    btn2: TBitBtn;
    procedure btn2Click(Sender: TObject);
    procedure lblsignupClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmpatientlogin: Tfrmpatientlogin;

implementation

uses frmpat_u;

{$R *.dfm}

procedure Tfrmpatientlogin.btn2Click(Sender: TObject);
begin
   welcome.show;
   frmpatientlogin.hide;
end;

procedure Tfrmpatientlogin.lblsignupClick(Sender: TObject);
begin
     frmpatientsignup.show ;
     frmpatientlogin.hide;
end;

end.
