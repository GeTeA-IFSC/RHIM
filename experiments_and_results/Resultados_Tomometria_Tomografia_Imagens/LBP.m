function [Km,KmN1]=LBP(J,b,p)

Km = J'*b;
% Km = Km./fp12;
% Km = Km./(J'*ones(1,length(b))');

%% operação de eliminação de undershoting

%alfa = mean(abs(CN));
alfa = p*mean(b);
% alfa1=mean(Km);
%%
x=Km;
for i = 1:6400
     if Km(i)< 0
        KmN(i) = 0;
     else
        KmN(i) = Km(i);
     end
end
 
for i = 1:6400
     if KmN(i)> 1
        KmN1(i) = 1;
     else
        KmN1(i) = KmN(i);
     end
 end

end