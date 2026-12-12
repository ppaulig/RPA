{Problema 10
Dado un número natural N y un dígito d, decimos que N es TODO MAYOR a d si cada dígito del número N es mayor al
dígito d.
Por ejemplo, si N=55473 y d=2 N es todo mayor a d
si N=413 y d=3 N NO es todo mayor a d
a) Escriba un planteo recursivo, y una función en Pascal que se corresponda con ese planteo, para decidir si N es
TODO MAYOR a d.
b) Escriba un programa en Pascal que utilizando la primitiva del inciso anterior, pida al usuario un dígito d y una
secuencia de 10 números naturales, y muestre por pantalla cuántos números de la secuencia son todo mayor a d.}

Program numerosmayoresad;
{$codepage utf8}
Function TodoMayor(numero, d :Integer):Boolean;
VAR ultimoDigito:Integer;
Begin
  if ((numero div 10) = 0) then
     if numero > d then
        TodoMayor := true
     else
         TodoMayor := false
  else
      begin
           ultimoDigito := numero mod 10;
           if ultimoDigito > d then
              TodoMayor := TodoMayor(numero div 10, d)
           else
               TodoMayor := false;
      end;

end;
VAR d, i, numero, todosMayores:Integer;
Begin
  todosMayores := 0;
  write('Ingrese un número para buscar los mayores a él: ');
  readln(d);
  write('Ingrese una secuencia de 10 números: ');

  for i := 1 to 10 do
      begin
        read(numero);
        if TodoMayor(numero, d) then
           todosMayores := todosMayores + 1;
      end;
  writeln('Hay ', todosMayores, ' números que son todos mayores a ', d);
  readln;
  readln;
end.
