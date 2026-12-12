Program facturanegocio;
{$codepage utf8}
VAR formaPago:Char; monto, descuento:Real;
Begin
  descuento := 0;
  // E: efectivo, T: tarjeta, O: otro.
  writeln('Formas de pago');
  writeln('E : efectivo.');
  writeln('T : tarjeta.');
  writeln('0 : otro.');
  write('Ingrese la forma de pago que desea utilizar: ');
  readln(formaPago);
  write('Ingrese el monto a pagar: ');
  readln(monto);

  if monto > 1 then
       if formaPago = 'E' then
          begin
            descuento := monto * 0.15;
            writeln('Descuento: ', descuento:0:2);
            write('Total a pagar: ', (monto - descuento):0:2)
          end
       else
          if (formaPago = 'T') AND (monto > 1000) then
             begin
               descuento := monto * 0.10;
               writeln('Descuento: ', descuento:0:2);
               write('Total a pagar: ', (monto - descuento):0:2)
             end
          else
             if ((formaPago = 'T') AND (monto < 1000)) OR (formaPago = 'O') then
                begin
                  writeln('Descuento: ', descuento:0:2);
                  write('Total a pagar: ', monto:0:2)
                end
             else write('El método de pago seleccionado no es válido.')
  else write('El monto ingresado no es válido.');
  readln;
end.

