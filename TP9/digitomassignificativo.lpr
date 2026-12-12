{Problema 1. Considere el siguiente planteo recursivo que resuelve el problema de calcular el dígito más significativo
de un número entero. Ejemplo: digito_mas_significativo (4319) retornará 4.
Planteo: dígito más significativo de N
Caso Base: si N tiene sólo un dígito entonces el dígito más significativo de N es el valor absoluto de N
Caso General: si N tiene más de un dígito entonces
el dígito más significativo de N es el dígito más significativo de N sin su último dígito.}

Program digitomassignificativo;
{$codepage utf8}
VAR N, significativo: Integer;

Function calcularSignificativo(numero:Integer):Integer;
VAR significativo, aux :Integer;
Begin
  aux := abs(numero);

  if aux < 10 then
      calcularSignificativo := aux
  else begin
            aux := aux div 10;
            calcularSignificativo := calcularSignificativo(aux);
       end;
end;

Begin
  write('Ingrese un numero: ');
  readln(N);
  significativo := calcularSignificativo(N);
  write('El dígito más significativo es: ', significativo);
  readln;
end.
