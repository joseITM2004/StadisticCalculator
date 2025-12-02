function EscribirFrecuencias(conjuntoTablas,nHoja,archivo)
for i=nHoja:length(conjuntoTablas)
    a=conjuntoTablas{i};
    altura=height(a);
    writetable(a,archivo,"Sheet",nHoja*i)
end
end
