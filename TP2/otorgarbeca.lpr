Program otorgarbeca;
{$codepage utf8}
VAR promedio, ingreso : Real;
CONST condicionPromedio = 8; condicionIngreso = 1800000;
Begin
     write('Ingrese su promedio académico: ');
     readln(promedio);
     write('Ingrese el ingreso familiar de dinero: ');
     readln(ingreso);

     if promedio > 0 then
        if ingreso >= 0 then
           begin
             if (promedio >= condicionPromedio) AND (ingreso < condicionIngreso) then
                write('Felicidades, se le otorgará la beca completa.')
             else
                 if (promedio >= condicionPromedio) OR (ingreso < condicionIngreso) then
                    write('Felicidades, se le otorgará la beca parcial.')
                 else write('No cumple con las condiciones para recibir una beca.');
           end
         else
           write('El ingreso de dinero no es válido.')
     else
         write('El promedio ingresado no es válido.');
     readln;
end.
