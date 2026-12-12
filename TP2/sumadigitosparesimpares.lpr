Program sumadigitosparesimpares;
{$codepage utf8}
VAR numero, sumaPosicionImpar, posicion, digito, numeroManipulado, sumaPosicionPar:Integer;
Begin
  posicion := 0;
  sumaPosicionImpar := 0;
  sumaPosicionPar := 0;
  write('Ingrese un número natural: ');
  readln(numero);
  numeroManipulado := numero;

  if numero > 0 then
     begin
       while (numeroManipulado > 0) do
             begin
               posicion := posicion + 1;
               digito := numeroManipulado mod 10;
               if (posicion mod 2) = 0 then
                  sumaPosicionPar := sumaPosicionPar + digito
               else
                   sumaPosicionImpar := sumaPosicionImpar + digito;
               numeroManipulado := numeroManipulado div 10;
             end;
       if (sumaPosicionImpar = sumaPosicionPar) then
          write('La suma de los dígitos de ', numero, ' en posiciones impares es igual a la suma de los dígitos en posiciones pares.')
       else
         write('La suma de los dígitos de ', numero, ' en posiciones impares es distinta a la suma de los dígitos en posiciones pares.')
     end
  else write('El número ingresado debe ser natural.');
  readln;
end.
