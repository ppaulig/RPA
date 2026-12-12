Program mostrarmayuscula;
VAR minuscula:Char;
Begin
  repeat
    write('Ingrese una letra minuscula: ');
    readln(minuscula);

    if (minuscula >= 'a') AND (minuscula <= 'z') then
       begin
          write('La letra mayuscula correspondiente es: ', char(ord(minuscula) - 32));
          readln;
       end;
  until (minuscula >= 'a') AND (minuscula <= 'z');

end.

