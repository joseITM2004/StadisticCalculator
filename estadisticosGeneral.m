function [media,mediana,moda]=estadisticosGeneral(cdatos)
 for i=1:length(cdatos)
        media = zeros(width(cdatos),1);
        moda = zeros(width(cdatos),1);
        mediana=zeros(width(cdatos),1);
        [media(i,1),mediana(i,1),moda(i,1)]=CrearEstadistico(cdatos(i));
 end
end