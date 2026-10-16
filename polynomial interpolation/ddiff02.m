clear all
clear all
clc
xp=[1 2 3 3.2 3.9];
yp=[1 5 2 7 4];
for  i=1:length(xp)
    b(i)=ddiff(xp(1:i),yp(1:i));
end
%first two point
n=1;
xplot =linspace(0,4);
yplot=0;
for i=1:n+1
    product =1;

    for j=1:i-1
        product =product.*(xplot-xp(j));
    end
       yplot=yplot+b(i).*product;
end

figure 
hold on
plot (xplot,yplot,'LineWidth',2)
plot (xp(1:n+1),yp(1:n+1),'ok','markersize',7,'markerfacecolor','k')

fplot (0,'-k')
xlim([0,4])
ylim([-20,20])
xlabel('X-axis')
ylabel('Y-axis')
title('polynomial for first two point')


xp=[1 2 3 3.2 3.9];
yp=[1 5 2 7 4];
for  i=1:length(xp)
    b(i)=ddiff(xp(1:i),yp(1:i));
end
%first three point
n=2;
xplot =linspace(0,4);
yplot=0;
for i=1:n+1
    product =1;

    for j=1:i-1
        product =product.*(xplot-xp(j));
    end
       yplot=yplot+b(i).*product;
end

figure 
hold on
plot (xplot,yplot,'LineWidth',2)
plot (xp(1:n+1),yp(1:n+1),'ok','markersize',7,'markerfacecolor','k')

fplot (0,'-k')
xlim([0,4])
ylim([-20,20])
xlabel('X-axis')
ylabel('Y-axis')
title('polynomial for first three point')
xp=[1 2 3 3.2 3.9];
yp=[1 5 2 7 4];
for  i=1:length(xp)
    b(i)=ddiff(xp(1:i),yp(1:i));
end
%first four point
n=3;
xplot =linspace(0,4);
yplot=0;
for i=1:n+1
    product =1;

    for j=1:i-1
        product =product.*(xplot-xp(j));
    end
       yplot=yplot+b(i).*product;
end

figure 
hold on
plot (xplot,yplot,'LineWidth',2)
plot (xp(1:n+1),yp(1:n+1),'ok','markersize',7,'markerfacecolor','k')

fplot (0,'-k')
xlim([0,4])
ylim([-20,20])
xlabel('X-axis')
ylabel('Y-axis')
title('polynomial for first four point')
xp=[1 2 3 3.2 3.9];
yp=[1 5 2 7 4];
for  i=1:length(xp)
    b(i)=ddiff(xp(1:i),yp(1:i));
end
%first five point
n=4;
xplot =linspace(0,4);
yplot=0;
for i=1:n+1
    product =1;

    for j=1:i-1
        product =product.*(xplot-xp(j));
    end
       yplot=yplot+b(i).*product;
end

figure 
hold on
plot (xplot,yplot,'LineWidth',2)
plot (xp(1:n+1),yp(1:n+1),'ok','markersize',7,'markerfacecolor','k')

fplot (0,'-k')
xlim([0,4])
ylim([-20,20])
xlabel('X-axis')
ylabel('Y-axis')
title('polynomial for five two point')