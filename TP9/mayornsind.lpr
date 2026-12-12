{Dado un número entero N mayor que cero y un dígito d, se desea encontrar el número NsinD eliminando toda
aparición del dígito d del número N.
Por ejemplo: Si N = 232345 y d = 2, NsinD = 3345
Si N = 232345 y d = 6, NsinD = 232345
Si N =3444 y d = 4, NsinD = 3
Si N = 66 y d = 6, NsinD = 0
a) Escriba un planteo recursivo, y una función en Pascal que se corresponda con ese planteo, para que dados N y d
encuentre el número NsinD
b) Escriba un programa en Pascal que utilizando la primitiva del inciso anterior, pida al usuario dos números enteros
y un dígito, y muestre por pantalla el mayor número NsinD que se forma con los datos ingresados.
}

Program mayornsind;
{$codepage utf8}
Function NsinD(numero, d: Integer):Integer;
VAR ultimoDigito:Integer;
Begin
  if ((numero div 10) = 0) then
     if numero = d then
        NsinD := 0
     else
       NsinD := numero
  else
       begin
         ultimoDigito := numero mod 10;
         if ultimoDigito = d then
            NsinD := NsinD(numero div 10, d)
         else
           NsinD := (NsinD(numero div 10, d) * 10) + ultimoDigito;
       end;
end;
VAR num1, num2, d, nSind1, nSinD2 :Integer;
Begin
  write('Ingrese 2 números enteros: ');
  read(num1, num2);
  writeln();
  write('Ingrese el número a buscar: ');
  readln(d);

  nSinD1 := NsinD(num1, d);
  nSinD2 := NsinD(num2, d);

  if nSinD1 = nSinD2 then
     writeln('Los números NsinD formados son iguales: ', nSinD1)
  else
      begin
           write('El número NsinD mayor es: ');
           if nSinD1 > nSinD2 then
              writeln(nSinD1)
           else
               writeln(nSinD2);
      end;
  readln;
end.
