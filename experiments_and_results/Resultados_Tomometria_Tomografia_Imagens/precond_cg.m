function [x, error, resvec, iter, flag] = precond_cg(J,b,M,max_it,tol)
% The function calculates a linear inverse solution based on the
% preconditioned conjugate gradients iteration.
%x= The linear regularized solution
% error = The residual error at x
% resvec = The sequence of residual vectors from each iteration
% iter = The number of iterations
% flag = Convergence / Failure
% i= The Jacobian matrix
% b= The differential measurements vector
% M= The preconditioning matrix
% max-it = The maximum number of iterations
% tol = The desired tolerance in the inverse solution
resvec=[];
rho_1=1;
flag = 0; %initialization
iter = 0;
x = zeros(length(J),1);
p = zeros(length(b),1);

r=b-J*x;
error = norm(r);
resvec = error;
if (error < tol) ,return, end

for iter = 1:max_it % Begin iteration
z=M\r;
rho=(r'*z);
if (iter>1)          %Direction vector
beta = rho/rho_1;
p = z+beta*p;
else
p=z;
end
q = J'*p;
alpha = rho./(p*q');
x = x+alpha'*p;  %Update solution
r=r-alpha*q;
error = norm(r); % Compute residual
resvec = [resvec; error]; % Check convergence
if ( error <= tol ), break, end
rho_1 = rho;
end

if ( error > tol ) flag = 1; end % No convergence after max-it
end