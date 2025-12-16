uses GraphABC;
const
  SquareSize = 20;
  BackgroundColor = clWhite;
  SquareColor = clBlack;
  DelayTime = 10;
var
  x1, y1: integer; 
  x2, y2: integer;
  x3, y3: integer;
  currX, currY: real;
  t: real;
  phase: integer;
  finished: boolean;
procedure OnKeyPress(key: integer);
begin
  finished := true;
end;
begin
  SetWindowSize(800, 600);
  SetWindowTitle('GraphABC.NET');
  ClearWindow(BackgroundColor);
  x1 := 100; y1 := 500;
  x2 := 700; y2 := 500;
  x3 := 400; y3 := 100;
  SetPenColor(clGray);
  SetPenWidth(2);
  Line(x1, y1, x3, y3); 
  Line(x3, y3, x2, y2); 
  phase := 1;
  t := 0.0;
  finished := false;
  OnKeyDown := OnKeyPress;
  while not finished do
  begin
    if phase = 1 then
    begin
      currX := x1 + t * (x3 - x1);
      currY := y1 + t * (y3 - y1);
      SetBrushColor(SquareColor);
      FillRect(round(currX), round(currY), round(currX) + SquareSize, round(currY) + SquareSize);
      t := t + 0.005;
      if t >= 1.0 then
      begin
        t := 0.0;
        phase := 2;
      end;
    end
    else if phase = 2 then
    begin
      currX := x3 + t * (x2 - x3);
      currY := y3 + t * (y2 - y3);
      SetBrushColor(SquareColor);
      FillRect(round(currX), round(currY), round(currX) + SquareSize, round(currY) + SquareSize);
      t := t + 0.005;
      if t >= 1.0 then
      begin
        finished := true;
      end;
    end;
    Sleep(DelayTime);
  end;
end.