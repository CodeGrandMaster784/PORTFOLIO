unit frmdecrypt_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons;

type
  Tfrmdecrypt = class(TForm)
    pnlface: TPanel;
    btnback1: TButton;
    btndecrypt: TButton;
    pnlhead2: TPanel;
    Label1: TLabel;
    edtsc2: TEdit;
    edtdecrypt: TEdit;
    lblm2: TLabel;
    mmodisplay: TMemo;
    BitBtn1: TBitBtn;
    procedure btnback1Click(Sender: TObject);
    procedure btndecryptClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmdecrypt: Tfrmdecrypt;

implementation

  uses frmcipher_u;

{$R *.dfm}

procedure Tfrmdecrypt.BitBtn1Click(Sender: TObject);
begin
  edtsc2.Clear;
  mmodisplay.Clear;
  edtdecrypt.Clear;
end;

procedure Tfrmdecrypt.btnback1Click(Sender: TObject);
begin
  frmcipher.Show;
  self.Hide;
end;

procedure Tfrmdecrypt.btndecryptClick(Sender: TObject);
var
  sInput: string;
  iCount, iLength ,iSecretCode : Integer;
begin

  //input
  iSecretCode   := StrToInt (edtsc2.Text);
  sInput        := edtdecrypt.Text;
  iLength       := Length(sInput);

  //processing

FOR iCount := 1 to iLength do
 begin
  sInput[iCount] := chr(ord(sInput[iCount])-isecretcode);
 end;
  //output

  mmodisplay.Lines.Add (sInput);
end;

end.
