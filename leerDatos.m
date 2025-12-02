function [TablasFrecuencia,data]=leerDatos()
[archivo,~]=uigetfile({'*.xlsx;*.csv'}, 'Seleccione un archivo');
data=readtable(archivo);
TablasFrecuencia = cell(1, width(data));
for i=1:width(data)
    dato=data{:,i};
    if isnumeric(dato)
        TablasFrecuencia{i}=leerFrecuenciaCuantitativa(dato);
    else
        TablasFrecuencia{i} = leerFrecuenciaCualitativa(dato);
    end
end
end

 