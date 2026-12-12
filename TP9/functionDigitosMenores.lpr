{b) Calcule la cantidad de dígitos presentes en un número natural N que sean menores al dígito d.
Ejemplo: N=2314 y d=3, Cantidad es 2
}

Function DigitosMenores(numero, d :Integer):Integer;
VAR ultimoDigito:Integer;
Begin
  if ((numero div 10) = 0) then
     if numero < d then
        DigitosMenores := 1
     else
         DigitosMenores := 0;
  else
      begin
        ultimoDigito := numero mod 10;
        if ultimoDigito < d then
           DigitosMenores := 1 + DigitosMenores(numero div 10, d)
        else
            DigitosMenores := DigitosMenores(numero div 10, d);
      end;

end;
