unit Lib.Types;

interface

uses
  System.SysUtils;

type



  EPathError = class(Exception);
  TIntegerProcedure = reference to procedure(AValue: Integer);
 // TOnSearchSelected = procedure(AFiles: array of String) of object;

implementation

end.
