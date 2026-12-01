unit Unit1;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.TabControl, FMX.Edit, FMX.Objects,
  System.Actions, FMX.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait, Data.DB,
  FireDAC.Comp.Client, System.IOUtils, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TForm1 = class(TForm)
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    VertAluno: TVertScrollBox;
    Rectangle1: TRectangle;
    Label1: TLabel;
    Rectangle2: TRectangle;
    Image1: TImage;
    Rectangle3: TRectangle;
    Label2: TLabel;
    Image2: TImage;
    ActionList1: TActionList;
    MudaAba: TChangeTabAction;
    Rectangle4: TRectangle;
    Rectangle5: TRectangle;
    Label3: TLabel;
    Image4: TImage;
    Rectangle6: TRectangle;
    Label4: TLabel;
    EditNome: TEdit;
    Rectangle7: TRectangle;
    Label5: TLabel;
    EditEmail: TEdit;
    RecGravarAluno: TRectangle;
    Label6: TLabel;
    FDConnection: TFDConnection;
    Rectangle9: TRectangle;
    Label7: TLabel;
    EditRM: TEdit;
    QDados: TFDQuery;
    RecInfo: TRectangle;
    Label8: TLabel;
    Image3: TImage;
    TimerInfo: TTimer;
    procedure Rectangle1Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FDConnectionAfterConnect(Sender: TObject);
    procedure RecGravarAlunoClick(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure TimerInfoTimer(Sender: TObject);
    procedure Image3Click(Sender: TObject);
  private
    { Private declarations }
    procedure AtualizaAluno; //Ctrl + Shift + C
  public
    { Public declarations }
    procedure ExcluirAluno(Codigo: integer);
    procedure AlterarAluno(Codigo: integer);
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

uses UFrameAluno;

procedure TForm1.AlterarAluno(Codigo: integer);
begin
  RecInfo.Visible := False;

  QDados.Close;
  QDados.SQL.Clear;
  QDados.SQL.Add('SELECT * FROM ALUNO WHERE ID_ALUNO =:CODIGO');
  QDados.ParamByName('CODIGO').Value := Codigo;
  QDados.Open;

  EditRM.Text    := QDados.FieldByName('RM').AsString;
  EditNome.Text  := QDados.FieldByName('NOME').AsString;
  EditEmail.Text := QDados.FieldByName('EMAIL').AsString;

  RecGravarAluno.Tag := Codigo;

  MudaAba.Tab := TabItem2;
  MudaAba.ExecuteTarget(self);
end;

procedure TForm1.AtualizaAluno;
var
  i : integer;
  Frame: TFrameAluno;
begin
  VertAluno.BeginUpdate;

  //Limpando todos os itens do VertScrollBox
  for i := VertAluno.Content.ChildrenCount - 1 downto 0 do
    if VertAluno.Content.Children[i] is TFrame then
      TFrame(VertAluno.Content.Children[i]).DisposeOf;

  QDados.Close;
  QDados.SQL.Clear;
  QDados.SQL.Add('SELECT * FROM ALUNO ORDER BY NOME');
  QDados.Open;

  While not QDados.Eof do
  begin
    Frame := TFrameAluno.Create(nil);

    Frame.Label1.Text := QDados.FieldByName('NOME').AsString;
    Frame.Label2.Text := QDados.FieldByName('EMAIL').AsString;

    Frame.ImgAlterar.Tag := QDados.FieldByName('ID_ALUNO').AsInteger;
    Frame.ImgDeletar.Tag := QDados.FieldByName('ID_ALUNO').AsInteger;

    Frame.Align := TAlignLayout.Top;
    VertAluno.AddObject(Frame);

    QDados.Next;
  end;
  VertAluno.EndUpdate;
end;

procedure TForm1.ExcluirAluno(Codigo: integer);
begin
  QDados.Close;
  QDados.SQL.Clear;
  QDados.SQL.Add('DELETE FROM ALUNO WHERE ID_ALUNO =:CODIGO');
  QDados.ParamByName('CODIGO').Value := Codigo;
  QDados.ExecSQL;

  AtualizaAluno;
end;

procedure TForm1.FDConnectionAfterConnect(Sender: TObject);
begin
  var Aux : String;

  Aux := 'CREATE TABLE IF NOT EXISTS ALUNO (' +
         ' ID_ALUNO INTEGER,' +
         ' NOME TEXT,' +
         ' EMAIL TEXT, ' +
         ' RM TEXT, ' +
         ' PRIMARY KEY (ID_ALUNO) )';

  FDConnection.ExecSQL(Aux);
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  FDConnection.Params.Values['Database'] := System.IOUtils.TPath.GetDocumentsPath +
     '/BDAula.SQL';

  AtualizaAluno;

  TabControl1.ActiveTab := TabItem1;
  TabControl1.TabPosition := TTabPosition.None;
end;

procedure TForm1.Image1Click(Sender: TObject);
begin
  AtualizaAluno;
end;

procedure TForm1.Image3Click(Sender: TObject);
begin
  RecInfo.Visible := False;
end;

procedure TForm1.Image4Click(Sender: TObject);
begin
  MudaAba.Tab := TabItem1;
  MudaAba.ExecuteTarget(Self);
end;

procedure TForm1.Rectangle1Click(Sender: TObject);
begin
  RecGravarAluno.Tag := 0;
  RecInfo.Visible := False; //Deixo invisivel

  MudaAba.Tab := TabItem2;
  MudaAba.ExecuteTarget(Self);
end;

procedure TForm1.TimerInfoTimer(Sender: TObject);
begin
  RecInfo.Visible   := False;
  TimerInfo.Enabled := False;
end;

procedure TForm1.RecGravarAlunoClick(Sender: TObject);
begin
  Var Aux : String;

  //Estamos inserindo
  if RecGravarAluno.Tag = 0 then
  begin
    Aux := 'INSERT INTO ALUNO (RM, NOME, EMAIL) VALUES (:RM, :NOME, :EMAIL)';

    QDados.Close;
    QDados.SQL.Clear;
    QDados.SQL.Add(Aux);
    QDados.ParamByName('RM').Value    := EditRM.Text;
    QDados.ParamByName('NOME').Value  := EditNome.Text;
    QDados.ParamByName('EMAIL').Value := EditEmail.Text;
    QDados.ExecSQL;

    RecInfo.Visible   := True; //Deixo visivel
    TimerInfo.Enabled := True;
  end
  else
  begin
    Aux := 'UPDATE ALUNO SET' +
           ' RM =:RM,' +
           ' NOME =:NOME, ' +
           ' EMAIL =:EMAIL' +
           ' WHERE ID_ALUNO =:CODIGO';
    QDados.Close;
    QDados.SQL.Clear;
    QDados.SQL.Add(Aux);
    QDados.ParamByName('RM').Value    := EditRM.Text;
    QDados.ParamByName('NOME').Value  := EditNome.Text;
    QDados.ParamByName('EMAIL').Value := EditEmail.Text;
    QDados.ParamByName('CODIGO').Value := RecGravarAluno.Tag;
    QDados.ExecSQL;

    MudaAba.Tab := TabItem1;
    MudaAba.ExecuteTarget(Self);
  end;

  AtualizaAluno;
  EditRM.Text    := '';
  EditNome.Text  := '';
  EditEmail.Text := '';
end;

end.
