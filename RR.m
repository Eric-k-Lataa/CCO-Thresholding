function [R]= RR(I)
% I=rgb2gray(imread('galaxy.png'));
% Re=rgb2gray(imread('gr1.png'));
I=mat2gray(I);
[M, N]=size(I);
suma=0;
num=1;
den=(M*N)*(M*N-1);
INV=(num/den);
[counts,bins] = imhist(I);
for i=1:256-1
    for j=1:256-1
        suma=suma+counts(i)*counts(j)*(j);
    end
end
R=INV*suma;
end


