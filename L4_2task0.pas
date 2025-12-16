program L4_2task0;

uses GraphABC;

var
  x, y: integer;  
  side: integer; 
begin
  SetWindowSize(800, 600);
  SetWindowTitle('Квадрат и равносторонний треугольник');

  side := 150;
  x := 200;
  y := 200;
  
  SetPenColor(clBlue);
  MoveTo(x, y);                  
  LineTo(x + side, y);            
  LineTo(x + side, y + side);      
  LineTo(x, y + side);              
  LineTo(x, y);                     
  

  x := 500;
  y := 200;
  
  SetPenColor(clRed);
  MoveTo(x, y + side);                              
  LineTo(x + side, y + side);                     
  LineTo(x + side div 2, y + side - Round(side * 0.866)); 
  LineTo(x, y + side);                              
end.


