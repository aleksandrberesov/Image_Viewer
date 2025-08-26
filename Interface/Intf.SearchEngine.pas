unit Intf.SearchEngine;

interface

uses
  Intf.Manager;

type
  ISearchEngine = interface
  ['{10DED377-008A-4842-9FA8-AB12536FB009}']
    function GetCount: Integer;
    function GetCountDir: Integer;
    function GetFileName(Index: Integer): String;
    function GetDirectorySearch(Index: Integer): ISearchEngine;
    function GetFolderName: String;
    procedure Start;
    procedure EnumItems(AManager: IManager);
    property Count: Integer read GetCount;
    property CountDir: Integer read GetCountDir;
    property Files[Index : Integer]: String read GetFileName; default;
    property Directories[Index : Integer]: ISearchEngine read GetDirectorySearch;
    property DirectoryName: String read GetFolderName;
  end;

  implementation

end.
