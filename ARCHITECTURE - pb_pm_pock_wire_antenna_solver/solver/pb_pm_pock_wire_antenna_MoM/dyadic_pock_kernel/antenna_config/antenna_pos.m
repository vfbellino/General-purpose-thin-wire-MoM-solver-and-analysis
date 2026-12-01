%% ------------------------------------------------------------
%  ANTENNA LOCATION
%% ------------------------------------------------------------

function antenna_location = antenna_pos(radii,center_of_wires,directions,...
    antenna_characteristics)


for i=1:antenna_characteristics.number_of_wires

    wire_location = wire_pos(radii(i),center_of_wires(i,:),directions(i,:));

    % Center of the wire
    antenna_location.wire(i).center_of_wire = wire_location.center_of_wire;

    % Direction of the wire
    antenna_location.wire(i).direction = wire_location.direction;

    % Orthogonal space to the direction of the wire
    antenna_location.wire(i).orthogonal_space = wire_location.orthogonal_space;

    % Radius vector of the wire
    antenna_location.wire(i).radius_vector = wire_location.radius_vector;

end

