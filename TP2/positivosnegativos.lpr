{
Problema 12. Dada una secuencia de números naturales terminada en 0 (cero),
c) Escriba un programa que determine si todos sus elementos de la secuencia son positivos.
}

Program positivosnegativos;
{$codepage utf8}
VAR numero: Integer; hayNegativo:Boolean;
Begin
  numero := 1;
  hayNegativo := false;
  write('Ingrese una secuencia de números naturales: ');
  while (numero <> 0) AND (hayNegativo = false) do
        begin
             read(numero);
             if (numero < 0) then
                hayNegativo := true;
        end;
  if hayNegativo then
     write('Los elementos de la secuencia no son todos positivos.')
  else
      write('Los elementos de la secuencia son todos positivos.');
  readln;
  readln;
end.

