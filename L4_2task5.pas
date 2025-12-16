
uses GraphABC;

var
  c: array[0..7] of Color;
  x, y, r: real;
  i: integer;
  done: boolean;

procedure OnKeyPress(key: integer);
begin
  done := true;
end;

begin
  SetWindowSize(600, 400);
  SetWindowTitle('GraphABC.NET');
  
  c[0] := clBlue;
  c[1] := clPurple;
  c[2] := clAquamarine;
  c[3] := clCrimson;
  c[4] := clViolet;
  c[5] := clDarkBlue;
  c[6] := clDarkViolet;
  c[7] := clGreen;
  
  x := 150;
  y := 100;
  r := 10;
  done := false;
  
  for i := 0 to 7 do
  begin
    SetBrushColor(c[i]);
    SetPenColor(clBlack);
    Circle(round(x), round(y), round(r));
    x := x + 50;
    y := y + 30;
    r := r + 10;
  end;
  
  OnKeyDown := OnKeyPress;
  
  while not done do
    Sleep(100);
end.