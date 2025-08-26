unit Lib.Win;

interface

uses
  System.Types,
  System.SysUtils,
  System.Classes,
  Winapi.Windows,
  Winapi.MultiMon,
  Winapi.ShellAPI,
  Winapi.DwmApi,
  FMX.Platform.Win,
  FMX.Platform,
  FMX.Forms;

type
  TFileInfo = record
    ProductName: string;
    FileVersion: string;
  end;

function GetFileInfo: TFileInfo;
function GetMonitorNameFromPoint(const Point: TPoint): string;
function StartSingletonApplication(const Identy: string): Boolean;
function GetFreeBytesDiskAvailableGb(const Path: string): Extended;
function SetForm_DWMWA_EXCLUDED_FROM_PEEK(Form: TCommonCustomForm): Boolean;
procedure OpenLink(const HTTPLink: string);
procedure ToClipboard(const Text: string);
procedure GetSystemPower(out Battery,Pluggedin: Integer);

implementation

function GetFileInfo: TFileInfo;
var
  Stream: TResourceStream;
  ResourcePath: string;
  P: PChar;
  W: PDWORD;
  L: DWORD;
begin

  Result:=Default(TFileInfo);

  Stream:=TResourceStream.Create(HInstance,'#1',RT_VERSION);
  try

    if Stream.Size > 0 then
    begin

      ResourcePath:='040904B0';

      if VerQueryValue(Stream.Memory,PChar('\VarFileInfo\Translation'),Pointer(W),L) then
        ResourcePath:=IntToHex(LoWord(W^),4)+IntToHex(HiWord(W^),4);

      ResourcePath:='\StringFileInfo\'+ResourcePath+'\';

      if VerQueryValue(Stream.Memory,PChar(ResourcePath+'ProductName'),Pointer(P),L) then
        Result.ProductName:=P;
      if VerQueryValue(Stream.Memory,PChar(ResourcePath+'FileVersion'),Pointer(P),L) then
        Result.FileVersion:=P;

    end;

  finally
    Stream.Free;
  end;

end;

function GetMonitorNameFromPoint(const Point: TPoint): string;
var
  Monitor: HMONITOR;
  MonitorInfo: TMonitorInfoEx;
begin

  Result:='';

  Monitor:=MonitorFromPoint(Point,MONITOR_DEFAULTTONEAREST);

  MonitorInfo.cbSize:=SizeOf(MonitorInfo);

  if GetMonitorInfo(Monitor,@MonitorInfo) then
    Result:=MonitorInfo.szDevice;

end;

function StartSingletonApplication(const Identy: string): Boolean;
begin
  CreateMutex(nil,False,PWideChar(Identy));
  Result:=GetLastError=0;
end;

function GetFreeBytesDiskAvailableGb(const Path: string): Extended;
var H1,H2,H3: TLargeInteger;
begin
  Result:=0;
  if GetDiskFreeSpaceEx(PWideChar(Path),H1,H2,@H3) then
    Result:=H1/1024/1024/1024;
end;

// ѕри работе с двум€ мониторами или с монитором и проектором часто возникает необходимость
// запретить окну "исчезать" при наведении курсора мыши на миниатюру другого приложени€ в панели задач.

function SetForm_DWMWA_EXCLUDED_FROM_PEEK(Form: TCommonCustomForm): Boolean;
var V: Integer;
begin
  Result:=DwmSetWindowAttribute(FormToHWND(Form),DWMWA_EXCLUDED_FROM_PEEK,@V,SizeOf(V))=S_OK;
end;

procedure OpenLink(const HTTPLink: string);
begin
  ShellExecute(0,'open',PChar(HTTPLink),nil,nil,SW_SHOWDEFAULT);
end;

procedure ToClipboard(const Text: string);
var ClipboardSvc: IFMXClipboardService;
begin
  if not Text.IsEmpty then
  if TPlatformServices.Current.SupportsPlatformService(IFMXClipboardService,ClipboardSvc) then
    ClipboardSvc.SetClipboard(Text);
end;

procedure GetSystemPower(out Battery,Pluggedin: Integer);
var lpSystemPowerStatus: TSystemPowerStatus;
begin
  if not GetSystemPowerStatus(lpSystemPowerStatus) then Exit;
  Battery:=lpSystemPowerStatus.BatteryLifePercent;
  Pluggedin:=lpSystemPowerStatus.ACLineStatus;
  if Battery=255 then Battery:=100;
end;

end.
