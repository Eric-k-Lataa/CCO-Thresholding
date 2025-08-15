function density = clusterDensity(x,centroid,clust,aux_clust,dim)

% %Densidad usando el radio
for i = 1: aux_clust
    sum = 0;
    index = find(clust==i);
    xAux = x(index,:);
    %obtener las distancias de xAux
    for j = 1: size(xAux,1)
            d(j) = (norm(xAux(j,:) - centroid(i)));
            sum = d(j) + sum;
    end
     maxDist = max(max(d));
     minDist = min(min(d));
     dis(i) = (sum/aux_clust) ;
     

      %obtener la distancia maxima
      if maxDist == 0 
          density(i) = size(xAux,1) / 50;
      else
          density(i) = (size(xAux,1)/50) *  aux_clust;
      end

     
end
