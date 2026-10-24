%% ------------------------------------------------------------
%  WIRE DISCRETIZATION
%% ------------------------------------------------------------

function wire_discretization = wire_mesh(number_of_segments, ...
    wire_characterisitcs)


% Length of segments
wire_discretization.length_of_segments = ...
    wire_characterisitcs.length / number_of_segments;

% Number of segments and nodes
wire_discretization.number_of_segments = number_of_segments;
wire_discretization.number_of_nodes = number_of_segments + 1;

% Node points
wire_discretization.node_points = ... 
    linspace(- wire_characterisitcs.length / 2, ...
    wire_characterisitcs.length / 2, ...
    wire_discretization.number_of_nodes);

% Center segment points
wire_discretization.center_segment_points = ...
    (wire_discretization.node_points(1:end-1) + ... 
    wire_discretization.node_points(2:end)) / 2;

% Collocation points
if mod(wire_discretization.number_of_segments,2) ~= 0
    wire_discretization.collocation_points = wire_discretization.center_segment_points;
    wire_discretization.number_of_collocation_points = wire_discretization.number_of_segments;
else
    wire_discretization.collocation_points = wire_discretization.node_points;
    wire_discretization.number_of_collocation_points = wire_discretization.number_of_nodes;
end

