unit Frame.ImageItem;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  System.Threading,
  System.SyncObjs,
  FMX.Types,
  FMX.Graphics,
  FMX.Controls,
  FMX.Forms,
  FMX.Dialogs,
  FMX.StdCtrls,
  FMX.Layouts,
  FMX.Controls.Presentation,
  Lib.Graphics,
  Intf.SelectManager,
  Frame.SelectedTab, FMX.Objects;

type
  TImageItemFrame = class(TSelectedTab)
    Grid: TGridPanelLayout;
    ImageLayout: TLayout;
    TitleLabel: TLabel;
    BackRectangle: TRectangle;
    procedure BackRectangleClick(Sender: TObject);
    procedure ImageLayoutPainting(Sender: TObject; Canvas: TCanvas;
      const ARect: TRectF);
  private class var FNumber: Integer;
  private
    FTitle: String;
    FBitmap: TBitmap;
    FLoadTask: ITask;
  private
    function GetTitle: String;
    procedure SetTitle(const Value: String);
  protected
    procedure DoUpdate; override;
  public
    constructor Create(AOwner: TComponent; AName: String; AManager: ISelectManager = nil); reintroduce;
    destructor Destroy; override;
  public
    property Title: String read GetTitle write SetTitle;
  end;

implementation

{$R *.fmx}

procedure TImageItemFrame.BackRectangleClick(Sender: TObject);
begin
  DoClick;
end;

constructor TImageItemFrame.Create(AOwner: TComponent; AName: String; AManager: ISelectManager);
begin
  inherited Create(AOwner, AManager);
  Align:=TAlignLayout.Client;
  Inc(FNumber);
  Name:='ImageItemFrame'+FNumber.ToString;
  Title:=AName;
  ImageLayout.HitTest:=false;
  TitleLabel.HitTest:=false;
  Grid.HitTest:=false;
  FLoadTask := TTask.Create(procedure
                            var APath: String;
                            begin
                              APath:=AName;
                              FBitmap:=TBitmap.CreateFromFile(APath);
                              TThread.Synchronize(nil,
                                                  procedure
                                                    begin
                                                      ImageLayout.Repaint;
                                                    end
                                                  );
                            end);
  FLoadTask.Start;
end;

destructor TImageItemFrame.Destroy;
begin
  TTask.WaitForAny([FLoadTask]);
  FBitmap.Free;
  inherited;
end;

procedure TImageItemFrame.DoUpdate;
begin
  if FSelected then
    begin
      BackRectangle.Stroke.Color:=TAlphaColors.Blue;
    end
  else
    begin
      BackRectangle.Stroke.Color:=TAlphaColors.Null;
    end;

end;

function TImageItemFrame.GetTitle: String;
begin
  Result:=FTitle;
end;

procedure TImageItemFrame.ImageLayoutPainting(Sender: TObject; Canvas: TCanvas;
  const ARect: TRectF);
begin
  if assigned(FBitmap) then
    DrawBitmap(Canvas,
               FBitmap,
               PointF(0,0),
               ImageLayout.Width,
               TTextAlign.Trailing,
               TTextAlign.Trailing
               );
end;

procedure TImageItemFrame.SetTitle(const Value: String);
begin
  FTitle:=Value;
  TitleLabel.Text:=ExtractFileName(Value);
end;

end.
