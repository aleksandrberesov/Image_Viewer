unit Lib.Utils;

interface
uses

  System.IOUtils,
  System.SysUtils;

function GetPathFromParameters(AParameters: TArray<String>): String;

implementation

function GetPathFromParameters(AParameters: TArray<String>): String;
var I: Integer;
begin
  Result:='';
  if ParamCount>0 then
    for I := 1 to Length(AParameters)-1 do
      begin
        if TDirectory.Exists(AParameters[I]) then
          Result:=AParameters[I]
      end
  else
    Result:=ExtractFileDir(AParameters[0]);
end;
end.
