function   [fitness]=evaluateF(X,I,prob1)
[N,dim]=size(X);

% X = round(X);


for i=1:N 

    L=X(i,:); 
    L = round(sort(L));
    fitness(i)=test_functions(L,I,prob1);
end