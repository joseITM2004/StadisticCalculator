function mediana = crearMediana(tabla)

ID = tabla.ID;   % ID del tipo de dato
mediana = NaN;   % Valor por defecto para evitar errores

%% =======================
%  🔹 CASO 1: Datos NO agrupados (CS)
% =========================
if any(ID=="CS")
    
    xi = double(cell2mat(tabla.Categoria));  % Valores
    fi = tabla{:,2};                          % Frecuencias
    fac = cumsum(fi);                         % Frecuencia acumulada
    N = fac(end);  

    % ---- N impar ----
    if mod(N,2) ~= 0
        pos = (N + 1)/2;
        idx = find(fac >= pos, 1);
        mediana = xi(idx);
        
    % ---- N par ----
    else
        pos1 = N/2;
        pos2 = pos1 + 1;
        idx1 = find(fac >= pos1, 1);
        idx2 = find(fac >= pos2, 1);
        mediana = (xi(idx1) + xi(idx2)) / 2;
    end
    
    return;
end


%% =======================
%  🔸 CASO 2: Datos AGRUPADOS (CA)
% =========================
if any(ID=="CA")
    
    N = tabla.frecuenciaAcumulada(end);
    pos = find(tabla.frecuenciaAcumulada >= N/2, 1);

    Li = tabla.limin(pos); 

    % Fi_1 (frecuencia acumulada anterior)
    if pos ~= 1
        Fi_1 = tabla.frecuenciaAcumulada(pos-1);
    else
        Fi_1 = 0;
    end
    
    fi = tabla.frecuencia(pos);
    h = tabla.lims(pos) - tabla.limin(pos); 

    mediana = Li + ((N/2 - Fi_1) / fi) * h;

end

end
