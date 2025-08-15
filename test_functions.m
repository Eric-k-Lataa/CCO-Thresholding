% This function calculates the value of the objective function.
function fit=test_functions(L,I,prob1)

% %Displaced fitness function f01
% up = ones(1,dim) .* up;
% L = up - L;
% fit=sum(L.^2);

fit=Multi_MCE(I,prob1,L);

%fit=kapur_multithreshold(prob1,L);




