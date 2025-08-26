unit Frame.Previewer;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  System.Math,
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  Frame.BaseFrame,
  Intf.SearchEngine, FMX.Layouts,
  Frame.ImageItem,
  Ctrl.SelectManager,
  Intf.SelectManager;

type
  TPreviewerFrame = class(TBaseFrame)
    ScrollBox: TFramedVertScrollBox;
    Grid: TGridLayout;
  private
    FSketches:  array of TImageItemFrame;
    FSelectedManager: TSelectManagerController;
    IManager: ISelectManager;
  private
    procedure OnImageSelected(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ShowFrame(const AParent: TFmxObject); override;
    procedure ShowSketches(ASearch: ISearchEngine);
  end;

implementation

{$R *.fmx}

{ TPreviewerFrame }

constructor TPreviewerFrame.Create(AOwner: TComponent);
begin
  inherited;
  Grid.ItemHeight:=200;
  Grid.ItemWidth:=200;
  FSketches:=[];
  FSelectedManager:=TSelectManagerController.Create;
  IManager:= FSelectedManager;
  FSelectedManager.OnChange:=OnImageSelected;
end;

destructor TPreviewerFrame.Destroy;
begin
  inherited;
end;

procedure TPreviewerFrame.OnImageSelected(Sender: TObject);
begin

end;

procedure TPreviewerFrame.ShowFrame(const AParent: TFmxObject);
begin
  inherited;

end;

procedure TPreviewerFrame.ShowSketches(ASearch: ISearchEngine);
var I: Integer;
    F: TImageItemFrame;
begin
  if Length(FSketches)>0 then
    for I := 0 to Length(FSketches)-1 do
      FSketches[I].Free;
  FSketches:=[];
  for I := 0 to ASearch.Count-1 do
    begin
      F:=TImageItemFrame.Create(self, ASearch.Files[I], FSelectedManager);
      F.Parent:=Grid;
      FSketches:=FSketches+[F];
    end;
  Grid.Height:=Grid.ItemHeight*Ceil(Length(FSketches)/(Grid.Width/Grid.ItemWidth));
end;

end.
