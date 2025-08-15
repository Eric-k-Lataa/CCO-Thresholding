function [dB, MSE, RMSE, SSIM, entropy, Edgesum, Nedge, epi, rr, rec, vif] = PRUEBAS (I, im)
[Edgesum, Nedge, entropy] =  imgData(im);
%[MSE, RMSE] = MeanSquareError(I, im);
MSE=immse(I, im);
RMSE=sqrt(MSE);
Ir2=mat2gray(im);
[dB]=PSNR(I,Ir2);
[SSIM, ~] = ssim(I, Ir2);
[epi]=EPI(I,im);
[rr]=RR(im);
[rec]=REC(I, im);
%vif = vifvec(I, im);
end