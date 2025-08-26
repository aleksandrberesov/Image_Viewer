unit Frame.DirectoriesTree;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  Frame.BaseFrame, FMX.Controls.Presentation, FMX.ScrollBox, FMX.Memo,
  FMX.Layouts,
  Frame.FolderItem,
  Lib.SearchEngine,
  Intf.SearchEngine,
  Ctrl.SelectManager,
  Intf.SelectManager,
  Lib.Types;

type
  TDirectoriesTreeFrame = class(TBaseFrame)
    ScrollBox: TFramedVertScrollBox;
  private
    IRootSearch: ISearchEngine;
    FRootSearch: TSearchEngine;
    FSelectedManager: TSelectManagerController;
  private
    FOnChange: TOnSearchSelected;
    procedure OnFolderSelected(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ShowFrame(const AParent: TFmxObject); override;
  public
    property OnChange: TOnSearchSelected read FOnChange write FOnChange;
  end;

implementation

{$R *.fmx}

{ TDirectoriesTreeFrame }

constructor TDirectoriesTreeFrame.Create(AOwner: TComponent);
begin
  inherited;
  FSelectedManager:=TSelectManagerController.Create;
  FSelectedManager.OnChange:=OnFolderSelected;
end;

destructor TDirectoriesTreeFrame.Destroy;
begin
  inherited;
end;

procedure TDirectoriesTreeFrame.OnFolderSelected(Sender: TObject);
begin
  if Assigned(FOnChange) then FOnChange(TFolderItemFrame(Sender).Search);
end;

procedure TDirectoriesTreeFrame.ShowFrame(const AParent: TFmxObject);
begin
  inherited;
  FRootSearch:=TSearchEngine.Create('E:\',
                                    ['*.png', '*.bmp', '*.jpeg'],
                                    nil,
                                    procedure(Sender: TObject)
                                    var F: TFolderItemFrame;
                                      begin
                                        F:=TFolderItemFrame.Create(self, TSearchEngine(Sender), FSelectedManager);
                                        F.Parent:=ScrollBox;
                                      end
                                   );
  IRootSearch:=FRootSearch;
end;

end.
