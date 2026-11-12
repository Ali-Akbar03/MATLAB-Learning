%ishmam
clear all;
close all;
clc;

f = @(x) 1./(1+x.^2);
a = 0;
b = 9;
n = 9;
h = (b-a)/n;

x = a:h:b;
y = f(x);

% Exact integration
I = integral(f,a,b);
fprintf("The exact integral value = %.4f\n",I);

% Simpson's 3/8 Rule
It = (3*h/8)*(y(1)+y(end) + 3*sum(y(2:3:end-1)+y(3:3:end-1)) + 2*sum(y(4:3:end-3)));
fprintf("The Simpson's 3/8 Rule value = %.4f\n",It);

% Error calculation
Error = I - It;
fprintf("Error = %.4f\n",Error);

xp = linspace(0,9);
yp = f(xp);

% Plotting
figure;
hold on;
grid on;
plot(xp,yp,'b','LineWidth',1.6);
plot(x,y,'ob','MarkerSize',7,'MarkerFaceColor','g');
area(x,y,'EdgeColor','r','FaceAlpha',0.2);

xlabel('X-axis');
ylabel('Y-axis');
title("Integration using Simpson's 3/8 Rule");
