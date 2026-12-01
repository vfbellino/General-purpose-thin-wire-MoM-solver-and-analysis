%% ------------------------------------------------------------
%  ANTENNA PARAMETERS
%% ------------------------------------------------------------

function antenna_characteristics = antenna_par(number_of_wires, ...
    lengths,radii,conductivities, ...
    wave_characteristics,medium)


antenna_characteristics.number_of_wires = number_of_wires;

for i=1:antenna_characteristics.number_of_wires

    wire_characteristics = wire_par(lengths(i),radii(i),conductivities(i), ...
        wave_characteristics,medium);

    % Length of the wire
    antenna_characteristics.wire(i).length = ...
        wire_characteristics.length;

    % Radius of the wire
    antenna_characteristics.wire(i).radius = ...
        wire_characteristics.radius;

    % Conductivity of the material
    antenna_characteristics.wire(i).conductivity = ...
        wire_characteristics.conductivity;

    % Skin depth
    antenna_characteristics.wire(i).skin_depth = ...
        wire_characteristics.skin_depth;

    % Surface impedance
    antenna_characteristics.wire(i).surface_impedance = ...
        wire_characteristics.surface_impedance;

end
