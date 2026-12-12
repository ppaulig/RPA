Program piesypulgadas;
VAR metros, pulgadas, piesReal, pulgadasPies : Real;
  piesInteger: Integer;
Begin
 write('Ingrese los metros: ');
 readln(metros);

 // metros a pulgadas
 pulgadas := metros * 39.37;

 // pies decimales
 piesReal := pulgadas / 12 ;
 piesInteger := trunc(piesReal);

 // pies sobrantes a pulgadas
 pulgadasPies := (piesReal - piesInteger) * 12;

 writeln(piesInteger, ' pies, y ', pulgadasPies:0:3, ' pulgadas.');
 readln();
end.
