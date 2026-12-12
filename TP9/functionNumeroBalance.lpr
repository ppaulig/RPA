{Problema 8.
Dado un número natural, definiremos como su número balance al número que se obtiene de sumar sus dígitos
impares y restar sus dígitos pares.
Por ejemplo: el número balance de 1227 es 7 – 2 – 2 + 1 = 4
(balance (1227) = balance (122) +7 = balance (12) - 2+7 = balance (1) -2- 2+7 = 1-2-2+7 = 4
Escriba el planteo recursivo e implemente en Pascal una función que obtenga su número balance.
}

Function NumeroBalance(numero:Integer):Integer;
VAR ultimoDigito:Integer;
Begin
     if ((numero div 10) = 0) then
        Begin
          if ((numero mod 2) <> 0) then
             NumeroBalance := numero
          else
            NumeroBalance := -(numero);
        end
     else
         Begin
           ultimoDigito := numero mod 10;
           if ((ultimoDigito mod 2) <> 0) then
              NumeroBalance := NumeroBalance(numero div 10) + ultimoDigito
           else
               NumeroBalance := NumeroBalance(numero div 10) - ultimoDigito;
         end;

end;

