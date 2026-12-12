{c) Decida si el dígito d está presente en el número natural N.
Ejemplo: N=23224 y d=2, es verdadero, pero N=23224 y d=8, es falso.}
Function EstaPresente(numero, d: Integer):Boolean;
VAR ultimoDigito:Integer;
Begin
  EstaPresente := false;
  if ((numero div 10) = 0) then
     EstaPresente := (numero = d)
  else
      begin
        ultimoDigito := numero mod 10;
        if ultimoDigito = d then
           EstaPresente := true
        else
            EstaPresente := EstaPresente(numero div 10, d);
      end;
end;
