clc;
clear;
clear all;

% regular falsi method 0.6071
f = @(x) 3*x-cos(x)-1;
a=0;
b=0.7;
i=1;
tol=0.001;

if f(a)*f(b) > 0
    fprintf('Try again');
else
    fprintf("==================================================================\n");
    fprintf('iter\t a\t\t b\t\t c\t\t f(c)\n');
    fprintf("==================================================================\n");

    while true
        c = (a*f(b)-b*f(a))/(f(b)-f(a));

        fprintf("%d\t %0.4f\t\t %0.4f\t\t %0.4f\t\t %0.4f\t\t\n ",i,a,b,c,f(c));
        if abs(f(c)) < tol
            break;
            end

        if f(a)*f(c)>0
            a=c;
        else
            b=c;
        end
        i = i+1;
    end
end

fprintf("==================================================================\n");
fprintf("The approximate solution is = %f",c);