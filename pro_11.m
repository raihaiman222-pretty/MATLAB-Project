% Parameters
num_points = 1000; % Number of points to plot
phi = (1 + sqrt(5)) / 2; % Golden ratio

% Create figure
figure;
hold on;
axis equal;
axis off;

% Generate Fibonacci spiral points
theta = linspace(0, 2*pi*num_points/phi^2, num_points);
r = sqrt(theta) * 0.2;
x = r .* cos(theta);
y = r .* sin(theta);

% Define colors
colors = jet(num_points);

% Plot each point with a specific color
for i = 1:num_points
    plot(x(i), y(i), '.', 'Color', colors(i,:), 'MarkerSize', 10);
end

% Add title
title('Colorful Fibonacci Spiral');

hold off;

