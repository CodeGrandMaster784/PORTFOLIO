unit dmKAM_u;

interface

uses
  SysUtils, Classes, DB, ADODB;

type
  TdmEcoFriendly = class(TDataModule)
    conEcofriendlyDB: TADOConnection;
    tblE_Bikes: TADOTable;
    tblModels: TADOTable;
    tblUsers: TADOTable;
    tblVehicles: TADOTable;
    qryE_Bikes: TADOQuery;
    qryModels: TADOQuery;
    qryUsers: TADOQuery;
    qryVehicles: TADOQuery;
    dsE_Bikes: TDataSource;
    dsModels: TDataSource;
    dsUsers: TDataSource;
    dsVehicles: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEcoFriendly: TdmEcoFriendly;

implementation

{$R *.dfm}

end.
