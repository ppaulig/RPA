{Problema 3. Escriba un planteo recursivo y luego implemente en Pascal una función recursiva que se corresponda
con ese planteo, para que dado un entero N, calcule la cantidad de dígitos de N.
Luego escriba un programa para que dada una secuencia de números terminada en -1 y utilizando la función
implementada muestre por pantalla cuál es el número de la secuencia con mayor cantidad de dígitos.
}


Program contadordedigitos;
{$codepage utf8}
Function CantidadDigitos(numero:Integer):Integer;
Begin
  if ((numero div 10) = 0) then
     CantidadDigitos := 1
  else
      Begin
           numero := numero div 10;
           CantidadDigitos := 1 + CantidadDigitos(numero);
      end
end;
VAR cantidad,secuencia,mayorDigitos :Integer;
Begin
  mayorDigitos := 0;
  Write('Ingrese una secuencia de números (-1 para terminar): ');
  repeat
    begin
      read(secuencia);
      if secuencia <> -1 then
         begin
           cantidad := CantidadDigitos(secuencia);
           if cantidad >= CantidadDigitos(mayorDigitos) then
              mayorDigitos := secuencia;
         end;
    end;
  until secuencia = -1;
  writeln();
  write('La secuencia con mayor digitos es ', mayorDigitos);
  readln;
  readln;
end.
