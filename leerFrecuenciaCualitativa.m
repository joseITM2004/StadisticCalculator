function Tfrecuencia=leerFrecuenciaCualitativa(columna)
aux = categorical(columna);
cat=categories(aux);
frecuencia = countcats(aux);
total=sum(frecuencia);
frecuenciaAcumulada = cumsum(frecuencia);
frecuenciarelativa=(frecuencia./total)*100;
frecuenciarelativaAcumulada=cumsum(frecuenciarelativa);
Tfrecuencia =table(cat,frecuencia,frecuenciarelativa,frecuenciaAcumulada,frecuenciarelativaAcumulada);
Tfrecuencia.ID(:)="CL";
end