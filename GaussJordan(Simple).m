function x= GaussJordan(A,B)

Aug=[A,B];
n = size(A,1); %row er size

for i = 1:n
    Aug(i,:) = Aug(i,:) / Aug(i,i);
    for j = 1:n
        if j~=i
            Aug(j,:) = Aug(j,:)-Aug(j,i) * Aug(i,:);
        end
    end

end

x = Aug(:,n+1);

end