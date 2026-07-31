f = @(x) 3*x-cos(x)-1;

a = 0 ;
b = 0.7;

i = 1;

tol = .0001

fprintf('Iter\t a\t\t b\t\t c\t\t f(c)\n')

while (b-a)/2 > tol
    c = (a+b)/2;
    fprintf("%d\t %.4f\t\t %.4f\t\t %.4f\t\t %.4f\t\t \n",i,a,b,c,f(c));

    if f(a)*f(c)<0
        b=c;
    else
        a=c;
    end

    i= i+1;
end

 fprintf('\nApproximate Root = %.4f\n',c);


    

