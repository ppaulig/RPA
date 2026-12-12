{Problema 12.
Dado un número entero N se llama ConDígitosConsecutivos si cada par de dígitos adyacentes difieren en
exactamente una unidad. Un número con un único dígito NO es ConDígitosConsecutivos.
Escriba un planteo recursivo, y una función en Pascal que se corresponda con ese planteo, para que dado un número
N decida si es ConDígitosConsecutivos.
Por ejemplo:
Si N es 23210, N es ConDígitosConsecutivos (porque 2-3, 3-2, 2-1 y 1-0 difieren en uno)
Si N es 23465, N NO es ConDígitosConsecutivos (porque 4-6 NO difiere en uno)
Si N es 2, N NO es ConDígitosConsecutivos (porque tiene un único dígito)}

Function ConDigitosConsecutivos(numero:Integer):Boolean;
VAR ultimoDigito, anteUltimoDigito :Integer;
Begin
  if ((numero div 10) = 0) then
     ConDigitosConsecutivos := false;
  else
      begin
        ultimoDigito := numero mod 10;
        anteUltimoDigito := (numero div 10) mod 10;
        if numero <= 99 AND numero >= 10 then
           begin
             if abs(ultimoDigito - anteUltimoDigito) = 1 then
                ConDigitosConsecutivos := true;
             else
                 ConDigitosConsecutivos := false;
           end
        else
            begin
              if abs(ultimoDigito - anteUltimoDigito) = 1 then
                  ConDigitosConsecutivos := ConDigitosConsecutivos(numero div 10)
               else
                   ConDigitosConsecutivos := false;
            end;
      end;
end;
