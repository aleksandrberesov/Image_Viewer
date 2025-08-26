unit Frame.BaseFrame;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  System.Generics.Collections,
  FMX.Types,
  FMX.Graphics,
  FMX.Controls,
  FMX.Forms,
  FMX.Dialogs,
  FMX.StdCtrls,
  FMX.Layouts,
  FMX.Objects,
  FMX.Controls.Presentation;

type
  TBaseFrame = class(TFrame)
  private
    FShowAlign: TAlignLayout;
    FOnClose: TNotifyEvent;
    FOnHide: TNotifyEvent;
    FOnShow: TNotifyEvent;
    FBlocked: Boolean;
    FMargin: Integer;
    procedure SetMargin(const Value: Integer);
  protected
    FShown: Boolean;
  protected
    procedure DoHide;
    procedure DoShow;
    procedure DoClose; virtual;
    procedure SetBlock(const AValue: Boolean); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Release; override;
    procedure ShowFrame(const AParent: TFmxObject); overload; virtual;
    class procedure ShowFrame(const AControl: TControl; AParent: TFmxObject); overload; static;
    procedure HideFrame; virtual;
    procedure CloseFrame; virtual;
    procedure BringToFront; override;
    procedure ApplyStyle; virtual;
    procedure UpdateColors; virtual;
    property ShowAlign: TAlignLayout read FShowAlign write FShowAlign;
    property OnShow: TNotifyEvent read FOnShow write FOnShow;
    property OnHide: TNotifyEvent read FOnHide write FOnHide;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
    property Blocked: Boolean read FBlocked write SetBlock;
    property Margin: Integer read FMargin write SetMargin;
    property IsDisplayed: boolean read FShown;
  end;

implementation

{$R *.fmx}

constructor TBaseFrame.Create(AOwner: TComponent);
begin
  inherited;
  FShown:=false;
  FShowAlign:=TAlignLayout.Client;
end;

destructor TBaseFrame.Destroy;
begin
  inherited;
end;

procedure TBaseFrame.Release;
begin
  Name:='';
  inherited Release;
end;

procedure TBaseFrame.CloseFrame;
begin
  DoClose;
  Release;
end;

procedure TBaseFrame.BringToFront;
begin
  inherited;
  Repaint;
end;

procedure TBaseFrame.DoShow;
begin
  if Assigned(FOnShow) then FOnShow(Self);
end;

procedure TBaseFrame.DoClose;
begin
  if Assigned(FOnClose) then FOnClose(Self);
end;

procedure TBaseFrame.DoHide;
begin
  if Assigned(FOnHide) then FOnHide(Self);
end;

procedure TBaseFrame.HideFrame;
begin
  Parent:=nil;
  DoHide;
  FShown:=false;
end;

procedure TBaseFrame.UpdateColors;
begin
end;

procedure TBaseFrame.SetBlock(const AValue: Boolean);
begin
  FBlocked := AValue;
end;

procedure TBaseFrame.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  Self.Margins:=TBounds.Create(RectF(Value, Value, Value, Value));
end;

procedure TBaseFrame.ApplyStyle;
begin
end;

procedure TBaseFrame.ShowFrame(const AParent: TFmxObject);
begin
  ShowFrame(Self,AParent);
  DoShow;
  FShown:=true;
end;

class procedure TBaseFrame.ShowFrame(const AControl: TControl; AParent: TFmxObject);
begin
  if Assigned(AControl) then
    begin
      AControl.Parent := AParent;
      if AControl is TBaseFrame then
        AControl.Align := TBaseFrame(AControl).ShowAlign
      else
        AControl.Align := TAlignLayout.Client;
      if AParent<>nil then
        begin
          AControl.BringToFront;
          AParent.BringToFront;
        end;
    end;
end;

end.
