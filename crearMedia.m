function media=crearMedia(tabla)

ID = string(tabla.ID(1));
% Solo el primer ID, evita vectores lógicos

%% ======== 🔵 CASO 1: Datos NO AGRUPADOS (CS) ==========
if ID == "CS"
    
    xi = double(cell2mat((tabla.Categoria)));   % Valores
    fi = tabla.Frecuencia;          % Frecuencia de cada valor
    total = sum(fi);                % Total de datos
    
    media = sum(xi .* fi) / total;  % Fórmula media no agrupada
    return;                         % Evita seguir al otro caso

%% ======== 🔴 CASO 2: Datos AGRUPADOS (CA) =============
elseif ID == "CA"
    
    xi = tabla.marcaClase;          % Marca de clase
    fi = tabla.frecuencia;          % Frecuencia
    total = tabla.frecuenciaAcumulada(end); % N total
    
    media = sum(xi .* fi) / total;  % Fórmula media agrupada
    return;

end

end