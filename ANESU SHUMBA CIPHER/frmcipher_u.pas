unit frmcipher_u;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, frmencrypt_u , frmdecrypt_u;

type
  Tfrmcipher = class(TForm)
    pnl1: TPanel;
    lblhead: TLabel;
    btnencrypt: TButton;
    btndecrypt: TButton;
    BitBtn1: TBitBtn;
    lblfoot: TLabel;
    procedure btnencryptClick(Sender: TObject);
    procedure btndecryptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmcipher: Tfrmcipher;

implementation

{$R *.dfm}

procedure Tfrmcipher.btnencryptClick(Sender: TObject);
begin
  frmencrypt.Show;
  self.Hide;
end;

procedure Tfrmcipher.btndecryptClick(Sender: TObject);
begin
  frmdecrypt.Show;
  self.Hide;
end;

end.
