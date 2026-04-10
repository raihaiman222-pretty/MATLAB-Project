% Parameters
num_points = 1000; % Number of points to plot
angle_increment = pi/500; % Angular spacing between points
scale_factor = 0.1; % Scaling factor for spiral size

% Generate Fibonacci spiral points
points = zeros(num_points, 2);
angle = 0;
for i = 1:num_points
    radius = i * scale_factor;
    x = radius * cos(angle);
    y = radius * sin(angle);
    points(i, :) = [x, y];
    
    angle = angle + angle_increment;
end

% Create a figure
figure;
colormap(jet(num_points)); % Use the jet colormap for vibrant colors
scatter(points(:, 1), points(:, 2), 50, 1:num_points, 'filled');
colorbar;
axis equal;
axis off;
title('Colorful Attractive Fibonacci Spiral');

% Adding patterns using transparency
hold on;
pattern_size = 0.15;
for i = 1:num_points
    x = points(i, 1);
    y = points(i, 2);
    angle = atan2(y, x);
    pattern_radius = sqrt(x^2 + y^2);
    pattern_x = pattern_radius * cos(angle);
    pattern_y = pattern_radius * sin(angle);
    rectangle('Position', [pattern_x - pattern_size/2, pattern_y - pattern_size/2, pattern_size, pattern_size], ...
              'Curvature', [0.5, 0.5], 'EdgeColor', 'none', 'FaceColor', 'white', 'FaceAlpha', 0.6);
end
hold off;

