Program digitosimparesenposicionesimpares;
{$codepage utf8}
VAR numero, impares, posicion, numeroManipulado, digito:Integer;
Begin
  impares := 0;
  posicion := 1;
  write('Ingrese un número entero: ');
  readln(numero);
  numeroManipulado := abs(numero);


  while (numeroManipulado > 0) do
        begin
          digito := numeroManipulado mod 10;
                 if ((posicion mod 2) <> 0) AND (digito mod 2 <> 0) then impares := impares + 1;
          numeroManipulado := numeroManipulado div 10;
          posicion := posicion + 1;
        end;
  write('Hay ', impares, ' dígitos impares en posiciones impares');
  readln;
end.
