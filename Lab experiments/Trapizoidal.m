clear all;
close all;
clc;

f = @(x) 1./(1+x.^2);
a = 0;
b = 10;
h = 1;

x = a:h:b;
y = f(x);

%Finding the exact integral
I = integral(f,a,b);
fprintf("The exact integral value = %.4f\n",I);

%Trapezoidal Rule
It = (h/2)*(y(1)+y(end)+2*sum(y(2:end-1)));
fprintf("The Trapezoidal Rule value = %.4f\n",It);

%Error calculation
Error = I-It;
fprintf("Error = %.4f\n",Error);

% Graph
xp = linspace(0,10);
yp = f(xp);

figure;
grid on;
hold on;

plot(xp,yp,'LineWidth',2);
plot(x,y,'ob','MarkerSize',7,'MarkerFaceColor','g');
area(x,y,'EdgeColor','r','FaceAlpha',0.2);

xlabel("X-axis");
ylabel("Y-axis");
title("Integration using Trapezoidal Rule");
