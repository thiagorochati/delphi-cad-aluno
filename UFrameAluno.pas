unit UFrameAluno;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Objects, FMX.Controls.Presentation;

type
  TFrameAluno = class(TFrame)
    Rectangle1: TRectangle;
    Label1: TLabel;
    Label2: TLabel;
    Image1: TImage;
    ImgAlterar: TImage;
    ImgDeletar: TImage;
    procedure ImgDeletarClick(Sender: TObject);
    procedure ImgAlterarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.fmx}

uses Unit1;

procedure TFrameAluno.ImgAlterarClick(Sender: TObject);
begin
  Form1.AlterarAluno(ImgAlterar.Tag);
end;

procedure TFrameAluno.ImgDeletarClick(Sender: TObject);
begin
  Form1.ExcluirAluno(ImgDeletar.Tag);
end;

end.
