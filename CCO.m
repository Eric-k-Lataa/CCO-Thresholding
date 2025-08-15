%%%%%A hybrid optimization approach based on Clustering and Chaotic
%%%%%sequences CCO Algorithm

%To run the simulation type the next matlab instructions:
%Np = 50;
%MaxGeneration = 50000;
%dim = 100;
%[xbest,fobj,totalOrdenado,fT] = CCO(Np,MaxGeneration,dim);

function [xbest,fobj,totalOrdenado,fT, Iout] = CCO(Np,MaxGeneration,dim, Im)
    
%    Im = imread('original.jpg'); 
    %Im = Im (:,:,1);
    %Im = imread('cameraman.tif');
    Im = Im (:,:,1);
    %Im = rgb2gray(Im);
    [n_count, ~] = imhist(Im(:,:));

    Nt = size(Im,1) * size(Im,2); %Cantidad total de pixeles en la imagen RENG X COL
    Lmax = 256;   %256 different maximum levels are considered in an image (i.e., 0 to 255)

for i = 1:Lmax
        prob1(i) = n_count(i) / Nt;
end

    %Variable Initialization 
    cutmean = 1;
    fT = zeros(1,MaxGeneration+1);

    low=1;
    up=256;

    sum = 0;
    if size(up,2)==1
            for i = 1:dim
                sum = sum + (up - low);
            end  
    end

    if size(up,2) > 1
             for i = 1:dim
                high=up(i); down=low(i);
               sum = sum + (high-down);
            end  
    end

    alfTotal = (sum/dim);
    if alfTotal > min(up);
        alfTotal = alfTotal-up;
       alfTotal = alfTotal / norm(alfTotal);

    end


    EP = [70, 20, 10];
    IT = evolutionProcess(EP,MaxGeneration);

    %Data point initialization
    X = initialization(dim,Np,up,low); 
    fitness=evaluateF(X,Im,prob1);
    [Lightn,Index]=sort(fitness,'ascend');
    totalOrdenado = X(Index, :);
    xbest = totalOrdenado(1,:);
    fobj=Lightn(1);
    totalOrdenado = fix(totalOrdenado);
    fitness=evaluateF(totalOrdenado,Im,prob1);
    [LightnBest,IndexBest]=sort(fitness,'ascend');
    totalOrdenado = totalOrdenado(IndexBest, :);

    fT(1)= LightnBest(1);
    
count = 0;
phase = 1;
div = 100;

%Main Loop
while count <= MaxGeneration
    
alfAdaptive =  alfTotal * (EP(phase) / div);
Z = linkage(totalOrdenado,'ward');
I = inconsistent(Z);
cutAux = cutmean;
cutmean = max(I(:,4));
cutmean = cutmean - (cutmean* 0.001);
if cutmean <= 0
    cutmean = cutAux;
end
clust = cluster(Z,'cutoff',cutmean);
aux_clust = max(clust);
centroid = centroide(totalOrdenado,clust);
density = (clusterDensity(totalOrdenado,centroid,clust,aux_clust,dim))';
density = sort(density,'ascend');


for k = 1:aux_clust
    
   f = find(clust==k,1);
   bestCluster(k,:) = totalOrdenado(f,:);
   index = find(clust==k);
   index = index(2:end);
   if ~isempty(index)
   for i = 1 : size(index,1)
       xAux = totalOrdenado(index(i),:);
       totalOrdenado(index(i),:) = xAux +  ((bestCluster(k,:) - xAux) .* chaosVector(totalOrdenado(index(i),:),low,up,dim,3) .*(density(k))); 
       totalOrdenado(index(i),:) = findrange(totalOrdenado(index(i),:),low,up,dim,1);
       totalOrdenado = fix(totalOrdenado);
       fitnessO = evaluateF(totalOrdenado(index(i),:),Im,prob1);
       LightnBest(1,index(i)) = fitnessO;
       
       count = count + 1;
       totalOrdenado = fix(totalOrdenado);
       fT(count+1) = minim(totalOrdenado,fT,count,Im,prob1);
       
        vT = vTransform(dim,alfAdaptive);
          left =  totalOrdenado(index(i),:) - (totalOrdenado(index(i),:).*(chaosVector(totalOrdenado(index(i),:),low,up,dim,3))).*vT;
                 left = findrange(left,low,up,dim,1);
         vT = vTransform(dim,alfAdaptive);         
          right = totalOrdenado(index(i),:) + (totalOrdenado(index(i),:).*(chaosVector(totalOrdenado(index(i),:),low,up,dim,3))).*vT;
          right = findrange(right,low,up,dim,1);
          fitnessLR=evaluateF([left;right],Im,prob1);
          
          fT(count+1) = fT(count);
          fT(count+2) = fT(count);
          count = count + 2;
         
          
           if fitnessLR(1) < fitnessO
                totalOrdenado(index(i),:) = left;
                LightnBest(1,index(i))  = fitnessLR(1,1);
                
           end

            if fitnessLR(2) < fitnessO
                totalOrdenado(index(i),:) = right;
                LightnBest(1,index(i))   = fitnessLR(1,2);
            end                       
            totalOrdenado = fix(totalOrdenado);
            fT(count+1) = minim(totalOrdenado,fT,count,Im,prob1);  
            
   end
   end
  
    bestCluster = fix(bestCluster);
    vT = vTransform(dim,alfAdaptive);
    bestCluster(k,:) =  bestCluster(k,:)  + (xbest - bestCluster(k,:)).* vT.*(chaosVector(bestCluster(k,:),low,up,dim,12));  
    bestCluster(k,:) = findrange(bestCluster(k,:),low,up,dim,1);
    bestCluster = fix(bestCluster);
    fitnessOBC =     evaluateF(bestCluster(k,:),Im,prob1);
    count = count + 1;
    totalOrdenado = fix(totalOrdenado);
    fT(count+1) = minim(totalOrdenado, fT,count,Im,prob1);
         
    totalOrdenado(f,:) = bestCluster(k,:);
    LightnBest(1,f) = fitnessOBC;
         
      
    vT = vTransform(dim,alfAdaptive);
     left =   bestCluster(k,:) - (bestCluster(k,:).*(chaosVector(bestCluster(k,:),low,up,dim,12))).*vT;
     left = findrange(left,low,up,dim,1);
     vT = vTransform(dim,alfAdaptive);            
     right =  bestCluster(k,:) + (bestCluster(k,:).*(chaosVector(bestCluster(k,:),low,up,dim,12))).*vT; 
     right = findrange(right,low,up,dim,1);
     fitnessLR=evaluateF([left;right],Im,prob1);  
     fT(count+1) = fT(count);
     fT(count+2) = fT(count);
     count = count + 2;    
     if fitnessLR(1) < fitnessOBC
          totalOrdenado(f,:)  = left;
          LightnBest(1,f) = fitnessLR(1,1);
     end

     if fitnessLR(2) < fitnessOBC
           totalOrdenado(f,:) = right;
           LightnBest(1,f) = fitnessLR(1,2);
     end
     totalOrdenado = round(totalOrdenado); 
     fT(count+1) = minim(totalOrdenado,fT,count,Im,prob1); 
end


    [LightnBest,IndexBest]=sort(LightnBest,'ascend');
    totalOrdenado = totalOrdenado(IndexBest, :);

    if LightnBest(1)  < fobj
        xbest = round(totalOrdenado(1,:));
        fobj = LightnBest(1);
    end

    if count > IT(phase)
        phase = phase + 1;
        div = div * MaxGeneration;
    end
end


 Iout = imageGRAY(Im,sort(xbest));
 %figure
 %imshow(Iout)
 %imwrite(Iout, '212.jpg');
 
 %figure 
 %plot([1:256],n_count)
 %hold on
 %stem(xbest,max(n_count)*ones(size(xbest)));
%  imwrite(figure, 'h_697220700100010_P_iP11_PCAP_42B3C875-6FB1-46ED-9162-BDC8AB798DFF.jpg');
 %Im = im2double(Im); Iout = im2double(Iout);
 %[dB, MSE, RMSE, SSIM, entropy, Edgesum, Nedge, EPI, RR, REC] = PRUEBAS (Im, Iout);
 %general1=[dB, SSIM, MSE, RMSE, entropy, Edgesum, Nedge, EPI, RR, REC];
 %save('C:\Users\DCEyC-W\Documents\DCCE\CCo-thresholding');
 %close all
