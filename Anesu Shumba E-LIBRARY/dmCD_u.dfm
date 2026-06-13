object dmLibrary: TdmLibrary
  OldCreateOrder = False
  Height = 474
  Width = 565
  object conLibraryDB: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=PRGRM' +
      '_Resources\PRGRMDB\PAT_DATABASE.mdb;Mode=ReadWrite;Persist Secur' +
      'ity Info=False;Jet OLEDB:System database="";Jet OLEDB:Registry P' +
      'ath="";Jet OLEDB:Database Password="";Jet OLEDB:Engine Type=5;Je' +
      't OLEDB:Database Locking Mode=1;Jet OLEDB:Global Partial Bulk Op' +
      's=2;Jet OLEDB:Global Bulk Transactions=1;Jet OLEDB:New Database ' +
      'Password="";Jet OLEDB:Create System Database=False;Jet OLEDB:Enc' +
      'rypt Database=False;Jet OLEDB:Don'#39't Copy Locale on Compact=False' +
      ';Jet OLEDB:Compact Without Replica Repair=False;Jet OLEDB:SFP=Fa' +
      'lse'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 208
    Top = 24
  end
  object tblcourses: TADOTable
    Connection = conLibraryDB
    CursorType = ctStatic
    TableName = 'tblCourses'
    Left = 296
    Top = 96
  end
  object dscourses: TDataSource
    DataSet = tblcourses
    Left = 328
    Top = 168
  end
  object dsBookInfo: TDataSource
    DataSet = tblBookInfo
    Left = 56
    Top = 160
  end
  object tblBookInfo: TADOTable
    Connection = conLibraryDB
    CursorType = ctStatic
    TableName = 'tblBookInfo'
    Left = 16
    Top = 104
  end
  object qrycourses: TADOQuery
    Connection = conLibraryDB
    DataSource = dscourses
    Parameters = <>
    Left = 368
    Top = 96
  end
  object qrybookinfo: TADOQuery
    Connection = conLibraryDB
    DataSource = dsBookInfo
    Parameters = <>
    Left = 96
    Top = 104
  end
  object tblInstitutions: TADOTable
    Connection = conLibraryDB
    Left = 40
    Top = 280
  end
  object dsInstitutions: TDataSource
    DataSet = tblInstitutions
    Left = 96
    Top = 344
  end
  object qryInstitutions: TADOQuery
    Connection = conLibraryDB
    DataSource = dsInstitutions
    Parameters = <>
    Left = 144
    Top = 280
  end
  object tblStudents: TADOTable
    Connection = conLibraryDB
    Left = 304
    Top = 280
  end
  object dsStudents: TDataSource
    DataSet = tblStudents
    Left = 360
    Top = 352
  end
  object qryStudents: TADOQuery
    Connection = conLibraryDB
    DataSource = dsStudents
    Parameters = <>
    Left = 400
    Top = 288
  end
end
