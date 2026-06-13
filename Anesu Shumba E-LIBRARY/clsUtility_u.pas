unit clsUtility_u;

interface

  uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, Buttons, Menus, ComCtrls, dmCD_u, pngimage;

  type
  TUtility = class(TObject)

  private
    { Private declarations }
     arrAlphabet : array[1..95] of Char;
     arrdecrypt  : array[1..95] of char;
   fIDno      : string;
   fyear      : string;
   fmonth     : string;
   fday       : string;
   ftemp      : string;
   fDOB       : string;
   fStrong    : string;
   fGenderdgt : string;
   fText      : string;
   fname      : string;
   fpassword  : string;

  public
    { Public declarations }
    procedure  LoginU(username, password: string);
    function   GetDOB(sIDno: string): string;
    function   GetGender(sIDno : string) : string;
    function   Encrypt(Text : string ) : string;

end;

implementation
  uses  frmpatlogin_u, frmdecrypt_u;
{ TUtility }

function TUtility.Encrypt(Text: string): string;
var
  sLine, sTextenc : string;
  icount, i ,K: Integer;
  Myfile, Myfile2 : TextFile;
  bfound : Boolean;
begin
      fText := Text;
      Result := '';

          FOR iCount := 1 to Length(fText) do
          begin
             fText[iCount] := chr(ord(fText[iCount])  + 10);
          end;



         if (FileExists('PRGRM_Resources\PRGRMtxtfls\salphabet.txt')= false) then
            begin
             ShowMessage('File No Found');
              Exit;
            end;

          AssignFile(myFile,'PRGRM_Resources\PRGRMtxtfls\salphabet.txt');
          Reset(myFile);
             while (not Eof(myFile)) do
             begin
                   for i := 1 to 95 do
              begin
                Readln(myFile,sline);
                arrAlphabet[i]:= sline[1];

              end;
             end;

     CloseFile(myFile);

      if (FileExists('PRGRM_Resources\PRGRMtxtfls\sdecrypt.txt')= false) then
            begin
             ShowMessage('File Not Found');
              Exit;
            end;

          AssignFile(myFile2,'PRGRM_Resources\PRGRMtxtfls\sdecrypt.txt');
          Reset(myFile2);
           while (not Eof(myFile2)) do
      begin
      for i := 1 to 95  do
           begin
            Readln(myFile2,sline);
            arrdecrypt[i]:= sline[1];

           end;
      end;

     CloseFile(myFile2);

     for i := 1 to Length(fText) do
              begin
                bFound := False;
                K := 1;

                while ((bFound = false) AND (K <= 95)) do
                      begin
                       if  fText[i]  <>  (arrAlphabet[k])  then
                          begin
                            Inc(k);
                          end
                       else

                          begin
                             bFound := True;
                          end;
                      end;

                      if bFound = True then
                         begin
                         result := result + arrdecrypt[k]  ;
                         end
                         else
                         begin
                          result := Result + fText[i];
                         end
              end;

end;

function TUtility.GetDOB(sIDno: string): string;
begin
      fYear := Copy(sIDno,1,2);
      fMonth:= Copy(sIDno,3,2);
      fDay  := Copy(sIDno,5,2);
      ftemp := DateToStr(Date);

      if StrToInt(fYear) < StrToInt(Copy(ftemp,3,2)) then
       begin
         Result := '20' + fYear + '/' + fMonth + '/' + fDay;
       end
      else
         Result := '19' + fYear + '/' + fMonth + '/' + fDay;


end;

function TUtility.GetGender(sIDno: string): string;
 var
 Female : set of 0..4;
 Male   : set of 5..9;
begin

     Female := [0..4];
     Male   := [5..9];

    fGenderdgt := Copy(sIDno,7,1);

    if StrToInt(fGenderdgt) in (Female) then
    Result := 'F'
    else
    if StrToInt(fGenderdgt) in (Male)  then
    Result  := 'M';


end;

procedure TUtility.LoginU(username, password: string);
 var
 sgender, sSurname, sgen : string;
begin
     fname := username;
     fpassword := password;


    with dmLibrary do
    begin
      qryStudents.Close;
      qryStudents.SQL.Clear;
      qryStudents.SQL.Add('SELECT * FROM tblStudents WHERE Fname = "' + fname + '"');
      qryStudents.SQL.Add(' and Password = "' + fpassword + '"' );//
      qryStudents.Open;

       if qryStudents.FieldByName('password').AsString = '' then
       begin
         if (MessageDlg('Name or password is incorrect, please enter valid credentials', mtError, [mbOK],0) = mrOk) then
         begin
          SLogin.Show;
          Exit;
         end;
       end

        else

         sSurname :=  qryStudents.FieldByName('Sname').AsString;
         sgender  :=  qryStudents.FieldByName('sGender').AsString;


         if sgender = ('M') then
         begin
           sgen:= ('Mr')
         end
         else
          sgen := ('Miss');

         decrypt.Caption := ('Welcome back ' + sgen +' '+ sSurname );
         slogin.edt1.Clear;
         slogin.edt2.Clear;
         decrypt.Show;
         slogin.Hide;



     end;
end;


end.
