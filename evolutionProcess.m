function IT = evolutionProcess(EP,MaxGeneration)

IT = zeros(1,3);

i = EP(1);
IT(1) = round((MaxGeneration * i) / 100);
i = EP(1) + EP(2);
IT(2) = round(((MaxGeneration * i) / 100));
IT(3) = round(MaxGeneration);


end

