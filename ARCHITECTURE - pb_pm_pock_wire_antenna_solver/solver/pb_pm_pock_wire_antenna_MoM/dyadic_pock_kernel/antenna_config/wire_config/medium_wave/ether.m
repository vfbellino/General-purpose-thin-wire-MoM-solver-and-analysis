%% ------------------------------------------------------------
%  MEDIUM
%% ------------------------------------------------------------

function medium = ether(relative_permittivity,relative_permeability)


% Permittivity and Permeability of the vacuum
medium.vacuum_permittivity  = 8.8541878128e-12;
medium.vacuum_permeability  = 4*pi*1e-7;

% Relative Permittivity and Permeability
medium.relative_permittivity  = 1;
medium.relative_permeability  = 1;

% Permittivity and Permeability
medium.permittivity = medium.vacuum_permittivity * ...
    medium.relative_permittivity;
medium.permeability = medium.vacuum_permeability * ...
    medium.relative_permeability;

% Characteristic Impedance of the medium
medium.characteristic_impedance = sqrt(medium.permeability / ...
    medium.permittivity);

