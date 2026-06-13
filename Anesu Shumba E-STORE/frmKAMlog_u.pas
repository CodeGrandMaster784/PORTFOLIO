unit frmKAMlog_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, frmKAMadmin_u, frmKAMW_u, Buttons;

type
  TfrmKAMlog = class(TForm)
    img1: TImage;
    pnl1: TPanel;
    lblWELCOME: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    btn1: TButton;
    edt1: TEdit;
    edt2: TEdit;
    btn2: TBitBtn;
    lbl3: TLabel;
    procedure btn1Click(Sender: TObject);
    procedure lbl3Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmKAMlog: TfrmKAMlog;

implementation
uses
 frmKAM_u;

{$R *.dfm}

procedure TfrmKAMlog.btn1Click(Sender: TObject);
var
    profile : TextFile;
    sUsername, sPassword, sdata: string;
    iCount, iCount2, iLength, iLength2 : Integer;
begin

     if edt1.Text = '' then
     begin
      MessageDlg('Please enter your username!', mtError, [mbOK],0) ;
      Exit;
     end;

     if edt2.Text = '' then
     begin
      MessageDlg('Please enter your password!', mtError, [mbOK],0) ;
      Exit;
     end;

 if FileExists('patUtilities\'+ edt1.Text + '.txt') then
    begin
       AssignFile(profile,'patUtilities\'+ edt1.Text + '.txt');
       Reset(profile);

       while not (Eof(profile)) DO
       begin
        Readln(profile,sUsername);
        Readln(profile,sPassword);
        Readln(profile,sdata);
        Readln(profile,sdata);
       end;


      iLength        := Length(sUsername);
      iLength2       := Length(sPassword);

      //processing

      FOR iCount := 1 to iLength do
      begin
        sUsername[iCount] := chr(ord(sUsername[iCount]) -5);
      end;

       FOR iCount2 := 1 to iLength2 do
      begin
        sPassword[iCount2] := chr(ord(sPassword[iCount2])- 5);
      end;



       if (sPassword <> edt2.Text) then
       begin
        MessageDlg(' incorrect password , please enter valid password', mtError, [mbOK],0) ;
        Exit;
       end;




       CloseFile(profile);

       form4.Show;

    end
    else
    MessageDlg('Username does not exist, please enter valid credentials', mtError, [mbOK],0) ;

end;

procedure TfrmKAMlog.btn2Click(Sender: TObject);
begin
    frmWelcome.show;
    self.hide;
end;

procedure TfrmKAMlog.lbl3Click(Sender: TObject);
  var
 sName,sName2,  sAnswer ,snewpassword ,sline, sData,sibanswer,spasswordconfm  : string;
 profile : TextFile;
  iCount, iCount2, iCount3, iCount4, iLength, iLength2, iLength3, iLength4 :Integer;

begin

    repeat
       sName := InputBox('New Password', 'Please enter your UserName', '');
    until sName <> '';


   if FileExists('patUtilities\'+ sName + '.txt') then
    begin
       AssignFile(profile, 'patUtilities\' +sName + '.txt');
       Reset(profile);

       Readln(profile,sData);
       Readln(profile,sData);
       Readln(profile,sline);
       Readln(profile,sAnswer);

      iLength        := Length(sLine);
      iLength2       := Length(sAnswer);

       FOR iCount := 1 to iLength do
      begin
        sline[iCount] := chr(ord(sLine[iCount]) -5);
      end;

       FOR iCount2 := 1 to iLength2 do
      begin
        sAnswer[iCount2] := chr(ord(sAnswer[iCount2])- 5);
      end;


       CloseFile(profile);


    end
   else
   begin
    MessageDlg('Could not find an account under that username, please try again', mtError, [mbOK],0) ;
    Exit;
   end;


     repeat
       sibanswer := InputBox('New Password', sline, '');
     until sibanswer <> '';


     if sAnswer <> sibanswer  then
     begin
     MessageDlg('Please try again', mtError, [mbOK],0) ;
     Exit;
     end;

     repeat
       snewpassword := InputBox('New Password', 'Enter New Password', '');
     until snewpassword <> '';

     repeat
       spasswordconfm := InputBox('Confirm Password', 'Confirm Password' , '');
     until spasswordconfm <> '';

     if snewpassword <> spasswordconfm then
     begin
      MessageDlg('Password do not match please try again', mtError, [mbOK],0) ;
      Exit;
     end;

        iLength        := Length(sline);
        iLength2       := Length(sAnswer);
        iLength3       := Length(sName);
        iLength4       := Length(spasswordconfm);


         FOR iCount := 1 to iLength do
      begin
        sline[iCount] := chr(ord(sLine[iCount]) +5);
      end;

       FOR iCount2 := 1 to iLength2 do
      begin
        sAnswer[iCount2] := chr(ord(sAnswer[iCount2])+ 5);
      end;

      FOR iCount3 := 1 to iLength3 do
      begin
       sName[iCount3] := chr(ord(sName[iCount3]) + 5);
      end;

       FOR iCount3 := 1 to iLength3 do
      begin
       sName2 := sName2 + chr(ord(sName[iCount3]) - 5);
      end;

       FOR iCount4 := 1 to iLength4 do
      begin
        spasswordconfm[iCount4] := chr(ord(sPasswordconfm[iCount4])+ 5);
      end;


       AssignFile (profile,'patUtilities\' + sName2 + '.txt');
       ReWrite    (profile);


      // Write a couple of well known words to this file
         WriteLn(profile, sName);
         WriteLn(profile, spasswordconfm);
         Writeln(profile, sline);
         Writeln(profile, sAnswer);

          closefile(profile);

        MessageDlg('New Password Successful, you can now login with your new credentials',mtInformation, [mbOK], 0);
end;

end.
