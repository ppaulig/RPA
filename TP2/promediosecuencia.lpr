{Problema 10. Escriba un programa en Pascal que permita leer una secuencia de números naturales y
mostrar el promedio. Considere que la secuencia se termina al ingresar el número 0. Pruebe su programa
con una secuencia que consiste sólo del 0 (en cuyo caso no hay promedio), y luego con un par de
secuencias que tengan una cantidad de elementos mayor a cero.
}

Program promediosecuencia;
{$codepage utf8}
VAR numero, suma, contador :Integer; promedio:Real;
Begin
  suma := 0;
  contador := 0;
  write('Ingrese una secuencia de números naturales (ingrese 0 para terminar la secuencia): ');
  repeat
    begin
      contador := contador + 1;
      read(numero);
      suma := suma + numero;
    end;
  until numero = 0 ;
  promedio := suma / contador;
  write('El promedio es: ', promedio:0:2);
  readln;
  readln;
end.

