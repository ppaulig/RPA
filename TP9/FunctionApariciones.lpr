{a) Calcule la cantidad de apariciones del dígito d en un número natural N.
Ejemplo: N=23224 y d=2, Cantidad es 3}
Function CantidadApariciones(numero, digito: Integer):Integer
VAR ultimoDigito:Integer;
Begin
  if ((numero div 10) = 0) then
     if numero = digito then
        CantidadApariciones := 1
     else
       CantidadApariciones := 0;
  else
      begin
        ultimoDigito := numero mod 10;
        if ultimoDigito = digito then
           CantidadApariciones := 1 + CantidadApariciones(numero div 10, digito)
        else
          CantidadApariciones := CantidadApariciones(numero div 10, digito);
      end;
end;
