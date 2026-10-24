%% ------------------------------------------------------------
%  EXPERIEMNT
%% ------------------------------------------------------------

% Creating path for m.files
root = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(root,'solver')));
%______________________________________________________________

er = 1;
mur = 1;
lambda = 1;
L = 0.5*lambda;
a = 0.3e-3;
sigma = 5.8e7;
N = 2000;
V0 = 1;
type = 'magnetic-frill';
b_over_a = sqr(1.1);


[I,cp] = pb_pm_pock_wire_solver ...
    (er,mur,lambda,L,a,sigma,N,V0,type,b_over_a);

plot(cp,abs(I));

