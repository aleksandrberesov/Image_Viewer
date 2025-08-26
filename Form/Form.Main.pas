unit Form.Main;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  FMX.Types,
  FMX.Controls,
  FMX.Forms,
  FMX.Graphics,
  FMX.Dialogs,
  FMX.Layouts,
  FMX.Controls.Presentation,
  FMX.StdCtrls,
  Frame.DirectoriesTree,
  Frame.Previewer,
  Lib.Win,
  Intf.SearchEngine;

type
  TImageViewerForm = class(TForm)
    Grid: TGridPanelLayout;
  private
    FDirectoriesTree: TDirectoriesTreeFrame;
    FPreviewerFrame: TPreviewerFrame;
  private
    procedure UpdateTitle;
    procedure DoChangeDirectory(ASearch: ISearchEngine);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeforeDestruction; override;
  end;

var ImageViewerForm: TImageViewerForm = nil;

implementation

{$R *.fmx}

{ TImageViewerForm }

procedure TImageViewerForm.BeforeDestruction;
begin
  inherited;

end;

constructor TImageViewerForm.Create(AOwner: TComponent);
begin
  inherited;
  UpdateTitle;

  FDirectoriesTree:=TDirectoriesTreeFrame.Create(Self);
  FDirectoriesTree.ShowFrame(Grid);
  FDirectoriesTree.Margin:=5;
  FDirectoriesTree.OnChange:=DoChangeDirectory;

  FPreviewerFrame:=TPreviewerFrame.Create(Self);
  FPreviewerFrame.ShowFrame(Grid);
  FPreviewerFrame.Margin:=5;
end;

destructor TImageViewerForm.Destroy;
begin

  inherited;
end;

procedure TImageViewerForm.DoChangeDirectory(ASearch: ISearchEngine);
begin
  FPreviewerFrame.ShowSketches(ASearch);
end;

procedure TImageViewerForm.UpdateTitle;
begin
  Application.Title:='Image Viewer'+' ['+GetFileInfo.FileVersion+']';
  Caption:=Application.Title;
end;

end.
