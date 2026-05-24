object fView: TfView
  Left = 0
  Top = 0
  Caption = 'fView'
  ClientHeight = 299
  ClientWidth = 662
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnDestroy = FormDestroy
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 11
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object Label2: TLabel
    Left = 353
    Top = 11
    Width = 105
    Height = 15
    Caption = 'Ano de Nascimento'
  end
  object edNome: TEdit
    Left = 8
    Top = 32
    Width = 339
    Height = 23
    TabOrder = 0
  end
  object edAnoNascimento: TEdit
    Left = 353
    Top = 32
    Width = 113
    Height = 23
    TabOrder = 1
  end
  object btnCriarObjeto: TButton
    Left = 485
    Top = 11
    Width = 169
    Height = 25
    Caption = 'Criar Objetos'
    TabOrder = 2
    OnClick = btnCriarObjetoClick
  end
  object btnRemoverObjeto: TButton
    Left = 485
    Top = 42
    Width = 169
    Height = 25
    Caption = 'Remover Objetos'
    TabOrder = 3
    OnClick = btnRemoverObjetoClick
  end
  object btnAcessarPropriedades: TButton
    Left = 485
    Top = 73
    Width = 169
    Height = 25
    Caption = 'Acessar Propriedades'
    TabOrder = 4
    OnClick = btnAcessarPropriedadesClick
  end
  object btnAcessarMetodo: TButton
    Left = 485
    Top = 104
    Width = 169
    Height = 25
    Caption = 'Acessar Metodo'
    TabOrder = 5
    OnClick = btnAcessarMetodoClick
  end
  object cbListaDeClientes: TComboBox
    Left = 8
    Top = 74
    Width = 458
    Height = 23
    TabOrder = 6
  end
end
