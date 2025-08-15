function [ Centroide ] = centroide( cloud , clust )
%CENTROIDE Summary of this function goes here
%   Detailed explanation goes here
[n,m] = size(cloud);

aux_clust = max(clust);
for k = 1: m
    for j = 1: aux_clust
    Centroide(j,k) = mean(cloud(j==clust,k));
    end
end

end

