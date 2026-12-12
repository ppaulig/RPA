{Problema 12. Dada una secuencia de números naturales terminada en 0 (cero),
a) Escriba un programa que busque cuántas veces está el entero num (num ingresado por el usuario). }

Program contarentero;
{$codepage utf8}
VAR numero, buscado, veces: Integer;
Begin
  numero := 1;
  veces := 0;
  write('Ingrese el número entero que desea buscar: ');
  readln(buscado);
  write('Ingrese una secuencia de números naturales: ');
  while (numero <> 0) do
        begin
             read(numero);
             if numero = buscado then
                veces := veces + 1;
        end;
  write('El número ', buscado, ' está ', veces, ' veces.');
  readln;
  readln;
end.

