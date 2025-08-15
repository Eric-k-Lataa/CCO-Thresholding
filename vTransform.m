function vT = vTransform(dim,r)
vT = ones(1,dim);
for i = 1: dim
    vT(1,i) = cos(r*rand);
end

end

