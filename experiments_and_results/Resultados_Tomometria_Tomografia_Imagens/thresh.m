function [K]=thresh(K,Threshmin,Thresh)
 for i = 1:length(K)
     if K(i)< Threshmin
        K(i) = Threshmin;
     else
        K(i) = K(i);
     end
     
     if K(i)> Thresh
        K(i) = Thresh;
     else
        K(i) = K(i);
     end
 end
end