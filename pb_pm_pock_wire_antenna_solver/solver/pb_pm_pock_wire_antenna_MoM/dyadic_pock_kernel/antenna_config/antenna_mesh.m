%% ------------------------------------------------------------
%  ANTENNA DISCRETIZATION IN SPACE
%% ------------------------------------------------------------

function antenna_discretization = antenna_mesh(numbers_of_segments, ...
    antenna_characteristics,antenna_location)


antenna_discretization.number_of_unknowns = 0;

for i=1:antenna_characteristics.number_of_wires

    wire_discretization = wire_mesh(numbers_of_segments(i), ...
        antenna_characteristics.wire(i),antenna_location.wire(i));

    % Length of segments
    antenna_discretization.wire(i).length_of_segments = ...
        wire_discretization.length_of_segments;

    % Number of segments and nodes
    antenna_discretization.wire(i).number_of_segments = ...
        wire_discretization.number_of_segments;
    antenna_discretization.wire(i).number_of_nodes = ...
        wire_discretization.number_of_nodes;

    % Arc parameter node points
    antenna_discretization.wire(i).arc_parameter_node_points = ...
        wire_discretization.arc_parameter_node_points;

    % Arc parameter center points
    antenna_discretization.wire(i).arc_parameter_center_segment_points = ...
        wire_discretization.arc_parameter_center_segment_points;

    % Node points
    antenna_discretization.wire(i).node_points = ... 
        wire_discretization.node_points;

    % Center segment points
    antenna_discretization.wire(i).center_segment_points = ... 
        wire_discretization.center_segment_points;

    % Collocation points
    antenna_discretization.wire(i).collocation_points = ...
        wire_discretization.collocation_points;
    antenna_discretization.wire(i).arc_parameter_collocation_points = ...
        wire_discretization.arc_parameter_collocation_points;
    antenna_discretization.wire(i).number_of_collocation_points = ...
        wire_discretization.number_of_collocation_points;

    % Number of unknowns
    antenna_discretization.number_of_unknowns = ...
        antenna_discretization.number_of_unknowns + ...
        antenna_discretization.wire(i).number_of_collocation_points;

end
