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
      function GetIdade(const AData: TDate): Integer;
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
    btnAcessarPropriedades: TButton;
    btnAcessarMetodo: TButton;
    cbListaDeClientes: TComboBox;
    procedure btnCriarObjetoClick(Sender: TObject);
    procedure btnRemoverObjetoClick(Sender: TObject);
    procedure RemoverObjetos;
    procedure FormDestroy(Sender: TObject);
    procedure btnAcessarPropriedadesClick(Sender: TObject);
    procedure btnAcessarMetodoClick(Sender: TObject);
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
  System.DateUtils,
  uPessoa;

{$R *.dfm}

{ TCliente }
function TCliente.GetIdade(const AData: TDate): Integer;
begin
  Result := YearOf(AData) - FAnoNascimento;
end;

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
  cbListaDeClientes.Items.Objects[LIndex].Free;
  cbListaDeClientes.Items.Delete(LIndex);

  if cbListaDeClientes.Items.Count = 0 then
    cbListaDeClientes.Clear;

end;

procedure TfView.btnAcessarMetodoClick(Sender: TObject);
var
  LIndex: Integer;
  LCliente: TCliente;
  LTexto: String;
begin
  LIndex    := cbListaDeClientes.ItemIndex;
  LCliente  := TCliente(cbListaDeClientes.Items.Objects[LIndex]);
  LTexto    := LCliente.GetIdade(Now).ToString;
  
  ShowMessage(LTexto);
end;

procedure TfView.btnAcessarPropriedadesClick(Sender: TObject);
var
  LIndex: Integer;
  LCliente: TCliente;
  LTexto: String;
begin
  LIndex    := cbListaDeClientes.ItemIndex;
  LCliente  := TCliente(cbListaDeClientes.Items.Objects[LIndex]);
  LTexto    := LCliente.AnoNascimento.ToString;
  
  ShowMessage(LTexto);
end;

procedure TfView.CriarObjeto;
begin
  FCliente := TCliente.Create();
end;

procedure TfView.FormDestroy(Sender: TObject);
begin
  Self.RemoverObjetos();
end;

procedure TfView.GravarDados;
begin
  FCliente.Nome := edNome.Text;
  FCliente.AnoNascimento := StrToIntDef(edAnoNascimento.Text, 0);
end;

procedure TfView.RemoverObjetos;
var
  I: Integer;
begin
  if cbListaDeClientes.Items.Count = 0 then
    Exit();

  for I := 0 to Pred(cbListaDeClientes.Items.Count) do
    cbListaDeClientes.Items.Objects[I].Free;
  
end;

end.
