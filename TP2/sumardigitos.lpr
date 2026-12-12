Program sumardigitos;
{$codepage utf8}
VAR numero, suma, numeroManipulado, digito:Integer;
Begin
  suma := 0;
  write('Ingrese un número entero: ');
  readln(numero);
  numeroManipulado := abs(numero);

  while (numeroManipulado > 0) do
        begin
          digito := numeroManipulado mod 10;
          suma := suma + digito;
          numeroManipulado := numeroManipulado div 10;
        end;
  write('La suma de los digitos de ', numero, ' es: ', suma);
  readln;
end.
