unit dmCD_u;

interface

uses
  SysUtils, Classes, DB, ADODB;

type
    TdmLibrary = class(TDataModule)
    conLibraryDB: TADOConnection;
    tblcourses: TADOTable;
    dscourses: TDataSource;
    dsBookInfo: TDataSource;
    tblBookInfo: TADOTable;
    qrycourses: TADOQuery;
    qrybookinfo: TADOQuery;
    tblInstitutions: TADOTable;
    dsInstitutions: TDataSource;
    qryInstitutions: TADOQuery;
    tblStudents: TADOTable;
    dsStudents: TDataSource;
    qryStudents: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmLibrary: TdmLibrary;

implementation

{$R *.dfm}

end.
