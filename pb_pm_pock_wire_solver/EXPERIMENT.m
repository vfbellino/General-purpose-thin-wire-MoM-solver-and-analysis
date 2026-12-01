%% ------------------------------------------------------------
%  EXPERIEMNT
%% ------------------------------------------------------------
% Creating path for m.files
root = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(root,'solver')));
%% ------------------------------------------------------------

% The convergence is slower for even number of segments. Use odd.

er = 1;
mur = 1;
lambda = 0.6;
L = 0.5*lambda;
a = 0.3e-3;
sigma = NaN;
N = 510;
V0 = 1;
type = 'delta-gap';
b_over_a = sqrt(1.1);


[I,cp,feed] = pb_pm_pock_wire_solver ...
    (er,mur,lambda,L,a,sigma,N,V0,type,b_over_a);

plot(cp,abs(I));

