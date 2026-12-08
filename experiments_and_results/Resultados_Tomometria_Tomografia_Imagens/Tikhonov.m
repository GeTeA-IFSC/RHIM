%% Tikhonov prior
function [img_ti] = Tikhonov(imdlti, vh, vi)
NOISE_N_REALIZATIONS = 100;
NOISE_AMPLITUDE = 1E-3;
noise = NOISE_AMPLITUDE * randn(32*32, NOISE_N_REALIZATIONS);
n = size(vi,2);
for i = 1:n
    vn_ti = repmat(vi(:,i), 1, size(noise,2)) + noise(1:length(vi(:,i)), :);
    imdlti.RtR_prior=   @prior_tikhonov;
    lambdas = calc_lambda_regtools(imdlti,vh,vn_ti,'LCC');
    imdlti.hyperparameter.value = median(lambdas);
    img_tii = inv_solve(imdlti,vh,vi(:,i));
    img_ti.elem_data(:,i) = img_tii.elem_data;img_ti.hyperparameter.value(:,i) =imdlti.hyperparameter.value;
end
img_ti.current_params = img_tii.current_params;img_ti.fwd_model = img_tii.fwd_model;
img_ti.info = img_tii.info;img_ti.name = img_tii.name;img_ti.type = img_tii.type;
return