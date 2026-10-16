function x = GE(A,b)
[rA,cA]= size(A);
[rb,cb]= size(b);

if rA ~=cA
    disp('Error:A is not a square matrix')
    return;
end

if cb~=1
    disp('Error: b is not a column vector')
    return;
end

if cA ~= rb
    disp('Error: A and b is compatible')
    return;
end

dA=det(A);
if dA==0
    disp('A has not any unique solution')
    return;
end
n = rA;
x = zeros(n,1);
a = [A,b];
disp('Initial augmented matrix:')
disp(a);

%forward elimination
disp('----------------------------------')
disp('Fowrward elimination')
disp('---------------------------------')

for k = 1:n-1
    disp('-------------------------')
    disp(['Pivot Row',num2str(k)])
    for i= k+1:n
        m = a(i,k)/a(k,k);
        for j = k:n+1
            a(i,j) = a(i,j)-m*a(k,j);
        end
    end
        disp(a)
        disp('')
end

%backward substitution
disp('----------------------------------')
disp('backrward substitution')
disp('---------------------------------')

x(n) = a(n,n+1)/a(n,n);
for i = n-1:-1:1
    sum = 0;
    for j = i+1:n
        sum = sum+ a(i,j)*x(j);
    end
    x(i) = (a(i,n+1)-sum)/a(i,i);    
end

disp(x)
disp('')

end

