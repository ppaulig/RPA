{Problema 1. Utilizando la sentencia CASE, realice un programa para contar cuántas letras mayúsculas y
cuántas letras minúsculas se ingresaron en una secuencia de caracteres finalizada en #. Entre los casos de
prueba no olvide probar con caracteres que no sean letras.
}

Program contarmayusyminus;
{$codepage utf8}
VAR mayusculas, minusculas:Integer; caracter:Char;
Begin
  minusculas :=0;
  mayusculas := 0;
  write('Ingrese una secuencia de caracteres (# para finalizar): ');
  repeat
    begin
      read(caracter);
      if (caracter) <> '#' then
         CASE caracter of
              'a' .. 'z': minusculas := minusculas + 1;
              'A' .. 'Z': mayusculas := mayusculas + 1;
         end;
    end;
  until caracter = '#';
  writeln('Hay ', minusculas, ' minusculas y ', mayusculas, ' mayusculas.');
  readln;
  readln;
end.
