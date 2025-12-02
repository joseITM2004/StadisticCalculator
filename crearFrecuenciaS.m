function TFrecuenciaS = crearFrecuenciasS(dato)
    
    cats = categorical(dato);
    frecuencias = countcats(cats);
    n = length(frecuencias);
    frecuenciaAcumulada = cumsum(frecuencias);
    frecuenciaRelativa = frecuencias / sum(frecuencias);
    frecuenciaRelativaAcumulada = cumsum(frecuenciaRelativa);
    TFrecuenciaS = table( categories(cats),frecuencias,frecuenciaAcumulada, frecuenciaRelativa,frecuenciaRelativaAcumulada,'VariableNames', {'Categoria','Frecuencia', 'FrecuenciaAcumulada', 'FrecuenciaRelativa','FrecuenciaRelativaAcumulada'});
        TFrecuenciaS.ID(:)="CS";
end

