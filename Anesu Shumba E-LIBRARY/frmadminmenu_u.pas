unit frmadminmenu_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, ComCtrls, dmCD_u, Math, pngimage, Grids,
  DBGrids;

type
  Tadminmenu = class(TForm)
    pgc1: TPageControl;
    ts1: TTabSheet;
    ts2: TTabSheet;
    img1: TImage;
    lbl1: TLabel;
    pnl2: TPanel;
    lblName: TLabel;
    lblSurname: TLabel;
    lblGender: TLabel;
    lblpssword: TLabel;
    lblconpsswd: TLabel;
    lbl3: TLabel;
    edtName: TEdit;
    btnRegister: TButton;
    edtIsbn: TEdit;
    edtPublisher: TEdit;
    edtAuthor: TEdit;
    cbbbooktype: TComboBox;
    btn1: TButton;
    Label2: TLabel;
    Label3: TLabel;
    edtgenre: TEdit;
    edtSubject: TEdit;
    cbbGrade: TComboBox;
    img2: TImage;
    dbgrd1: TDBGrid;
    btnSort: TButton;
    pnlBookinfo: TPanel;
    lblbookinfo: TLabel;
    lblCourses: TLabel;
    pnlCourses: TPanel;
    btnCourses: TButton;
    btnmax: TButton;
    procedure btnRegisterClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnSortClick(Sender: TObject);
    procedure btnCoursesClick(Sender: TObject);
    procedure btnmaxClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  adminmenu: Tadminmenu;

implementation

{$R *.dfm}

procedure Tadminmenu.btn1Click(Sender: TObject);       //DELETING RECORD
  var
  sID: string;
begin
      sID := InputBox('Book Deletion', ' Please enter the ISBN of the Book you wish to delete ', '');

      with dmLibrary do
      begin

        tblBookInfo.First;

        while (not tblBookInfo.Eof) do
        begin
          if tblBookInfo['ISBN-13'] = sID then
          begin
            MessageDlg('ARE YOU SURE YOU WANT TO DELETE' +  tblBookInfo['BookName'], mtWarning, [mbYes],0) ;
            tblBookInfo.Delete;
            MessageDlg('Book has been succesfully deleted', mtInformation, [mbOK],0) ;

          end;
            tblBookInfo.Next;
        end;
      end;


end;

procedure Tadminmenu.btnCoursesClick(Sender: TObject);
begin
        with dmLibrary do                       //Sorting //Selection query

   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT * FROM tblCourses ORDER BY ReqAPS asc');
      qrybookinfo.Open;
end;
end;

procedure Tadminmenu.btnmaxClick(Sender: TObject);
begin

        with dmLibrary do                //calculation query
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT Faculty, Format(sum(tuition),"currency") ');
      qrybookinfo.SQL.Add('as [Total] FROM tblCourses Group By Faculty');
      qrybookinfo.Open;
end;
end;

procedure Tadminmenu.btnRegisterClick(Sender: TObject);
  var
 sBookName, sISBN, sPublisher, sAuthor, sGrade, sBookType, sSubject ,sGenre: string;
 iDoctor, inum ,a, b, c: Integer;


begin                          //Inserting Record

     if edtName.Text = '' then
     begin
      MessageDlg('Please enter the books'  + '''s title', mtError, [mbOK],0) ;
      Exit;
     end;


     if edtIsbn.Text = '' then
     begin
      MessageDlg('Please enter the books'  + '''s ISBN-13!', mtError, [mbOK],0) ;
      Exit;
     end;


     if edtAuthor.Text = '' then
     begin
      MessageDlg('Please enter the Author!', mtError, [mbOK],0) ;
      Exit;
     end;


     if cbbGrade.Text = '' then
     begin
      MessageDlg('Please enter the grade for which the book is for!', mtError, [mbOK],0) ;
      Exit;
     end;

     sBookName     := edtName.Text;
     sISBN         := edtIsbn.Text;
     sPublisher    := edtPublisher.Text;
     sAuthor       := edtAuthor.Text;
     sGrade        := cbbGrade.Text;
     sBookType     := cbbbooktype.Text;
     sSubject      := edtSubject.Text;
     sGenre        := edtgenre.Text;



       if Length(sISBN) < 13 then
       begin
         ShowMessage('Please enter a valid ISBN-13');
         Exit;
       end;



      with dmLibrary do
      begin

                                                            // inserting record
        tblBookInfo.Insert;
        tblBookInfo['ISBN-13']   := sISBN ;
        tblBookInfo['BookName']  := sBookName;
        tblBookInfo['Author']    := sAuthor ;
        tblBookInfo['Subject']   := sSubject ;
        tblBookInfo['Grade']     := sGrade ;
        tblBookInfo['BookType']  := sBookType ;
        tblBookInfo['Publisher'] := sPublisher ;
        tblBookInfo['Genre']     := sGenre  ;

        tblBookInfo.Post;
      end;


        MessageDlg('Hello, ' + sBookName + ' has been succesfully added', mtInformation, [mbOK],0)

     end;





procedure Tadminmenu.btnSortClick(Sender: TObject);
begin
             with dmLibrary do          //Sorting
   begin
      qrybookinfo.Close;
      qrybookinfo.SQL.Clear;
      qrybookinfo.SQL.Add('SELECT * FROM tblBookInfo ORDER BY Grade asc');
      qrybookinfo.Open;
   end;
end;

end.
