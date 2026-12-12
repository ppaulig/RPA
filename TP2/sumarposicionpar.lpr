Program sumarposicionpar;
{$codepage utf8}
VAR numero, suma, posicion, numeroManipulado, digito:Integer;
Begin
  suma := 0;
  posicion := 1;
  write('Ingrese un número entero: ');
  readln(numero);
  numeroManipulado := abs(numero);


  while (numeroManipulado > 0) do
        begin
          digito := numeroManipulado mod 10;
                 if (posicion mod 2) = 0 then suma := suma + digito;
          numeroManipulado := numeroManipulado div 10;
          posicion := posicion + 1;
        end;
  write('La suma de los digitos de ', numero, ' es: ', suma);
  readln;
end.
