
Program encontrardigito;
{$codepage utf8}
VAR numero, numeroIngresado, digitoNum, digito:Integer; digitoEncontrado:Boolean;
Begin
    repeat
      begin
        writeln();
        digitoEncontrado := false;
        write('Ingrese un número (0 para salir): ');
        readln(numero);
        numeroIngresado := numero;

        if numero <> 0 then
        begin
          write('Ingrese el dígito para saber si aparece en ', numero, ' : ');
          readln(digito);

          while (numero > 0) AND not(digitoEncontrado) do
                begin
                  digitoNum := numero mod 10;
                  if digitoNum = digito then
                     digitoEncontrado := true;
                  numero := numero div 10;
                end;
          if digitoEncontrado then write('El dígito ', digito, ' aparece en el número ', numeroIngresado, '.')
          else write('El dígito ', digito, ' no aparece en el número ', numeroIngresado, '.');
        end;
      end;
    until numeroIngresado = 0;
end.
