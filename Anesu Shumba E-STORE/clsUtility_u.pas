unit clsUtility_u;

interface

  uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, Buttons, Menus, ComCtrls, dmKAM_u, pngimage;

  type
  TUtility = class(TObject)

  private
    { Private declarations }
     arrAlphabet : array[1..95] of Char;
     arrdecrypt  : array[1..95] of char;


   fText      : string;
   fname      : string;
   fpassword  : string;


  public
    { Public declarations }
    idNum: Integer;
    procedure  LoginU(username, password: string);
    function   Encrypt(Text : string ) : string;
    procedure  LoadBikes(sBkeName : string);
    procedure  LoadVehicles(sModel : string);
    procedure  CreateAndSaveReceipt(const FileName, Content: string);
    procedure  Receiptno(snumber : string);
    procedure  UpdateCurrencyField(const UserID: string; const AmountToAdd: Currency);
    function   Decrypt(Text: string): string;
    

end;
implementation
  uses  frmKAMW_u, frmKAMadmin_u, frmKAM2_u;
{ TUtility }

procedure TUtility.CreateAndSaveReceipt(const FileName, Content: string);
var
  StreamWriter: TStreamWriter;
begin
  try
    // Create the text file(receipt) and write data to it
    StreamWriter := TStreamWriter.Create(FileName);
    try
      StreamWriter.Write(Content);
    finally
      StreamWriter.Free; // Remember to free the StreamWriter object
    end;
    ShowMessage('THANK YOU FOR SHOPPING WITH YOHHHHHH.');
  except
    on E: Exception do
      ShowMessage('An error occurred: ' + E.Message);
  end;
end;

function TUtility.Decrypt(Text: string): string;
var
  sLine, sTextenc : string;
  icount, i ,K    : Integer;
  Myfile, Myfile2 : TextFile;
  bfound          : Boolean;
begin
      fText := Text;
      Result := '';

          FOR iCount := 1 to Length(fText) do
          begin
             fText[iCount] := chr(ord(fText[iCount])  - 10);
          end;



        if (FileExists('patUtilities\salphabet.txt')= false) then
            begin
             ShowMessage('ERROR--1');
              Exit;
            end;

          AssignFile(myFile,'patUtilities\salphabet.txt');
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

      if (FileExists('patUtilities\sdecrypt.txt')= false) then
            begin
             ShowMessage('ERROR--2');
              Exit;
            end;

          AssignFile(myFile2,'patUtilities\sdecrypt.txt');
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
                       if  fText[i]  <>  (arrdecrypt[k])  then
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
                         result := result + arrAlphabet[k]  ;
                         end
                      else
                         begin
                          result := Result + fText[i];
                         end
              end;

end;

function TUtility.Encrypt(Text: string): string;
var
  sLine, sTextenc : string;
  icount, i ,K    : Integer;
  Myfile, Myfile2 : TextFile;
  bfound          : Boolean;
begin
      fText := Text;
      Result := '';

          {FOR iCount := 1 to Length(fText) do
          begin
             fText[iCount] := chr(ord(fText[iCount])  + 10);
          end;}



         if (FileExists('patUtilities\salphabet.txt')= false) then
            begin
             ShowMessage('ERROR--1');
              Exit;
            end;

          AssignFile(myFile,'patUtilities\salphabet.txt');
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

      if (FileExists('patUtilities\sdecrypt.txt')= false) then
            begin
             ShowMessage('ERROR--2');
              Exit;
            end;

          AssignFile(myFile2,'patUtilities\sdecrypt.txt');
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



procedure TUtility.LoadBikes(sBkeName: string);
var
     Fprice         : Real;
     igallerycode   : Integer;
begin
     Fprice := 0;
     igallerycode := 0;

    with dmEcoFriendly do
    begin
      qryUsers.Close;
      qryUsers.SQL.Clear;
      qryUsers.SQL.Add('SELECT * FROM tblE_Bikes WHERE BikeName = "' + sBkename + '"');
      qryUsers.Open;


       if qryUsers.FieldByName('BikeName').AsString = EmptyStr then
        begin
         if (MessageDlg('ERROR--3', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
        end

       else
         begin
          Fprice        :=  qryUsers.FieldByName('Price').AsCurrency;
          igallerycode  :=  qryUsers.FieldByName('Gallery').AsInteger;
          sBkeName      :=  qryUsers.FieldByName('BikeName').AsString;
         end;

     end;

     with frmKAM2_u.GU_menu do
     begin

        mmoBKEINFO.Lines.Clear;
        mmoBKEINFO.Lines.Add('PRICE:' + #9 + FloatToStrF(Fprice, ffCurrency,8,2));
        mmoBKEINFO.Lines.Add('NAME:' + #9 + sBkeName);

        img1.Picture.LoadFromFile('patUtilities\bikes\'+IntToStr(igallerycode)+'\1.JPG');
        img2.Picture.LoadFromFile('patUtilities\bikes\'+IntToStr(igallerycode)+'\2.JPG');
        img3.Picture.LoadFromFile('patUtilities\bikes\'+IntToStr(igallerycode)+'\3.JPG');
        img4.Picture.LoadFromFile('patUtilities\bikes\'+IntToStr(igallerycode)+'\4.JPG');
     end;


end;



procedure TUtility.LoadVehicles(sModel: string);
var
     Fprice         : Real;
     igallerycode   : Integer;
     sreview, sBatt, sRnge, sSeats, sDrvTrn, sBoot, sHorsepwr : string;

begin

     Fprice := 0;
     igallerycode := 0;

    with dmEcoFriendly do
    begin
      qryUsers.Close;
      qryUsers.SQL.Clear;
      qryUsers.SQL.Add('SELECT * FROM tblModels WHERE Model = "' + sModel + '"');
      qryUsers.Open;


       if qryUsers.FieldByName('Model').AsString = EmptyStr then
        begin
         if (MessageDlg('ERROR--3', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
        end

       else
         begin
          Fprice        :=  qryUsers.FieldByName('Vehicle_Price').AsCurrency;
          igallerycode  :=  qryUsers.FieldByName('Gallery').AsInteger;
          sBatt         :=  qryUsers.FieldByName('Battery_Capacity').AsString;
          sRnge         :=  qryUsers.FieldByName('Range').AsString;
          sSeats        :=  qryUsers.FieldByName('Seats').AsString;
          sDrvTrn       :=  qryUsers.FieldByName('Drive_train').AsString;
          sBoot         :=  qryUsers.FieldByName('Boot_Space').AsString;
          sHorsepwr     :=  qryUsers.FieldByName('Horsepower').AsString;
         end;

     end;


     sreview := sreview + #10 + #10 +'**Specifications**' + #10 + #10;
     sreview := sreview + '- Model:' + smodel  + #10 + '- Battery Capacity: ' +sBatt+ #10 +' kWh' + #13 + '- Range: '+ sRnge + ' miles ' +#10;
     sreview := sreview + '- Price: ' + FloatToStrF(Fprice,ffCurrency,8,2) + #10 + '- Seats: ' + sSeats + #10 + '- Drive Train: ' + sDrvTrn + #10;
     sreview := sreview + '- Horsepower: ' + sHorsepwr + #10 + '- Boot Space: ' +sBoot;



     with frmKAM2_u.GU_menu do
     begin

       mmoCARS.Lines.clear;
       mmoCARS.Lines.Add(sreview);


        img5.Picture.LoadFromFile('patUtilities\vehicles\'+IntToStr(igallerycode)+'\1.JPG');
        img6.Picture.LoadFromFile('patUtilities\vehicles\'+IntToStr(igallerycode)+'\2.JPG');
        img7.Picture.LoadFromFile('patUtilities\vehicles\'+IntToStr(igallerycode)+'\3.JPG');
        img8.Picture.LoadFromFile('patUtilities\vehicles\'+IntToStr(igallerycode)+'\4.JPG');
     end;



end;

procedure TUtility.LoginU(username, password: string);
 var
 sgender, sSurname, sgen : string;
begin
     fname := username;
     fpassword := password;


    with dmEcoFriendly do
    begin
      qryUsers.Close;
      qryUsers.SQL.Clear;
      qryUsers.SQL.Add('SELECT * FROM tblUsers WHERE Fstname = "' + fname + '"');
      qryUsers.SQL.Add(' and Password = "' + fpassword + '"' );
      qryUsers.Open;

       if qryUsers.FieldByName('Password').AsString = '' then
       begin
         if (MessageDlg('Name or password is incorrect, please enter valid credentials', mtError, [mbOK],0) = mrOk) then
         begin
          GU_login.Show;
          Exit;
         end;
       end

        else

         sSurname :=  qryUsers.FieldByName('Scndname').AsString;
         sgender  :=  qryUsers.FieldByName('sGender').AsString;
         idNum    :=  qryUsers.FieldByName('UserID').AsInteger;


         if sgender = ('M') then
         begin
           sgen:= ('Mr')
         end
         else
          sgen := ('Miss');

         
         GU_menu.Caption := ('Welcome back ' + sgen +' '+ sSurname );
         GU_login.edt1.Clear;
         GU_login.edt2.Clear;
         GU_menu.Show;
         GU_login.Hide;



     end;
end;




procedure TUtility.Receiptno(snumber: string);
var
 receipt : TextFile;
 
begin
      AssignFile (receipt, 'patUtilities\receipts\ReceiptNo.txt');
       ReWrite    (receipt);


      // Write a couple of well known words to this file
         WriteLn(receipt, snumber);
         closefile(receipt);
end;


procedure TUtility.UpdateCurrencyField(const UserID: string;
  const AmountToAdd: Currency);

  begin

    with dmEcoFriendly do
    begin
      qryE_Bikes.SQL.Clear;
      qryE_Bikes.SQL.Add('UPDATE tblUsers');
      qryE_Bikes.SQL.Add('SET Credit = Credit + ' + QuotedStr(FloatToStr(AmountToAdd)));
      qryE_Bikes.SQL.Add('WHERE FstName =' + QuotedStr(UserID) );
      qryE_Bikes.ExecSQL;
    end;
  end;

end.
