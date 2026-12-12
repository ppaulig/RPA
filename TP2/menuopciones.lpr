Program menuopciones;
{$codepage utf8}
VAR opcion, numero, contador, suma: Integer; letra :Char;
Begin
  repeat
    begin
      writeln();
      suma := 0;
      writeln('1) Mostrar el abecedario en mayúsculas. ');
      writeln('2) Pedir el ingreso de un número entero positivo N y mostrar la suma de todos los múltiplos de 6 entre 0 y N.');
      writeln('0) Salir');
      write('Ingrese una opción: ');
      readln(opcion);

      if opcion = 1 then
         for letra := 'A' to 'Z' do
             write(letra, ' ')
       else
           if opcion = 2 then
              begin
                repeat
                  begin
                       write('Ingrese un número entero positivo: ');
                       readln(numero);
                  end
                until numero > 0;
                for contador := 0 to numero do
                    if (contador mod 6) = 0 then
                       suma := suma + contador;
                write('La suma de los múltiplos de 6 entre 0 y ', numero, ' es: ', suma);
              end
           else
               if opcion <> 0 then
                  write('Ha seleccionado una opción incorrecta. Vuelva a intentar.');
     end;
  until opcion = 0 ;
end.
