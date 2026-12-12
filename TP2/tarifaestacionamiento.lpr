

Program tarifaestacionamiento;
VAR piso, horas :Integer;
CONST precio1piso = 1000; precio2piso = 800; precio3piso = 600; diaria1piso = 7000; diaria2piso = 5500; diaria3piso = 4000;
Begin
  write('Ingrese el piso donde dejar el auto: ');
  readln(piso);
  write('Ingrese la cantidad de horas a dejar el auto: ');
  readln(horas);

  if (piso >= 1) AND (piso <= 3)
     then
     begin
         if horas > 5
            then
            begin
              if piso = 1
                  then writeln('Costo total: ', diaria1piso);
               if piso = 2
                  then writeln('Costo total: ', diaria2piso);
               if piso = 3
                  then writeln('Costo total: ', diaria3piso);
            end
         else if horas >= 1
            then
            begin
              if piso = 1
                  then writeln('Costo total: ', precio1piso * horas);
               if piso = 2
                  then writeln('Costo total: ', precio2piso * horas);
               if piso = 3
                  then writeln('Costo total: ', precio3piso * horas);
            end
         else writeln('La cantidad de horas ingresada no es valida.');
     end
  else write('El piso ingresado no existe.');
  readln();
end.




