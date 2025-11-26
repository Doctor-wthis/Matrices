
unit ObispoMatrix;

interface

uses
  SysUtils, Vcl.Grids;

Type
  Matrix = class
    Private
      m, n: Word;
      Cells: Array[0..100, 0..100] of Real;
    Public
      Constructor Create;

      { ========== Procedures ========== }
      Procedure setDimension(x, y: Word);
      Procedure modifElement(i, j: Word; e: Real);
      Procedure addRow;
      Procedure addCol;
      Procedure setNulo;
      procedure setDiagonalInv;
      procedure setTriangle;

      { ========== Functions ========== }
      Function getElement(x, y: Word): Real;
      Function getRows: Word;
      Function getCols: Word;

      Function isSymetric: Boolean;
      Function isSymetricInv: Boolean;
      Function diagonalsSum: Real;
      Function lateralSum: Real;

      { ========== Operaciones con Matrices ========== }
      Procedure setMatrix(X: TStringGrid);
      Procedure getMatrix(var X: TStringGrid);
      Procedure Suma(A: Matrix; var B: TStringGrid);
  End;

implementation

Constructor Matrix.Create;
begin
  m:= 0;
  n:= 0;
end;

{ ========== Procedures ========== }
Procedure Matrix.setDimension(x: Word; y: Word);
Begin
  m:= x;
  n:= y;
End;

Procedure Matrix.addRow;
Begin
  Inc(m);
End;

Procedure matrix.addCol;
Begin
  Inc(n);
End;

Procedure Matrix.modifElement(i, j: Word; e: Real);
Begin
  Cells[i, j]:= e;
End;

Procedure Matrix.setNulo;
Var
  i, j: Word;
Begin
  i:= 0;
  j:= 0;
  while i < m do
  begin
    while j < n do
    begin
      Cells[i, j]:= 0;
      Inc(j);
    end;
    j:= 0;
    Inc(i);
  end;
End;

Procedure Matrix.setDiagonalInv;
Var
  i, j, cont: Word;
Begin
  i:= m - 1;
  cont:= 0;
  j:= cont;
  While True do
  begin
    while j < n do
    begin
      Cells[i, j]:= 1;
      Inc(j);
    end;

    if i = 0 then
      Break;
    Inc(cont);
    j:= cont;
    Dec(i);
  end;
End;

Procedure Matrix.setTriangle;
Var
  i, j, cont: Word;
Begin
  i:= m - 1;
  cont:= 1;
  j:= cont;

  while i > 0 do
  begin
    while j < n do
    begin
      Cells[i, j]:= 1;
      Inc(j);
    end;

    Dec(i);
    Inc(cont);
    j:= cont;
  end;
End;

{ ========== Functions ========== }
Function Matrix.getElement(x: Word; y: Word): Real;
Begin
  result:= Cells[x, y];
End;

Function Matrix.getRows: Word;
begin
  result:= m;
end;

Function Matrix.getCols: Word;
Begin
  result:= n;
End;

Function Matrix.isSymetric: Boolean;
Var
  i, j: Word;
  band: Boolean;
Begin
  if m <> n then
    raise Exception.Create('La matriz no es simetrica');

  i:= 0;
  band:= true;
  while (i < m) and band do
  begin
    j:= i + 1;
    while (j < n) and band do
    begin
      if Cells[i, j] <> Cells[j, i] then
        band:= false;
      Inc(j);
    end;
    Inc(i);
  end;
  Result:=band;
End;

Function Matrix.isSymetricInv: Boolean;
Var
  i, j: Word;
Begin
  i:= 1 - m;
End;

Function Matrix.diagonalsSum: Real;
var
  i, j0: Word;
  j1: Integer;
  Sumatoria: Real;
begin
  i:= 0;
  j0:= 0;
  j1:= n-1;
  Sumatoria:= 0.0;
  while i < m do
  begin
    if j1 < 0 then
      break;
    if j0 = j1 then
      Sumatoria:= Sumatoria + Cells[i, j0]
    else
      Sumatoria:= Sumatoria + Cells[i, j0] + Cells[i, j1];
    Inc(i);
    Inc(j0);
    Dec(j1);
  end;

  Result:= Sumatoria;
end;

Function Matrix.lateralSum: Real;
var
  i: Word;
  Sumatoria: Real;
begin
  i:= 0;
  Sumatoria:= 0.0;
  while i < m do
  begin
    Sumatoria:= Sumatoria + Cells[i,0] + Cells[i, n-1];
    Inc(i);
  end;
  Result:= Sumatoria;
end;



{ ========== Operaciones con Matrices ========== }

Procedure Matrix.setMatrix(X: TStringGrid);
Var
  i, j: Word;
Begin
  i:= 0;
  j:= 0;
  while i < m do
  begin
    while j < n do
    begin
      Cells[i, j]:= StrToFloat(X.Cells[j, i]);
      Inc(j);
    end;
    j:= 0;
    Inc(i);
  end;
End;

Procedure Matrix.getMatrix(var X: TStringGrid);
Var
  i, j: Word;
Begin
  i:= 0;
  j:= 0;
  X.RowCount:= m;
  X.ColCount:= n;
  while i < X.RowCount do
  begin
    while j < X.ColCount do
    begin
      X.Cells[j, i]:= FloatToStr(Cells[i, j]);
      Inc(j);
    end;
    j:= 0;
    Inc(i);
  end;
End;

Procedure Matrix.Suma(A: Matrix; var B: TStringGrid);
Var
  i, j: Word;
Begin
  i:= 0;
  j:= 0;
  B.RowCount:= m;
  B.ColCount:= n;
  while i < m do
  begin
    while j < n do
    begin
      B.Cells[j, i]:= FloatToStr(Cells[i, j] + A.Cells[i, j]);
      Inc(j);
    end;
    j:= 0;
    Inc(i);
  end;
End;

end.
