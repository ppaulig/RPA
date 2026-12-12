{Problema 7.
Escriba un planteo recursivo y luego implemente en Pascal una función recursiva para que dado un número natural
encuentre el número AIMPAR que resulta de reemplazar cada dígito par por su sucesor.
Por ejemplo, si N=11245, el número AIMPAR es 11355.
si N= 1218, el número AIMPAR es 1319.}

Function AIMPAR(numero:Integer):Integer;
VAR ultimoDigito:Integer;
Begin
  if ((numero div 10) = 0)then
     if (numero mod 2) <> 0 then
        AIMPAR := numero;
     else
         AIMPAR := numero + 1
  else
     Begin
       ultimoDigito := numero mod 10;
       if (ultimoDigito mod 2) <> 0 then
          AIMPAR := (AIMPAR(numero div 10) * 10) + ultimoDigito
       else
           AIMPAR := (AIMPAR(numero div 10) * 10) + (ultimoDigito + 1);
     end;
end;
