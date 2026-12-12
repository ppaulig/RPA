 { Escriba un programa en PASCAL para calcular el perímetro y el área de un rectángulo. El programa
deberá solicitar el ingreso de los datos necesarios y con carteles apropiados, mostrar la salida }

Program perimetroyarearectangulo;
VAR base, altura, perimetro, area : Real;
Begin
  write('Ingrese la base del rectangulo: ');
  readln(base);
  write('Ingrese la altura del rectangulo: ');
  readln(altura);
  if (altura < 0) or (base < 0) then writeln('Las medidas no pueden ser negativas.')
  else
      begin
          perimetro := 2 * (base + altura);
          area := base * altura;
          writeln('Perimetro: ', perimetro:0:3);
          writeln('Area: ', area:0:3);
      end;
  readln();
end.
