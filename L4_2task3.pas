program L4_2task3;

uses GraphABC;

var
  x, y: integer;
  radius: integer;
  i: integer;

begin
  SetWindowSize(800, 600);
  SetWindowTitle('Горизонтальный ряд окружностей');
  
  radius := 10;
  y := 100;  
  
  x := 50;
  while x <= 290 do
  begin
    SetPenColor(clBlack);
    SetPenWidth(2);
    SetBrushColor(RGB(Random(256), Random(256), Random(256)));
    
    Circle(x, y, radius);
    
    x := x + 30; 
  end;
end.


