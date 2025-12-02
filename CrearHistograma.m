function CrearHistograma(tabla)

    c = tabla.ID;

    % =====================================================
    % CUANTITATIVA SIMPLE (CS)
    % =====================================================
    figure;
    if any(c == "CS")

        x = str2double(cellstr(tabla.Categoria));
        f = tabla.Frecuencia;

        % Construir bin edges (N categorías -> N+1 edges)
        edges = [x(1)-0.5 ; x+0.5];
        edges = edges(:)';

        histogram('BinEdges', edges, 'BinCounts', f);
        title("Histograma - Cuantitativa Simple");
        xlabel("Valor");
        ylabel("Frecuencia");

    % =====================================================
    % CUANTITATIVA AGRUPADA (CA)
    % =====================================================
    elseif any(c == "CA")

        % Extraer las frecuencias
        f = tabla.frecuencia;

        % Extraer límites desde la columna "clases"
        clasesStr = tabla.clases;

        n = length(clasesStr);
        Li = zeros(n,1);
        Ls = zeros(n,1);

        for i = 1:n
            texto = clasesStr{i};

            % Eliminar símbolos para dejar solo números
            texto = erase(texto, "<=");
            texto = erase(texto, "<");
            texto = erase(texto, "x");

            partes = split(texto);
            nums = str2double(partes);
            nums = nums(~isnan(nums));  % elimina vacíos

            Li(i) = nums(1);
            Ls(i) = nums(2);
        end

        % Construir bin edges (N+1 edges)
        edges = [Li'  Ls(end)];

        histogram('BinEdges', edges, 'BinCounts', f);
        title("Histograma - Cuantitativa Agrupada");
        xlabel("Clase");
        ylabel("Frecuencia");

    % =====================================================
    else
        disp("Tipo de tabla no reconocido para histograma");
    end
end