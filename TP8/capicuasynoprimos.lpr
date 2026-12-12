{Implementar un programa que solicite dos números (inicio y fin de un intervalo), verifique que se cumpla
0<inicio< fin, y determine cuántos números dentro del intervalo son capicúas pero no son primos.
Realice una buena división del problema en subproblemas (puede utilizar las primitivas implementadas en
el Trabajo Práctico anterior). Escriba los casos de prueba que usó para verificar.
}

Program capicuasynoprimos;
{$codepage utf 8}
VAR inicio, fin, i, contador :Integer;

Function EsCapicua(numero:Integer):Boolean;
VAR digito, inverso, numeroManipulado :Integer;
Begin
    inverso := 0;
    numeroManipulado := numero;
    while(numeroManipulado > 0) do
      begin
        digito := numeroManipulado mod 10;
        numeroManipulado := numeroManipulado div 10;
        inverso := (inverso * 10) + digito;
      end;
    if inverso = numero then
       EsCapicua := true
    else
        EsCapicua := false;
end;

Function EsPrimo(numero:Integer):Boolean;
VAR iteraciones, digito : Integer; primo:Boolean;
Begin
    iteraciones := 0;
    primo := true;
    if numero = 1 then
            EsPrimo := False
        else if numero = 2 then
            EsPrimo := True
        else
        begin
            iteraciones := 1;
            repeat
                iteraciones := iteraciones + 1;
                if ((numero mod iteraciones) = 0) then
                    primo := false;
            until (primo = false) OR (iteraciones >= numero div 2);
            EsPrimo := primo;
        end;
end;

Begin
  contador := 0;

  write('Ingrese el inicio del intervalo: ');
  readln(inicio);
  write('Ingrese el fin del intervalo: ');
  readln(fin);

  if (inicio > 0) AND (fin > inicio) then
     begin
       for i := inicio to fin do
             if EsCapicua(i) AND not(EsPrimo(i)) then
                contador := contador + 1;
       write('Hay ', contador, ' números capicúas no primos.');
     end
  else write('Deben cumplirse las siguientes desigualdades: 0 < inicio < fin');
  readln;
end.
