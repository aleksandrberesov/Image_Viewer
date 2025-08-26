unit Frame.FolderItem;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
    System.Threading,
  System.SyncObjs,
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Layouts, FMX.Controls.Presentation, FMX.Objects,
  Intf.SelectManager,
  Intf.SearchEngine,
  Frame.SelectedTab;

type
  TFolderItemFrame = class(TSelectedTab)
    TitleLabel: TLabel;
    CollapseLayout: TLayout;
    BackRectangle: TRectangle;
    Image: TImage;
    LabelLayout: TLayout;
    AmountLabel: TLabel;
    procedure TitleLabelClick(Sender: TObject);
    procedure ImageClick(Sender: TObject);
    procedure FrameResize(Sender: TObject);
  private const
    Angles: Array[Boolean] of Integer = (0, 270);
    ItemHeight = 25;
  private
    FColor: TAlphaColor;
    FTitle: String;
    FCollapse: Boolean;
    FSearch: ISearchEngine;
    FSubFolders: array of TFolderItemFrame;
    FLoadTasks: array of ITask;
  private
    function GetCollapse: Boolean;
    function GetTitle: String;
    procedure SetCollapse(const Value: Boolean);
    procedure SetTitle(const Value: String);
    procedure DoCollapse(ACollapse: Boolean);
  protected
    procedure DoUpdate; override;
  public
    constructor Create(AOwner: TComponent; ASearch: ISearchEngine = nil; AManager: ISelectManager = nil; AIndex: Integer = 0); reintroduce;
    procedure UpdateHeight;
  public
    property Title: String read GetTitle write SetTitle;
    property Collapse: Boolean read GetCollapse write SetCollapse;
    property Search: ISearchEngine read FSearch;
  end;

implementation

{$R *.fmx}

constructor TFolderItemFrame.Create(AOwner: TComponent; ASearch: ISearchEngine = nil; AManager: ISelectManager = nil; AIndex: Integer = 0);
begin
  inherited Create(AOwner, AManager);
  Align:=TAlignLayout.Top;
  Height:=ItemHeight;
  FColor:=BackRectangle.Fill.Color;
  Name:='FolderItemFrame'+AIndex.ToString;
  Collapse:=false;
  FSubFolders:=[];
  if ASearch<>nil then
    begin
      FSearch:= ASearch;
      Title:=ASearch.DirectoryName;
      AmountLabel.Text:='(Images: '+ASearch.Count.ToString+')';
      CollapseLayout.Visible:=FSearch.CountDir>0;
    end;
end;

procedure TFolderItemFrame.DoCollapse(ACollapse: Boolean);
var I: Integer;
begin
  FCollapse:=ACollapse;
  CollapseLayout.RotationAngle:=Angles[FCollapse];
  if FCollapse then
    begin
      if Length(FSubFolders)=0 then
        begin
          BackRectangle.Align:=TAlignLayout.MostTop;
          TParallel.&For(0,
                         FSearch.CountDir-1,
                         procedure(AIndex :Integer)
                           begin
                              FSearch.Directories[AIndex].Start;
                              TThread.Queue(nil,
                                            procedure
                                              var F: TFolderItemFrame;
                                              begin
                                                F:=TFolderItemFrame.Create(Self,
                                                                           FSearch.Directories[AIndex],
                                                                           FManager,
                                                                           AIndex
                                                                           );
                                                F.Parent:=Self;
                                                F.Margins.Left:=10;
                                                FSubFolders:=FSubFolders+[F];
                                                RecalcSize;
                                              end
                                            );
                           end);
        end;
    end
  else
    begin
      BackRectangle.Align:=TAlignLayout.Top;
      if Length(FSubFolders)>0 then
        for I := 0 to Length(FSubFolders)-1 do
          FSubFolders[I].Free;
      FSubFolders:=[];
      RecalcSize;
    end;
end;

procedure TFolderItemFrame.DoUpdate;
begin
  if FSelected then
    begin
      BackRectangle.Fill.Color:=TAlphaColors.Red;
    end
  else
    begin
      BackRectangle.Fill.Color:=FColor;
    end;
end;

procedure TFolderItemFrame.FrameResize(Sender: TObject);
begin
  UpdateHeight;
end;

function TFolderItemFrame.GetCollapse: Boolean;
begin
  Result:=FCollapse;
end;

function TFolderItemFrame.GetTitle: String;
begin
  Result:=FTitle;
end;

procedure TFolderItemFrame.ImageClick(Sender: TObject);
begin
  DoCollapse(not FCollapse);
end;

procedure TFolderItemFrame.SetCollapse(const Value: Boolean);
begin
  FCollapse:=Value;
  DoCollapse(Value);
end;

procedure TFolderItemFrame.SetTitle(const Value: String);
begin
  FTitle:=Value;
  TitleLabel.Text:=Value;
end;

procedure TFolderItemFrame.TitleLabelClick(Sender: TObject);
begin
  DoClick;
end;

procedure TFolderItemFrame.UpdateHeight;
var I: Integer;
    H: Single;
begin
  H:=0;
  for I := 0 to Length(FSubFolders)-1 do
    H:=H+FSubFolders[I].Height;
  Self.Height:=ItemHeight+H;
  if Self.Parent=nil then exit;
  if Self.Parent is TControl then
    TControl(Self.Parent).RecalcSize;
end;

end.
