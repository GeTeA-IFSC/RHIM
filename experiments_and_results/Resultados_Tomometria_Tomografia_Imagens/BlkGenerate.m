function [b_mat] = BlkGenerate(Phi, varargin)
% generalize 1D block structure; run once and save the matrix;
% Input:    Phi, N*M sensitivity matrix;
%           type == 1, generate one dimensional block一维块
%           type == 2, generate two dimensional block二维块
%           Len, blcok size; Len = 4 for 1D default; window length = Len*2+1 for 2D default;
%           s11, 2D mapping.
% Output:   b_mat, embedding structure
% Author: Jinxi Xiang, 27/12/2019

% Default Parameter Values for Any Cases
type    = 1;%一维块
len     = 9;%块尺寸
if mod(length(varargin),2)==1
    error('Error! Pars should go by pairs\n');
else
   for i=1:2:(length(varargin)-1)
        switch lower(varargin{i})
            case 'type'
                type = varargin{i+1};
            case 'len'
                len = varargin{i+1}; 
%              case 's11'
%                  s11 = varargin{i+1};     
            otherwise
                error(['Unrecognized parameter: ''' varargin{i} '''']);
        end
    end 
end
%生成一维块
if type==1
    M = size(Phi,2);
    C0 = sqrtm(eye(len));%平方根
    p = M - len + 1;%块的总数
    b_mat = zeros(M,p*len);
    for i = 1 : p
        Ci = zeros(M,len);
        Ci( i:i+len-1, : ) = C0;
        b_mat(:,(i-1)*len+1:i*len) = Ci;
    end
end 

