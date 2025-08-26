unit Intf.SelectManager;

interface

uses

System.Classes;

type
  IPressedControl = interface
  ['{ECD12862-7B04-4749-A627-DC6628F89957}']
    function GetPressed: Boolean;
    property Pressed: Boolean read GetPressed;
  end;

  ISelectedControl = interface(IPressedControl)
  ['{1B871DC5-9AC8-4E1D-B9A0-861760D487CC}']
    function GetOnPressedChange: TNotifyEvent;
    procedure SetOnPressedChange(Value: TNotifyEvent);
    function GetOnClick: TNotifyEvent;
    procedure SetOnClick(Value: TNotifyEvent);
    function GetSelected: Boolean;
    procedure SetSelected(Value: Boolean);
    property OnPressedChange: TNotifyEvent read GetOnPressedChange write SetOnPressedChange;
    property OnClick: TNotifyEvent read GetOnClick write SetOnClick;
    property Selected: Boolean read GetSelected write SetSelected;
  end;

  ISelectManager = interface
    procedure Add(AItem: ISelectedControl);
  end;

implementation

end.
