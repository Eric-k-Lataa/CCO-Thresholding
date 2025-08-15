function y = chaosVector(x,low,up,dim,typeC)

switch typeC
    
                            
      case 3
                            %  Iterative chaotic map 
                            if size(up,2)==1
                                    for i = 1:dim
                                        aux = rand;
                                        for j =1:20
                                            aux = sin((pi*4)/aux);
                                        end
                                        y(1,i) = aux;
                                    end  
                            end

                            if size(up,2) > 1

                                     for i = 1:dim
                                        high=up(i);down=low(i);
                                        aux = rand;
                                        for j =1:20
                                            aux =  sin((pi*4)/aux);
                                        end
                                        y(1,i) = aux;
                                    end  
                            end
                                             
    case 12
        
                            if size(up,2)==1
                                    for i = 1:dim
                                        aux = rand;
                                        y(1,i) = aux;
                                    end  
                            end

                            if size(up,2) > 1

                                     for i = 1:dim
                                        
                                        aux = rand;

                                        y(1,i) = aux;
                                    end  
                            end

end

