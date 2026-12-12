{Problema 5. Escriba un planteo recursivo y luego implemente en Pascal una función recursiva que se corresponda
con ese planteo, para que dado un entero N, indique el mayor dígito de N.
Luego escriba un programa para que dada una secuencia de números terminada en -1 y utilizando la función
implementada indique por pantalla si se ingresó al menos un número en el cual el mayor dígito es 5.}

Program mayordigito5;
{$codepage utf8}
Function MayorDigito(numero:Integer):Integer;
VAR ultimoDigito, aux:Integer;
Begin
  if ((numero div 10) = 0) then MayorDigito := numero
  else
      begin
        ultimoDigito := numero mod 10;
        aux := MayorDigito(numero div 10);
        if ultimoDigito >= aux then
           MayorDigito := ultimoDigito
        else
          MayorDigito := aux;
      end;
End;
VAR digitoMayor, secuencia:Integer; mayorA5:Boolean;
Begin
  mayorA5 := false;
  write('Ingrese una secuencia de números ( -1 para finalizar): ');

  repeat
    read(secuencia);

    if secuencia <> -1 then
       begin
         digitoMayor := MayorDigito(secuencia);
         if digitoMayor = 5 then
            mayorA5 := true;
       end;
  until (secuencia = -1) OR (mayorA5 = true);
  if mayorA5 then
     write('La secuencia tiene al menos un número en el cual el mayor dígito es 5.')
  else
      write('La secuencia no tiene ningún número en el cual el mayor dígito sea 5.');
  readln;
  readln;
end.
