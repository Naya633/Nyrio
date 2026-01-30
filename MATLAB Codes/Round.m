function [y] = Round(x,b)
    for k=1:size(x,1)
        for j=1:size(x,2)
            if x(k,j)<0.00001 && x(k,j)>-0.00001
               if x(k,j)<0
                  y(k,j)=-0;
                else 
                  y(k,j)=0;
                end
            
            else
                y(k,j)=x(k,j);
            end  
            
        end
    end
    
end

