function Tfrecuencias = frecuenciaAcumulada(columna)
    columna=sort(columna,"ascend");
    n = length(columna);
    intervalos = round(1 + 3.3 * log10(n));
    limin=zeros(intervalos,1);
    lims=zeros(intervalos,1);
    minimo = min(columna);
    maximo = max(columna);
    rango = maximo - minimo;
    amplitud = rango / intervalos;
    clases = strings(intervalos,1);
    marcaClase = zeros(intervalos,1);
    frecuencia = zeros(intervalos,1);
    limite_in = minimo;
    limite_sup = minimo + amplitud;
    for i = 1:intervalos
        limin(i)=limite_in;
        lims(i)=limite_sup;
        if i == intervalos
            clases(i) = limite_in + " <= x <= " + limite_sup;
            marcaClase(i) = (limite_in + limite_sup)/2;
            aux = columna(columna >= limite_in & columna <= limite_sup);
        else
            clases(i) = limite_in + " <= x < " + limite_sup;
            marcaClase(i) = (limite_in + limite_sup)/2;
            aux = columna(columna >= limite_in & columna < limite_sup);
        end

        frecuencia(i) = length(aux);
        limite_in = limite_sup;
        limite_sup = limite_sup + amplitud;
    end
    frecuenciaAcumulada = cumsum(frecuencia);
    frecuenciaRelativa = frecuencia / sum(frecuencia);
    frecuenciaRelativaAcumulada = cumsum(frecuenciaRelativa);
    Tfrecuencias = table(limin,lims,clases,marcaClase, frecuencia, frecuenciaRelativa, frecuenciaAcumulada, frecuenciaRelativaAcumulada);
    Tfrecuencias.ID(:)="CA";
end