close all
clear all
clc
x = [1 2 3 4 5 6 7];
y = [0.5 2.5 2.0 4.0 3.5 6.0 5.5];


n = length (x);
sx = sum (x);
sy = sum (y);
sxx = sum (x.*x);
sxy = sum (x.*y);

a = (n*sxy - sx*sy)/(n*sxx - sx^2);
b = (sy - a*sx)/n;
xplot = linspace (0,8);
yplot = a.*xplot + b;

figure ;
hold on;
grid on
plot (xplot,yplot, 'linewidth',2);
plot(x,y,'ob','MarkerSize' ,8,'MarkerFacecolor','k');
yline(0,'k')
xlim([-5,10])
ylim([-10,10])
xlabel("X axis")
ylabel("y axis")
title('line curve fitting')