%% ------------------------------------------------------------
%  PULSE-BASIS AND POINT-MATCHING POCKLINGTON WIRE-ANTENNA 
%  IMPEDANCE MoM MATRIX 
%% ------------------------------------------------------------


function antenna_dipole_MoM_matrix = ...
    imp_matrix_wire_antenna(dyadic_Pocklington_integral_kernel, ...
    antenna_characteristics,antenna_discretization, ...
    wave_characteristics,medium)


antenna_dipole_MoM_matrix = zeros(antenna_discretization.number_of_unknowns,...
    antenna_discretization.number_of_unknowns);


Ni = 0;
Nj = 0;


for i = 1:antenna_characteristics.number_of_wires

    I = (Ni + 1):(Ni + antenna_discretization.wire(i).number_of_collocation_points);
    ni = antenna_discretization.wire(i).number_of_collocation_points;


    for j=1:antenna_characteristics.number_of_wires

        if i == j

            dipole_MoM_self_block = ...
                self_imp_matrix_wire(i,dyadic_Pocklington_integral_kernel, ...
                antenna_characteristics,antenna_discretization, ...
                wave_characteristics,medium);

            antenna_dipole_MoM_matrix(I,I) = dipole_MoM_self_block;

            Nj = Nj + ni;

        else
            
            dipole_MoM_mutual_block = ...
                mutual_imp_matrix_wire(i,j,dyadic_Pocklington_integral_kernel, ...
                antenna_discretization,wave_characteristics,medium);

            J = (Nj + 1):(Nj + antenna_discretization.wire(j).number_of_collocation_points);

            antenna_dipole_MoM_matrix(I,J) = dipole_MoM_mutual_block;

            Nj = Nj + antenna_discretization.wire(j).number_of_collocation_points;
        
        end

    end

    Ni = Ni + antenna_discretization.wire(i).number_of_collocation_points;
    Nj = 0;

end

        









