unit frmKAMadmin_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, jpeg, ExtCtrls, StdCtrls, Grids, DBGrids,dmKAM_u, Buttons;

type
  TForm4 = class(TForm)
    pgc1: TPageControl;
    ts1: TTabSheet;
    img1: TImage;
    pnl2: TPanel;
    lblName: TLabel;
    lblSurname: TLabel;
    lblGender: TLabel;
    lblpssword: TLabel;
    lblconpsswd: TLabel;
    lbl3: TLabel;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    edtName: TEdit;
    btnRegister: TButton;
    edtrange: TEdit;
    edtPrice: TEdit;
    edtbat: TEdit;
    cbbdrvetrn: TComboBox;
    edtgallery: TEdit;
    edtSeats: TEdit;
    edt1: TEdit;
    edt2: TEdit;
    edt3: TEdit;
    pnl1: TPanel;
    lbl1: TLabel;
    btn2: TButton;
    tsbikes: TTabSheet;
    img4: TImage;
    pnl3: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl15: TLabel;
    lbl18: TLabel;
    edt5: TEdit;
    btn1: TButton;
    edt6: TEdit;
    edt11: TEdit;
    edt12: TEdit;
    ts3: TTabSheet;
    img3: TImage;
    pnlmodel: TPanel;
    lblvehicleID: TLabel;
    lblmodels: TLabel;
    lblmodel2: TLabel;
    lbl5: TLabel;
    edtmodel: TEdit;
    btnADDvehicle: TButton;
    edtmodel6: TEdit;
    edtmodel8: TEdit;
    pnlpayment: TPanel;
    lblpayment: TLabel;
    lbl6: TLabel;
    edtpayment: TEdit;
    btnpayment: TButton;
    edt7: TEdit;
    btnBACK: TBitBtn;
    tsDBview: TTabSheet;
    img2: TImage;
    dbgrd1: TDBGrid;
    btnModels: TButton;
    btnVehicles: TButton;
    btnBikes: TButton;
    pnlBIKESTOCK: TPanel;
    lblBSTOCK: TLabel;
    lblSTOCK: TLabel;
    lblbke: TLabel;
    edt8: TEdit;
    edt9: TEdit;
    btn3: TButton;
    procedure btnRegisterClick(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btnBACKClick(Sender: TObject);
    procedure btnModelsClick(Sender: TObject);
    procedure btnVehiclesClick(Sender: TObject);
    procedure btnBikesClick(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure btnpaymentClick(Sender: TObject);
    procedure btnADDvehicleClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation
uses
frmKAM_u;

{$R *.dfm}
 
procedure TForm4.btn1Click(Sender: TObject);
 var
 sbikeName: string;
 gallery, iStock ,pID: Integer;
 fprice : Real;

begin                          //Inserting Record

     if edt5.Text = '' then
     begin
      MessageDlg('Please enter the Bike'  + '''s Product ID', mtError, [mbOK],0) ;
      Exit;
     end;


     if edt6.Text = '' then
     begin
      MessageDlg('Please enter the Bike'  + '''s Name!', mtError, [mbOK],0) ;
      Exit;
     end;


     if edt7.Text = '' then
     begin
      MessageDlg('Please enter how many bikes are in stock!', mtError, [mbOK],0) ;
      Exit;
     end;


     if edt11.Text = '' then
     begin
      MessageDlg('Please enter the price of the bike', mtError, [mbOK],0) ;
      Exit;
     end;

     if edt12.Text = '' then
     begin
      MessageDlg('Please enter the gallery code of the bike', mtError, [mbOK],0) ;
      Exit;
     end;

     sbikeName  := edt6.Text;
     gallery    := StrToInt(edt12.Text);
     iStock     := StrToInt(edt7.Text);
     pID        := StrToInt(edt5.Text);
     fprice     := StrToFloat(edt11.Text);



      with dmEcoFriendly do
      begin

                                                            // inserting record
        tblE_Bikes.Insert;
        tblE_Bikes['ProductID']      := pID ;
        tblE_Bikes['BikeName']       := sbikeName;
        tblE_Bikes['stock']          := iStock ;
        tblE_Bikes['Price']          := fprice ;
        tblE_Bikes['Gallery']        := gallery ;


        tblE_Bikes.Post;
      end;


        MessageDlg('Hello, ' + sbikeName + ' has been succesfully added', mtInformation, [mbOK],0);

end;

procedure TForm4.btn2Click(Sender: TObject);
  var
  sID: Integer;
  RecordFound : Boolean;
begin

   sID := strtoint(edtpayment.Text);

      with dmEcoFriendly do
      begin

         tblModels.First;
         RecordFound := False; // Initialize the flag

            while (not tblModels.Eof) do
            begin
              if tblModels['Model'] = sID then
              begin
                 RecordFound := True; // Set the flag to indicate the record was found
                 MessageDlg('ARE YOU SURE YOU WANT TO DELETE ' + tblModels['Model'], mtWarning, [mbYes], 0);
                 tblModels.Delete;
                 MessageDlg(tblModels['Model']+ ' has been successfully deleted', mtInformation, [mbOK], 0);
                 Exit; // Exit the loop since the record was found and deleted
              end;

             tblModels.Next;
            end;

              if not RecordFound then
              begin
               // Display an error message if the record was not found
               MessageDlg('Record not found', mtError, [mbOK], 0);
              end;

      end;


end;

procedure TForm4.btn3Click(Sender: TObject);
 var
 sBkeName, sStock : string;

begin

    sBkeName := edt9.Text;
    sStock   := edt8.Text;

      with dmEcoFriendly do
      begin
       qryE_Bikes.SQL.Clear;
       qryE_Bikes.SQL.Add('UPDATE tblE_Bikes');
       qryE_Bikes.SQL.Add('SET Stock = stock + ' + QuotedStr(sStock));
       qryE_Bikes.SQL.Add('WHERE BikeName =' + QuotedStr(sBkeName));
       qryE_Bikes.ExecSQL;
      end;

      ShowMessage('SUCCESSFULLY INCREASED' + sBkeName + ' BY ' +sStock+ ' UNITS.');
end;

procedure TForm4.btnADDvehicleClick(Sender: TObject);
 var
 vID : Integer;
 sMake , sCOO : string;
begin
   if edtmodel.Text = '' then
     begin
      MessageDlg('Please enter a VehicleID for the New Vehicle', mtError, [mbOK],0) ;
      Exit;
     end;


     if edtmodel6.Text = '' then
     begin
      MessageDlg('Please enter the Make of the vehicle' , mtError, [mbOK],0) ;
      Exit;
     end;


     if edtmodel8.Text = '' then
     begin
      MessageDlg('Please enter the counry of origin for the vehicle', mtError, [mbOK],0) ;
      Exit;
     end;




     vID   := StrToInt(edtmodel.Text);
     sMake := edtmodel6.Text;
     sCOO  := edtmodel8.Text;




      with dmEcoFriendly do
      begin

                                                            // inserting record
        tblVehicles.Insert;
        tblVehicles['VehicleID']         := vID ;
        tblVehicles['Make']              := sMake ;
        tblVehicles['Country_Of_Origin'] := sCOO ;



        tblE_Bikes.Post;
      end;


        MessageDlg('Hello, ' + sMake + ' has been succesfully added', mtInformation, [mbOK],0);
end;

procedure TForm4.btnBACKClick(Sender: TObject);
begin
    frmWelcome.Show;
    Self.Hide;
end;

procedure TForm4.btnBikesClick(Sender: TObject);
begin

       with dmEcoFriendly do
    begin
      qryModels.Close;
      qryModels.SQL.Clear;
      qryModels.SQL.Add('SELECT * FROM tblE_Bikes ');
      qryModels.Open;
    end;
end;

procedure TForm4.btnModelsClick(Sender: TObject);
begin

     with dmEcoFriendly do
    begin
      qryModels.Close;
      qryModels.SQL.Clear;
      qryModels.SQL.Add('SELECT * FROM tblModels ');
      qryModels.Open;
    end;
end;

procedure TForm4.btnpaymentClick(Sender: TObject);
var
  sID: string;
  RecordFound : Boolean;
begin

    repeat
       sID := InputBox('Vehicle Deletion', ' Please enter the VehicleID of the vehicle you wish to delete, it can be found on the DataBase TAB ', '');
    until sID <> '';

      with dmEcoFriendly do
      begin

         tblVehicles.First;
         RecordFound := False; // Initialize the flag

            while (not tblVehicles.Eof) do
            begin
              if tblVehicles['VehicleID'] = sID then
              begin
                 RecordFound := True; // Set the flag to indicate the record was found
                 MessageDlg('ARE YOU SURE YOU WANT TO DELETE ' + tblVehicles['VehicleID'], mtWarning, [mbYes], 0);
                 tblVehicles.Delete;
                 MessageDlg(tblVehicles['VehicleID']+ ' has been successfully deleted', mtInformation, [mbOK], 0);
                 Exit; // Exit the loop since the record was found and deleted
              end;

             tblModels.Next;
            end;

              if not RecordFound then
              begin
               // Display an error message if the record was not found
               MessageDlg('Record not found', mtError, [mbOK], 0);
              end;

      end;


end;

procedure TForm4.btnRegisterClick(Sender: TObject);
 var
 sModel, sBatCap, sRange, sDrvTrn, sBHP, sBtSpce: string;
 iseats, igallery ,vID, b, c: Integer;
 fprice : Real;

begin                          //Inserting Record

     if edtName.Text = '' then
     begin
      MessageDlg('Please enter the models'  + '''s name', mtError, [mbOK],0) ;
      Exit;
     end;


     if edtrange.Text = '' then
     begin
      MessageDlg('Please enter the models'  + '''s range!', mtError, [mbOK],0) ;
      Exit;
     end;


     if edtPrice.Text = '' then
     begin
      MessageDlg('Please enter the price!', mtError, [mbOK],0) ;
      Exit;
     end;


     if cbbdrvetrn.Text = '' then
     begin
      MessageDlg('Please enter the drivetrain of the vehicle', mtError, [mbOK],0) ;
      Exit;
     end;

     sModel   :=  edtName.Text;
     sBatCap  :=  edtbat.Text;
     sRange   :=  edtrange.text;
     sDrvTrn  :=  cbbdrvetrn.Text;
     sBHP     :=  edt1.Text;
     sBtSpce  :=  edt2.Text;
     iseats   :=  StrToInt(edtSeats.Text);
     igallery :=  StrToInt(edtgallery.Text);
     vID      :=  StrToInt(edt3.Text);
     fprice   := StrToFloat(edtPrice.Text);



      with dmEcoFriendly do
      begin

                                                            // inserting record
        tblModels.Insert;
        tblModels['Model']            := sModel ;
        tblModels['BatteryCapacity']  := sBatCap;
        tblModels['Range']            := sRange ;
        tblModels['Drive_train']      := sDrvTrn ;
        tblModels['Horsepower']       := sBHP ;
        tblModels['Boot_Space']       := sBtSpce ;
        tblModels['Seats']            := iseats ;
        tblModels['Gallery']          := igallery  ;
        tblModels['VehicleID']        := vID;
        tblModels['Vehicle_Price']    := fprice ;

        tblModels.Post;
      end;


        MessageDlg('Hello, ' + sModel + ' has been succesfully added', mtInformation, [mbOK],0);

end;


procedure TForm4.btnVehiclesClick(Sender: TObject);
begin

     with dmEcoFriendly do
    begin
      qryModels.Close;
      qryModels.SQL.Clear;
      qryModels.SQL.Add('SELECT * FROM tblVehicles ');
      qryModels.Open;
    end;
end;

end.
