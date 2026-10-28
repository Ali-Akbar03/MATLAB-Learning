clear all;
clc;

x = [110 130 160 190];
y = [10.8 8.1 5.5 4.8];

xp= 140;

yp= 0;

n = length(x);

for i= 1:n
    p = 1;

    for j = 1:n
        if i~=j
            p = p*(xp - x(j)) / ( x(i) - x(j) );
        end
    end
    yp = yp + y(i) * p;
end

fprintf('The approximate value of y=%f',yp)