function [x,Rs,k,Fx,Er,alpha] = landweber(J,b,tol,int,km)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
% if size(J,1)==size(J,2)
%     x=zeros(length(J),1);
%     s=svds(J'*J);
% end
% 
% if size(J,1)~=size(J,2)
%     x=zeros(size(J,2),1);
%     s=svd(J'*J);
% end
% alpha=(2/s(1));
% alpha=1.066003091834183e-05;
alpha=1e-20;
x=km';
r=b-J*x;
Rs=norm(r);
Fx = 0;
k=1;
Er = norm(r-b)/norm(b);

while norm(r) > tol && k<=int
    k=k+1;
    x=x+alpha*J'*r;
%  for i = 1:1024
%      if x(i)< 0
%         x(i) = x(i);
%      else
%         x(i) = x(i);
%      end
%      
%      if x(i)> 1
%         x(i) = x(i);
%      else
%         x(i) = x(i);
%      end
%  end
%  [xl,xh]=Filter(x,b);
%  x=xN1';
%  [Cap]=Measurement(xh,xl);
      r=b-J*x;
%     r=b-Cap;
    Rs=[Rs;norm(r)];
    Fx = [Fx;mean(x)];
    Err = norm(r-b)/(norm(b));
    Er=[Er;Err];
    
end
    
end

