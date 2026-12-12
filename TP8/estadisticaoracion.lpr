{Realizar una aplicación para hacer una estadística de una oración. La aplicación deberá solicitar el ingreso
de una secuencia de caracteres terminada en punto, y luego mostrar en pantalla qué porcentaje de los
símbolos ingresados fueron vocales, qué porcentaje consonantes, qué porcentaje dígitos y qué porcentaje
otros símbolos.
IMPORTANTE: Se debe realizar una buena división del problema (¿qué procedimientos y funciones
necesita implementar?)
Ejemplo:
Ingrese una secuencia de caracteres terminada en punto:
El 20 de marzo de 2020 comenzaba la cuarentena.
Total de caracteres leídos: 47
Vocales: 15, representa el 31.91%
Consonantes: 17, representa el 36.17%
Dígitos: 6, representa el 12.77%
Otros: 9, representa el 19.15%
}

Program estadisticaoracion;
{$codepage utf8}
VAR caracter:Char; vocales, consonantes, digitos, otros, contador :Integer; porcentajeV, porcentajeC, porcentajeD, porcentajeO :Real;

Procedure ClasificarCaracteres(caracter:Char; VAR vocales, consonantes, digitos, otros :Integer);
Begin
  CASE caracter of
       'A', 'E', 'I', 'O', 'U', 'a', 'e', 'i', 'o', 'u' : vocales := vocales + 1;
       'B' .. 'D', 'F' .. 'H', 'J' .. 'N', 'P' .. 'T', 'V' .. 'Z',
       'b' .. 'd', 'f' .. 'h', 'j' .. 'n', 'p' .. 't', 'v' .. 'z': consonantes := consonantes + 1;
       '0' .. '9': digitos := digitos + 1;
  else
    otros := otros + 1;
  end;
end;

Function SacarPorcentaje(numero, total : Integer):Real;
Begin
  SacarPorcentaje := (numero / total) * 100;

end;

Begin
  vocales := 0;
  consonantes := 0;
  otros := 0;
  digitos := 0;
  contador := 0;

  write('Ingrese una secuencia de caracteres: ');

  repeat
    read(caracter);
    if caracter <> '.' then
       begin
         contador := contador + 1;
         ClasificarCaracteres(caracter, vocales, consonantes, digitos, otros);
       end;
  until caracter = '.';
  porcentajeV := sacarPorcentaje(vocales, contador);
  porcentajeC := sacarPorcentaje(consonantes, contador);
  porcentajeD := sacarPorcentaje(digitos, contador);
  porcentajeO := sacarPorcentaje(otros, contador);
  writeln('Total de caracteres leídos: ', contador);
  writeln('Vocales: ', vocales, ', representa el ',porcentajeV:0:2, '%');
  writeln('Consonantes: ', consonantes, ', representa el ',porcentajeC:0:2, '%');
  writeln('Digitos: ', digitos, ', representa el ',porcentajeD:0:2, '%');
  write('Otros: ', otros, ', representa el ',porcentajeO:0:2, '%');
  readln;
  readln;
end.

