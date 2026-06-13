unit frmdecrypt_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, Buttons, ComCtrls, dmCD_u, frmpatlogin_u,  DBCtrls,
  pngimage, Grids, DBGrids, GIFImg, OleCtrls, SHDocVw, ButtonGroup;

type
  Tdecrypt = class(TForm)
    pgc1: TPageControl;
    tsView: TTabSheet;
    img1: TImage;
    pnl2: TPanel;
    btn1: TButton;
    btn2: TBitBtn;
    ts2: TTabSheet;
    lbl4: TLabel;
    edtName: TEdit;
    dbgrd1: TDBGrid;
    edtFile: TEdit;
    btnView: TButton;
    btnhelp: TBitBtn;
    imgload: TImage;
    tmrload: TTimer;
    tsBookView: TTabSheet;
    imgbookview: TImage;
    pnl1: TPanel;
    wbbook: TWebBrowser;
    btngrade: TButtonGroup;
    btnGenre: TButtonGroup;
    btnType: TButtonGroup;
    lblfilter: TLabel;
    lblFILTERbt: TLabel;
    lblfILTERgenre: TLabel;
    btnsort1: TButtonGroup;
    procedure btn2Click(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnhelpClick(Sender: TObject);
    procedure tmrloadTimer(Sender: TObject);
    procedure btnViewClick(Sender: TObject);
    procedure btngradeItems0Click(Sender: TObject);
    procedure btngradeItems1Click(Sender: TObject);
    procedure btngradeItems2Click(Sender: TObject);
    procedure btngradeItems3Click(Sender: TObject);
    procedure btngradeItems4Click(Sender: TObject);
    procedure btnTypeItems0Click(Sender: TObject);
    procedure btnTypeItems1Click(Sender: TObject);
    procedure btnsort1Items0Click(Sender: TObject);
    procedure btnsort1Items1Click(Sender: TObject);
    procedure btnsort1Items2Click(Sender: TObject);
    procedure btnsort1Items3Click(Sender: TObject);
    procedure btnsort1Items4Click(Sender: TObject);
    procedure btnsort1Items5Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
      arrAlphabet : array[1..95] of Char;
      arrdecrypt : array[1..95] of char;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  decrypt: Tdecrypt;

implementation

uses frmwelcomepage_u;

{$R *.dfm}

procedure Tdecrypt.btn1Click(Sender: TObject);
 var
 sBookName,  sName, sFile,
 sISBN, sGenre ,sAuthor ,sgrade: string;
 icheck : Integer;
 iLength, icount, i ,K, iGrade: Integer;
 Myfile, Myfile2 : TextFile;
 bfound : Boolean;
  HELLO : TLocaleOptions;
                                       //searching for data
                                       // complex selection
                                       // dynamic query
begin



     sName   := '%'+edtName.Text+'%';

   with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE BookName Like "' + sName + '" ');
      qrybookinfo.Open;


      end;




end;

procedure Tdecrypt.btn2Click(Sender: TObject);
begin
  SLogin.Show;
  Self.Hide;
end;

procedure Tdecrypt.btngradeItems0Click(Sender: TObject);
begin
           with dmLibrary do
   begin                                   //searching for data
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Grade = "8"');
      qrybookinfo.Open;
   end;

end;

procedure Tdecrypt.btngradeItems1Click(Sender: TObject);
begin
         with dmLibrary do
   begin                                     //searching for data
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Grade = "9"');
      qrybookinfo.Open;
   end;

end;

procedure Tdecrypt.btngradeItems2Click(Sender: TObject);
begin
      with dmLibrary do
   begin                                        //searching for data
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Grade = "10"');
      qrybookinfo.Open;
   end;

end;

procedure Tdecrypt.btngradeItems3Click(Sender: TObject);
begin
        with dmLibrary do
   begin
      qrybookinfo.Close;                         //searching for data
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Grade = "11"');
      qrybookinfo.Open;
   end;

end;

procedure Tdecrypt.btngradeItems4Click(Sender: TObject);
begin
         with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Grade = "12"');
      qrybookinfo.Open;
   end;

end;

procedure Tdecrypt.btnhelpClick(Sender: TObject);
begin
      (MessageDlg('Please enter The FileName of the book you wish to read the same way its written in the above table', mtInformation, [mbOK],0)) ;
      (MessageDlg('If the file name is Empty, the book is not yet available for reading. THANK YOU', mtInformation, [mbOK],0)) ;
end;

procedure Tdecrypt.btnsort1Items0Click(Sender: TObject);
begin
        with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Genre = "Literature"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnsort1Items1Click(Sender: TObject);
begin
       with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Genre = "Math"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnsort1Items2Click(Sender: TObject);
begin
       with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Genre = "Physics"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnsort1Items3Click(Sender: TObject);
begin
        with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Genre = "Geometry"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnsort1Items4Click(Sender: TObject);
begin
       with dmLibrary do
   begin                                            //searching for data
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Genre = "Taal"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnsort1Items5Click(Sender: TObject);
begin
       with dmLibrary do
   begin
      qrybookinfo.Close;                            //searching for data
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE Genre = "Technology"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnTypeItems0Click(Sender: TObject);
begin
                   with dmLibrary do     // searching records
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE BookType = "T"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnTypeItems1Click(Sender: TObject);
begin                                               // searching records
         with dmLibrary do
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT BookName, FileName FROM tblBookInfo WHERE BookType = "N"');
      qrybookinfo.Open;
   end;
end;

procedure Tdecrypt.btnViewClick(Sender: TObject);
var
sfile : string;
begin
   tsbOOKView.Show;
   sfile := 'PRGRM_Resources/PRGRMbks/' + edtFile.Text + '.pdf';
   wbbook.Navigate(sfile);
   EXIT;
end;

procedure Tdecrypt.FormCreate(Sender: TObject);
begin
      tmrload.Enabled:= True;
end;

procedure Tdecrypt.tmrloadTimer(Sender: TObject);
begin
     decrypt.DoubleBuffered := True;
       imgload.Visible:= True;
      (imgload.Picture.Graphic as TGIFImage).Animate := True;
      (imgload.Picture.Graphic as TGIFImage).AnimationSpeed := 500;

end;

end.
