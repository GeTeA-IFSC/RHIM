%% Guass-Newton
function [img_gn]= GN(imdlgn, vh, vi)
NOISE_N_REALIZATIONS = 1E2;
NOISE_AMPLITUDE = 5E-4;
noise = NOISE_AMPLITUDE * randn(32*32, NOISE_N_REALIZATIONS);
n = size(vi,2);
for i = 1:n
    vn_gn = repmat(vi(:,i), 1, size(noise,2)) + noise(1:length(vi(:,i)), :);
    imdlgn.solve=       @inv_solve_diff_GN_one_step;
    lambdas = calc_lambda_regtools(imdlgn,vh,vn_gn,'LCC');
    imdlgn.hyperparameter.value = median(lambdas);
    img_gni = inv_solve(imdlgn,vh,vi(:,i));
    img_gn.elem_data(:,i) = img_gni.elem_data;
    img_gn.hyperparameter.value(:,i) =imdlgn.hyperparameter.value;
end
img_gn.current_params = img_gni.current_params;img_gn.fwd_model = img_gni.fwd_model;
img_gn.info = img_gni.info;img_gn.name = img_gni.name;img_gn.type = img_gni.type;
return