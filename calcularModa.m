function [moda,modaC] = calcularModa(tabla)

c = string(tabla.ID);   % Convertir a string
moda = 0;  
modaC="";% Valor por defecto

%% ===== CASO 1: Datos NO agrupados (CS) =====
if any(c == "CS")
    [fmax, idx] = max(tabla.Frecuencia);
    moda = cell2mat(tabla.Categoria(idx));   % Devuelve el valor de la categoría
    moda=str2double(moda)
    modaC="";
    return;
    
%% ===== CASO 2: Datos AGRUPADOS (CA) =====
elseif any(c == "CA")
    clases = tabla.clases;
    f = tabla.frecuencia;

    n = height(tabla);
    Li = zeros(n,1);
    Ls = zeros(n,1);

    % Extraer límites de clase
    for i = 1:n
        cadena = clases{i};
        numeros = regexp(cadena, '[+-]?\d+\.?\d*', 'match');
        Li(i) = str2double(numeros{1});
        Ls(i) = str2double(numeros{2});
    end

    % Clase modal
    [fmax, m] = max(f);

    % Frecuencias vecinas
    if m==1
            f_prev = 1;
    else
        f_prev = f(m-1);  % Frecuencia anterior
    end
    f_next = (m < n) * f(m+1);

    % Amplitud
    a = Ls(m) - Li(m);

    % Moda agrupada
    moda = Li(m) + ((fmax - f_prev) / ((fmax - f_prev) + (fmax - f_next))) * a;
    modaC="";
    return;
    
%% ===== CASO 3: Por defecto =====
else
    % Para seguridad, devuelve la moda como el valor con máxima frecuencia
    [~, idx] = max(tabla.frecuencia);
    modaC = tabla.cat(idx);   % Devuelve el valor de la categoría
end

end
