uncfile = 'u1961.nc';
vncfile = 'v1961.nc';

startLoc = [1 1 1];
count = [Inf Inf Inf];
uwindLoad = ncread(uncfile, 'uwnd', startLoc, count);

%ChangingLonLat for u 
[y,x,z] = size(uwindLoad);
uwindArry = zeros(x,y,z);

for i = 1:x
    for j = 1:y
        for k = 1:z
            uwindArry(i,j,k) = uwindLoad(j,i,k);
        end
    end
end

% Change the value in longIdx() and latIdx() below
% to search for indvidiual data points. 
uwindArry(longIdx(35.5),latIdx(-90),5);

[x,y,z] = size(uwindArry);
%disp(x)
uyearAvg = zeros(x,y);

sum = 0;
for i = 1:x
    for j = 1:y
        for k = 1:z
            sum = sum + uwindArry(i,j,k);
        end 
    Avg = sum / z;
    uyearAvg(i,j) = Avg;
    sum = 0;
    end
end
%disp(uyearAvg);
%disp(uyearAvg(144,:))


vwindLoad = ncread(vncfile, 'vwnd', startLoc, count);

%Change LonLat V
[y,x,z] = size(vwindLoad);
vwindArry = zeros(x,y,z);

for i = 1:x
    for j = 1:y
        for k = 1:z
            vwindArry(i,j,k) = vwindLoad(j,i,k);
        end
    end
end


[x,y,z] = size(vwindArry);
vyearAvg = zeros(x,y);
sum = 0;
for i = 1:x
    for j = 1:y
        for k = 1:z
            sum = sum + vwindArry(i,j,k);
        end 
    Avg = sum / z;
    vyearAvg(i,j) = Avg;
    sum = 0;
    end
end
%disp(vyearAvg);
%disp(vyearAvg(144,:))


%ResultantWindSpeed 
windSpeed = zeros(x,y);
for i = 1:x
    for j = 1:y
        windSpeed(i,j) = sqrt((vyearAvg(i,j))^2 + (uyearAvg(i,j))^2);
    end
end
%disp(windSpeed);


x = 0:2.5:357.5
y = -90:2.5:90
quiver(x,y,uyearAvg,vyearAvg)


function idx = longIdx(long)
    % Converts between longitudinal value specified in CDF file and array
    % Index
    uScale = 2.5;
    
    % Ensure index is valid 
    if(long > 357.5 || long < 0)
        idx = 0;
        disp("Longitude index out of bounds. Using prime meridian.")
    
    else
        % do math if index is valid
        idx = round(long / uScale);
   
    end
    % shift index by one(b/c that's Matlab 4 ya!)
    idx = idx + 1; 
    
end
function idx = latIdx(lat)
    % Converts between latitudinal value specified in CDF file and array
    % index
    uScale = 2.5;
    
    % Ensure index is valid
    if(lat > 90 || lat < -90)
        % Alert user index may not be accurate
        idx = 36;
        disp("Latitude index out of bounds. Using equator.")
        
    else 
        % Do math if index is valid
        idx = round(abs(lat - 90) / uScale);
   
    end
    % shift index by one
    idx = idx + 1;
    
end
    