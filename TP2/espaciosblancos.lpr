Program espaciosblancos;
{$codepage utf8}
VAR caracter:Char; espacios:Integer;
Begin
  espacios := 0;
  write('Ingrese una secuencia de caracteres: ');
  repeat
        read(caracter);
        if caracter = ' ' then
           espacios := espacios + 1;
  until eoln;
  readln;
  write('Hay ', espacios, ' espacio en blanco.');
  readln;

end.
