XO = 1;

S = input('Enter: ');

es = 0.001;

maxIter = 100;

fprintf('\n # Value Error\n');

fprintf('%3g, %10.5g %10.5s\n', 0, xo, '-');

xold = xo;

xnew = (xold+S/xold)/2;

er = (xnew - xold)/xnew;

fprintf('%3g, %10.5g %10.5g\n', 1, xnew, er);

i = 1;

while abs(er)>es && i<maxIter

    i = i+1;

    xold = xnew;

    xnew = (xold+S/xold)/2;

    er = (xnew - xold)/xnew;

    fprintf('%3g, %10.5g %10.5g\n', i, xnew, er);

end
