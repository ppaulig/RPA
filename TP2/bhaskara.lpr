Program bhaskara;
{$codepage utf8}
VAR a, b, c, discriminante, solucion1, solucion2: Real;
Begin
  writeln('Coeficientes para la fórmula Bhaskara');
  write('Ingrese el valor para a: ');
  readln(a);
  write('Ingrese el valor para b: ');
  readln(b);
  write('Ingrese el valor para c: ');
  readln(c);

  discriminante := (sqr(b) - (4 * a * c));
  if discriminante > 0 then // 2 soluciones
     begin
       solucion1 := (-b + sqrt(discriminante)) / (2 * a);
       solucion2 := (-b - sqrt(discriminante)) / (2 * a);
       writeln('El discriminante es ', discriminante:0:2, ' hay 2 soluciones.');
       writeln('Solución 1: ', solucion1:0:2);
       write('Solución 2: ', solucion2:0:2);
     end;
  if discriminante = 0 then
     begin
       solucion1 := (-b + sqrt(discriminante)) / (2 * a);
       writeln('El discriminante es ', discriminante:0:2, ' hay 1 solución.');
       write('Solución: ', solucion1:0:2);
     end;
  if discriminante < 0 then write('El discriminante es ', discriminante:0:2, '. Hay dos soluciones que incluyen números imaginarios.');
  readln;
end.
