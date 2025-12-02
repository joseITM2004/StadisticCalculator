function Tfrecuencia = leerFrecuenciaCuantitativa(columna)

    % Detectar si hay números con decimales
    tieneDecimales = any(mod(columna,1)==0);

    if tieneDecimales
        % Cuantitativa continua → mirar cuántos valores únicos discretos tiene
        aux = categorical(columna);
        numCategorias = length(categories(aux));

        if numCategorias <= 20
            % Pocas categorías → tabla simple
            Tfrecuencia = crearFrecuenciaS(columna);
        else
            % Muchas categorías → frecuencias agrupadas (clases)
            Tfrecuencia = frecuenciaAcumulada(columna);
        end

    else
        % Cuantitativa discreta (solo enteros)
        Tfrecuencia = frecuenciaAcumulada(columna);
    end
end
