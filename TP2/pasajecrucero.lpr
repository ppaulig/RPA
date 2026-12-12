Program pasajecrucero;
{$codepage utf8}
VAR edad, diasMenu :Integer; formaPago:Char; total, descuento, recargo:Real;
CONST precioPasaje = 10000; precioPasajeMenores = 8000; menuAnticipado = 500;
Begin
  descuento := 0;
  recargo := 0;
  writeln('Crucero Internacional Horizonte Azul');
  write('Ingrese la edad del pasajero: ');
  readln(edad);
  write('¿Cuántos días quiere comprar de menú anticipado? : ');
  readln(diasMenu);
  write('Seleccione forma de pago (E = efectivo, 1 = pago, 6 = seis cuotas): ');
  readln(formaPago);

  if edad > 0 then
     if diasMenu >= 0 then
        begin
          if edad > 10 then total := precioPasaje + (diasMenu * menuAnticipado)
          else total := precioPasajeMenores + (diasMenu * menuAnticipado);
          if (formaPago = 'e') OR (formaPago = 'E') then
             begin
               descuento := total * 0.10;
               total := total - descuento;
             end
          else
              if (formaPago = '6') then
                 begin
                      recargo := total * 0.10;
                      total := total + recargo;
                 end
        end
     else write('La cantidad de días no es válida.')
  else write('La edad ingresada no es válida.');

  if  not(((formaPago = 'e') OR (formaPago = 'E')) OR (formaPago = '6') OR (formaPago = '1')) then write('La forma de pago no es válida.')
  else
    begin
         writeln('Resumen de los datos ingresados:');
         writeln('Total: ', total);
         writeln('Descuento: ', descuento);
         writeln('Recargo: ', recargo);
         write('Presione enter para continuar');
    end;
  readln;
end.
