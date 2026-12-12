Program calcularvuelto;
VAR costo, pago, diferencia, restante, monedas10, monedas5, monedas1 : integer;
Begin
  write('Ingrese el costo del producto: ');
  readln(costo);
  write('Ingrese el monto del pago que va a abonar: ');
  readln(pago);
  if costo > pago
     then writeln('Falta dinero')
  else
  begin
      diferencia := pago - costo;
      if diferencia = 0
         then writeln('El pago esta justo.')
      else
      begin
          monedas10 := diferencia div 10;
          restante := diferencia - (monedas10 * 10);
          monedas5 := restante div 5;
          monedas1 := restante - (monedas5 * 5);
          writeln('El vuelto es:');
          writeln('Monedas de 10: ', monedas10);
          writeln('Monedas de 5: ', monedas5);
          writeln('Monedas de 1: ', monedas1);
      end;
  end;
  readln();
end.
