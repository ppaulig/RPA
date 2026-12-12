{Problema 13.
Dados dos números enteros, A y B, decimos que hay una coincidencia cuando un dígito d está en la
posición p en el número A y el mismo dígito d está en la misma posición p en el número B.
Por ejemplo:
A= 5666 B= 15863 hay 2 coincidencias
A= 56 B= 3357 hay 1 coincidencia
A= 333 B= 45 no hay coincidencia
a) Implemente una función en Pascal que se corresponda con el siguiente planteo, para indicar
cuántas coincidencias hay entre dos números, A y B.
Planteo: coincidencias de A y B
Cb: si A o B son igual a cero, coincidencias es 0
Cr1: Si no son 0 ni A ni B, y el último dígito de A es igual al último dígito de B, coincidencias de A y B
es uno más coincidencia de A’ y B’
Cr2: Si no son 0 ni A ni B, y el último dígito de A es distinto al último dígito de B, coincidencias de A y
B es coincidencia de A’ y B’
Donde A’ y B’ son A y B sin su último dígito
b) Escriba un programa en Pascal que utilizando la primitiva del inciso anterior, pida al usuario dos números
naturales, y muestre por pantalla cuántas coincidencias hay entre ellos.
}


Program coincidenciasnumeros;
{$codepage utf8}
Function CoincidenciasAyB(a,b :Integer):Integer;
Begin
  if (a = 0) OR (b = 0) then
     CoincidenciasAyB := 0
  else
      if (a mod 10) = (b mod 10) then
         CoincidenciasAyB := 1 + CoincidenciasAyB(a div 10, b div 10)
      else
        CoincidenciasAyB := CoincidenciasAyB(a div 10, b div 10);
end;
VAR a, b, coincidencias :Integer;
Begin
  write('Ingrese 2 números naturales: ');
  read(a, b);
  writeln();
  coincidencias := CoincidenciasAyB(a, b);
  write('Hay ', coincidencias, ' coincidencias entre los números.');
  readln;
  readln;
end.
