function [st,ssC] = tikhonov_by_sum(J,b,tfac,L)
%The function calculates the Tikhonov regularized linear inverse
%solution (J'*J + tfac*L'*L)\J'* b by superimposing the energy
%components.
%st = The final solution, the sum of all energy components
%SSC = The individual energy components
%J = The Jacobian matrix
%b = The differential measurements
%tfac = The regularization parameter
%L= The smoothing prior (regularization matrix)
if (nargin<4) %L=I
[U,s,V] = svd(J);
sd = diag(s);
st = [];
ssC = [];
for k=1:length(sd)
ss = (U(:,k)'*b)*(sd(k)/(sd(k).^2 + tfac))*V(:,k);
ssC = [ssC,ss];
end
for i=1:size(J,2)
st(i) = sum(ssC(i,:));
end
else %if L -= I
Jf=[J;zeros(size(J,2)-size(J,1),size(J,2))];
bf = [b; zeros(size(J,2)-size(J,1),1)];
[U,V,W,C,S] = gsvd(Jf,full(L));
st =[];
[m,p] = size(J);
[n,p1] = size(L);
sJ = diag(C);
sL = diag(S);
sLs = sL(1:length(sJ));
sg = sJ./sLs; %The generalized SV spectrum
sm = [sJ,sL];
X = inv(W');
ssC = [] ;
for k=(length(sg)-size(J,1)):length(sg)
ssl = (sg(k)^2/(sg(k)^2 + tfac))*((U(:,k)'*bf)/sJ(k))*X(:,k);
ssC = [ssC,ssl];
end
for i=l:size(J,2)
st(i) = sum(ssC(i,:));
end
end
end