function simetria=anlizarSimetria(me,mo,mediana)
if (me==mo && me==mediana)
    simetria="Simetrico";
elseif (me<mediana)
    simetria = "Asimetrico a la izquierda";
else
    simetria = "Asimetrico a la derecha";
end
end