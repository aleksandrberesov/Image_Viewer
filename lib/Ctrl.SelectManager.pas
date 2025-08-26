unit Ctrl.SelectManager;

interface

uses
System.Classes,
System.SysUtils,
Intf.SelectManager;

type
  TSelectManagerController = class(TInterfacedObject, ISelectManager)
  private
    FRepeatSelected: Boolean;
    FUnselected: Boolean;
    FSelected: ISelectedControl;
    FOnChange: TNotifyEvent;
    FActive: Boolean;
    procedure OnItemPressedChange(Sender: TObject);
    procedure OnItemClick(Sender: TObject);
    procedure SetSelected(ASelected: ISelectedControl);
    procedure SetActive(const Value: Boolean);
    procedure DoChange;
  public
    constructor Create;
    procedure Add(AItem: ISelectedControl);
    property Selected: ISelectedControl read FSelected write SetSelected;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property RepeatSelected: Boolean read FRepeatSelected write FRepeatSelected;
    property Unselected: Boolean read FUnselected write FUnselected;
    property Active: Boolean read FActive write SetActive;
  end;

implementation

{ TSelectedManager }

procedure TSelectManagerController.Add(AItem: ISelectedControl);
begin
  AItem.OnPressedChange:=OnItemPressedChange;
  AItem.OnClick:=OnItemClick;
end;

constructor TSelectManagerController.Create;
begin
  FRepeatSelected:=False;
  FUnselected:=False;
  FActive := True;
end;

procedure TSelectManagerController.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(TObject(Selected));
end;

procedure TSelectManagerController.OnItemClick(Sender: TObject);
var SenderObject: ISelectedControl;
begin
  if not FActive then exit;
  if not Supports(Sender, ISelectedControl, SenderObject) then exit;
  if FUnselected and (TObject(Selected)=Sender) then
    Selected:=nil
  else Selected:=SenderObject;
  DoChange;
end;

procedure TSelectManagerController.OnItemPressedChange(Sender: TObject);
var SenderObject: ISelectedControl;
begin
  if not FActive then exit;
  if not Supports(Sender, ISelectedControl, SenderObject) then exit;
  if (Selected<>nil) and (SenderObject<>Selected) then
  if SenderObject.Pressed then
    Selected.Selected:=False
  else
    Selected.Selected:=not SenderObject.Selected;
end;

procedure TSelectManagerController.SetActive(const Value: Boolean);
begin
  FActive := Value;
end;

procedure TSelectManagerController.SetSelected(ASelected: ISelectedControl);
begin
  if (ASelected<>FSelected) or FRepeatSelected then
  begin
    if FSelected<>nil then
    begin
      FSelected.Selected:=False;
    end;
    FSelected:=ASelected;
    if FSelected<>nil then FSelected.Selected:=True;
  end;
end;

end.
