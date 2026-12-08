function [K1]=LBP_Iter(Jn,Vobjn,ITER)
%% inicialização
m=208;             % número de medições
n=6400;            %número de pixels
K=zeros(m,n); 
M=zeros(1,m);
N=zeros(1,n);
R1=zeros(1,n);
R2=zeros(1,m);
C2=zeros(1,m);
%% Matriz de Sensibilidade
S=Jn;
%% Cálculo da matriz de normalização para S, somando os mapas de sensibilidade e evitando divisão por zero
% Normalizando os denominadores
for i=1:m
    N(1,:)=N(1,:)+S(i,:);
end

for j=1:n
    if N(j)~=0
        R1(j)=1/N(j);
    end
end
%% Cálculo da matriz de normalização para ST, somando os mapas de sensibilidade e evitando divisão por zero
% Normalizando os denominadores
ST=S';
for i=1:n
    M(1,:)=M(1,:)+ST(i,:);
end

for j=1:m
    if M(j)~=0
        R2(j)=1/M(j);
    end
end
%% Normalização de S
% waitbar(1/3);
for i=1:m
    SN(i,:)=S(i,:).*R1(1,:);
end
%% Normalização de ST
% waitbar(1/3);
for i=1:n
    SNT(i,:)=ST(i,:).*R2(1,:);
end
%% LBP
Thresh=1;
Threshmin=-1;
ThreshITERmin=-0.01;
ThreshITERmax=0.01;
N1=Vobjn;
gain=1;
K=SN'*N1;
%% Truncamento
K3=K;
K=thresh(K,Threshmin,Thresh);
K1=K;

%% Cálculo da razão volumétrica
vr0=0;
for iv=1:n
    vr0=vr0+K(iv);
end
vr0=100*vr0/6400;

%% início do loop iterativo
for L=1:ITER
    C2=SNT'*K1;
    DC=(C2-N1); % delta impedância
    impsum=0;
    for i=1:m
        impsum=impsum+(DC(i))^2;
    end
    imperror=sqrt(impsum)/m;
    DC=gain*thresh(DC,ThreshITERmin,ThreshITERmax);
    DK=SN'*DC;
    K2=(K1-DK);
    K2=thresh(K2,Threshmin,Thresh);
    K1=K2;
end
end
