function x = chaos()

x = rand();

 for i =1:20
    x = 4*x*(1-x);
 end

end

