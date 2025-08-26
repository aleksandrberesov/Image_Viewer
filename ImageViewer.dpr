program ImageViewer;

uses
  System.StartUpCopy,
  FMX.Forms,
  Form.Main in 'Form\Form.Main.pas' {ImageViewerForm},
  Frame.DirectoriesTree in 'Frame\Frame.DirectoriesTree.pas' {DirectoriesTreeFrame: TFrame},
  Lib.Win in 'lib\Lib.Win.pas',
  Frame.Previewer in 'Frame\Frame.Previewer.pas' {PreviewerFrame: TFrame},
  Frame.BaseFrame in 'Frame\Frame.BaseFrame.pas' {BaseFrame: TFrame},
  Lib.SearchEngine in 'lib\Lib.SearchEngine.pas',
  Intf.Manager in 'Interface\Intf.Manager.pas',
  Intf.SearchEngine in 'Interface\Intf.SearchEngine.pas',
  Lib.Types in 'lib\Lib.Types.pas',
  Lib.Utils in 'lib\Lib.Utils.pas',
  Frame.FolderItem in 'Frame\Frame.FolderItem.pas' {FolderItemFrame: TFrame},
  Intf.SelectManager in 'Interface\Intf.SelectManager.pas',
  Ctrl.SelectManager in 'lib\Ctrl.SelectManager.pas',
  Frame.ImageItem in 'Frame\Frame.ImageItem.pas' {ImageItemFrame: TFrame},
  Frame.SelectedTab in 'Frame\Frame.SelectedTab.pas' {SelectedTab: TFrame},
  Lib.Graphics in 'lib\Lib.Graphics.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TImageViewerForm, ImageViewerForm);
  Application.Run;
end.
