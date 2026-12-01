%% ------------------------------------------------------------
%  FEED TYPE
%% ------------------------------------------------------------

function excitations = feed_types(tensions,types,bs_over_as,antenna_discretization, ...
    antenna_characteristics,wave_characteristics)

right_hand_side = zeros(antenna_discretization.number_of_unknowns,1);


Ni = 0;


for i = 1:antenna_characteristics.number_of_wires


    % Delta-gap : Structuring the right-hand side of the MoM 

    if strcmp(types(i),'delta-gap')

        excitations.wire(i).feed_location = ...
            (antenna_discretization.wire(i).number_of_collocation_points + 1) / 2;
        excitations.wire(i).right_hand_side = ...
            zeros(antenna_discretization.wire(i).number_of_collocation_points,1);
        excitations.wire(i).right_hand_side(excitations.wire(i).feed_location) = ...
            tensions(i) / antenna_discretization.wire(i).length_of_segments;


    % Magnetic-frill : Structuring the right-hand side of the MoM

    elseif strcmp(types(i),'magnetic-frill')
    
        excitations.wire(i).feed_location = ...
            (antenna_discretization.wire(i).number_of_collocation_points + 1) / 2;
        excitations.wire(i).right_hand_side = ...
            (0.5 * tensions(i) / log(bs_over_as(i))) * ... 
            ((exp(-1i * wave_characteristics.wavenumber * ... 
            sqrt(antenna_discretization.wire(i).arc_parameter_collocation_points.^2 + ...
            antenna_characteristics.wire(i).radius^2)) ./... 
            sqrt(antenna_discretization.wire(i).arc_parameter_collocation_points.^2 + ...
            antenna_characteristics.wire(i).radius^2)) - ...
            (exp(-1i * wave_characteristics.wavenumber * ... 
            sqrt(antenna_discretization.wire(i).arc_parameter_collocation_points.^2 + ...
            bs_over_as(i)^2 * antenna_characteristics.wire(i).radius^2)) ./ ...
            sqrt(antenna_discretization.wire(i).arc_parameter_collocation_points.^2 + ...
            bs_over_as(i)^2 * antenna_characteristics.wire(i).radius^2)));

    end
    

    excitations.wire(i).right_hand_side = excitations.wire(i).right_hand_side(:);

    I = (Ni + 1):(Ni + antenna_discretization.wire(i).number_of_collocation_points);

    right_hand_side(I) = ...
        excitations.wire(i).right_hand_side;

    Ni = Ni + antenna_discretization.wire(i).number_of_collocation_points;


end


excitations.right_hand_side  = right_hand_side;




    