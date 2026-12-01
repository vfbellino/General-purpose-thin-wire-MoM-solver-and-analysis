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

Nw = 3;
lengths = [0.3150;0.2652;0.2401];
radii = 0.3e-3*[1;1;1];
conductivities = 3.5e7*[1;1;1];

center_of_wires(1,:)= [-0.1400,0,0];
center_of_wires(2,:) = [0,0,0];
center_of_wires(3,:) = [0.1400,0,0];

directions(1,:) = [0,0,1];
directions(2,:) = [0,0,1];
directions(3,:) = [0,0,1];

number_of_segments = [101;101;101];

tensions = [0;1;0];
types = ["magnetic-frill";"delta-gap";"magnetic-frill"];
bs_over_as = sqrt(1.1)*[1;1;1];

[I,cp,fl] = ...
    pb_pm_pock_wire_antenna_solver ...
    (er,mur,lambda, ...
    Nw,lengths,radii,conductivities,...
    center_of_wires,directions,number_of_segments,tensions,types,bs_over_as);


plot(cp.wire(1).cp,abs(I.wire(1).current));
hold on
plot(cp.wire(2).cp,abs(I.wire(2).current));
hold on
plot(cp.wire(3).cp,abs(I.wire(3).current));

