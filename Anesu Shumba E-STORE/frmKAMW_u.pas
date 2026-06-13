unit frmKAMW_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, jpeg, ExtCtrls, clsUtility_u, Grids, DBGrids, Buttons;

type
  TGU_login = class(TForm)
    img1: TImage;
    pnl1: TPanel;
    lblWELCOME: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    btn1: TButton;
    edt1: TEdit;
    edt2: TEdit;
    dbgrd1: TDBGrid;
    btn2: TBitBtn;
    procedure btnadminClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn2Click(Sender: TObject);
  private
    { Private declarations }

      arrAlphabet : array[1..95] of Char;
      arrdecrypt  : array[1..95] of char;
      objUtility  : TUtility;

  public
    { Public declarations }
    sUser : string;
    iUserID : Integer;

  end;

var
  GU_login: TGU_login;

implementation

uses frmKAMlog_u, frmKAM_u;

{$R *.dfm}

procedure TGU_login.btn1Click(Sender: TObject);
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
    sUser:= sName;
    sPasswordenc  := objUtility.Encrypt(sPassword);
    objUtility.LoginU(sName, sPasswordenc);



end;

procedure TGU_login.btn2Click(Sender: TObject);
begin
   frmWelcome.show;
   self.hide;
end;

procedure TGU_login.btnadminClick(Sender: TObject);
begin
frmKAMLog.Show;

end;

procedure TGU_login.FormCreate(Sender: TObject);
begin

    dbgrd1.Visible:=True;
    objUtility := TUtility.Create;
end;

end.
