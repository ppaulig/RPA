PROGRAM intercambio;
VAR a, b, c, aux1, aux2: integer;
BEGIN
  write('Ingrese el valor de a: ');
  readln(a);
  write('Ingrese el valor de b: ');
  readln(b);
  write('Ingrese el valor de c: ');
  readln(c);
  writeln('Valores originales: a = ',a, ', b = ',b,', c = ', c);
  aux1 := a;
  a := b;
  b := c;
  c := aux1;
  writeln('Valores intercambiados: a = ',a, ', b = ',b,', c = ', c);
  readln;
end.

