Program esprimoono;
{$codepage utf8}
VAR esPrimo:Boolean; inicio, numero, resto:Integer;
Begin
  esPrimo := true;
  inicio := 2;
  write('Ingrese un número entero positivo: ');
  readln(numero);

  if numero > 0 then
    begin
      if numero > 2 then
         while inicio < numero do
            begin
                 resto := numero mod inicio;
                 if resto = 0 then
                   esPrimo := false;
                 inicio := numero;
            end;
      if esPrimo then
        write('El número es primo.')
      else
        write('El número no es primo.');
    end
  else write('El dato ingresado no es válido.');
  readln;
end.
