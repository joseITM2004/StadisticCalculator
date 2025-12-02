function [s1,s2,s3]=DescribirReglaEmperica(std)
s1="El 68% de los datos estan entre [-"+num2str(std*1)+"+"+num2str(std*1)+"]";
s2="El 95% de los datos estan entre [-"+num2str(std*2)+"+"+num2str(std*2)+"]";
s3="El 99.7% de los datos estan entre [-"+num2str(std*3)+"+"+num2str(std*3)+"]";
end