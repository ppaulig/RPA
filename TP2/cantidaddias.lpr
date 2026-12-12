{, y calcule y muestre por pantalla la
cantidad de días de ese mes en ese año. Recuerde que la cantidad de días del mes de febrero depende de si es un
año bisiesto o no. (Un año es bisiesto si es múltiplo de 4 y no de 100; o es múltiplo de 400). Indique al menos 4 casos
de prueba significativos para verificar su solución.}

Program cantidaddias;
{$codepage utf8}
VAR mes, anio : integer;
 Begin
  write('Ingrese el anio: ');
  readln(anio);
  write('Ingrese el mes: ');
  readln(mes);

  if anio > 0 then
    if (1 <= mes) AND (mes <= 12) then
       begin
         if (mes = 1) OR (mes = 3) OR (mes = 5) OR (mes = 7) OR (mes = 8) OR (mes = 10) OR (mes = 12) then
             writeln('El mes ', mes, ' del año ', anio, ' tiene 31 dias');
         if (mes = 4) OR (mes = 6) OR (mes = 9) OR (mes = 11) then
             writeln('El mes ', mes, ' del año ', anio, ' tiene 30 dias');
         if (mes = 2) then
             if ((anio mod 4) = 0) AND ((anio mod 100) <> 0) then
                 writeln('El mes ', mes, ' del año bisiesto ', anio, ' tiene 29 dias')
             else writeln('El mes ', mes, ' del año ', anio, ' tiene 28 dias');
       end
    else write('El mes ingresado no existe.')
  else write('El anio ingresado no es valido.');
  readln;
end.

