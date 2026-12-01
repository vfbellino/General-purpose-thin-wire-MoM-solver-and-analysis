%% ------------------------------------------------------------
%  WAVE PARAMETERS
%% ------------------------------------------------------------

function  wave_characteristics = wave_par(wavelength,medium) 


% Wavelength [m]
wave_characteristics.wavelength = wavelength;                   

% Wavenumber
wave_characteristics.wavenumber = (2 * pi) / wave_characteristics.wavelength;          

% Pulse
wave_characteristics.pulse = wave_characteristics.wavenumber /...
    sqrt(medium.permittivity * medium.permeability);

% Frequency
wave_characteristics.freqency = wave_characteristics.pulse / (2 * pi);
