{Problema 11.
A partir de un número natural N, se obtiene “N sin pares” como el resultado de eliminar de N todas las apariciones
de los dígitos pares. Si un número tiene todos sus dígitos pares, el resultado es 0.
Por ejemplo: Si N=95483, N sin pares es 953
Si N=212, N sin pares es 1
Si N=462, N sin pares es 0.
Escriba un planteo recursivo, y una función en Pascal que se corresponda con ese planteo, para calcular N sin pares,
a partir de un N positivo.
}

Function NsinPares(numero:Integer):Integer;
VAR ultimoDigito:Integer;
Begin
  if ((numero div 10) = 0) then
     if ((numero mod 2) = 0) then
        NsinPares := 0
     else
       NsinPares := numero;
  else
      begin
           ultimoDigito := numero mod 10;
           if ((ultimoDigito mod 2) = 0) then
              NsinPares := NsinPares(numero div 10)
           else
             NsinPares := (NsinPares(numero div 10) * 10) + ultimoDigito;
      end;

end;
