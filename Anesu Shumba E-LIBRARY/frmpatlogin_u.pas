unit frmpatlogin_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  clsUtility_u, Dialogs, jpeg, ExtCtrls, StdCtrls,frmpatsignup_u, dmCD_u, Buttons, Grids,
  DBGrids, DB, ADODB, DBCtrls, pngimage;

type
  TSLogin = class(TForm)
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
    dbgrd1: TDBGrid;
    procedure btn2Click(Sender: TObject);
    procedure lblsignupClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

      arrAlphabet : array[1..95] of Char;
      arrdecrypt  : array[1..95] of char;
      objUtility  : TUtility;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SLogin: TSLogin;

implementation

uses frmwelcomepage_u, frmdecrypt_u;

{$R *.dfm}

procedure TSLogin.btn1Click(Sender: TObject);
 var
  sName, sPassword, sSurname, sgender, sgen, sline,sPasswordenc: string;

begin


   if edt1.text = ''  then
    begin
    (MessageDlg('Please enter a valid Name', mtInformation, [mbOK],0)) ;
    Exit;
    end;

    if edt2.text = '' then
    begin
    (MessageDlg('Please enter a valid Password', mtInformation, [mbOK],0)) ;
    Exit;
    end;



    sPassword:= edt2.Text;
    sName := edt1.Text;
    sPasswordenc  := objUtility.Encrypt(sPassword);
    objUtility.LoginU(sName, sPasswordenc);



end;

procedure TSLogin.btn2Click(Sender: TObject);
begin
   Welcome.show;
   SLogin.hide;
end;

procedure TSLogin.FormCreate(Sender: TObject);
begin
    dbgrd1.Visible:=true;
    objUtility := TUtility.Create;
end;

procedure TSLogin.lblsignupClick(Sender: TObject);
begin
     frmpatsignup.show ;
     SLogin.hide;
end;


end.
