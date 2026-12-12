Program repetirdigitoposicion;
{$codepage utf8}
VAR numero,digito, numeroManipulado, inicio, posicion: Integer;
Begin
     posicion := 0;
     write('Ingrese un número natural: ');
     readln(numero);
     numeroManipulado := numero;

     if numero > 0 then
        while (numeroManipulado > 0) do
          begin
              posicion := posicion + 1;
              digito := numeroManipulado mod 10;
              write('Dígito ', digito, ', posición ', posicion, ': ');
              for inicio := 1 to posicion do
                  write(digito);
              numeroManipulado := numeroManipulado div 10;
              writeln;
          end
     else write('El número ingresado debe ser natural.');
     readln;
end.


