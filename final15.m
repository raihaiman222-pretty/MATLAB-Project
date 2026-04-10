

% Define the theta values (angle in radians)
theta = linspace(0, 2*pi, 200);
 
% Define the functions that map theta to radial distances
r1 = cos(5*theta);
r2 = sin(7*theta);
r3 = cos (3*theta);
r4 = sin (5*theta);
r5 = cos(2*theta);
r6= sin(2*theta);
% Plot the first polar curve in red
polarplot(theta, r1, '-r','linewidth', 2.0);
 
hold on;
 
% Plot the second polar curve in blue
polarplot(theta, r2, '-b','linewidth', 2.0);
hold on;
polarplot(theta, r3, 'm','linewidth', 2.0);
hold on;
polarplot(theta, r4, 'y','linewidth', 2.0);
hold on;
polarplot(theta, r5, 'k','linewidth', 2.0);
hold on;
polarplot(theta, r6, 'g','linewidth', 2.0);
hold off;
