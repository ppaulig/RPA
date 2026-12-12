Program cuboycuadrado;
VAR entero1, entero2, entero3 : integer;
Begin
  write('Ingrese el primer numero entero: ');
  readln(entero1);
  write('Ingrese el segundo numero entero: ');
  readln(entero2);
  write('Ingrese el tecer numero entero: ');
  readln(entero3);

  writeln('Cuadrado y cubo de ', entero1, ': ', sqr(entero1), ' ', exp(3 * ln(entero1)):0:0);
  writeln('Cuadrado y cubo de ', entero2, ': ', sqr(entero2), ' ', exp(3 * ln(entero2)):0:0);
  writeln('Cuadrado y cubo de ', entero3, ': ', sqr(entero3), ' ', exp(3 * ln(entero3)):0:0);

  readln();
end.
