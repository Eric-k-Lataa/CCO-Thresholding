function X = findrange(X,low,up,dim,N)

global contador;
contador = contador +1;
if size(up,2)==1
    for j = 1 : N
        for i = 1:dim   
            if (X(j,i) < low) 
                X(j,i) = low;%rand(1,1).*(up-low)+low;
            end
            if (X(j,i) > up)
                X(j,i) = up;%rand(1,1).*(up-low)+low;
            end
        end     
    end   
end

if size(up,2) > 1   
     for j = 1 : N
         for i = 1:dim
            high=up(i);down=low(i);
            if (X(j,i) < down)
                X(j,i) = down;%rand(1,1).*(high-down)+down;
            end
            if (X(j,i) > high)
                X(j,i) =high;%rand(1,1).*(high-down)+down;
            end          
         end
     end
end
