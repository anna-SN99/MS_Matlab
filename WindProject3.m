%year = '1961'
uncfile = 'u1961.nc';
vncfile = 'v1961.nc';

startLoc = [1 1 1];
count = [Inf Inf Inf];
uwindLoad = ncread(uncfile, 'uwnd', startLoc, count);
uwindArry = xyChange(uwindLoad);

% Change the value in longIdx() and latIdx() below
% to search for indvidiual data points. 
uwindArry(longIdx(35.5),latIdx(-90),5);

vwindLoad = ncread(vncfile, 'vwnd', startLoc, count);
vwindArry = xyChange(vwindLoad);
uyearAvg = yearAverage(uwindArry); 
vyearAvg = yearAverage(vwindArry);
[x,y,z] = size(vwindArry);
calcSpeed = windSpeed(uyearAvg, vyearAvg);
%5 changes how many max or min values appear
yearMin = windMin(calcSpeed, 5);
yearMax = windMax(calcSpeed, 5);
%disp(windMin(windSpeed(uyearAvg, vyearAvg)));
% get the return value of plot
% frame = plot(uyearAvg, vyearAvg, yearMin, yearMax);
% Show the view window image frame returned by plot
% imshow(frame.cdata);
plot(uyearAvg, vyearAvg, yearMin, yearMax, calcSpeed);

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

function uwindArry = xyChange(uwindLoad)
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

end

function uyearAvg = yearAverage(uwindArry)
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
end 
    
function calcSpeed = windSpeed(vyearAvg, uyearAvg)
%ResultantWindSpeed 
[x,y,z] = size(vyearAvg);
calcSpeed = zeros(x,y);
for i = 1:x
    for j = 1:y
        calcSpeed(i,j) = sqrt((vyearAvg(i,j))^2 + (uyearAvg(i,j))^2);
    end
end
%disp(windSpeed);
end 
 
function yearMin = windMin(Twoarray, position)
    %[x,y,z] = size(Twoarray);
    windSpeedVector = Twoarray(:);
    minVector = sort(windSpeedVector);
disp(minVector(1))
%     disp(minVector(2))
%     disp(minVector(3))
%     disp(minVector(4))
%     disp(minVector(5))
    yearMin = minVector(position);
end 

function yearMax = windMax(Twoarray, position)
    %[x,y,z] = size(Twoarray);
    windSpeedVector = Twoarray(:);
    maxVector = sort(windSpeedVector, 'descend');
disp(maxVector(1))
%     disp(minVector(2))
%disp(maxVector(3))
%     disp(minVector(4))
%disp(maxVector(5))
    yearMax = maxVector(position);
end 

% function yearMin = windMin(Twoarray)
% min= 5000; 
% [x,y,z] = size(Twoarray);
% for i = 1:x
%        for j = 1:y
%            if Twoarray(i,j) < min
%                min = Twoarray(i,j);
%                long = j;
%                lat = i ;
%            end 
%        end  
% end
% yearMin =[min long lat];
% end


% function yearMax = windMax(Twoarray)
% max = 0;
% [x,y,z] = size(Twoarray);
% for i = 1:x
%        for j = 1:y
%            if Twoarray(i,j) > max
%                max = Twoarray(i,j);
%                long = j;
%                lat = i ;
%            end 
%        end  
% end 
% %disp(max)
% %disp(long)
% %disp(lat)
% yearMax =[max long lat];
% end 

function frame = plot(uyearAvg, vyearAvg, yearMin, yearMax, calcSpeed)

I = imread('map.jpg');
imshow(I)
hold on 
x = 0:2.5:357.5;
y = -90:2.5:90;
sz = 50;
minFlag = true;
maxFlag = true;

[calcx,calcy] = size(calcSpeed);
for i = 1:calcx
    for j = 1:calcy
        if calcSpeed(i,j) <= yearMin && minFlag
             scatter(9.68*x(j)+24.3,10.7*y(i)+1180,sz,'d','filled','c','DisplayName','minimum');
             minFlag = false;
        elseif calcSpeed(i,j) <= yearMin 
            scatter(9.68*x(j)+24.3,10.7*y(i)+1180,sz,'d','filled','b','DisplayName','2-5th lowest');
        end
    end
end

for i = 1:calcx
    for j = 1:calcy
        if calcSpeed(i,j) >= yearMax && maxFlag
            scatter(9.68*x(j)+24.3,10.7*y(i)+1180,sz,'d','filled','m','DisplayName','maximum');
             maxFlag = false;
        elseif calcSpeed(i,j) >= yearMax 
            scatter(9.68*x(j)+24.3,10.7*y(i)+1180,sz,'d','filled','r','DisplayName','2-5 highest');
        end
    end
end
quiver(9.68*x+24.3,10.7*y+1180,uyearAvg,vyearAvg,'g','DisplayName','wind');
hold off 

title(1961)
lgd = legend('location','southwest','orientation','horizontal');
lgd.NumColumns = 6;
end