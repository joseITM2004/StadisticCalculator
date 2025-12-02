function [media,mediana,moda,modaC]=CrearEstadistico(tabla)
ID=string(tabla.ID(1));
 [moda,modaC] =calcularModa(tabla) ;
if(ID~="CL")
mediana = crearMediana(tabla);
media=crearMedia(tabla);
else
    mediana=0;
    media=0;
end
end