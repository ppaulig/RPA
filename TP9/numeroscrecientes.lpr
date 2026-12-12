{Problema 6.
Un número N es creciente si sus dígitos están dispuestos de forma creciente.
Esto es, N es creciente (N = dm dm-1 … d2 d1 ) si se cumple que para todo i (1≤ i ≤m) se verifica di+1≤ di
.
Por ejemplo: 1227, 359, 88 o 139 son números crecientes, y 1221 no es creciente.
Planteo: Creciente
CB: Si N tiene un solo dígito, N es creciente.
CB: Si N tiene más de un dígito y el último dígito de N es menor al anteúltimo dígito de N, N NO es creciente.
CR: Si N tiene más de un dígito, N es creciente si y solo si, el último dígito de N es mayor o igual al anteúltimo
dígito de N, y además, N’ es creciente. N’ es el número N sin su último dígito.
a) Implemente una función que se corresponda con el planteo dado para determinar si un número N es
creciente.
b) Escriba un programa que utilice la función Creciente y calcule cuántos números son crecientes de una
secuencia de n elementos (n ingresado por el usuario).}


Program numeroscrecientes;
{$codepage utf8}
Function Creciente(numero:Integer):Boolean;
VAR ultimoDigito, anteUltimoDigito :Integer;
Begin
  if ((numero div 10) = 0) then
     Creciente := true
  else
    begin
      ultimoDigito := numero mod 10;
      anteUltimoDigito := ((numero div 10) mod 10);
      if ultimoDigito < anteUltimoDigito then
         Creciente := false
      else
          Creciente := Creciente(numero div 10);
    end;

end;
VAR elementos, crecientes, numeros, i :Integer;
Begin
  crecientes := 0;
  write('Ingrese el número de elementos de la secuencia: ');
  readln(elementos);

  if elementos > 0 then
     begin
       write('Ingrese la secuencia de números: ');
       for i := 1 to elementos do
           begin
             read(numeros);
             if Creciente(numeros) then
                crecientes := crecientes + 1;
           end;
       write('Hay ', crecientes, ' números crecientes.');
     end
  else
    write('Programa finalizado.');
  readln;
  readln;
end.

