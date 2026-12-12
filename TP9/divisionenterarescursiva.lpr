{Problema 2. Implemente en Pascal una función recursiva que se corresponda con el siguiente planteo, para calcular
la división entera entre dos números A y B, utilizando como operaciones aritméticas la suma y la resta.
Planteo: División Entera
Caso Base: Si A es menor que B, División Entera es cero.
Caso General: Si A es mayor o igual a B, División Entera es uno más la División Entera entre A’ y B.
siendo A’ igual a A-B
}

Program divisionenterarescursiva;
VAR A, B, division: Integer;

Function divisionEntera(num1, num2 :Integer):Integer;
Begin
  if num1 < num2 then
     divisionEntera := 0
  else
         begin
           num1 := num1 - num2;
           divisionEntera := 1 + divisionEntera(num1, num2);
         end;
end;

Begin
  write('Ingrese el dividendo: ');
  readln(A);
  write('Ingrese el divisor: ');
  readln(B);

  division := divisionEntera(A,B);
  write('El cociente entero es: ', division);
  readln;
end.
