clc;
clear;

n = input('Enter a number: ');
count = 0;

for i = 1:n
    if mod(n,i) == 0
        count = count + 1;
    end
end

if count == 2
    disp('Prime Number');
else
    disp('Not a Prime Number');
end