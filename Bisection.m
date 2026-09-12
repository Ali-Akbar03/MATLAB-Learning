%ishmam
function Bisection(f,a,b,maxit,es)
figure;
fplot(f,'LineWidth',2)
hold on
fplot(0,'--k')
xlabel('X-axis')
ylabel('Y-axis')
xlim([a,b])
title('Root finding using Bisection Method')
grid on;

fa = f(a);
fb = f(b);

% ensure the bracket is correct or not
if sign(fa) == sign(fb)
    fprintf('\n Error: No root in this interval');
    return; % return korle new input khujbe abar
end

% output header
fprintf('\n #  a  b  c  f(a)  f(b)  xi  f(xi)  er\n\n');

% variable initialization
count = 0;
er = 1;
xi = (a+b)/2;
xold = xi;
erplot = zeros(1,50);

% main loop
while (abs(er)>es && count<maxit)
    count = count+1;
    xold = xi;
    xi = (a+b)/2;
    fxi = f(xi);
    plot(xi, fxi, 'o', 'MarkerEdge','k');

    if count>1
        er = abs((xi-xold)/xi);
    end

    erplot(count) = er;

    fprintf('%3g  %10.3g  %10.3g  %10.3g  %10.3g  %10.3g  %10.3g  %10.3g\n', ...
        count, a, b, fa, fb, xi, fxi, er);

    product = fa * fxi;

    if product == 0
        er = 0;
    elseif product < 0
        b = xi;
        fb = fxi;
    else
        a = xi;
        fa = f(xi);
    end
end

figure;
hold on;
fplot(0,'-k')
plot(erplot(1:count),'LineWidth',2)
xlim([0,count]);
title('Relative error')
xlabel('Iteration Number');
ylabel('Relative error');
grid on;

disp('')
disp(['Root has been found at x = ',num2str(xi)])
disp('')
fprintf('\n Root has been found at x = %10.3g\n',xi);

end