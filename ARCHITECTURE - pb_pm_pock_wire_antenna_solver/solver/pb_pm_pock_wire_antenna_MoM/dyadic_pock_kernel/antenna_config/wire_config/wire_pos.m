%% ------------------------------------------------------------
%  WIRE LOCATION
%% ------------------------------------------------------------

function wire_location = wire_pos(radius,center_of_wire,direction)


% Center of the wire
wire_location.center_of_wire = center_of_wire(:)';

% Direction of the wire
wire_location.direction = direction(:)' / norm(direction,2);

% Orthogonal space to the direction of the wire
wire_location.orthogonal_space =  null(wire_location.direction);

% Radius vector of the wire
wire_location.radius_vector = wire_location.orthogonal_space(:,1)' / ...
    norm(wire_location.orthogonal_space(:,1),2) * radius;