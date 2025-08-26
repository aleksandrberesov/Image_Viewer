unit Lib.Graphics;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.UIConsts,
  System.Math,
  System.Math.Vectors,
  FMX.Types,
  FMX.Graphics,
  FMX.Controls,
  FMX.Ani,
  FMX.Utils,
  FMX.TextLayout;

procedure DrawBitmap(Canvas: TCanvas; Bitmap: TBitmap; const APoint: TPointF; W: Single; const HAlign,VAlign: TTextAlign);

implementation

procedure DrawBitmap(Canvas: TCanvas; Bitmap: TBitmap; const APoint: TPointF; W: Single; const HAlign,VAlign: TTextAlign);
var R,BitmapRect: TRectF;
begin
  if not assigned(Bitmap) then exit;

  BitmapRect:=RectF(0,0,Bitmap.Width,Bitmap.Height);

  R:=TRectF.Create(APoint,W,BitmapRect.Height/BitmapRect.Width*W);

  case HAlign of
  TTextAlign.Leading: R.Offset(-R.Width,0);
  TTextAlign.Center: R.Offset(-R.Width/2,0);
  end;

  case VAlign of
  TTextAlign.Leading: R.Offset(0,-R.Height);
  TTextAlign.Center: R.Offset(0,-R.Height/2);
  end;

  Canvas.DrawBitmap(Bitmap,BitmapRect,R,1,True);

end;

end.
