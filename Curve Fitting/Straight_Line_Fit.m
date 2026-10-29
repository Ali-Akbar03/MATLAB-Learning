close all;
clear all;
clc;

x =[1 2 3 4 5];
y =[14 27 40 55 68];

p = polyfit(x,y,1);

a = p(1);
b = p(2);

fprintf('The value of a is %.4f',a)
fprintf('The value of b is %.4f',b)

figure;
hold on;
grid on;

fplot(@(x) a*x+b, [min(x) max(x)]);
plot(x,y, 'o','MarkerFaceColor','k','MarkerEdgeColor','r');
xlabel('X-axis');
ylabel('Y-label');
title('Fitting a straight line');

