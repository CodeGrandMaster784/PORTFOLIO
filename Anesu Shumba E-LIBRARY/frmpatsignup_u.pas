unit frmpatsignup_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, clsUtility_u,
  clsValidation_u, Dialogs, StdCtrls, ExtCtrls, jpeg, Buttons, Menus, ComCtrls, dmCD_u, pngimage;

type
  Tfrmpatsignup = class(TForm)
    img1: TImage;
    pnl1: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    pnl2: TPanel;
    btn1: TBitBtn;
    edtName: TEdit;
    btnRegister: TButton;
    edtSecondName: TEdit;
    edtPasswordCNFM: TEdit;
    edtPassword: TEdit;
    lblName: TLabel;
    lblSurname: TLabel;
    lblpssword: TLabel;
    lblconpsswd: TLabel;
    Label1: TLabel;
    cbbGrade: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    edtEmail: TEdit;
    edtEmailCNFM: TEdit;
    lbl3: TLabel;
    edtIdno: TEdit;
    procedure btn1Click(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    objUtility    : TUtility;
    objValidation : TValidation;
  public
    { Public declarations }

  end;

var
  frmpatsignup: Tfrmpatsignup;

implementation

uses frmpatlogin_u;



{$R *.dfm}

procedure Tfrmpatsignup.btn1Click(Sender: TObject);


begin

   SLogin.show;
   Self.Hide;

end;

procedure Tfrmpatsignup.btnRegisterClick(Sender: TObject);
   var
 stemp, sgrade ,sname, sSurname, spassword, spasswordconfm, sEmail, sEmailCNFM, sgender, sIDno, sDOB : string;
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

     if edtIdno.Text = '' then
     begin
      MessageDlg('Please enter your ID number', mtError, [mbOK],0) ;
      edtIdno.color := clRed;
      Exit;
     end
     else
     edtIdno.Color := clWindow;

      sname           := edtName.Text;
      sSurname        := edtSecondName.Text;
      spassword       := edtPassword.Text;
      spasswordconfm  := edtPasswordCNFM.Text;
      sEmail          := edtEmail.Text;
      sEmailcnfm      := edtEmailCNFM.Text;
      sgrade          := cbbGrade.Text;
      sIDno           := edtIdno.Text;


    if spassword <> spasswordconfm then
        begin
        MessageDlg('passwords do not match please try again', mtError, [mbOK],0);
         Exit ;
        end;

      sDOB     := objUtility.GetDOB(sIDno);
      sgender  := objUtility.GetGender(sIDno);
      systconfirm := objValidation.Password(spassword);

         if systconfirm = True then
         begin
            with dmLibrary do
               begin
                 tblStudents.Insert;
                 tblStudents['Password']  := spasswordconfm;
                 tblStudents['Fname']     := sname;
                 tblStudents['Sname']     := sSurname;
                 tblStudents['Gender']    := sGender;
                 tblStudents['iGrade']    := sgrade;
                 tblStudents['DateOfBirth']:= sDOB;
                 tblStudents['Email']    := sEmailCNFM;
                 tblStudents.Post;
               end;


           MessageDlg('Hello ' + sname + ', Your account has successfullly been created, please login in with your new credentials', mtInformation, [mbOK],0)

         end;
    end;



procedure Tfrmpatsignup.FormCreate(Sender: TObject);
begin
     objUtility    := TUtility.Create;
     objValidation := TValidation.Create;
end;

end.
