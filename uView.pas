unit uView;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TCliente = class
    strict private
      FAnoNascimento: Integer;
      FNome: string;
      procedure SetAnoNascimento(const Value: Integer);
      procedure SetNome(const Value: string);
    public
      property Nome: string read FNome write SetNome;
      property AnoNascimento: Integer read FAnoNascimento write SetAnoNascimento;
  end;

  TfView = class(TForm)
    edNome: TEdit;
    edAnoNascimento: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    btnCriarObjeto: TButton;
    btnRemoverObjeto: TButton;
    Button3: TButton;
    Button4: TButton;
    cbListaDeClientes: TComboBox;
    procedure btnCriarObjetoClick(Sender: TObject);
    procedure btnRemoverObjetoClick(Sender: TObject);
  private
    FCliente: TCliente;

    procedure CriarObjeto();
    procedure GravarDados();
    procedure AdicionarNaLista();
  public
    { Public declarations }
  end;

var
  fView: TfView;

implementation

uses
  uPessoa;

{$R *.dfm}

{ TCliente }

procedure TCliente.SetAnoNascimento(const Value: Integer);
begin
  FAnoNascimento := Value;
end;

procedure TCliente.SetNome(const Value: string);
begin
  FNome := Value;
end;

procedure TfView.AdicionarNaLista;
begin
  cbListaDeClientes.AddItem(FCliente.Nome, FCliente);
  cbListaDeClientes.ItemIndex := Pred(cbListaDeClientes.Items.Count);
end;

procedure TfView.btnCriarObjetoClick(Sender: TObject);
begin
  Self.CriarObjeto();
  Self.GravarDados();
  Self.AdicionarNaLista();
end;

procedure TfView.btnRemoverObjetoClick(Sender: TObject);
var
  LIndex: Integer;
begin
  LIndex := cbListaDeClientes.ItemIndex;
  cbListaDeClientes.Items.Delete(LIndex);
end;

procedure TfView.CriarObjeto;
begin
  FCliente := TCliente.Create();
end;

procedure TfView.GravarDados;
begin
  FCliente.Nome := edNome.Text;
  FCliente.AnoNascimento := StrToIntDef(edAnoNascimento.Text, 0);
end;

end.
