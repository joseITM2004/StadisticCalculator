function [varianza,desviacionEst,CV,homogenea]=calcularVariacion(tf,media)
varianza=0;
desviacionEst=0;
CV=0;
homogenea="";
xi=0;
frecuencia=0;
ID=tf.ID;
total=0;
if(any(ID=="CS"))
    total=tf.FrecuenciaAcumulada(end);
    for i=1:height(tf)
        xi=cell2mat(tf.Categoria(i));
        xi=str2double(xi);
        frecuencia=tf.Frecuencia(i);
        varianza=varianza+((xi-media)^2)*frecuencia;
    end
elseif(any(ID=="CA"))
    total=tf.frecuenciaAcumulada(end);
    for i=1:height(tf)
        xi=tf.marcaClase(i);
        frecuencia=tf.frecuencia(i);
        varianza=varianza + ((xi - media)^2)*frecuencia;
    end
else
    disp("Dato no valido para este analisis");
end
varianza=varianza/total;
desviacionEst=sqrt(varianza);
CV=(desviacionEst/media)*100;
if (CV<=20)
    homogenea="Si";
else
    homogenea="No";
end
end