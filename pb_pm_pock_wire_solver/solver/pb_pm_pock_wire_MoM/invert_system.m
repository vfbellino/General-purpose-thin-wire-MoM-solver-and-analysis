%% ------------------------------------------------------------
%  DIPOLE CURRENT
%% ------------------------------------------------------------

function dipole_current = invert_system(dipole_MoM_matrix,excitation)

dipole_current = dipole_MoM_matrix \ excitation.right_hand_side;