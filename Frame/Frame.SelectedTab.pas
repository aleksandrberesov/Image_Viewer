unit Frame.SelectedTab;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  Intf.SelectManager;

type
  TSelectedTab = class(TFrame, ISelectedControl)
  protected
    FSelected: Boolean;
    FOnPressedChange: TNotifyEvent;
    FOnClick: TNotifyEvent;
    FPressed: Boolean;
    FManager: ISelectManager;
  protected //ISelectedControl
    function GetOnPressedChange: TNotifyEvent;
    procedure SetOnPressedChange(Value: TNotifyEvent);
    function GetOnClick: TNotifyEvent;
    procedure SetOnClick(Value: TNotifyEvent);
    function GetSelected: Boolean;
    procedure SetSelected(Value: Boolean);
    function GetPressed: Boolean;
  protected
    procedure DoUpdate; virtual;
    procedure DoClick; virtual;
  public
    constructor Create(AOwner: TComponent; AManager: ISelectManager = nil); reintroduce;
  end;

implementation

{$R *.fmx}

{ TSelectedTab }

constructor TSelectedTab.Create(AOwner: TComponent; AManager: ISelectManager);
begin
  inherited Create(AOwner);
  FManager:=AManager;
  if AManager<>nil then
    AManager.Add(Self);
end;

procedure TSelectedTab.DoClick;
begin
  if Assigned(FOnClick) then FOnClick(Self);
end;

procedure TSelectedTab.DoUpdate;
begin

end;

function TSelectedTab.GetOnClick: TNotifyEvent;
begin
  Result:=FOnClick;
end;

function TSelectedTab.GetOnPressedChange: TNotifyEvent;
begin
  Result:=FOnPressedChange;
end;

function TSelectedTab.GetPressed: Boolean;
begin
  Result:=FPressed;
end;

function TSelectedTab.GetSelected: Boolean;
begin
  Result:=FSelected;
end;

procedure TSelectedTab.SetOnClick(Value: TNotifyEvent);
begin
  FOnClick:=Value;
end;

procedure TSelectedTab.SetOnPressedChange(Value: TNotifyEvent);
begin
  FOnPressedChange:=Value;
end;

procedure TSelectedTab.SetSelected(Value: Boolean);
begin
  if FSelected<>Value then
    begin
      FSelected:=Value;
      DoUpdate;
    end
end;

end.
