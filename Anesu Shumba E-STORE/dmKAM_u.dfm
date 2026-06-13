object dmEcoFriendly: TdmEcoFriendly
  OldCreateOrder = False
  Height = 329
  Width = 446
  object conEcofriendlyDB: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=PAT_D' +
      'ATABASE.mdb;Mode=ReadWrite;Persist Security Info=False;Jet OLEDB' +
      ':System database="";Jet OLEDB:Registry Path="";Jet OLEDB:Databas' +
      'e Password="";Jet OLEDB:Engine Type=5;Jet OLEDB:Database Locking' +
      ' Mode=1;Jet OLEDB:Global Partial Bulk Ops=2;Jet OLEDB:Global Bul' +
      'k Transactions=1;Jet OLEDB:New Database Password="";Jet OLEDB:Cr' +
      'eate System Database=False;Jet OLEDB:Encrypt Database=False;Jet ' +
      'OLEDB:Don'#39't Copy Locale on Compact=False;Jet OLEDB:Compact Witho' +
      'ut Replica Repair=False;Jet OLEDB:SFP=False;'
    LoginPrompt = False
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 200
    Top = 24
  end
  object tblE_Bikes: TADOTable
    Connection = conEcofriendlyDB
    Left = 40
    Top = 80
  end
  object tblModels: TADOTable
    Connection = conEcofriendlyDB
    Left = 120
    Top = 80
  end
  object tblUsers: TADOTable
    Connection = conEcofriendlyDB
    Left = 256
    Top = 80
  end
  object tblVehicles: TADOTable
    Connection = conEcofriendlyDB
    Left = 344
    Top = 80
  end
  object qryE_Bikes: TADOQuery
    Connection = conEcofriendlyDB
    Parameters = <>
    Left = 40
    Top = 136
  end
  object qryModels: TADOQuery
    Connection = conEcofriendlyDB
    Parameters = <>
    Left = 120
    Top = 136
  end
  object qryUsers: TADOQuery
    Connection = conEcofriendlyDB
    DataSource = dsUsers
    Parameters = <>
    Left = 256
    Top = 136
  end
  object qryVehicles: TADOQuery
    Connection = conEcofriendlyDB
    Parameters = <>
    Left = 336
    Top = 136
  end
  object dsE_Bikes: TDataSource
    DataSet = qryE_Bikes
    Left = 40
    Top = 200
  end
  object dsModels: TDataSource
    DataSet = qryModels
    Left = 120
    Top = 200
  end
  object dsUsers: TDataSource
    DataSet = tblUsers
    Left = 256
    Top = 200
  end
  object dsVehicles: TDataSource
    DataSet = qryVehicles
    Left = 336
    Top = 200
  end
end
