unit frmKAM_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, frmKAMlog_u, frmKAMW_u, frmKAMsignup_u;

type
  TfrmWelcome = class(TForm)
    shpAdmin: TShape;
    imgAdmin: TImage;
    lblAdmin: TLabel;
    shpGU: TShape;
    shpSIGNUP: TShape;
    lblGU: TLabel;
    lblSIGNUP: TLabel;
    procedure shpAdminMouseLeave(Sender: TObject);
    procedure shpAdminMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure shpGUMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure shpGUMouseLeave(Sender: TObject);
    procedure shpSIGNUPMouseLeave(Sender: TObject);
    procedure shpSIGNUPMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure shpAdminMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure shpGUMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure shpSIGNUPMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWelcome: TfrmWelcome;

implementation

{$R *.dfm}

procedure TfrmWelcome.shpAdminMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
    frmKAMlog.Show;
    Self.Hide;
end;

procedure TfrmWelcome.shpAdminMouseLeave(Sender: TObject);
begin
     shpAdmin.Brush.Style :=  bsClear;
end;

procedure TfrmWelcome.shpAdminMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
    shpAdmin.Brush.Color :=  clFuchsia;
end;

procedure TfrmWelcome.shpGUMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
    GU_login.show;
    Self.Hide;
end;

procedure TfrmWelcome.shpGUMouseLeave(Sender: TObject);
begin
    shpGU.Brush.Style :=  bsClear;
end;

procedure TfrmWelcome.shpGUMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
   shpGU.Brush.Color :=  clFuchsia;
end;

procedure TfrmWelcome.shpSIGNUPMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
    GU_signup.show;
    Self.Hide;
end;

procedure TfrmWelcome.shpSIGNUPMouseLeave(Sender: TObject);
begin
     shpSIGNUP.Brush.Style :=  bsClear;
end;

procedure TfrmWelcome.shpSIGNUPMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
   shpSIGNUP.Brush.Color :=  clFuchsia;
end;

end.
