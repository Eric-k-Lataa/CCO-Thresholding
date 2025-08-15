function [R]=  REC (I, Re)
[M, N]=size(I);
%[M, N]=size(R);

SUMA1_1=sum(sum(I.*I));
SUMA2_1=(sum(sum(I)));
INV_1=1/(M*N);
R1=abs(20*log((INV_1*SUMA1_1)-((INV_1*SUMA2_1)^2)));

SUMA1_2=sum(sum(Re.*Re));
SUMA2_2=(sum(sum(Re)));
INV_2=1/(M*N);
R2=abs(20*log((INV_2*SUMA1_2)-((INV_2*SUMA2_2)^2)));

R=real(R2/R1);

end
