unit frmpat2_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg,  frmpat3_u, Buttons, Menus, ComCtrls;

type
  Tfrmpatientsignup = class(TForm)
    img1: TImage;
    pnl1: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    pnl2: TPanel;
    btn1: TBitBtn;
    edtName: TEdit;
    btnSeconName: TButton;
    edtSecondName: TEdit;
    edtPassword: TEdit;
    edtPassword2: TEdit;
    lblName: TLabel;
    lblSurname: TLabel;
    lblGender: TLabel;
    cbbgender: TComboBox;
    lblpssword: TLabel;
    lblconpsswd: TLabel;
    Label1: TLabel;
    cbb1: TComboBox;
    dtp1: TDateTimePicker;
    lbl3: TLabel;
    procedure btn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmpatientsignup: Tfrmpatientsignup;

implementation

uses frmpat_u, frmpat4_u;

{$R *.dfm}

procedure Tfrmpatientsignup.btn1Click(Sender: TObject);
begin
   frmpatientlogin.show;
   frmpatientsignup.hide;

end;

end.
