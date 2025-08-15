function [epi]=EPI(I,IR)
% input image is highpass filtered with laplacian filter
deltas=I;
meandeltas=mean2(deltas);
% Restored Image is highpass filtered with laplacian filter
deltascap=IR;
meandeltascap=mean2(deltascap);
% computation of EPI
p1=deltas-meandeltas;
p2=deltascap-meandeltascap;
num=sum(sum(p1.*p2));
den=(sum(sum(p1.^2))).*(sum(sum(p2.^2)));
epi=num./sqrt(den);
end
