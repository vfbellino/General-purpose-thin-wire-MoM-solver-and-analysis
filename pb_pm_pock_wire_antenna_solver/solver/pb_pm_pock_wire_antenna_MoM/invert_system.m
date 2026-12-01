%% ------------------------------------------------------------
%  DIPOLE CURRENT
%% ------------------------------------------------------------

function dipole_currents = invert_system(antenna_dipole_MoM_matrix,excitations, ...
    antenna_characteristics,antenna_discretization)

dipole_currents.full = antenna_dipole_MoM_matrix \ excitations.right_hand_side;


Ni = 0;


for i = 1:antenna_characteristics.number_of_wires

    I = (Ni + 1):(Ni + antenna_discretization.wire(i).number_of_collocation_points);

    dipole_currents.wire(i).current = dipole_currents.full(I);

    Ni = Ni + antenna_discretization.wire(i).number_of_collocation_points;

end



