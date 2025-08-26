unit Lib.SearchEngine;

interface

uses
  System.SysUtils,
  System.Types,
  System.IOUtils,
  System.Classes,
  System.Generics.Collections,
  Lib.Types,
  Intf.SearchEngine,
  Intf.Manager;

type
  TOnSearchSelected = procedure(ASearch: ISearchEngine) of object;

  TSearchEngine = class(TInterfacedObject, ISearchEngine)
  strict private
    FPath: String;
    FFiles: TStringList;
    FFolders: TArray<TSearchEngine>;
    IFolders: TArray<ISearchEngine>;
    FSearchPatterns: array of string;
    FIsCompleted: Boolean;
    FEndProc: TProc<TObject>;
  private
    function GetCount: Integer;
    function GetCountDir: Integer;
    function GetFileName(Index: Integer): String;
    function GetFolderName: String;
    function GetDirectorySearch(Index: Integer): ISearchEngine;
  public
    constructor Create(APath: String; ASearchPatterns: array of string; AProc:TIntegerProcedure; AEndProc: TProc<TObject>; AStart: Boolean = true);
    destructor Destroy; override;
    procedure EnumItems(AManager: IManager);
    procedure Start;
  public
    property Count: Integer read GetCount;
    property CountDir: Integer read GetCountDir;
    property Files[Index : Integer]: String read GetFileName; default;
    property Directories[Index : Integer]: ISearchEngine read GetDirectorySearch;
    property DirectoryName: String read GetFolderName;
  end;
implementation

{ TSearchEngine }

constructor TSearchEngine.Create(APath: String; ASearchPatterns: array of string; AProc: TIntegerProcedure; AEndProc: TProc<TObject>; AStart: Boolean = true);
var S: String;
begin
  FIsCompleted:=false;
  FPath:=APath;
  FFiles:=TStringList.Create;
  FFolders:=[];
  IFolders:=[];
  for S in ASearchPatterns do
    FSearchPatterns:=FSearchPatterns+[S];
  FEndProc:=AEndProc;
  if AStart then
    Start;
end;

destructor TSearchEngine.Destroy;
//var Item: TSearchEngine;
begin
  //IFolders:=[];
//  if assigned(FFiles) then
//    FFiles.Free;
//  for Item in FFolders do
//    if assigned(Item) then
//      Item.Free;
  inherited;
end;

procedure TSearchEngine.EnumItems(AManager: IManager);
var Item: TSearchEngine;
    I: Integer;
begin
  if assigned(FFiles) then
    for I := 0 to FFiles.Count-1 do
      AManager.Add(FFiles.Strings[I]);
  for Item in FFolders do
    Item.EnumItems(AManager);
end;

function TSearchEngine.GetCount: Integer;
begin
  if not assigned(FFiles) then
    Exit(0);
  Result:=FFiles.Count;
end;

function TSearchEngine.GetCountDir: Integer;
begin
  Result:=Length(FFolders);
end;

function TSearchEngine.GetDirectorySearch(Index: Integer): ISearchEngine;
begin
  if Index<0 then
    Exit(nil);
  if Index<Length(FFolders) then
    Exit(FFolders[Index]);
end;

function TSearchEngine.GetFileName(Index: Integer): String;
var Item: TSearchEngine;
    I: Integer;
    C: Integer;
begin
  Result:='';
  if Index<0 then Exit;
  if Index<FFiles.Count then Exit(FFiles.Strings[Index]);
  C:=FFiles.Count;
  if assigned(FFolders) then
    for I := 0 to Length(FFolders)-1 do
      begin
        Item:=FFolders[I];
        if (Index-C)<Item.Count then Exit(Item[Index-C]);
        C:=C+Item.Count;
      end;
end;

function TSearchEngine.GetFolderName: String;
var I: Integer;
begin
  I:=FPath.LastDelimiter('\');
  if I=Length(FPath)-1 then I:=-2;
  Result:=Copy(FPath, I+2, Length(FPath)-I);
end;

procedure TSearchEngine.Start;
var S, N: String;
    A: TStringDynArray;
    Search: TSearchEngine;
begin
  if FIsCompleted then exit;
  try
      for S in FSearchPatterns do
        begin
          A:=TDirectory.GetFiles(FPath, S);
          for N in A do
            FFiles.Add(N);
        end;
      A:=TDirectory.GetDirectories(FPath);
      for S in A do
        begin
          Search:=TSearchEngine.Create(S,
                                       FSearchPatterns,
                                       nil,
                                       nil,
                                       false);

          FFolders:=FFolders+[Search];
          IFolders:=IFolders+[Search];
        end;
    except
      on E: EDirectoryNotFoundException do
        begin
          FFiles.Free;
          FFolders:=[];
          IFolders:=[];
        end;
    end;
  FIsCompleted:=true;
  if assigned(FEndProc) then FEndProc(Self);
end;

end.
