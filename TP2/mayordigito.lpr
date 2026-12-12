Program mayordigito;
{$codepage utf8}
VAR numero, mayorDigito, numeroManipulado, digito:Integer;
Begin
  mayorDigito := 0;
  write('Ingrese un número entero: ');
  readln(numero);
  numeroManipulado := abs(numero);


  while (numeroManipulado > 0) do
        begin
          digito := numeroManipulado mod 10;
                 if digito >= mayorDigito then mayorDigito := digito;
          numeroManipulado := numeroManipulado div 10;
        end;
  write('El mayor dígito es: ', mayorDigito);
  readln;
end.
