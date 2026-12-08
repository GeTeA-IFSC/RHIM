function Result = BSBL_CCP(Phi, y, blkStartLoc, LearnLambda, varargin)
scl = mean(std(y));
[N,M] = size(Phi);
L = size(y,2);
EPSILON       = 1e-5;       
PRINT         = 0;         
LEARNTYPE     = 1;          
if LearnLambda == 0  
    lambda = 1e-12;   
    PRUNE_GAMMA = 1e-3;
elseif LearnLambda == 1
    lambda = 1e-3; 
    PRUNE_GAMMA = 1e-3;  MatrixReg = eye(L) * 2;
else
    error(['Unrecognized Value for Input Argument ''LearnLambda''']);
end
if(mod(length(varargin),2)==1)
    error('Optional parameters should always go by pairs\n');
else
    for i=1:2:(length(varargin)-1)
        switch lower(varargin{i})
            case 'learntype'
                LEARNTYPE = varargin{i+1};
                if LEARNTYPE ~= 1 & LEARNTYPE ~= 0
                    error(['Unrecognized Value for Input Argument ''LEARNTYPE''']);
                end
            case 'prune_gamma'
                PRUNE_GAMMA = varargin{i+1}; 
            case 'lambda'
                lambda = varargin{i+1};    
            case 'epsilon'   
                EPSILON = varargin{i+1}; 
            case 'print'    
                PRINT = varargin{i+1}; 
            case 'max_iters'
                MAX_ITERS = varargin{i+1};  
            otherwise
                error(['Unrecognized parameter: ''' varargin{i} '''']);
        end
    end
end
if PRINT
    fprintf('\n====================================================\n');
    fprintf('           Running BSBL-BO ....... \n');
    fprintf('           Information about parameters...\n');
    fprintf('====================================================\n');
    fprintf('PRUNE_GAMMA  : %e\n',PRUNE_GAMMA);
    fprintf('lambda       : %e\n',lambda);
    fprintf('LearnLambda  : %d\n',LearnLambda);    
    fprintf('LearnType    : %d\n',LEARNTYPE);
    fprintf('EPSILON      : %e\n',EPSILON);
    fprintf('MAX_ITERS    : %d\n\n',MAX_ITERS);
end
%% Initialization
Phi0 = Phi;
blkStartLoc0 = blkStartLoc;
g = length(blkStartLoc); 
for k = 1 : g-1
    blkLenList(k) = blkStartLoc(k+1)-blkStartLoc(k);
end
blkLenList(g) = M - blkStartLoc(end)+1;
maxLen = max(blkLenList);
if sum(blkLenList == maxLen) == g
    equalSize = 1;
else
    equalSize = 0;
end
for k = 1 : g
    Sigma0{k} = eye(blkLenList(k));
end
gamma = ones(g,1);
keep_list = [1:g]';
usedNum = length(keep_list);
mu_x = zeros(M,1);
count = 0;
B = eye(L);
%% Iteration
while (1)
    count = count + 1;
    if (min(gamma) < PRUNE_GAMMA) 
        index = find(gamma > PRUNE_GAMMA);
        temp = Sigma0;
        index_list{count} = index;keep_list_list{count} = keep_list; blkStartLoc_list{count} = blkStartLoc;blkLenList_list{count} = blkLenList;
        gamma_list{count} = gamma;temp_list{count} = temp;
        index_length_list(count) = length(index);
        if length(index)<250
            index_length_list2 = index_length_list(find(index_length_list));
            st = find(index_length_list2<250);
            index = index_list{st(1)}; keep_list = keep_list_list{st(1)};  blkStartLoc = blkStartLoc_list{st(1)}; blkLenList = blkLenList_list{st(1)};
            gamma = gamma_list{st(1)}; temp = temp_list{st(1)}; 
        elseif length(index)<300
            index = index_list{count-1}; keep_list = keep_list_list{count-1};  blkStartLoc = blkStartLoc_list{count-1}; blkLenList = blkLenList_list{count-1};
            gamma = gamma_list{count-1}; temp = temp_list{count-1};
        end

        usedNum = length(index);
        keep_list = keep_list(index); 
        if isempty(keep_list)
            fprintf('\n====================================================================================\n');
            fprintf('x becomes zero vector. The solution may be incorrect. \n');
            fprintf('Current ''prune_gamma'' = %g, and Current ''EPSILON'' = %g.\n',PRUNE_GAMMA,EPSILON);
            fprintf('Try smaller values of ''prune_gamma'' and ''EPSILON'' or normalize ''y'' to unit norm.\n');
            fprintf('====================================================================================\n\n');
            break; 
        end
        blkStartLoc = blkStartLoc(index);
        blkLenList = blkLenList(index);       
        gamma = gamma(index);        
        Sigma0 = [];
        for k = 1 : usedNum
            Sigma0{k} = temp{index(k)};
        end        
        temp = [];
        for k = 1 : usedNum
            temp = [temp, Phi0(:,blkStartLoc(k):blkStartLoc(k)+blkLenList(k)-1)];
        end
        Phi = temp;
   end
    %=================== Compute new weights =================
    mu_old = mu_x;    
    PhiBPhi = zeros(N);
    currentLoc = 0;
    for i = 1 : usedNum
        currentLen = size(Sigma0{i},1);
        currentLoc = currentLoc + 1;
        currentSeg = currentLoc : 1 : currentLoc + currentLen - 1;
        PhiBPhi = PhiBPhi + Phi(:, currentSeg)*Sigma0{i}*Phi(:, currentSeg)';
        currentLoc = currentSeg(end);
    end
    H = Phi' /(PhiBPhi + lambda * eye(N));
    Hy = H * y;      
    HPhi = H * Phi;  
    mu_x = zeros(size(Phi,2),1);    
    Sigma_x = [];
    Cov_x = [];
    B = []; invB = []; B0 = zeros(maxLen); r0 = zeros(1); r1 = zeros(1);    
    currentLoc = 0;    
    for i = 1 : usedNum
        currentLen = size(Sigma0{i},1);
        currentLoc = currentLoc + 1;
        seg = currentLoc : 1 : currentLoc + currentLen - 1;
        mu_x(seg) = Sigma0{i} * Hy(seg);   
        Sigma_x{i} = Sigma0{i} - Sigma0{i} * HPhi(seg,seg) * Sigma0{i};
        Cov_x{i} = Sigma_x{i} + mu_x(seg) * mu_x(seg)';
        currentLoc = seg(end);
        if LEARNTYPE == 0
            B{i} = eye(currentLen);
            invB{i} = eye(currentLen);
        elseif LEARNTYPE == 1
            if equalSize == 0
                if currentLen > 1
                    temp = Cov_x{i}/gamma(i);
                    r0 = r0 + mean(diag(temp));
                    r1 = r1 + mean(diag(temp,1));
                end
            elseif equalSize == 1
                B0 = B0 + Cov_x{i}/gamma(i);
            end
        end 
    end   
    %=========== Learn correlation structure in blocks with Constraint 1 ===========
    if (equalSize == 1) & (LEARNTYPE == 1)
        b = (mean(diag(B0,1))/mean(diag(B0)));
        if abs(b) >= 0.99, b = 0.99*sign(b); end;
        bs = [];
        for j = 1 : maxLen, bs(j) = (b)^(j-1); end;
        B0 = toeplitz(bs);
        for i = 1 : usedNum             
            B{i} = B0;
            invB{i} = inv(B{i});
        end   
    elseif (equalSize == 0) & (LEARNTYPE == 1)
        r = r1/r0; if abs(r) >= 0.99, r = 0.98*sign(r); end;
        for i = 1 : usedNum
            currentLen = size(Cov_x{i},1);
            bs = [];
            for j = 1 : currentLen, bs(j) = r^(j-1); end;
            B{i} = toeplitz(bs);
            invB{i} = inv(B{i});
        end         
    end
    if LearnLambda == 1     
        gamma_old = gamma;
        lambdaComp = 0; 
        currentLoc = 0;        
        for i =  1 : usedNum
            currentLen = size(Sigma_x{i},1);
            currentLoc = currentLoc + 1;
            currentSeg = currentLoc : 1 : currentLoc + currentLen - 1;  
            lambdaComp = lambdaComp + trace(Phi(:,currentSeg)*Sigma_x{i}*Phi(:,currentSeg)');   
            currentLoc = currentSeg(end);
            invSigma_y = eye(N)/(lambda * eye(N) + lambdaComp);                        
            g_num = sum( sum( (mu_x(currentSeg,:)'*invB{i}).*mu_x(currentSeg,:)' ,2));
            g_den = trace(invSigma_y * Phi(:,currentSeg) * B{i} * Phi(:,currentSeg)');
            gamma(i) = sqrt(g_num/g_den);                        
            Sigma0{i} = B{i} * gamma(i);                     
        end
        lambda = norm(y - Phi * mu_x,2)^2/N + lambdaComp/N;
    else   
        gamma_old = gamma;
        currentLoc = 0;
        invSigma_y = eye(N)/(lambda * eye(N) + lambdaComp);
        for i =  1 : usedNum
            lambdaComp = lambdaComp + trace(Sigma_x{i}*invB{i})/gamma(i);   
            currentLen = size(Sigma_x{i},1);
            currentLoc = currentLoc + 1;
            seg = currentLoc : 1 : currentLoc + currentLen - 1;
            g_num = gamma_old(i)*norm(sqrt(B{i})*Hy(currentSeg),2)^2;
            g_den = trace(invSigma_y * Phi(:,currentSeg) * B{i} * Phi(:,currentSeg)');
            gamma(i) = sqrt(g_num/g_den); 
            Sigma0{i} = B{i} * gamma(i);
            currentLoc = seg(end);
        end
    end
% ================= Check stopping conditions, eyc. ==============
    if (size(mu_x) == size(mu_old))
        dmu = max(max(abs(mu_old - mu_x)));
        if (dmu < EPSILON)  break;  end
    end
    if (PRINT) 
        disp([' iters: ',num2str(count),...
            ' num coeffs: ',num2str(usedNum), ...
            ' min gamma: ', num2str(min(gamma)),...
            ' gamma change: ',num2str(max(abs(gamma - gamma_old))),...
            ' mu change: ', num2str(dmu)]); 
    end
    if (count >= MAX_ITERS), if PRINT, fprintf('Reach max iterations. Stop\n\n'); end; break;  end
end
if isempty(keep_list)
    Result.x = zeros(M,1);
    Result.gamma_used = [];
    Result.gamma_est = zeros(g,1);
    Result.B = B;
    Result.count = count;
    Result.lambdatrace = lambda;
else
    gamma_used = sort(keep_list);
    gamma_est = zeros(g,1);
    gamma_est(keep_list,1) = gamma;
    x = zeros(M,1);
    currentLoc = 0;
    for i = 1 : usedNum
        currentLen = size(Sigma0{i},1);
        currentLoc = currentLoc + 1;
        seg = currentLoc : 1 : currentLoc + currentLen - 1;
        realLocs = blkStartLoc0(keep_list(i)) : blkStartLoc0(keep_list(i))+currentLen-1;        
        x( realLocs ) = mu_x( seg );
        currentLoc = seg(end);
    end
    Result.x = x;
    Result.gamma_used = gamma_used;
    Result.gamma_est = gamma_est;
    Result.B = B;
    Result.count = count;
    Result.lambda = lambda;
end
return;