close all;
clear all;
clc;

x = [10 12 15 23 20];
y = [14 17 23 25 21];

p = polyfit(x,y,2);

a = p(1);
b = p(2);
c = p(3);

f = @(x) a*x.^2 + b*x +c;

figure;
grid on;
hold on;

fplot(f, [min(x) max(x)]);
plot(x,y, 'ok','MarkerFaceColor','k');