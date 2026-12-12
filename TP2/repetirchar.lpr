Program repetirchar;
{$codepage utf8}
VAR caracter:char; numero, veces:integer;
Begin
  write('Ingrese un número natural: ');
  readln(numero);
  write('Ingrese un carácter: ');
  readln(caracter);

  if numero > 0 then
    for veces:= 1 to numero
        do write(caracter)
  else write('El número debe ser natural.');
  readln;
end.
