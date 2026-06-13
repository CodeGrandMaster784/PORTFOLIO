unit frmKAM2_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ImgList, jpeg, ExtCtrls, StdCtrls, dmKAM_u, ButtonGroup, clsUtility_u, frmKAMW_u,
  Buttons, clsValidation_u;

type
  TGU_menu = class(TForm)
    tabsheet3: TPageControl;
    Welcome: TTabSheet;
    Database_Management: TTabSheet;
    pnl1: TPanel;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    img4: TImage;
    btnbuy: TButton;
    imgBCKGROUND: TImage;
    btnBikes: TButtonGroup;
    TabSheet1: TTabSheet;
    imgcarlibrary: TImage;
    pnl2: TPanel;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    img8: TImage;
    btnVehicles: TButtonGroup;
    imgwelcome: TImage;
    pnlsettings: TPanel;
    lblsettings: TLabel;
    edtsettings: TEdit;
    btnsetting: TButton;
    pnlSurname: TPanel;
    lblsurname: TLabel;
    edtsurname: TEdit;
    btnsurname: TButton;
    pnlpassword: TPanel;
    lblpassword: TLabel;
    edtpassword: TEdit;
    btnpassword: TButton;
    pnlemail: TPanel;
    lblemail: TLabel;
    edtemail: TEdit;
    btnemail: TButton;
    pnlpayment: TPanel;
    lblpayment: TLabel;
    edtpayment: TEdit;
    btnpayment: TButton;
    btnrcds: TButton;
    btnhelp: TBitBtn;
    btn2: TBitBtn;
    pnllogin: TPanel;
    lbllogin: TLabel;
    edtnme: TEdit;
    edtsnme: TEdit;
    lbl101: TLabel;
    lbl102: TLabel;
    mmoBKEINFO: TMemo;
    mmoCARS: TMemo;
    procedure btnBikesItems0Click(Sender: TObject);
    procedure btnBikesItems1Click(Sender: TObject);
    procedure btnBikesItems2Click(Sender: TObject);
    procedure btnBikesItems3Click(Sender: TObject);
    procedure btnBikesItems4Click(Sender: TObject);
    procedure btnBikesItems5Click(Sender: TObject);
    procedure btnVehiclesItems0Click(Sender: TObject);
    procedure btnVehiclesItems1Click(Sender: TObject);
    procedure btnVehiclesItems2Click(Sender: TObject);
    procedure btnVehiclesItems3Click(Sender: TObject);
    procedure btnVehiclesItems4Click(Sender: TObject);
    procedure btnVehiclesItems5Click(Sender: TObject);
    procedure btnbuyClick(Sender: TObject);
    procedure btnsettingClick(Sender: TObject);
    procedure btnsurnameClick(Sender: TObject);
    procedure btnpasswordClick(Sender: TObject);
    procedure btnemailClick(Sender: TObject);
    procedure btnpaymentClick(Sender: TObject);
    procedure btnrcdsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn2Click(Sender: TObject);
  private
    { Private declarations }
     objUtility  : TUtility;
     objValidation :TValidation;
     userID, spass: string;
     sName, sSurname, sEmail, sPassword, sPassword2 : string;
     fCredit  : Real;

  public
    { Public declarations }


  end;

var
  GU_menu: TGU_menu;

implementation

{$R *.dfm}

procedure TGU_menu.btn2Click(Sender: TObject);
begin
    GU_login.Show;
    Self.Hide;
end;

procedure TGU_menu.btnBikesItems0Click(Sender: TObject);
  begin
    objUtility.LoadBikes('HOFFMANN');
    btnbuy.Visible := True;
  end;

procedure TGU_menu.btnBikesItems1Click(Sender: TObject);
 begin
    objUtility.LoadBikes('DIAMONDBACK');
    btnbuy.Visible := True;
 end;


procedure TGU_menu.btnBikesItems2Click(Sender: TObject);
 begin
    objUtility.LoadBikes('SILVER BULLET');
    btnbuy.Visible := True;
 end;


procedure TGU_menu.btnBikesItems3Click(Sender: TObject);
 begin
    objUtility.LoadBikes('BOULDER BIKES');
    btnbuy.Visible := True;
  end;


procedure TGU_menu.btnBikesItems4Click(Sender: TObject);
  begin
    objUtility.LoadBikes('DERBY CYCLES');
    btnbuy.Visible := True;
  end;

procedure TGU_menu.btnBikesItems5Click(Sender: TObject);
  begin
    objUtility.LoadBikes('TRAILBLAZER');
    btnbuy.Visible := True;
  end;


procedure TGU_menu.btnbuyClick(Sender: TObject);
 var
 sName, item, sbike, stime: string;
 fprice : Real;
 Time :TDateTime;
 ireceiptno : Integer;
 Receipt : TextFile;

 begin

    repeat
       sbike := InputBox('SHOP', 'WHICH BICYCLE WOULD YOU LIKE TO PURCHASE?', '');
    until sbike <> '';

    with dmEcoFriendly do
    begin
      qryE_Bikes.Close;
      qryE_Bikes.SQL.Clear;
      qryE_Bikes.SQL.Add('SELECT * FROM tblE_Bikes WHERE BikeName = "' + sbike + '"');
      qryE_Bikes.Open;

       if qryE_Bikes.FieldByName('BikeName').AsString = '' then
       begin
         if (MessageDlg('Please Enter the correct bike name', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
       end
       else

         fprice   :=  qryE_Bikes.FieldByName('Price').AsCurrency;

       end;

       AssignFile(Receipt, 'patUtilities\receipts\ReceiptNo.txt');
       Reset(Receipt);
       Readln(Receipt,item);
       ireceiptno := StrToInt(item);
       CloseFile(Receipt);


    sName := frmKAMW_u.GU_login.sUser;
    time := Now;
    ireceiptno := ireceiptno + 1;

    with dmEcoFriendly do
      begin
       qryE_Bikes.SQL.Clear;
       qryE_Bikes.SQL.Add('UPDATE tblE_Bikes');
       qryE_Bikes.SQL.Add('SET Stock = stock - 1');
       qryE_Bikes.SQL.Add('WHERE BikeName =' + QuotedStr(sbike));
       qryE_Bikes.ExecSQL;
      end;

    with objUtility do
    begin
     Receiptno(IntToStr(ireceiptno));
     UpdateCurrencyField(sName,(fprice));
     CreateAndSaveReceipt('patUtilities\receipts\'+sName+item+'.txt', sName + #13+ TimeToStr(Time) +#13+ sbike +#13+ FloatToStrf(fprice,ffCurrency,8,2));
    end;


 end;


procedure TGU_menu.btnemailClick(Sender: TObject);
begin

    if edtemail.Text = '' then
    begin
      if (MessageDlg('Please Enter your userID and password to be able to update your surname', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if edtemail.Text = sEmail then
    begin
       if (MessageDlg('Please Enter a DIFFERENT email address if you wish to UPDATE your email address', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if (MessageDlg('Are you sure you wish to UPDATE your email address?', mtWarning,[mbYes,mbNo],6) = 7) then
         begin
           Exit;
         end
    else
    begin
       with dmEcoFriendly do
             begin
               qryUsers.SQL.Clear;
               qryUsers.SQL.Add('UPDATE tblUsers');
               qryUsers.SQL.Add('SET email =' + QuotedStr(edtemail.Text));
               qryUsers.SQL.Add('WHERE FstName =' + QuotedStr(userID));
               qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
               qryUsers.ExecSQL;
             end;

          ShowMessage('You have successfuly changed your email address from ' + sEmail + ' to ' + edtemail.Text);
    end;

end;

procedure TGU_menu.btnpasswordClick(Sender: TObject);
 var
 systmconfm : Boolean;
 snewpass : string;
begin

    snewpass := edtpassword.Text;

    if edtpassword.Text = '' then
    begin
      if (MessageDlg('Please Enter your userID and password to be able to update your password', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if edtpassword.Text = spass then
    begin
       if (MessageDlg('Please Enter a DIFFERENT password if you wish to UPDATE your password', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    systmconfm := False;
    systmconfm := objValidation.Password(snewpass);


    if systmconfm = True then
       begin
        if (MessageDlg('Are you sure you wish to UPDATE your password?', mtWarning,[mbYes,mbNo],6) = 7) then
           begin
            Exit;
           end
        else
           begin
              with dmEcoFriendly do
              begin
                qryUsers.SQL.Clear;
                qryUsers.SQL.Add('UPDATE tblUsers');
                qryUsers.SQL.Add('SET Password =' + QuotedStr(edtpassword.Text));
                qryUsers.SQL.Add('WHERE FstName =' + QuotedStr(userID));
                qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
                qryUsers.ExecSQL;
              end;

             ShowMessage('You have successfuly changed your password from ' + spass + ' to ' + edtpassword.Text);
           end;

       end;
end;


procedure TGU_menu.btnpaymentClick(Sender: TObject);
 var
 fbalance : Real;
begin

     if edtpayment.Text = '' then
    begin
      if (MessageDlg('Please Enter your userID and password to be able to update your account', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;



    if (MessageDlg('Are you sure you wish to Pay ' + edtpayment.Text+ ' ?', mtWarning,[mbYes,mbNo],6) = 7) then
         begin
          Exit;
         end
    else
    begin
      with dmEcoFriendly do
      begin
       qryUsers.SQL.Clear;
       qryUsers.SQL.Add('UPDATE tblUsers');
       qryUsers.SQL.Add('SET Credit = credit - ' + QuotedStr(edtpayment.Text));
       qryUsers.SQL.Add('WHERE FstName =' + QuotedStr(userID));
       qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
       qryUsers.ExecSQL;


       qryUsers.Close;
       qryUsers.SQL.Clear;
       qryUsers.SQL.Add('SELECT Credit FROM tblUsers WHERE FstName =' + QuotedStr(userID));
       qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
       qryUsers.Open;

       fbalance   :=  qryUsers.FieldByName('Credit').AsCurrency;

      end;
      ShowMessage('You have successfuly updated your account you now owe ' + FloatToStrF(fbalance, ffCurrency, 8, 2));
    end;
end;

procedure TGU_menu.btnrcdsClick(Sender: TObject);


begin

     if edtnme.text = ''  then
    begin
    (MessageDlg('Please enter a valid Name', mtInformation, [mbOK],0)) ;
    edtnme.Color:=clRed;
    Exit;
    end
    else
    edtnme.color:=clWindow;

    if edtsnme.text = '' then
    begin
    (MessageDlg('Please enter a valid Password', mtInformation, [mbOK],0)) ;
    edtsnme.Color:=clWindow;
    Exit;
    end
    else
    edtsnme.color:=clLtGray;

    userID    := edtnme.Text;
    spass     := edtsnme.Text;
    sPassword := objUtility.Encrypt(spass);


    with dmEcoFriendly do
    begin
      qryUsers.Close;
      qryUsers.SQL.Clear;
      qryUsers.SQL.Add('SELECT * FROM tblUsers WHERE FstName =' + QuotedStr(userID));
      qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
      qryUsers.Open;

       if qryUsers.FieldByName('Password').AsString = '' then
       begin
         if (MessageDlg('Name or password is incorrect, please enter valid credentials', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
       end
       else
       begin
         sName     :=  qryUsers.FieldByName('FstName').AsString;
         sSurname  :=  qryUsers.FieldByName('Scndname').AsString;
         sEmail    :=  qryUsers.FieldByName('Email').AsString;
         fCredit   :=  qryUsers.FieldByName('Credit').AsCurrency;

         edtemail.Text    := sEmail;
         edtpayment.Text  := FloatToStrF(fCredit,ffCurrency,8,2);
         edtsettings.Text := sName;
         edtsurname.Text  := sSurname;
         edtpassword.Text := spass
       end;

    end;
end;

procedure TGU_menu.btnsettingClick(Sender: TObject);
begin

    if edtsettings.Text = '' then
    begin
      if (MessageDlg('Please Enter your userID and password to be able to update your name', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if edtsettings.Text = userID then
    begin
       if (MessageDlg('Please Enter a DIFFERENT name if you wish to UPDATE your name', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if (MessageDlg('Are you sure you wish to UPDATE your name?', mtWarning,[mbYes,mbNo],6) = 7) then
         begin
          Exit;
         end
    else
    begin
      with dmEcoFriendly do
      begin
       qryUsers.SQL.Clear;
       qryUsers.SQL.Add('UPDATE tblUsers');
       qryUsers.SQL.Add('SET FstName =' + QuotedStr(edtsettings.Text));
       qryUsers.SQL.Add('WHERE FstName =' + QuotedStr(userID));
       qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
       qryUsers.ExecSQL;
      end;

    ShowMessage('You have successfuly changed your name from ' + userID + ' to ' + edtsettings.Text);
    end;

end;

procedure TGU_menu.btnsurnameClick(Sender: TObject);
begin

    if edtsurname.Text = '' then
    begin
      if (MessageDlg('Please Enter your userID and password to be able to update your surname', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if edtsurname.Text = sSurname then
    begin
       if (MessageDlg('Please Enter a DIFFERENT surname if you wish to UPDATE your surname', mtError, [mbOK],0) = mrOk) then
         begin
          Exit;
         end;
    end;

    if (MessageDlg('Are you sure you wish to UPDATE your surname?', mtWarning,[mbYes,mbNo],6) = 7) then
         begin
          Exit;
         end
    else
    begin
      with dmEcoFriendly do
      begin
       qryUsers.SQL.Clear;
       qryUsers.SQL.Add('UPDATE tblUsers');
       qryUsers.SQL.Add('SET ScndName =' + QuotedStr(edtsurname.Text));
       qryUsers.SQL.Add('WHERE FstName =' + QuotedStr(userID));
       qryUsers.SQL.Add(' AND Password =' + QuotedStr(sPassword));
       qryUsers.ExecSQL;
      end;

    ShowMessage('You have successfuly changed your surname from ' + sSurname + ' to ' + edtsettings.Text);
    end;

end;

procedure TGU_menu.btnVehiclesItems0Click(Sender: TObject);
   begin
    objUtility.LoadVehicles('MODEL S');
   end;


procedure TGU_menu.btnVehiclesItems1Click(Sender: TObject);
  begin
    objUtility.LoadVehicles('MODEL Y');
  end;

procedure TGU_menu.btnVehiclesItems2Click(Sender: TObject);
  begin
    objUtility.LoadVehicles('MODEL X');
  end;
procedure TGU_menu.btnVehiclesItems3Click(Sender: TObject);
  begin
    objUtility.LoadVehicles('TAYCAN');
  end;

procedure TGU_menu.btnVehiclesItems4Click(Sender: TObject);
   begin
     objUtility.LoadVehicles('NEVERA');
   end;

procedure TGU_menu.btnVehiclesItems5Click(Sender: TObject);
  begin
    objUtility.LoadVehicles('E-TRON');
  end;

procedure TGU_menu.FormCreate(Sender: TObject);
begin
      userID    := '404';
      spass     := '404';
      objUtility := TUtility.Create;
      objValidation := TValidation.Create;
end;

end.
