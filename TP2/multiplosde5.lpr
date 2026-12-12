{
Problema 12. Dada una secuencia de números naturales terminada en 0 (cero),
b) Escriba un programa que determine si hay algún múltiplo de 5.
}

Program multiplosde5;
{$codepage utf8}
VAR numero: Integer; hayMultiplo:Boolean;
Begin
  numero := 1;
  hayMultiplo := false;
  write('Ingrese una secuencia de números naturales: ');
  while (numero <> 0) AND (hayMultiplo = false) do
        begin
             read(numero);
             if (numero <> 0) AND ((numero mod 5) = 0) then
                hayMultiplo := true;
        end;
  if hayMultiplo then
     write('Hay múltiplos de 5 en la secuencia.')
  else
      write('No hay múltiplos de 5 en la secuencia.');
  readln;
  readln;
end.

