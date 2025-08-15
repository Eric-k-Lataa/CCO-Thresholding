%This function initializes the position of the data points in the search space, randomly.
function [X]=initialization(dim,Np,up,down)

if size(up,2)==1
    X=rand(Np,dim).*(up-down)+down;
end
if size(up,2)>1
    for i=1:dim
    high=up(i);low=down(i);
    X(:,i)=rand(Np,1).*(high-low)+low;
    end
end