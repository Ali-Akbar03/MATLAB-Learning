function Reglafalsi(f,a,b,es,maxit)
% bm(@(x) 3*x-cos(x)-1,0,1,0.0001,100)
% graph
figure;
hold on;
grid on;
fplot(0,'--k')
fplot(f,'LineWidth',2)
xlim([a,b])
xlabel('X axis')
ylabel('Y axis')
title('Root finding using Regula Falsi')

% function
fa = f(a);
fb = f(b);

if fa * fb > 0
    disp('Not possible')
    return;
end

fprintf('\n#    a       b       f(a)    f(b)    c       f(c)    er\n');

% variable
count = 0;
c = (a*fb - b*fa)/(fb-fa);
cold = c;
er = inf;
erplot = zeros(1,maxit);

while abs(er) > es && count < maxit

    count = count + 1;
    cold = c;

    c = (a*fb - b*fa)/(fb-fa);
    fc = f(c);

    plot(c,fc,'o','MarkerEdgeColor','k');

    if count > 1
        er = abs((c-cold)/c);
    end

    erplot(count) = er;

    fprintf('%d  %.4f  %.4f  %.4f  %.4f  %.4f  %.4f  %.4f\n',count,a,b,fa,fb,c,fc,er);

    product = fa * fc;

    if product == 0
        er = 0;
    elseif product > 0
        a = c;
        fa = fc;
    else
        b = c;
        fb = fc;
    end
end

% relative error graph
figure;
hold on;
grid on;
plot(erplot(1:count),'LineWidth',2)
xlabel('Iteration Number')
ylabel('Relative Error')
title('Relative Error')

fprintf('\nThe approximate root is = %.4f\n',c);

end
