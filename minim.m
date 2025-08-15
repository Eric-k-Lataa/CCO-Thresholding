function best = minim(X,fT,count,I,prob1)

    fitness=evaluateF(X,I,prob1);
     [Lightn,~]=sort(fitness,'ascend');
     if Lightn(1) < fT(count)
         best = Lightn(1);
     else
         best = fT(count);
     end
     
end

