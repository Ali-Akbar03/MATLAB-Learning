function NewtonRaphson(f,df,x0,es,maxit)
% graph
figure;
hold on;
grid on;
fplot(f,'LineWidth',2)
fplot(0,'--k')
xlabel('X axis')
ylabel('Y axis')
title('Root finding using Newton Raphson')

% variable
count = 0;
x = x0;
er = inf;
erplot = zeros(1,maxit);

fprintf('\n#    x       f(x)     er\n');

% main loop
while abs(er) > es && count < maxit

    count = count + 1;
    old = x;

    x = x - f(x)/df(x);
    fx = f(x);

    plot(x,fx,'o','MarkerEdgeColor','k');

    er = abs((x-old)/x);
    erplot(count) = er;

    fprintf('%d  %.4f  %.4f  %.4f\n',count,x,fx,er);

end

% relative error graph
figure;
hold on;
grid on;
plot(erplot(1:count),'g','LineWidth',2)
xlabel('Iteration Number')
ylabel('Relative Error')
title('Relative Error')

fprintf('\nThe approximate root is = %.4f\n',x);

end
