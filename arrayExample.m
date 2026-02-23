
ncfile = 'u1961.nc';
wind = ncread('u1961.nc','uwnd');
%ncread(ncfile,'time')
%disp(wind(1))
%disp(wind(2))
%disp(wind(3))
%disp(wind(4))
%disp(wind(5))

%This should make 3D array like panoply
startLoc = [1 1 1];
count = [Inf Inf Inf];
u1961Array = ncread('u1961.nc','uwnd',startLoc,count); 

%View Array as a table
%WindArry(:,:,x) :indicate entire range & x is day number to view
%View in chart like Panoply:
u1961Array(:,:,1)






%JD = ncread('u1961.nc',['time']);
%converts to datetime
%datetime(JD, 'convertfrom', 'juliandate')
%removes hours, shows day, month, and ??something??
%datetime(1800,1,1) - caldays(JD)
%ncdisp(ncfile)


%for j = -90:90:2.5 
    %for i = 0:357.5:2.5
        %sumU = 0 
        %for k = 1411296:1420032:24
            %sumU = sumU + uwnd
        %end     
    %end
%end    
    
    

