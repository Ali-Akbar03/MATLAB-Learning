function FIxedPoint(g,x0,es,maxit)
% graph
figure;
hold on;
grid on;
fplot(g,'LineWidth',2)
fplot(@(x) x,'--k')
xlabel('X axis')
ylabel('Y axis')
title('Root finding using Fixed Point Iteration')

% variable
count = 0;
x = x0;
er = inf;
erplot = zeros(1,maxit);

fprintf('\n#    x       g(x)     er\n');

% main loop
while abs(er) > es && count < maxit

    count = count + 1;
    old = x;
    x = g(x);
    er = abs((x-old)/x);
    erplot(count) = er;
    plot(x,x,'ro');
    fprintf('%d  %.4f  %.4f  %.4f\n',count,x,g(x),er);

end

% relative error graph
figure;
hold on;
grid on;
plot(erplot(1:count),'r','LineWidth',2)
xlabel('Iteration Number')
ylabel('Relative Error')
title('Relative Error')

fprintf('\nThe approximate root is = %.4f\n',x);

end
