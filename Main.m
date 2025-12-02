clc 
clear
close all
archivoDesalida="resultado.xlsx"
delete(archivoDesalida)
[datos,resultado]=leerDatos();
EscribirFrecuencias(datos,1,archivoDesalida)
media = zeros(width(datos),1);
moda = zeros(width(datos),1);
modaC=strings(width(datos),1);
mediana=zeros(width(datos),1);
varianza=zeros(width(datos),1);
desviacion=zeros(width(datos),1);
CV=zeros(width(datos),1);
homogenea(width(datos),1)="";
simetria(width(datos),1)="";
s1(width(datos),1)="";
s2(width(datos),1)="";
s3(width(datos),1)="";

 for i=1:length(datos)
     [media(i,1),mediana(i,1),moda(i,1),modaC(i,1)]=CrearEstadistico(datos{i});
 end
 for i =1:length(datos)
     [varianza(i,1),desviacion(i,1),CV(i,1),homogenea(i,1)]=calcularVariacion(datos{i},media(i,1));
     simetria(i,1) = anlizarSimetria(media(i,1),moda(i,1),mediana(i,1))
 end
 for i =1:length(datos)
     [s1(i,1),s2(i,1),s3(i,1)]=DescribirReglaEmperica(desviacion(i,1));
     
 end

 estadisticos=table(media,mediana,moda,modaC);
 variacion=table(varianza,desviacion,CV,homogenea,simetria);
 empirica=table(s1,s2,s3)
 writetable(estadisticos, archivoDesalida, 'Sheet',16);
 writetable(variacion, archivoDesalida, 'Sheet',17);
 writetable(empirica, archivoDesalida, 'Sheet', 18);


