%% ------------------------------------------------------------
%  WIRE PARAMETERS
%% ------------------------------------------------------------

function wire_characteristics = wire_par(length,radius,conductivity, ...
    wave_characteristics,medium)


% Length of the wire
wire_characteristics.length = length;

% Radius of the wire
wire_characteristics.radius = radius;

% Conductivity of the material
wire_characteristics.conductivity = conductivity;

if isnan(conductivity)

    % Skin depth
    wire_characteristics.skin_depth = 0;

    % Surface impedance
    wire_characteristics.surface_impedance = 0;

else

    % Skin depth
    wire_characteristics.skin_depth = sqrt(2 / ...
        (wave_characteristics.pulse * medium.permeability * conductivity));

    % Surface impedance
    wire_characteristics.surface_impedance = (1 + 1i) * ...
        sqrt((wave_characteristics.pulse * medium.permeability) / ...
        (2 * wire_characteristics.conductivity));

end

