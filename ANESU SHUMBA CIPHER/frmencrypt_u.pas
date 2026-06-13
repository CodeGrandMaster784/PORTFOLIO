unit frmencrypt_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons;

type
  Tfrmencrypt = class(TForm)
    btnback2: TButton;
    pnlencrypt: TPanel;
    edtencrypt: TEdit;
    btne: TButton;
    mmohash: TMemo;
    lblm1: TLabel;
    edtsc: TEdit;
    Label2: TLabel;
    pnlhead1: TPanel;
    BitBtn1: TBitBtn;
    procedure btnback2Click(Sender: TObject);
    procedure btneClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmencrypt: Tfrmencrypt;

implementation

  uses frmcipher_u;

{$R *.dfm}

procedure Tfrmencrypt.BitBtn1Click(Sender: TObject);
begin
  edtsc.Clear;
  mmohash.Clear;
  edtencrypt.Clear;
end;

procedure Tfrmencrypt.btnback2Click(Sender: TObject);
begin
  frmcipher.Show;
  self.Hide;
end;

procedure Tfrmencrypt.btneClick(Sender: TObject);
var
  sInput: string;
  iCount, iLength , iSecretCode: Integer;
begin
  //input

  iSecretCode   := StrToInt (edtsc.Text);
  sInput        := edtencrypt.Text;
  iLength       := Length(sInput);

  //processing

FOR iCount := 1 to iLength do
 begin
  sInput[iCount] := chr(ord(sInput[iCount])+isecretcode);
 end;
  //output

  mmohash.Lines.Add (sInput);


end;

end.
