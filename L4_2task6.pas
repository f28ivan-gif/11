uses GraphABC;
const
  BoardSize = 8;
  CellSize = 60;
  WhiteColor = clWhite;
  BlackColor = clGray; 
var
  i, j: integer;
  x, y: integer;
  done: boolean;
procedure OnKeyPress(key: integer);
begin
  done := true;
end;
begin
  SetWindowSize(BoardSize * CellSize, BoardSize * CellSize);
  SetWindowTitle('Шахматная доска');
  done := false;
  OnKeyDown := OnKeyPress;
  for i := 0 to BoardSize - 1 do
    for j := 0 to BoardSize - 1 do
    begin
      x := j * CellSize;
      y := i * CellSize;

      if (i + j) mod 2 = 0 then
        SetBrushColor(WhiteColor)
      else
        SetBrushColor(BlackColor);

      FillRect(x, y, x + CellSize, y + CellSize);
    end;
  while not done do
    Sleep(100);
end.