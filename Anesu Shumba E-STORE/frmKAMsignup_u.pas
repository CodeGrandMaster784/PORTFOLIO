unit frmKAMsignup_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, frmKAMW_u,
  Dialogs, jpeg, ExtCtrls, StdCtrls, Buttons, dmKAM_u ,clsUtility_u, clsValidation_u;

type
  TGU_signup = class(TForm)
    lblName: TLabel;
    lblSurname: TLabel;
    lblpssword: TLabel;
    lblconpsswd: TLabel;
    lbl2: TLabel;
    lbl4: TLabel;
    edtName: TEdit;
    btnRegister: TButton;
    edtSecondName: TEdit;
    edtPasswordCNFM: TEdit;
    edtPassword: TEdit;
    edtEmail: TEdit;
    edtEmailCNFM: TEdit;
    imgBCKGRND: TImage;
    shpdesign: TShape;
    btn2: TBitBtn;
    procedure btnRegisterClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn2Click(Sender: TObject);
  private
    { Private declarations }

    objUtility    : TUtility;
    objValidation : TValidation;
  public
    { Public declarations }
  end;

var
  GU_signup: TGU_signup;

implementation
uses
frmKAM_u;

{$R *.dfm}

procedure TGU_signup.btn2Click(Sender: TObject);
begin
    frmWelcome.Show;
    Self.Hide;
end;

procedure TGU_signup.btnRegisterClick(Sender: TObject);
     var
 stemp, sgrade ,sname, sSurname, spassword, spasswordconfm, sEmail, sEmailCNFM, sdata : string;
  i, iresult, iresult2 : Integer;
 charFound, charNOTFound, systconfirm : Boolean;
 cgender  : Char;

begin
     if edtName.Text = '' then
     begin
      MessageDlg('Name is a required field, Please enter the  name', mtError, [mbOK],0) ;
      edtname.Color := clRed;
      Exit;
     end
     else
      edtname.Color := clWindow;


     if edtSecondName.Text = '' then
     begin
      MessageDlg('Surname is a required field, Please enter the  name', mtError, [mbOK],0) ;
      edtSecondName.color := clRed;
      Exit;
     end
     else
     edtSecondName.Color := clWindow;

     if edtEmail.Text = '' then
     begin
      MessageDlg('Please enter your email address' , mtError, [mbOK],0) ;
      edtEmail.color := clRed;
      Exit;
     end
     else
     edtEmail.Color := clWindow;


     if edtEmailCNFM.Text = '' then
     begin
      MessageDlg('Confirm your email address to proceed' , mtError, [mbOK],0) ;
      edtEmailCNFM.color := clRed;
      Exit;
     end
     else
     edtEmailCNFM.Color := clWindow;

     if edtPassword.Text = '' then
     begin
      MessageDlg('Please enter a strong password' , mtError, [mbOK],0) ;
      edtPassword.color := clRed;
      Exit;
     end
     else
     edtPassword.Color := clWindow;


     if edtPasswordCNFM.Text = '' then
     begin
      MessageDlg('Confirm your password to proceed' , mtError, [mbOK],0) ;
      edtPasswordCNFM.color := clRed;
      Exit;
     end
     else
     edtPasswordCNFM.Color := clWindow;




      sname           := edtName.Text;
      sSurname        := edtSecondName.Text;
      spassword       := edtPassword.Text;
      spasswordconfm  := edtPasswordCNFM.Text;
      sEmail          := edtEmail.Text;
      sEmailcnfm      := edtEmailCNFM.Text;



    if spassword <> spasswordconfm then
        begin
        MessageDlg('passwords do not match please try again', mtError, [mbOK],0);
         Exit ;
        end;

      systconfirm := False;
      systconfirm := objValidation.Password(spassword);
      sdata := objUtility.Encrypt(spassword);

         if systconfirm = True then
         begin
            with dmEcoFriendly do
               begin
                 tblUsers.TableName := 'tblUsers';
                 tblusers.open;
                 tblusers.Insert;
                 tblusers['Password']  := sdata;
                 tblusers['Fstname']   := sname;
                 tblusers['Scndname']  := sSurname;
                 tblusers['Email']     := sEmailCNFM;
                 tblusers.Post;
               end;


           MessageDlg('Hello ' + sname + ', Your account has successfullly been created, please login in with your new credentials', mtInformation, [mbOK],0)

         end;

         GU_login.Show;
         Self.Hide;
    end;

procedure TGU_signup.FormCreate(Sender: TObject);
begin
      objUtility    := TUtility.Create;
      objValidation := TValidation.Create;
end;

end.
