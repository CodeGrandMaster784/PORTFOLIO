unit clsValidation_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,clsUtility_u,
  Dialogs, StdCtrls, ExtCtrls, jpeg, Buttons, Menus, ComCtrls, dmKAM_u, pngimage;

type

TValidation = class(TObject)

  private
    { Private declarations }
    fPassword : string;


  public
    { Public declarations }


    procedure  CheckPassword(password: string);
    function   Password(password: string) : Boolean;

end;
implementation

{ TValidation }


{ TValidation }

procedure TValidation.CheckPassword(password: string);
 var
   charFound, charNOTFound : Boolean;
   i : Integer;
begin
        fPassword := password;

          if Length(fPassword) < 6 then
      begin

       MessageDlg('Your Password must consist of atleast 6 characters', mtError, [mbOK],0);
       exit;

      end;


        charNotFound := false;
        charFound := False;



      for i := 1 to Length(fPassword) do
      begin
        if not (fPassword[i] in ['A'..'Z']) then
        begin
        charNOTFound := True;
        end
        else
        begin
        charFound := True;
        end;
        end;

          if (charNotFound = True) and (charfound = false) then
         begin
           MessageDlg('Your password must have atleast one uppercase character', mtError, [mbOK],0);
           Exit ;
         end ;



        charNotFound := false;
        charFound := False ;

        for i := 1 to Length(fPassword) do
      begin
        if not (fPassword[i] in ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']) then
        begin
        charNotFound := True;
        end
        else
        begin
         charFound  := True;
        end;
        end;

        if (charNotFound = True) and (charfound = false) then
         begin
           MessageDlg('Your password must have atleast one digit', mtError, [mbOK],0);
           Exit ;
         end ;


         charNotFound := false;
        charFound := False ;

         for i := 1 to Length(fPassword) do
      begin
         if not (fPassword[i] in ['a'..'b']) then
        begin
         charNotFound := True;
        end
        else
        begin
          charFound := True;
        end;
        end;

         if (charNotFound = True) and (charfound = false) then
        begin
        MessageDlg('Your password must have atleast one lowercase character', mtError, [mbOK],0);
         Exit ;
        end;

        charNotFound := false;
        charFound := False ;

        for i := 1 to Length(fPassword) do
      begin
        if not (fPassword[i] in ['!', '#', '&', '*', '@', '%']) then
        begin
          charNotFound := True;
        end
        else
        begin
         charFound := True;
        end;
        end;

        if (charNotFound = True) and (charfound = false) then
        begin
          MessageDlg('At least 1 character in the password must be one of the following letters: !,#,%,&,*,@', mtError, [mbOK],0);
         Exit;
        end;
end;

function TValidation.Password(password: string): Boolean;
var
   charFound, charNOTFound : Boolean;
   i : Integer;
begin
        fPassword := password;

          if Length(fPassword) < 6 then
      begin

       MessageDlg('Your Password must consist of atleast 6 characters', mtError, [mbOK],0);
       exit;

      end;


        charNotFound := false;
        charFound := False;



      for i := 1 to Length(fPassword) do
      begin
        if not (fPassword[i] in ['A'..'Z']) then
        begin
        charNOTFound := True;
        end
        else
        begin
        charFound := True;
        end;
        end;

          if (charNotFound = True) and (charfound = false) then
         begin
           MessageDlg('Your password must have atleast one uppercase character', mtError, [mbOK],0);
           Exit ;
         end ;



        charNotFound := false;
        charFound := False ;

        for i := 1 to Length(fPassword) do
      begin
        if not (fPassword[i] in ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']) then
        begin
        charNotFound := True;
        end
        else
        begin
         charFound  := True;
        end;
        end;

        if (charNotFound = True) and (charfound = false) then
         begin
           MessageDlg('Your password must have atleast one digit', mtError, [mbOK],0);
           Exit ;
         end ;


         charNotFound := false;
         charFound := False ;

         for i := 1 to Length(fPassword) do
      begin
         if not (fPassword[i] in ['a'..'b']) then
        begin
         charNotFound := True;
        end
        else
        begin
          charFound := True;

        end;
        end;

         if (charNotFound = True) and (charfound = false) then
        begin
        MessageDlg('Your password must have atleast one lowercase character', mtError, [mbOK],0);
         Exit ;
        end;

        charNotFound := false;
        charFound := False ;

        for i := 1 to Length(fPassword) do
      begin
        if not (fPassword[i] in ['!', '#', '&', '*', '@', '%','/','\','(',')','.']) then
        begin
          charNotFound := True;
        end
        else
        begin
         charFound := True;
        end;
        end;

        if (charNotFound = True) and (charfound = false) then
        begin
          MessageDlg('At least 1 character in the password must be one of the following letters: !,#,%,&,*,@', mtError, [mbOK],0);
         Exit;
        end;

        Result := True;
end;

end.
