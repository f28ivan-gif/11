program L4_2task1;

uses GraphABC;

begin
  SetWindowSize(800, 600);
  SetWindowTitle('Лягушка');
  

  SetPenColor(clBlack);
  SetPenWidth(2);
  Circle(200, 200, 30);
  FloodFill(200, 200, clRed);
  

  Circle(600, 200, 30);
  FloodFill(600, 200, clYellow);
  
  
  SetPenColor(clBlack);
  SetPenWidth(2);
  MoveTo(230, 200);
  LineTo(570, 200);
  LineTo(400, 100);
  LineTo(230, 200);
  FloodFill(400, 150, clBlue); 
  
 
  MoveTo(230, 200);
  LineTo(570, 200);
  LineTo(400, 300);
  LineTo(230, 200);
  FloodFill(400, 250, clGreen);  
end.

